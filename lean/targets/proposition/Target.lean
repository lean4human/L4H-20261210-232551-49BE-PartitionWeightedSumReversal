import Mathlib.Data.List.Pairwise

def partitionReversalWeightedSum : List Nat → Nat
  | [] => 0
  | x :: t => x + partitionReversalWeightedSum t + t.sum

def IsPartitionForWeightedSumReversal (n : Nat) (y : List Nat) : Prop :=
  y.Pairwise (· ≥ ·) ∧ (∀ x ∈ y, 0 < x) ∧ y.sum = n

def wishpool_target_prop : Prop :=
  ∀ n : Nat, ∀ y : List Nat, IsPartitionForWeightedSumReversal n y →
    (n ∣ partitionReversalWeightedSum y ↔ n ∣ partitionReversalWeightedSum y.reverse)
