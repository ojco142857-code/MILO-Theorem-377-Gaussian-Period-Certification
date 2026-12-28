/-
  Teorema #377 de MILO — Extracto puro verificado en Lean 4.36.0 + Mathlib
  Fuente en el repositorio MILO:
    FORMAL_N3/Codigo03_MILO4080_661_Bloque1_Mod41_Periodos_CierreAlg.lean (líneas 112–122, Código #3)
  Autor del proyecto MILO: Guillermo Antonio Rojas Avilés (Honda, Tolima, Colombia)
-/

import Mathlib.Data.ZMod.Basic

namespace MILO.CierreAmpliado_4080_661.Bloque1

abbrev G (R : Type*) := R × R

def gm {R : Type*} [CommRing R] (z w : G R) : G R :=
  (z.1 * w.1 - z.2 * w.2, z.1 * w.2 + z.2 * w.1)

def gp {R : Type*} [CommRing R] (z : G R) : Nat → G R
  | 0 => (1, 0)
  | n + 1 => gm (gp z n) z

def h5_41 : G (ZMod 41) := (3, 22)
def h17_41 : G (ZMod 41) := (19, 3)
def hr_41 : G (ZMod 41) := (17, 9)

def h5_67 : G (ZMod 67) := (56, 58)
def h17_67 : G (ZMod 67) := (30, 46)
def hr_67 : G (ZMod 67) := (27, 64)

def h5_137 : G (ZMod 137) := (60, 10)
def h17_137 : G (ZMod 137) := (29, 121)
def hr_137 : G (ZMod 137) := (31, 100)

/-- Teorema #377 de MILO: normalizaciones y períodos exactos en `ZMod 41`, `ZMod 67` y `ZMod 137`. -/
theorem normalizaciones_y_periodos_mod41_67_137 :
    (gm h5_41 (25, 0) = gp (1, 2) 4 ∧ gm h17_41 (289, 0) = gp (1, 4) 4 ∧
     gm hr_41 (661 ^ 2, 0) = gp (6, 25) 4 ∧
     gp h5_41 5 = (1, 0) ∧ gp h17_41 10 = (-1, 0) ∧ gp hr_41 5 = (1, 0)) ∧
    (gm h5_67 (25, 0) = gp (1, 2) 4 ∧ gm h17_67 (289, 0) = gp (1, 4) 4 ∧
     gm hr_67 (661 ^ 2, 0) = gp (6, 25) 4 ∧
     gp h5_67 17 = (-1, 0) ∧ gp h17_67 17 = (1, 0) ∧ gp hr_67 17 = (-1, 0)) ∧
    (gm h5_137 (25, 0) = gp (1, 2) 4 ∧ gm h17_137 (289, 0) = gp (1, 4) 4 ∧
     gm hr_137 (661 ^ 2, 0) = gp (6, 25) 4 ∧
     gp h5_137 34 = (-1, 0) ∧ gp h17_137 17 = (1, 0) ∧ gp hr_137 34 = (-1, 0)) := by
  refine ⟨by decide, by decide, by decide⟩

#print axioms normalizaciones_y_periodos_mod41_67_137

end MILO.CierreAmpliado_4080_661.Bloque1
