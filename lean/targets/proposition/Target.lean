import Mathlib

/-- The binomial coefficient is a product of exactly `k - r` distinct primes above `k`. -/
def erdosBinomialHasDeficiency (n k r : ℕ) : Prop :=
  ∃ primes : Finset ℕ,
    (∀ p ∈ primes, Nat.Prime p ∧ k < p) ∧
    primes.card + r = k ∧
    primes.prod (fun p => p) = Nat.choose n k

/-- Erdős's question on uniform sublinear deficiency. -/
def wishpool_target_prop : Prop :=
  ∀ c : ℝ, 0 < c →
    ∃ K : ℕ, ∀ k : ℕ, K ≤ k → 0 < k →
      ∀ n r : ℕ, 2 * k ≤ n → erdosBinomialHasDeficiency n k r →
        (r : ℝ) ≤ c * (k : ℝ)
