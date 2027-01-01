# Verification

Independent nonauthor analytical reviews passed both the strongly connected cycle-packing theorem and the iterated-component additive support-rank theorem, including independent squarefree gate multiplication. The coordinating reviewer also reconstructed the proofs. This is internal mathematical verification, not external peer review or machine formalization.

Cycle-packing review:
1. Strong connectivity puts every edge on a simple cycle; loops and parallel edges remain distinct. Determinant cycle-cover expansion has one monomial decomposition.
2. In a multiaffine factorization, factors use disjoint variables and have nonzero constants. Individual cycles cannot split. Sharing a vertex forces cycles into the same factor, so connectedness of the cycle-intersection graph gives absolute irreducibility.
3. Positive circulation and decomposition into simple cycles show full incidence-kernel span, rational rank N−n+1. The nonhomogeneous constant-support bound then yields exact lower n+c; the specified determinant and scalar blocks attain it. Arbitrary coefficients have lower only.
4. Fixed topology substitution gives a sharp maximum via the independent assignment, not equality for every substituted polynomial.

Iterated-product review:
1. At the first simple component the generic Laurent determinant and invariant frame construction apply with the other factors as units. All core partial derivatives can be chosen nonzero in their respective independent blocks.
2. Each next independent simple divisor gives a principal-prime DVR. Least-valuation repivot retains full rank and exact volume by leaf-invariant reparametrization. Composed regular functions have unit denominators by evaluation at parameter zero; the free-coordinate Jacobian is also a unit.
3. Weighted volume order −1 forces the next divisor to remain invariant with order1 under translation. The full rational residue law descends by dw/w → dw/w + da/a, with the second term regular; this retains the complete-intersection weighted volume rather than only an infinitesimal expression.
4. Saturated torus reduction of logarithmic frame after all intersections preserves rank and the full rational identities. Independent block gradients give r independent linear constraints and balanced dimension at least p−h+r. A nonempty indicator would produce exact scaling; every core block has nonzero constant, hence integer balance zero and no selected variable.
5. An indicator supported only on scalar gate coordinates is also impossible: invariant label/pivot volume character is δ^(number selected pivots), whereas the gate monomial cancels its own physical coordinate volume. Comparison is an integer exponent identity in every characteristic.
6. Thus lower is the sum of individual support-rank bounds plus gates, and exact if those individual upper sizes attain the bounds. SCC block triangular decomposition gives arbitrary directed graph cyclic-vertex count, with acyclic positive-size convention.

Primary close prior: Murota mixed matrix determinant irreducibility theorem 3.5, p. 233 (and generic determinant decomposition Theorem 2.2.28 crediting Ryser/Frobenius), Lempers arXiv:2612.39306v2 residue-frame and packing mechanism, and the two pinned characteristic-free/nonhomogeneous companion papers. No new claim for classical structural irreducibility or circulation decomposition, and no universal independent-product additivity theorem. The current repository and recent/older priority screen is bounded, not a proof of historical novelty.

Coordinating independent executable diagnostic (`python checker.py`, SymPy): PASS on 88 symbolic SCC determinant product/edge-support checks and 73 exact circulation ranks; suite includes 15 acyclic and 12 parallel-edge cases. These are finite structural diagnostics, not a substitute for the full residue proof or a numerical verification of border lower bounds.

