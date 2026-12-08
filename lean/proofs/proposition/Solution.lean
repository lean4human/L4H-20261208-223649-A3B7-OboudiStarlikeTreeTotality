-- trureturing-ref: e1232e1d7d19b06c360ba2a2ced25cdf56be908e
import Target
import D5.S3.Combinatorics.Graph.Polynomials.OboudiStarlikeTotalityRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro totality
  apply D5.S3.Combinatorics.Graph.Polynomials.OboudiStarlikeTotalityRefutation.result
  intro n k a b G H ha hb ha₂ hb₂ hGt hHt _ _ hGa hHb
  exact totality n k a b G H ha hb ha₂ hb₂ hGt hHt hGa hHb
