import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
    let WeightedPartition :=
      Finpartition (Finset.univ : Finset (Fin n)) × (Finset (Fin n) → Fin (n + 1))
    let weightedPartitions := (Finset.univ : Finset WeightedPartition).filter fun P =>
      (∀ (B : Finset (Fin n)), B ∈ P.1.parts →
        (P.2 B : ℕ) < B.card ∧ (G.induce (↑B : Set (Fin n))).Connected) ∧
      (∀ B, B ∉ P.1.parts → P.2 B = 0)
    let refines : WeightedPartition → WeightedPartition → Prop := fun lower upper =>
      lower.1 ≤ upper.1 ∧
      ∀ B ∈ upper.1.parts,
        let children := lower.1.parts.filter fun A => A ⊆ B
        let weightSum := children.sum fun A => (lower.2 A : ℕ)
        weightSum ≤ (upper.2 B : ℕ) ∧
          (upper.2 B : ℕ) ≤ weightSum + (children.card - 1)
    let bottom : WeightedPartition := (⊥, fun _ => 0)
    let maximalPartitions := weightedPartitions.filter fun P =>
      ∀ Q ∈ weightedPartitions, refines P Q → Q = P
    let components := (Finset.univ : Finset (Fin n)).image fun u =>
      (Finset.univ : Finset (Fin n)).filter fun v => G.Reachable u v
    let degree := n - components.card
    let mobiusPolynomial : (WeightedPartition → ℤ) → Polynomial ℝ := fun mu =>
      maximalPartitions.sum fun P =>
        let weight := P.1.parts.sum fun B => (P.2 B : ℕ)
        Polynomial.C (mu P : ℝ) * Polynomial.X ^ weight
    ∃ mu : WeightedPartition → ℤ,
      (∀ P ∈ weightedPartitions,
        mu P = if P = bottom then 1 else
          -((weightedPartitions.filter fun Q => Q ≠ P ∧ refines Q P).sum mu)) ∧
      ∃ gamma : Fin (degree / 2 + 1) → ℝ,
        (∀ j, 0 ≤ gamma j) ∧
        (-1 : Polynomial ℝ) ^ degree * mobiusPolynomial mu =
          Finset.univ.sum fun j : Fin (degree / 2 + 1) =>
            Polynomial.C (gamma j) * Polynomial.X ^ j.val *
              (1 + Polynomial.X) ^ (degree - 2 * j.val)
