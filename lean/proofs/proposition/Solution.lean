-- trureturing-ref: 813063d78a21c8ce20537e6eed729a80fa0e59fd
import Target
import D5.S3.Combinatorics.KimberlingLeastTwoSubsetCount

open D5.S3.Combinatorics.KimberlingLeastTwoSubsetCount

private theorem sequence_agrees (n : ℕ) : a077866Sequence n = oeisSequence n := by
  induction n using Nat.strong_induction_on with
  | h n ih =>
    match n with
    | 0 | 1 | 2 | 3 => rfl
    | k + 4 =>
      rw [a077866Sequence, oeisSequence, ih (k + 3) (by omega),
        ih (k + 2) (by omega), ih k (by omega), ih (k + 1) (by omega)]

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨h₀, h₁, h₂, hcount⟩ := result
  refine ⟨h₀, h₁, h₂, fun n => ?_⟩
  rw [sequence_agrees]
  exact hcount n
