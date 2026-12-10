import Mathlib

open scoped BigOperators Topology
open Filter

/-- The natural ceiling of the rational quotient. -/
noncomputable def WolfordBiroot.ceiling (m n : ℕ) : ℕ :=
  ⌈(m : ℚ) / (n : ℚ)⌉₊

noncomputable def WolfordBiroot.numerator (x c : ℝ) (n m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (WolfordBiroot.ceiling m n + 1),
    x ^ k * c ^ ((m : ℤ) - (n : ℤ) * k) * (m.choose (n * k) : ℝ)

noncomputable def WolfordBiroot.denominator (x c : ℝ) (n m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range ((WolfordBiroot.ceiling m n - 1) + 1),
    x ^ k * c ^ ((m : ℤ) - (n : ℤ) * k - 1) * (m.choose (n * k + 1) : ℝ)

/-- The quotient at positive indices, extended by zero at index zero. -/
noncomputable def WolfordBiroot.beta (x c : ℝ) (n m : ℕ) : ℝ :=
  if m = 0 then 0 else
    WolfordBiroot.numerator x c n m / WolfordBiroot.denominator x c n m

/-- Wolford's Conjecture 3.4, with the domain of the quotient made explicit. -/
def wishpool_target_prop : Prop :=
  ∀ (x c : ℝ) (n : ℕ), 0 < x → 0 < c → 1 ≤ n →
    (∀ m : ℕ, 0 < m → 0 < WolfordBiroot.denominator x c n m) ∧
      Tendsto (WolfordBiroot.beta x c n) atTop (𝓝 (x ^ ((n : ℝ)⁻¹)))
