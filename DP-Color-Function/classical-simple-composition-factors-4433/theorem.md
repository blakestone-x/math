# All classical finite simple composition factors obstruct universal DP-color quasipolynomiality

Theorem. Let Γ be a finite group with a nonabelian finite simple classical composition factor. There exists a finite simple graph whose clique complex has fundamental group Γ and whose ordinary (minimum, not dual maximum) DP-color function is not eventually quasipolynomial.

Proof and exact scope. The stabilizer-selector theorem of [general selector](../nonnormal-stabilizer-obstruction-4422/general-selector.md) and its chief-factor closure in [chief-factor closure](../finite-group-families-4424/selector-chief-factor-closure.md) apply once a simple L admits an Aut(L)-invariant selector with two unique maximizing subgroup conjugacy types separated in opposite directions by element-order support. Every simple group in the following standard classical ranges has such a selector:
* A_{n-1}: PSL_n(q), n≥2, excluding nonsimple PSL_2(2), PSL_2(3). Dependencies [PSL₂](../finite-group-families-4424/PSL2-classification.md) and [PSLₙ](PSLn.md).
* ^2A_{n-1}: PSU_n(q), n≥3, excluding nonsimple PSU_3(2). Dependencies [PSU₃](../finite-group-families-4424/PSU3-classification.md), [PSUₙ](PSUn.md) and [small unitary groups](unitary-boundary.md).
* C_n: PSp_{2n}(q), n≥2, excluding nonsimple PSp_4(2); PSp_4(2)'≅A6 already covered. Dependency [symplectic groups](PSp.md).
* B_n: PΩ_{2n+1}(q), n≥3, q odd; even-q is symplectic.
* D_n and ^2D_n: PΩ_{2n}^{±}(q), n≥4, all q. Dependency [orthogonal groups](orthogonal.md). Lower-rank accidental isomorphisms PΩ_6^+≅PSL_4, PΩ_6^-≅PSU_4, PΩ_5≅PSp_4, PΩ_3≅PSL_2, PΩ_4^-≅PSL_2(q²) in the simple ranges do not create omissions. Plus-type dimension 4 is not simple.
The intrinsic order/centralizer-count refinements in the small exceptions are invariant under every automorphism, not merely inner conjugation. Their two winning types are separated by distinct prime orders. Therefore the chief-factor closure transports each selector to Γ, proving the assertion. The nonsimple parameter exceptions are not asserted to be simple; some have covered simple composition factors and hence satisfy the conclusion for that separate reason.

Together with earlier alternating, Suzuki and small Ree results this covers every finite group with an alternating simple factor or a simple classical factor or a simple Suzuki/small Ree factor. It does not yet establish the result for every nonsolvable group: exceptional higher-rank and sporadic factors remain to be treated. All component proofs above received independent internal cold review; external novelty and referee review remain separate.

