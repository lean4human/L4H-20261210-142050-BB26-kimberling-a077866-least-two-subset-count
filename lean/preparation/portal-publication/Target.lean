import Mathlib

open Finset

def a077866LiteralGood (n : ℕ) (S : Finset ℕ) : Prop :=
  S ⊆ Icc 1 n ∧
    ∃ a b : ℕ, a ∈ S ∧ b ∈ S ∧ a < b ∧
      (∀ x ∈ S, a ≤ x) ∧
      (∀ x ∈ S, x ≠ a → b ≤ x) ∧
      a + b ∈ S ∧ (∀ x ∈ S, x ≤ a + b)

noncomputable def a077866SubsetCount (n : ℕ) : ℕ := by
  classical
  exact ((Icc 1 n).powerset.filter (a077866LiteralGood n)).card

def a077866Sequence : ℕ → ℕ
  | 0 => 1
  | 1 => 2
  | 2 => 5
  | 3 => 8
  | n + 4 =>
      2 * a077866Sequence (n + 3) + a077866Sequence (n + 2) +
        2 * a077866Sequence n - 4 * a077866Sequence (n + 1)

def wishpool_target_prop : Prop :=
  a077866SubsetCount 0 = 0 ∧ a077866SubsetCount 1 = 0 ∧ a077866SubsetCount 2 = 0 ∧
    ∀ n : ℕ, a077866SubsetCount (n + 3) = a077866Sequence n
