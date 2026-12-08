import Mathlib.Combinatorics.SimpleGraph.Acyclic
import Mathlib.Combinatorics.SimpleGraph.Clique
import Mathlib.Topology.Algebra.Polynomial

open Finset Polynomial SimpleGraph
open scoped Polynomial

/-- The vertices of the arms after removing the center. Entry `a i` counts
the center as well, so arm `i` has `a i - 1` vertices. -/
abbrev oboudiArmVertex {k : ℕ} (a : Fin k → ℕ) :=
  Σ i : Fin k, Fin (a i - 1)

/-- A single labelling identifies the center and all the paths in Oboudi's
`T(a₁, …, aₖ)`. The center attaches to the initial endpoint of each path. -/
def oboudiHasEndpointArms {n k : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (a : Fin k → ℕ) : Prop :=
  ∃ label : Option (oboudiArmVertex a) ≃ Fin n,
    G.degree (label none) = k ∧
    (∀ u : oboudiArmVertex a, G.Adj (label none) (label (some u)) ↔ u.2.val = 0) ∧
    ∀ u v : oboudiArmVertex a,
      G.Adj (label (some u)) (label (some v)) ↔
        u.1 = v.1 ∧ (u.2.val + 1 = v.2.val ∨ v.2.val + 1 = u.2.val)

/-- The coefficient of `X^r` counts the independent vertex sets of size `r`. -/
noncomputable def oboudiIndependencePolynomial {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : ℝ[X] :=
  ∑ r ∈ range (n + 1), C ((G.indepSetFinset r).card : ℝ) * X ^ r

/-- Oboudi's weak comparison. The interval starts at the greatest real root
of the first graph's independence polynomial. -/
def oboudiGraphAtLeast {n : ℕ} (G H : SimpleGraph (Fin n))
    [DecidableRel G.Adj] [DecidableRel H.Adj] : Prop :=
  ∃ ξ : ℝ, IsGreatest {x | (oboudiIndependencePolynomial G).eval x = 0} ξ ∧
    ∀ x ∈ Set.Icc ξ 0,
      (oboudiIndependencePolynomial G).eval x ≤ (oboudiIndependencePolynomial H).eval x

/-- Oboudi's totality guess in arXiv:1303.3222v1, §6, p. 13. With `k` fixed,
the paper's common tuple sum is equivalent to the common vertex count `n`. -/
def wishpool_target_prop : Prop := by
  classical
  exact ∀ (n k : ℕ) (a b : Fin k → ℕ) (G H : SimpleGraph (Fin n)),
    Antitone a → Antitone b → (∀ i, 2 ≤ a i) → (∀ i, 2 ≤ b i) →
    G.IsTree → H.IsTree → oboudiHasEndpointArms G a → oboudiHasEndpointArms H b →
    (oboudiGraphAtLeast G H ∨ oboudiGraphAtLeast H G)
