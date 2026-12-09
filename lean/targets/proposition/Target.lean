import Mathlib.Algebra.Group.Pointwise.Finset.Basic
import Mathlib.Data.Int.Basic

open scoped Pointwise

/-- Buchweitz's integer-valued excess. Here n • A is the n-fold sumset. -/
def BuchweitzUnimodality.beta (A : Finset ℤ) (n : ℕ) : ℤ :=
  ((n • A).card : ℤ) - (2 * (n : ℤ) - 1) * ((A.card : ℤ) - 1)

/-- Weak increase up to a positive index and weak decrease from that index. -/
def BuchweitzUnimodality.WeaklyUnimodal (f : ℕ → ℤ) : Prop :=
  ∃ p : ℕ, 1 ≤ p ∧
    (∀ i j : ℕ, 1 ≤ i → i ≤ j → j ≤ p → f i ≤ f j) ∧
    (∀ i j : ℕ, p ≤ i → i ≤ j → f j ≤ f i)

/-- Eliahou et al., arXiv:2011.09187v2, Question 4.2, p. 12. -/
def wishpool_target_prop : Prop :=
  ∀ A : Finset ℤ, BuchweitzUnimodality.WeaklyUnimodal (BuchweitzUnimodality.beta A)
