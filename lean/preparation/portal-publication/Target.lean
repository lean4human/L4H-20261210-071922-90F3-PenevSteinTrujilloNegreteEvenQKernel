import Mathlib.Algebra.Ring.Parity
import Mathlib.Combinatorics.Digraph.Basic
import Mathlib.Combinatorics.Quiver.Arborescence
import Mathlib.Combinatorics.Quiver.Path.Vertices
import Mathlib.Data.Fintype.Card

universe u

private abbrev asQuiver {V : Type u} (G : Digraph V) : Quiver.{0} V :=
  ⟨fun a b => PLift (G.Adj a b)⟩

private def Loopless {V : Type u} (G : Digraph V) : Prop :=
  ∀ v, ¬ G.Adj v v

private def Bipartite {V : Type u} (G : Digraph V) : Prop :=
  ∃ color : V → Bool, ∀ ⦃a b⦄, G.Adj a b → color a ≠ color b

private def SourceFree {V : Type u} (G : Digraph V) : Prop :=
  ∀ v, ∃ u, G.Adj u v

private def HasOutBranching {V : Type u} (G : Digraph V) : Prop :=
  ∃ T : Digraph V, T ≤ G ∧ Nonempty (@Quiver.Arborescence V (asQuiver T))

private def PathWithin {V : Type u} (G : Digraph V) (q : ℕ) (a b : V) : Prop :=
  letI := asQuiver G
  ∃ p : Quiver.Path a b, p.vertices.Nodup ∧ p.length ≤ q

private def Independent {V : Type u} (G : Digraph V) (Q : Finset V) : Prop :=
  ∀ ⦃a b⦄, a ∈ Q → b ∈ Q → ¬ G.Adj a b

private def Covers {V : Type u} (G : Digraph V) (q : ℕ) (Q : Finset V) : Prop :=
  ∀ v, ∃ a ∈ Q, PathWithin G q a v

def wishpool_target_prop : Prop :=
  ∀ (q : ℕ), Even q → 4 ≤ q →
  ∀ (V : Type) [Fintype V] (G : Digraph V),
    Loopless G → Bipartite G → SourceFree G → HasOutBranching G →
    ∃ Q : Finset V, Independent G Q ∧ Covers G q Q ∧
      (q + 1) * Q.card ≤ Fintype.card V + (q + 1)
