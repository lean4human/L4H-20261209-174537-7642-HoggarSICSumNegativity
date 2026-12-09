import Mathlib

open scoped BigOperators ComplexOrder
open Matrix

def HoggarSicSumNegativityTarget.bitSign (z b : ℕ) : GaussianInt :=
  if (z % 2 * (b % 2) + z / 2 % 2 * (b / 2 % 2) + z / 4 % 2 * (b / 4 % 2)) % 2 = 0 then 1 else -1

def HoggarSicSumNegativityTarget.orbitG (j : Fin 64) (b : Fin 8) : GaussianInt :=
  HoggarSicSumNegativityTarget.bitSign (j.val % 8) (Nat.xor b.val (j.val / 8)) *
    (if b.val = j.val / 8 then ⟨-1, 2⟩ else 1)

noncomputable def HoggarSicSumNegativityTarget.hoggarVector (j : Fin 64) (b : Fin 8) : ℂ :=
  GaussianInt.toComplex (HoggarSicSumNegativityTarget.orbitG j b)
noncomputable def HoggarSicSumNegativityTarget.hoggarProjector (j : Fin 64) : Matrix (Fin 8) (Fin 8) ℂ :=
  (1/12:ℂ) • vecMulVec (HoggarSicSumNegativityTarget.hoggarVector j) (star (HoggarSicSumNegativityTarget.hoggarVector j))
noncomputable def HoggarSicSumNegativityTarget.hoggarQ (j : Fin 64) : Matrix (Fin 8) (Fin 8) ℂ :=
  (3:ℂ) • HoggarSicSumNegativityTarget.hoggarProjector j - (1/4:ℂ) • 1
noncomputable def HoggarSicSumNegativityTarget.quasiprobability (ρ : Matrix (Fin 8) (Fin 8) ℂ) (j : Fin 64) : ℝ :=
  (ρ * HoggarSicSumNegativityTarget.hoggarQ j).trace.re / 8
noncomputable def HoggarSicSumNegativityTarget.negativePart (p : ℝ) : ℝ := (|p| - p) / 2

noncomputable def HoggarSicSumNegativityTarget.sumNegativity (ρ : Matrix (Fin 8) (Fin 8) ℂ) : ℝ :=
  ∑ j, HoggarSicSumNegativityTarget.negativePart (HoggarSicSumNegativityTarget.quasiprobability ρ j)

/-- DeBrota and Fuchs, arXiv:1703.08272v2, §6, p. 17. -/
def wishpool_target_prop : Prop :=
  IsGreatest {r : ℝ | ∃ ρ : Matrix (Fin 8) (Fin 8) ℂ,
    ρ.PosSemidef ∧ ρ.trace = 1 ∧ HoggarSicSumNegativityTarget.sumNegativity ρ = r} (7/8)
