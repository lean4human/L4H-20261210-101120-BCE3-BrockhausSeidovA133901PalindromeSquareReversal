import Mathlib

/-- The numeric value obtained by reversing the decimal digits of `n`. -/
def A133901.rev10 (n : ℕ) : ℕ :=
  Nat.ofDigits 10 (Nat.digits 10 n).reverse

def A133901.IsPalindrome10 (n : ℕ) : Prop :=
  A133901.rev10 n = n

/-- A decimal palindrome whose square reverses to a different square. -/
def A133901.IsMember (p : ℕ) : Prop :=
  A133901.IsPalindrome10 p ∧ ¬ A133901.IsPalindrome10 (p ^ 2) ∧
    ∃ q : ℕ, A133901.rev10 (p ^ 2) = q ^ 2

/-- OEIS A133901 has a term above every natural bound. -/
def wishpool_target_prop : Prop :=
  ∀ B : ℕ, ∃ p : ℕ, B < p ∧ A133901.IsMember p
