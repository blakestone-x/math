# Global normalized Minkowski comparison fails for the smallest balanced double-star
Dec22. Warning for future attacks on Zhao–Wang–Zhou arXiv:2612.25514v1 Conj6.1. The dense-host normalized Minkowski inequality proved in 1524 cannot extend unrestricted graphons, even for the double-star with five edges. This is NOT a counterexample to completion gain conjecture itself.

Let T consist of adjacent hubs each with two pendant leaves (five edges, six vertices). Let W be the complete bipartite graphon with one shore of mass e=x^20 and the other 1-e, where 0<x≤1/4. Set completion p=x^15 and q=1-p. Exactly the two bipartite label assignments give
 t(T,W)=2e³(1-e)³≤2x^60.
For Wp=p+qW, the assignment with both hubs on the rare shore and all four pendant leaves on the common shore contributes
 t(T,Wp)≥e² p(1-e)^4=x^55(1-x^20)^4.
Therefore
 t(T,Wp)^(1/5)≥x^11(1-x^20)^(4/5)≥x^11(1-x^20),
whereas p+q t(T,W)^(1/5)≤x^15+2x^12=x^11(x^4+2x).
For x≤1/4, 1-x^20≥1-(1/4)^20>3/4, while x^4+2x≤1/256+1/2<3/4. Hence a strict reverse inequality, no floating point needed.

Mechanism: original hom density on sparse unbalanced bipartite host is governed by smaller bipartition side (three rare vertices). Random completion allows the two hubs both rare, losing only one formerly cross edge as a p edge; that lowers rare-vertex exponent enough to defeat normalized Minkowski. This does not threaten actual gain optimum because both densities here are tiny compared with Λ_m(p). It proves that a global proof cannot merely remove the density guard in 1524; must control sparse graphons by a different argument, as done in 1524/1529 matching eliminations for large bounded/growing-degree trees. The counterexample also extends to balanced double-stars with d≥2 leaves per hub by the same mechanism (choose exponent a with 1/d<a<d−1 in p=e^a, and take e→0). Independent audit requested if publicly used.

## Complete criterion for exponent-level failure on sparse bipartite hosts
Stronger structural theorem. Let T be any nontrivial tree, m edges, smaller bipartition shore size b, maximum degree Δ. On a complete bipartite graphon with rare shore ε→0 and p=ε^a for some fixed a>0, a power-law violation of normalized Minkowski exists iff Δ b>m. More precisely the minimum exponent of t(T,Wp) is strictly smaller than min(b,am) for some a iff Δb>m, whereas the right-hand side of normalized Minkowski, raised to mth power, has exponent min(b,am). In particular every tree whose smaller shore is not entirely of maximum degree fails the global normalized Minkowski inequality. If Δb=m, this does not prove the inequality, only excludes this exponent mechanism.

Proof. Original density is ε^b(1-ε)^(m+1-b)+ε^(m+1-b)(1-ε)^b, of exponent b. The completed density is the finite positive sum over rare vertex subsets S⊂V(T):
 ε^|S|(1-ε)^(m+1-|S|) p^(m-|∂S|).
Indeed cross edges have weight1 and same-shore edges weight p. Its exponent is the minimum of |S|+a(m-|∂S|), since all leading coefficients positive. Empty S and a smaller shore give exponents am and b respectively. As p+q t(T,W)^(1/m) has exponent min(a,b/m), strict separation occurs exactly when some other S yields exponent less than min(b,am).
If Δb>m, then Δ<m (the exceptional Δ=m would be a star b=1), b≥2, and there exists a∈(1/Δ,(b−1)/(m−Δ)); interval nonempty precisely because Δb>m. Choose S={v} at a max-degree vertex. Exponent 1+a(m−Δ)<both b and am, so strict violation for sufficiently small ε.
Conversely Δb≥m always by summing degrees on a smaller shore. If Δb=m, then |∂S|≤Δ|S|=(m/b)|S|. For |S|≥b its exponent is ≥b. For |S|≤b, its exponent is ≥am+(1−am/b)|S|, a convex combination of am and b. Thus no exponent below min(b,am). This is exact for this family, but constants at tied exponents and other host models remain unrestricted.
