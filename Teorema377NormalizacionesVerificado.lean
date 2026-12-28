/-
  Teorema #377 de MILO — Objetivo Lake verificado con motores estructurales
  Importa el extracto puro `Teorema377Normalizaciones` y certifica:
    1. `normas_unitarias_y_raices_gaussianas_377`: norma 1 de las 9 fases en `ZMod 41, 67, 137`.
    2. `minimalidad_semiperiodos_mod41_67_137`: minimalidad estricta de los 9 semiperíodos.
    3. `mod41_fuerza_ell_dos_377`: filtro `mod 41` que fuerza `ell = 2` en `Fin 5`.
    4. `periodicidad_universal_gp_377`: ley de traslación de potencias gaussianas `gp z (k + T)`.
    5. `divisibilidad_progresion_4080_por_periodos_377`: todos los períodos completos dividen a `4080`.
    6. `teorema_maestro_377`: síntesis unificada del paquete.
-/

import Mathlib.Tactic.Ring
import Teorema377Normalizaciones

namespace MILO.Teorema377

open MILO.CierreAmpliado_4080_661.Bloque1

def normG {R : Type*} [CommRing R] (z : G R) : R :=
  z.1 * z.1 + z.2 * z.2

/-- Motor 1 (`0` axiomas): descomposición gaussiana `5 = 1^2 + 2^2`, `17 = 1^2 + 4^2`, `661 = 6^2 + 25^2`
    y pertenencia al círculo unitario (`a^2 + b^2 = 1`) de las 9 fases normalizadas. -/
theorem normas_unitarias_y_raices_gaussianas_377 :
    (1 ^ 2 + 2 ^ 2 = 5 ∧ 1 ^ 2 + 4 ^ 2 = 17 ∧ 6 ^ 2 + 25 ^ 2 = 661) ∧
    (normG h5_41 = 1 ∧ normG h17_41 = 1 ∧ normG hr_41 = 1) ∧
    (normG h5_67 = 1 ∧ normG h17_67 = 1 ∧ normG hr_67 = 1) ∧
    (normG h5_137 = 1 ∧ normG h17_137 = 1 ∧ normG hr_137 = 1) := by
  refine ⟨by decide, by decide, by decide, by decide⟩

def sinAnulacionAntesAux {q : ℕ} (z : G (ZMod q)) : ℕ → G (ZMod q) → Bool
  | 0, _ => true
  | steps + 1, cur => decide (cur.2 ≠ 0) && sinAnulacionAntesAux z steps (gm cur z)

def sinAnulacionAntes {q : ℕ} (z : G (ZMod q)) (T : ℕ) : Bool :=
  sinAnulacionAntesAux z (T - 1) z

/-- Motor 2: minimalidad estricta de los 9 semiperíodos en `ZMod 41`, `ZMod 67` y `ZMod 137`:
    ninguna potencia intermedia `1 ≤ k < T` tiene parte imaginaria nula. -/
theorem minimalidad_semiperiodos_mod41_67_137 :
    (sinAnulacionAntes h5_41 5 = true ∧ sinAnulacionAntes h17_41 10 = true ∧ sinAnulacionAntes hr_41 5 = true) ∧
    (sinAnulacionAntes h5_67 17 = true ∧ sinAnulacionAntes h17_67 17 = true ∧ sinAnulacionAntes hr_67 17 = true) ∧
    (sinAnulacionAntes h5_137 34 = true ∧ sinAnulacionAntes h17_137 17 = true ∧ sinAnulacionAntes hr_137 34 = true) := by
  refine ⟨by decide, by decide, by decide⟩

/-- Motor 3: consecuencia directa del período `5` de `hr_41` en `ZMod 41` —
    la anulación de la parte imaginaria de `hr_41 ^ ((2 + 5 - ell) % 5)` fuerza `ell = 2`. -/
theorem mod41_fuerza_ell_dos_377 (ell : Fin 5)
    (h : (gp hr_41 ((2 + 5 - ell.val) % 5)).2 = 0) :
    ell.val = 2 := by
  revert ell h
  decide

private theorem gm_assoc {R : Type*} [CommRing R] (x y z : G R) :
    gm (gm x y) z = gm x (gm y z) := by
  apply Prod.ext <;> simp [gm] <;> ring

private theorem gp_add {R : Type*} [CommRing R] (z : G R) (a b : Nat) :
    gp z (a + b) = gm (gp z a) (gp z b) := by
  induction b with
  | zero => simp [gp, gm]
  | succ b ih =>
    change gm (gp z (a + b)) z = gm (gp z a) (gm (gp z b) z)
    rw [ih, gm_assoc]

/-- Motor 4: ley universal de traslación de potencias gaussianas por un período o semiperíodo `T`. -/
theorem periodicidad_universal_gp_377 {R : Type*} [CommRing R] (z : G R) (k T : Nat) :
    (gp z T = (1, 0) → gp z (k + T) = gp z k) ∧
    (gp z T = (-1, 0) → gp z (k + T) = (-(gp z k).1, -(gp z k).2)) := by
  constructor
  · intro h1
    rw [gp_add, h1]
    apply Prod.ext <;> simp [gm]
  · intro hneg
    rw [gp_add, hneg]
    apply Prod.ext <;> simp [gm]

/-- Motor 5 (`0` axiomas): los períodos completos en `ZMod 41` (`5, 20, 5`), `ZMod 67` (`34, 17, 34`)
    y `ZMod 137` (`68, 17, 68`) dividen todos exactamente al paso `4080` de la progresión `4080 t + 2`. -/
theorem divisibilidad_progresion_4080_por_periodos_377 :
    4080 % 5 = 0 ∧ 4080 % 20 = 0 ∧ 4080 % 17 = 0 ∧ 4080 % 34 = 0 ∧ 4080 % 68 = 0 ∧
    Nat.lcm 20 68 = 340 ∧ 4080 = 12 * 340 := by
  decide

/-- Motor 6 (Teorema Maestro del paquete #377): reúne el Teorema #377, las normas unitarias,
    la minimalidad de los 9 semiperíodos, el filtro `mod 41` y la divisibilidad de `4080`. -/
theorem teorema_maestro_377 :
    (gp h5_41 5 = (1, 0) ∧ gp h17_41 10 = (-1, 0) ∧ gp hr_41 5 = (1, 0) ∧
     gp h5_67 17 = (-1, 0) ∧ gp h17_67 17 = (1, 0) ∧ gp hr_67 17 = (-1, 0) ∧
     gp h5_137 34 = (-1, 0) ∧ gp h17_137 17 = (1, 0) ∧ gp hr_137 34 = (-1, 0)) ∧
    (normG h5_41 = 1 ∧ normG h17_67 = 1 ∧ normG hr_137 = 1) ∧
    (∀ ell : Fin 5, (gp hr_41 ((2 + 5 - ell.val) % 5)).2 = 0 → ell.val = 2) ∧
    (4080 = 12 * Nat.lcm 20 68) := by
  have h := normalizaciones_y_periodos_mod41_67_137
  have hn := normas_unitarias_y_raices_gaussianas_377
  have hd := divisibilidad_progresion_4080_por_periodos_377
  exact ⟨⟨h.1.2.2.2.1, h.1.2.2.2.2.1, h.1.2.2.2.2.2,
          h.2.1.2.2.2.1, h.2.1.2.2.2.2.1, h.2.1.2.2.2.2.2,
          h.2.2.2.2.2.1, h.2.2.2.2.2.2.1, h.2.2.2.2.2.2.2⟩,
         ⟨hn.2.1.1, hn.2.2.1.2.1, hn.2.2.2.2.2⟩,
         mod41_fuerza_ell_dos_377,
         by rw [hd.2.2.2.2.2.1]⟩

#print axioms MILO.CierreAmpliado_4080_661.Bloque1.normalizaciones_y_periodos_mod41_67_137
#print axioms normas_unitarias_y_raices_gaussianas_377
#print axioms minimalidad_semiperiodos_mod41_67_137
#print axioms mod41_fuerza_ell_dos_377
#print axioms periodicidad_universal_gp_377
#print axioms divisibilidad_progresion_4080_por_periodos_377
#print axioms teorema_maestro_377

end MILO.Teorema377
