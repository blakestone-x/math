# Verification

Two independent internal analytical reviews passed the complete stated pairwise theorem and torus application. Neither reviewer authored the proof. The following checks were independently reconstructed.

## Technical checks

- The auxiliary endomorphism ring is explicitly computable by integral intertwiner equations; its rationalization is semisimple. Precomposition gives the correct left action of the opposite order. The equivalence with projectives holds on the direct-summand closure of the chosen auxiliary lattice.
- Kresch–Tschinkel Theorem 3.2 provides a marked finitely presented abelian subgroup of split projective (K_0). Integer subgroup membership is decidable and supplies signed relation coefficients. Group completion gives an auxiliary projective, without requiring an algorithm to find it.
- Completed local lattice endomorphism rings are semiperfect, so local Krull–Schmidt cancellation applies. The auxiliary summand is locally a direct summand of a fixed power of the target after adding two stabilizer sums. Adequate rational support forces multiplicity at least two in every rational simple constituent, giving the strong approximation condition factor by factor.
- Hijikata Theorem 2, Remark 0.2 and Lemma 1.2.2 exactly supply the required global cancellation. The positive matrix search terminates; negative subgroup membership is a genuine negative certificate. No complexity bound asserted.
- The flasque resolution construction uses all fixed-subgroup invariant bases; its map is onto on invariants and the kernel is coflasque, by Shapiro. Dualization and Tate duality give a flasque resolution. The classical stable-birational criterion applies to arbitrary characteristic with a common finite Galois splitting group.

## Primary-source and priority checks
Kresch–Tschinkel arXiv:2612.49039v1 Theorem 3.2, Corollary 3.3 and Remark 3.5, directly inspected. Hijikata, *On the decomposition of lattices over orders*, J. Math. Soc. Japan 49(3), 431–437 (1997), Theorem 2, Remark 0.2, Lemma 1.2.2; [primary PDF](https://www.jstage.jst.go.jp/article/jmath1948/49/3/49_3_431/_pdf), [DOI](https://doi.org/10.2969/jmsj/04930431). Endo–Kang, *Function Fields of Algebraic Tori Revisited*, Lemma 2.2, and Hoshi–Yamasaki arXiv:2112.02280 Theorem 1.14(ii) give the classical torus equivalence. Hoshi–Yamasaki's GAP documentation for equation (8) expressly describes a trial-and-error positive verification method; earlier low-dimensional classifications and flasque-resolution algorithms are credited.

Recent 90-day and older targeted literature checks found no exact arbitrary-pair algorithm in the located sources, but do not establish exhaustive priority. Canonical repository source-identity checks were performed before development and are to be repeated by the publisher. External review pending.

## Evidence type
Complete internally double-audited analytical proof. No computational tests or Lean formalization are claimed. No finite-family common quotient, inadequate-support theorem, complexity estimate, or ordinary birational decision claim.

