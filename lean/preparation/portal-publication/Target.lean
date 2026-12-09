import Mathlib

open Matrix BigOperators
open scoped ComplexOrder

/-- An ordered factorization into at least two dimensions, each at least two. -/
def YuAESPartition (d : ℕ) :=
  {p : (Σ k : ℕ, Fin k → ℕ) //
    2 ≤ p.1 ∧ (∀ i, 2 ≤ p.2 i) ∧ ∏ i, p.2 i = d}

/-- The mixed-radix identification of the tensor-product basis with the standard basis. -/
def yuAESPartitionEquiv {d : ℕ} (p : YuAESPartition d) :
    ((i : Fin p.val.1) → Fin (p.val.2 i)) ≃ Fin d :=
  finPiFinEquiv.trans (finCongr (p.property.2.2))

/-- The tensor product of local matrices in the fixed coordinates. -/
noncomputable def yuAESProductState {d : ℕ} (p : YuAESPartition d)
    (τ : (i : Fin p.val.1) → Matrix (Fin (p.val.2 i)) (Fin (p.val.2 i)) ℂ) :
    Matrix (Fin d) (Fin d) ℂ :=
  fun x y => ∏ i, τ i ((yuAESPartitionEquiv p).symm x i) ((yuAESPartitionEquiv p).symm y i)

/-- Fully separable states form the real convex hull of products of local density matrices. -/
def yuAESSeparable {d : ℕ} (p : YuAESPartition d) (ρ : Matrix (Fin d) (Fin d) ℂ) : Prop :=
  ρ ∈ convexHull ℝ {σ | ∃ τ, (∀ i, (τ i).PosSemidef ∧ (τ i).trace = 1) ∧
    σ = yuAESProductState p τ}

/-- Yu et al., arXiv:2106.16216v3, the question after Corollary 2. -/
def wishpool_target_prop : Prop :=
  ∀ d a b : ℕ, 2 ≤ a → 2 ≤ b → d = a * b →
    ∃ s : Finset (Matrix (Fin d) (Fin d) ℂ),
      (∀ ρ ∈ s, ρ.PosSemidef ∧ ρ.trace = 1) ∧
      ∀ u ∈ Matrix.specialUnitaryGroup (Fin d) ℂ,
        ∃ ρ ∈ s, ∀ p : YuAESPartition d, ¬ yuAESSeparable p (u * ρ * star u)
