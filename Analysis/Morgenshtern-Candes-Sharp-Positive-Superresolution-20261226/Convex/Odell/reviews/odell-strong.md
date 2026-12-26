# Adversarial review of the two subquotient constructions and operator theorem

## Verdict

The **real operator theorem** passes after normalizing the operator, and resolves the truncation issue in the first version of the real space theorem. The previous probabilistic ℓp construction also passes. The exact complex statement is false already for ℓ₁². The near-isometric complex version passes. The proofs indicate a genuine difference between subquotients and quotient maps on the entire C(K) space.

## Operator statement checked

Let \(0<\xi<\omega_1\) and \(\lambda=\omega^\xi\). Let \(A:X\to Y\) be a bounded operator of separable range with \(\operatorname{Sz}(A)\le\lambda\). Over the reals, it factors through \(E/N\), where \(N\subset E\subset C[0,\omega^\lambda]\) are closed, with product of factor norms at most \(\|A\|\). The target Y need not be separable. For the converse it suffices that the closure of the range contain no c₀, provided one corestricts the second factor to the closure of the range by restricting its domain. In particular, for a separable real space containing no c₀, being isomorphic to a subquotient of this ordinal C(K), being isometric to a subquotient, and having Szlenk index at most \(\lambda\) are equivalent.

The bound 1 on the product requires \(\|A\|\le1\). Treat \(A=0\) separately and rescale. Set \(Y_0=\overline{AX}\), \(P=A^*B_{Y^*}\). Corestriction to \(Y_0\) leaves P unchanged by Hahn–Banach. The map \(B_{Y_0^*}\to P\) is injective by density, weak-star continuous, and onto. It is a homeomorphism by compactness. Thus P is metrizable, even if X and Y themselves are nonseparable. For \(p\in P\) write \(y_p^*\) for the unique corresponding functional on \(Y_0\), and \(J:Y_0\to\ell_\infty(P)\) for evaluation against these functionals. J is isometric.

## Uniform approximants of controlled height

Fix δ>0 and take \(\epsilon=\delta/4\) as derivative parameter. Write \(s_\epsilon\) for removal of relatively weak-star open sets of norm diameter at most ε, with intersections at limits. For any nonempty compact \(P'\subset P\), let α be the last nonempty derivative rank at this parameter. It exists since the first empty stage is a successor by compactness, and \(\alpha<\lambda\). The top \(H=s_\epsilon^\alpha(P')\) has a finite relative cover by pieces of norm diameter ≤ε. Choose finitely many centers \(h_i\in H\) accordingly. Distances below refer to a compatible weak-star metric restricted from P.

Induct on α. For \(m=0,1,\ldots\), take
\[
 P'_m=\{p\in P'\colon d(p,H)\ge1/(m+1)\}.
\]
This compact set misses H. Its α-th derivative is empty by monotonicity and inclusion in \(P'_m\). Thus if nonempty its last rank is strictly below α, also when α is a limit. Apply the induction hypothesis to get a countable compact parameter space \(K_m\) of height ≤α and evaluations \(f^m_k(x)\) of modulus ≤1, continuous in k at each x, uniformly δ-approximating every p there on \(B_X\) in the sense of a single k per p. Skip empty sets.

For each i use the one-point compactification of the disjoint union of these spaces \(K_m\), with top parameter value \(h_i(x)\). Use a singleton when the union is empty and use an isolated extra point when needed. On the m component use \(h_i(x)\) if **all** pairs \(p\in P',h\in H\) with \(d(p,h)\le1/m\) satisfy \(|p(x)-h(x)|\le\delta/2\), otherwise use \(f^m_k(x)\). The threshold at \(m=0\) is infinite. This decision is independent of the k parameter. For every fixed x, uniform continuity of evaluation on the compact metric P implies the top rule holds for all large m. This proves continuity, and no convergence uniform over x is required. The finite disjoint union over i is countable compact metrizable. Its α-th derivative is contained in the finite set of added points by clopenness of the components, so the height is at most α+1. At α=0 only centers are needed.

For \(p\in P'\setminus H\) choose the largest m with \(d(p,H)\le1/m\). Then \(p\in P'_m\). Take a nearest h in H, an i with \(\|h-h_i\|\le\epsilon\) and a good k for p in \(K_m\). At each x the top rule gives error at most \(\delta/2+\epsilon\) and the alternative at most δ. Points of H use centers directly. This proves the induction without imposing serial compactness on any topology induced by all of \(X^*\). In particular the proof does not require a coordinatewise discretization of \(B_X\).

## Prefix compatibility and compactification

Choose these parameter spaces \(K_i\) for \(\delta_i=4^{-i-2}\), now indexed by accuracy, and define
\[
 L_j=\{(k_1,\ldots,k_j)\colon \exists p\in P\ \forall i\le j\
   \sup_{x\in B_X}|f^i_{k_i}(x)-p(x)|\le\delta_i\}.
\]
The displayed inequalities are intersections of closed conditions over x in the product with P. Projection preserves compactness. Each \(L_j\) is a closed subspace of a countable compact metric finite product. Every prefix remains compatible, and for each fixed p one may independently choose one good \(k_i(p)\) for each i, giving a coherent infinite sequence of compatible prefixes. No continuity of these choices in p is needed. Allowing arbitrary tuples would jeopardize continuity at the final added point.

For clarity, give the product-rank estimate explicitly. A point \(k_i\in K_i\) has last rank \(a_i<\lambda\), bounded above by the last rank of \(K_i\). A neighborhood of it contains no other point of rank at least \(a_i\). In the product neighborhood every other tuple has strictly smaller natural sum of ranks. Transfinite induction gives point rank at most this natural sum because all other points in that neighborhood have already disappeared by its derivative. The natural sum of finitely many ordinals below \(\omega^\xi\) stays below \(\omega^\xi\) by Cantor normal form. The product even has height strictly below λ by the uniform bound from component maxima and the limit nature of λ. Closed subspaces inherit this bound.

Take \(K=\{\infty\}\cup\bigsqcup_j L_j\) with the one-point compactification topology. Then \(K^{(\lambda)}\subseteq\{\infty\}\). To avoid relying on equality here, one can insert dummy clopen components of ranks cofinal in λ into the disjoint union **before** adding the single point, and use zero on them. The resulting compactum has λ-th derivative exactly the singleton added point and is homeomorphic to \([0,\omega^\lambda]\) by Mazurkiewicz–Sierpiński. This avoids any distortion from an isomorphic classification.

## Clipping and the operator factorization

Fix \(\|x\|<1\). The recursively defined \(h_j\) is evaluated at a tuple of \(L_j\), with earlier functions evaluated on its prefixes. It is continuous for fixed x by composition. Choose any common witness p for the tuple and set \(r_0=p(x)\). Writing \(d_j=2^j\delta_j=2^{-j-4}\), the recurrence is
\[
 h_j=\operatorname{clip}_{[-1,1]}(2r_{j-1}+e_j),\quad
 |e_j|\le d_j,\quad r_j=2r_{j-1}-h_j .
\]
Hence \(|r_j|\le(2|r_{j-1}|-1)_++d_j\). If \(|r_{j-1}|>3/4\), clipping saturates with the correct sign, and the gap to 1 in absolute value doubles exactly. Since \(1-|r_0|\ge1-\|x\|>0\), every branch enters \(|r|\le3/4\) after a uniformly bounded number of steps depending only on x. The region is invariant. One further step yields \(|r|\le17/32\), the next gives \(|r|\le3/32\), after which \(|r_j|\le d_j\). Thus \(\sup_{L_j}|h_j|\to0\) since \(|h_j|\le2|r_{j-1}|+d_j\), uniformly over the tuples and witnesses at this fixed x. The quantitative bound for the intermediate step can be taken as \(2(17/32)-1+1/32=3/32\). Using the closed unit ball here instead would lose this argument at a norming pair.

Consequently \(\Phi(x)|_{L_j}=h_j\), zero at infinity, defines a member of \(B_{C(K)}\) for each x in the open ball. Define the contraction \(D:C(K)\to\ell_\infty(P)\) by
\[
 Dg(p)=\sum_{j\ge1}2^{-j}g(k_1(p),\ldots,k_j(p)).
\]
Iteration gives \(D\Phi(x)=J(Ax)\) exactly, since the remaining error is \(2^{-j}r_j\). Take \(E=D^{-1}J(Y_0)\), \(N=\ker D\). Both are closed and \(N\subset E\). Then \(S:E/N\to Y_0\) given by \(S[g]=J^{-1}Dg\) is an injective contraction. Its range need not be closed, yet it contains \(AX\) by scaling. Thus \(T=S^{-1}A\) is a well-defined linear map on X. For \(\|x\|<1\) it is represented by \(\Phi(x)\); taking a limit in the scaling gives \(\|T\|\le1\). No linear, measurable or continuous selection of lifts was assumed. When \(A=I_X\), S is onto and both maps are isometries. The same conclusion holds on Y if A is a metric quotient onto Y. A bounded surjection alone provides no unit-lift guarantee.

## Converse and useful refinements

For a direct verification let \(E\subset C[0,\omega^\lambda]\), \(R:E\to Z\) bounded and not fixing any copy of c₀. This hypothesis holds if Z contains no c₀. Split at the last point, subtract its evaluation, and write the remaining space as a c₀-sum of \(C(K_n)\) on successive clopen intervals below the last point. Include the scalar coordinate in every finite prefix \(P_n\). This is a bounded isomorphic identification, which is sufficient for the converse. Each finite prefix has Szlenk index at most λ by the formula for scattered C(K) and the fact that its Cantor–Bendixson height is below λ.

For every \(\tau>0\) some n and C satisfy
\[
 \|Rx\|\le C\|P_nx\|+\tau\|x\| \qquad(x\in E).
\]
Otherwise one constructs unit \(x_j\in E\) with \(\|Rx_j\|>\tau\), arbitrarily small prefix through the previous cut, and arbitrarily small tail beyond a new cut. Taking summable errors gives an upper c₀ estimate by disjoint blocks. Hence \(Rx_j\) is weakly null, with norms bounded below, and a basic subsequence gives the corresponding lower c₀ estimate. This would make R fix c₀. Applying Hahn–Banach to the graph \(x\mapsto(P_nx,x)\) with weighted sum norm gives
\[
 R^*B_{Z^*}\subseteq P_n^*(C B_{\mathrm{prefix}^*})+\tau B_{E^*},
\]
where the prefix operator is restricted to E. The first term K has Szlenk index at most λ.

For precision, if \(B\subset K+\tau B_{E^*}\) is weak-star compact, \(\epsilon>4\tau\), then
\[
 s_\epsilon^\alpha B\subseteq
 s_{\epsilon/2-2\tau}^\alpha K+\tau B_{E^*}.
\]
At a successor step take a net converging to the tested point with each member in the preceding derivative and at distance \(>\epsilon/2\) from the point. Such a net exists by the diameter definition. Split the net by induction and pass to a convergent subnet of both components. Its first-component distances from their limit are \(>\epsilon/2-2\tau\). At a limit use nested compactness of the possible decompositions of the fixed point. Taking \(\tau<\epsilon/4\) proves \(\operatorname{Sz}(R)\le\lambda\). The usual estimate for weak-star continuous linear images follows by the same argument with the norm of the linear map and a factor two.

If A factors through E/N, restrict to the closed subspace \(W=\overline{TX}\subset E/N\) and lift W to \(E'\subset E\). The second factor on W takes values in \(Y_0\), so its composite with \(E'\to W\) satisfies the previous argument when \(Y_0\) contains no c₀. This quotient pullback preserves the entire Szlenk derivation on the adjoint image since its adjoint is an isometric weak-star embedding there. Composing with the first factor cannot increase the ordinal Szlenk bound. It would be unsafe to replace the target hypothesis by strict singularity of A itself, since an onto operator \(\ell_1\to C[0,\omega^\omega]\) is strictly singular by c₀-saturation of the range and the Schur property, yet has the full larger Szlenk index of that range.

A single ordinal quotient can simultaneously contain isometric copies of **countably many** real spaces of Szlenk index ≤λ even if the Szlenk indices of their c₀-sum would be too large for the direct application. Use the clopen pieces \(L_{n,j}\) for all targets n and layers j in one disjoint union, then add a single point, with dummy components as above. Extend each construction by zero off its own pieces, taking all local spaces in the functions vanishing at infinity. Their c₀-sum is an isometric subspace of the resulting C(K). Quotient by the c₀-sum of kernels, which gives the c₀-sum of the individual quotient spaces isometrically by lifting with errors tending to zero. This does not claim a common quotient for uncountably many targets.

## Field and distortion

For the complex target \(X=\ell_1^2(\mathbb C)\), suppose a metric quotient of a subspace of a countable compact C(K) gives X. Choose lifts \(u_n,v_n\) of its basis with norms tending to 1. For each \(\theta\) extend the pullback of \((1,e^{i\theta})\) to a norm-one measure on K. At every atom of nonzero mass \(a\), both \((a/|a|)u_n(k)\to1\) and \((a/|a|)v_n(k)\to e^{i\theta}\). Indeed the total nonnegative deficit after rotation relative to the sup norm tends to zero, and the modulus bound then forces complex convergence at each such atom. Therefore \(v_n(k)/u_n(k)\to e^{i\theta}\). Different phases require disjoint nonempty supports, impossible on a countable K.

The countable compact approximation and prefix argument themselves work over complex scalars using absolute values. To obtain distortion \(1+\eta\), take \(\delta_j=c4^{-j}\), \(c\le\eta\). At the first layer use \(f^1_{k_1}\) with weight 1, and for \(j\ge2\) use \((f^j_{k_j}-f^{j-1}_{k_{j-1}})/w_j\) with \(w_j=\eta 2^{1-j}\). The latter functions have norm at most \(5c4^{-j}/w_j\le1\), tending to zero uniformly on compatible tuples. The evaluation map costs at most \(1+\eta\) and telescopes exactly. This also yields a shorter alternative for the qualitative real Problem 4. The sharp complex failure concerns equality with a chosen norm, not a positive gap between attainable distortions and 1.

## Earlier constructions checked separately

**Preliminary discrete argument.** The first description using \(F_j(n)=0\) when \(j>n\) and targets \(x_n\in S_X\) fails at the final random sign. Its available mass is \(1-2^{-n}\), and a norming functional needs 1. For a stand-alone repair take \(t_n=1-2^{-n}\), dense \(x_n\) with dense tails, and targets \(t_n x_n\). Set \(w_j=2^{-j}\). Maintain true residual \(\le\sum_{k=j}^n w_k\) in absolute value before step j. At \(n>j\) estimate that residual within \(w_j/4\), using a uniform approximation of b on the prescribed coordinates, and round the estimated residual divided by \(w_j\) to the nearest of \(0,\pm1/2,\pm1\). If the estimate is within \([-w_j,w_j]\), the new error is at most \(w_j/2=w_{j+1}\). Outside, saturation has the correct sign and the new error is at most \(\max(w_j/4,\sum_{k=j+1}^n w_k)\). At \(n=j\) the residual is now at most \(w_j\), allowing the desired random sign. No later coordinate depends on a previous diagonal sign. Continuous finite rounding of approximants per coordinate is possible over a countable compact domain by avoiding the countable range for cut points and budgeting its error. Scaling the targets still gives dense approach to the sphere. A contraction with this lifting property is a metric surjection by successive geometric error correction. This repair is unnecessary under the cleaner operator proof.

**Sampling argument for ℓp.** In the earlier proof, rounding the dual coordinates toward zero gives total error at most δ and preserves the q-ball. The mark law with probabilities \(|b_i|^q\) gives the desired first moment and p-moment bounded by 1, because \(p(q-1)=q\). For the band splitting, the actual zeroth-band quantity is \(|\mathbb E Y_0|\le1/T\) by the full p-moment bound. For later bands \(\mathbb E|Y_j|\le(T2^{j-1})^{-p}\). Thus the clipping is indeed exact on the means. The total coefficients are \(1+2T^{1-p}/(1-2^{1-p})\).

In the conditional telescoping step the fixed-list mean is \(m=A_{d+1}+P_{d+1}\bar y\). For distinct slots the covariance is \(-(1-\alpha)^2\operatorname{Var}_{\rm population}(y)/(4n-1)\), with population variance normalized by \(4n\). Hence \(\operatorname{Var}(V)\le P_d^2/n\). This is a bound for every fixed list. Unconditioning the random ordered distinct positions in an iid list gives an iid sublist, including when mark values coincide. The independent substitutions then recover the previous iid tail law. If \(P_d=0\) both terms are deterministic. If \(P_{d+1}=0<P_d\), all substitutions take the new mark and both terms are again deterministic. These cases leave the telescoping identity intact.

The finite alphabets genuinely ensure continuity. For each fixed finitely supported input, each mark evaluation vanishes off a finite set. At high bands no mark contributes, including in the prefix. At sufficiently large d the correction vanishes identically because the entire input has been conditioned on. Products of arbitrarily large finite powers of a convergent sequence are used only as individual clopen components. Their one-point sum has exactly one point in the ω-th derivative. The resulting series of evaluating measures is absolutely summable with the advertised norm bound. There is no limit interchange involving unrestricted linear combinations. The quotient transfer to convex approximation is valid with the indicated global upper bound on the minorant and the lift-radius limit. Under the exact real space theorem the Lipschitz loss in the resulting ℓ₂ obstruction can be dropped entirely.

The checks here concern mathematical correctness. The separate preliminary review documents the literature search and its limitations.
