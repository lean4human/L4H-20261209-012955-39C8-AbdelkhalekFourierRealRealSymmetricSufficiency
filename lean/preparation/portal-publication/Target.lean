import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.LinearAlgebra.Matrix.Trace

open scoped BigOperators

abbrev FourierEntropy.StateMatrix (d : ℕ) := Matrix (Fin d) (Fin d) ℂ

def FourierEntropy.IsDensity {d : ℕ} (ρ : FourierEntropy.StateMatrix d) : Prop :=
  (∀ i j, star (ρ j i) = ρ i j) ∧
    (∀ z : Fin d → ℂ, 0 ≤ (∑ i, ∑ j, star (z i) * ρ i j * z j).re) ∧
    ρ.trace = 1

/-- Equation (9), with the Fourier basis vectors as columns in the X basis. -/
noncomputable def FourierEntropy.fourier {d : ℕ} (j k : Fin d) : ℂ :=
  Complex.exp ((2 * (Real.pi : ℂ) * (j.val : ℂ) * (k.val : ℂ) / (d : ℂ)) *
      Complex.I) / (Real.sqrt (d : ℝ) : ℂ)

def FourierEntropy.pX {d : ℕ} (ρ : FourierEntropy.StateMatrix d) (j : Fin d) : ℝ :=
  (ρ j j).re

noncomputable def FourierEntropy.pY {d : ℕ} (ρ : FourierEntropy.StateMatrix d)
    (k : Fin d) : ℝ :=
  (∑ i, ∑ j, star (FourierEntropy.fourier i k) * ρ i j * FourierEntropy.fourier j k).re

/-- The order at infinity is represented by none. -/
def FourierEntropy.AdmissibleOrder (order : Option ℝ) : Prop :=
  match order with
  | none => True
  | some α => (1 / 2 : ℝ) ≤ α

/-- Rényi entropy from equation (6), using natural logarithms. -/
noncomputable def FourierEntropy.entropy {d : ℕ} (order : Option ℝ)
    (p : Fin d → ℝ) : ℝ := by
  classical
  exact match order with
  | none => -Real.log (sSup (Set.range p))
  | some α =>
    if α = 1 then -(∑ j, p j * Real.log (p j))
    else Real.log (∑ j, (p j) ^ α) / (1 - α)

noncomputable def FourierEntropy.pair {d : ℕ} (α β : Option ℝ)
    (ρ : FourierEntropy.StateMatrix d) : ℝ × ℝ :=
  (FourierEntropy.entropy α (FourierEntropy.pX ρ),
    FourierEntropy.entropy β (FourierEntropy.pY ρ))

/-- Section II orders pairs coordinatewise and tests optimality against all density states. -/
def FourierEntropy.Optimal {d : ℕ} (α β : Option ℝ)
    (ρ : FourierEntropy.StateMatrix d) : Prop :=
  ∀ τ : FourierEntropy.StateMatrix d, FourierEntropy.IsDensity τ →
    (FourierEntropy.pair α β τ).1 ≤ (FourierEntropy.pair α β ρ).1 →
    (FourierEntropy.pair α β τ).2 ≤ (FourierEntropy.pair α β ρ).2 →
    FourierEntropy.pair α β τ = FourierEntropy.pair α β ρ

/-- The real unit vectors in equation (54). -/
def FourierEntropy.RealRealSymmetric {d : ℕ} (φ : Fin d → ℝ) : Prop :=
  (∑ j, (φ j) ^ 2) = 1 ∧
    ∀ (j : Fin d) (hj : 0 < j.val),
      φ j = φ ⟨d - j.val, Nat.sub_lt (Nat.zero_lt_of_lt j.isLt) hj⟩

/-- The rank-one density matrix associated to a real unit vector. -/
noncomputable def FourierEntropy.pureState {d : ℕ} (φ : Fin d → ℝ) :
    FourierEntropy.StateMatrix d :=
  Matrix.of fun i j => ((φ i * φ j : ℝ) : ℂ)

/-- Abdelkhalek et al., arXiv:1509.00398v1, Conjecture V.9. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 0 < d →
    ∀ α β : Option ℝ, FourierEntropy.AdmissibleOrder α → FourierEntropy.AdmissibleOrder β →
      ∀ ρ : FourierEntropy.StateMatrix d, FourierEntropy.IsDensity ρ →
        FourierEntropy.Optimal α β ρ →
        ∃ φ : Fin d → ℝ, FourierEntropy.RealRealSymmetric φ ∧
          FourierEntropy.pair α β (FourierEntropy.pureState φ) = FourierEntropy.pair α β ρ
