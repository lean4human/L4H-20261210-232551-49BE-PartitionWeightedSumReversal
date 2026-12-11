-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Combinatorics.PartitionWeightedSumReversal

private theorem partitionReversalWeightedSum_eq_trureturing (y : List Nat) :
    partitionReversalWeightedSum y =
      D5.S3.Combinatorics.PartitionWeightedSumReversal.weightedSum y := by
  induction y with
  | nil => rfl
  | cons x t ih =>
      simp only [partitionReversalWeightedSum,
        D5.S3.Combinatorics.PartitionWeightedSumReversal.weightedSum, ih]

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n y hy
  rw [partitionReversalWeightedSum_eq_trureturing y,
    partitionReversalWeightedSum_eq_trureturing y.reverse]
  exact D5.S3.Combinatorics.PartitionWeightedSumReversal.result n y hy
