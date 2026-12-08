import Mathlib.GroupTheory.Torsion
import Mathlib.Algebra.Group.Pointwise.Finset.Basic

open scoped Pointwise

/-- Torsion-free means every element of finite order is the identity. -/
def MohanNeetu61.IsTorsionFreeGroup (G : Type) [Group G] : Prop :=
  ∀ g : G, g ≠ 1 → ¬ IsOfFinOrder g

/-- A set is abelian if the subgroup it generates is abelian. -/
def MohanNeetu61.IsAbelianSet {G : Type} [Group G] (X : Set G) : Prop :=
  ∀ a ∈ Subgroup.closure X, ∀ b ∈ Subgroup.closure X, a * b = b * a

/-- Mohan–Neetu, arXiv:2607.11194v1, Conjecture 6.1, with k = |S|. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [DecidableEq G], MohanNeetu61.IsTorsionFreeGroup G →
    ∀ S A B : Finset G, S.Nonempty → S = A ∪ B → Disjoint A B →
      MohanNeetu61.IsAbelianSet (A : Set G) → MohanNeetu61.IsAbelianSet (B : Set G) →
      (S * S).card ≤ 3 * S.card - 3 → MohanNeetu61.IsAbelianSet (S : Set G)
