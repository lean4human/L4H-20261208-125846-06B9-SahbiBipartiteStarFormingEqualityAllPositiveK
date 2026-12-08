import Mathlib.Combinatorics.SimpleGraph.Coloring.Vertex
import Mathlib.Data.Finset.Powerset
import Mathlib.Data.Finset.Max

/- The definitions follow TrureTuring's StarForming.Foundations.Invariants
   at 6a8f937d37846efcc7c664305f7b5038f5239c57. -/

/-- Every vertex in I has degree less than k in the induced graph G[I]. -/
def SahbiBipartiteEquality.IsKIndependent {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V)
    [DecidableRel G.Adj] (k : ℕ) (I : Finset V) : Prop :=
  ∀ v ∈ I, (I.filter (G.Adj v)).card < k

instance SahbiBipartiteEquality.decIsKIndependent {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V)
    [DecidableRel G.Adj] (k : ℕ) (I : Finset V) :
    Decidable (SahbiBipartiteEquality.IsKIndependent G k I) :=
  inferInstanceAs (Decidable (∀ v ∈ I, (I.filter (G.Adj v)).card < k))

/-- Maximum cardinality of a k-independent vertex set. -/
def SahbiBipartiteEquality.beta {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V)
    [DecidableRel G.Adj] (k : ℕ) : ℕ :=
  (Finset.univ.powerset.filter (SahbiBipartiteEquality.IsKIndependent G k)).sup Finset.card

/-- Each outside vertex v lies in a star with centre c and k distinct leaves
in G[S ∪ {v}]. Additional edges between the leaves are allowed. -/
def SahbiBipartiteEquality.IsStarForming {V : Type*} [DecidableEq V]
    (G : SimpleGraph V)
    (k : ℕ) (S : Finset V) : Prop :=
  ∀ v, v ∉ S → ∃ (c : V) (L : Finset V), L.card = k ∧ c ∉ L ∧
    insert c L ⊆ insert v S ∧ (∀ ℓ ∈ L, G.Adj c ℓ) ∧ v ∈ insert c L

/-- No proper subset is k-star-forming. -/
def SahbiBipartiteEquality.IsMinimalStarForming {V : Type*} [DecidableEq V]
    (G : SimpleGraph V)
    (k : ℕ) (S : Finset V) : Prop :=
  SahbiBipartiteEquality.IsStarForming G k S ∧
    ∀ T : Finset V, T ⊂ S → ¬ SahbiBipartiteEquality.IsStarForming G k T

/-- Maximum cardinality of an inclusion-minimal k-star-forming vertex set. -/
noncomputable def SahbiBipartiteEquality.SF {V : Type*} [Fintype V] [DecidableEq V]
    (G : SimpleGraph V)
    (k : ℕ) : ℕ := by
  classical
  exact (Finset.univ.powerset.filter (SahbiBipartiteEquality.IsMinimalStarForming G k)).sup
    Finset.card

/-- Sahbi, arXiv:2610.03785v2, Conjecture 4.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (k : ℕ),
    1 ≤ k → G.Colorable 2 → SahbiBipartiteEquality.beta G k = SahbiBipartiteEquality.SF G k
