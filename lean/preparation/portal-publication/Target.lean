import Mathlib

/-- Positive rational forward solutions with Svinin's Section 6 data. -/
def SvininForwardGcd.IsSourcePair (x y : ℕ → ℚ) : Prop :=
  x 0 = 1 ∧ x 1 = 1 ∧ x 2 = 2 ∧
  y 0 = 1 ∧ y 1 = 1 ∧ y 2 = 3 ∧
  (∀ n : ℕ, 0 < x n ∧ 0 < y n) ∧
  (∀ n : ℕ,
    x n * y (n + 3) = 4 * x (n + 1) * y (n + 2) + 2 * x (n + 2) * y (n + 1)) ∧
  (∀ n : ℕ,
    y n * x (n + 3) = 4 * y (n + 1) * x (n + 2) + y (n + 2) * x (n + 1))

/-- The gcd of the absolute reduced numerators, which gives the integer gcd
when both rational values have denominator one. -/
def SvininForwardGcd.g (x y : ℕ → ℚ) (n : ℕ) : ℕ :=
  Nat.gcd (x n).num.natAbs (y n).num.natAbs

/-- Forward existence, integrality and the gcd conjecture for Svinin's example. -/
def wishpool_target_prop : Prop :=
  (∃ (x : ℕ → ℚ) (y : ℕ → ℚ), SvininForwardGcd.IsSourcePair x y) ∧
  ∀ (x : ℕ → ℚ) (y : ℕ → ℚ), SvininForwardGcd.IsSourcePair x y →
    (∀ n : ℕ, (x n).den = 1 ∧ (y n).den = 1) ∧
    ∃ ε : ℕ → ℕ,
      (∀ n : ℕ, SvininForwardGcd.g x y n = 2 ^ ε n) ∧
      (∀ n : ℕ, ε n ≤ ε (n + 1))
