# Blind audit of derivative transfer

I obtain the equivalence over either scalar field, with no separability, Radon–Nikodým or countability assumptions. The most delicate issue is turning approximately realized coordinates into a quotient onto \(c\). The necessary subsequence can be extracted after taking countably many lifts, even for nonseparable \(Y\).

## One derivative

Let \(E\subset C(K,Y)\) be a closed linear subspace and \(T:E\to C(L,X)\) a contraction mapping the open unit ball onto the open unit ball. Suppose \(c\) is not an isometric quotient of any closed subspace of \(Y\). I claim
\[
       \|(Te)(t)\|\le\|e|_{K'}\|_\infty
       \qquad(e\in E,\ t\in L').
\]
If false, choose \(e,t\), \(x^*\in S_{X^*}\), a real \(a>\|e|_{K'}\|_\infty\) and an open neighborhood \(U\ni t\) with
\(\Re x^*((Te)(s))>a\) for every \(s\in U\).
For \(a_0\) strictly between those bounds, \(F=\{\|e(k)\|\ge a_0\}\) is finite since it is compact and consists of isolated points. Extend \(x^*\circ \operatorname{ev}_s\circ T\) to a norm-one functional on \(C(K,Y)\) by Hahn–Banach. The finite clopen partition \(F\cup(K\setminus F)\) with each point of \(F\) taken separately splits that functional into coordinates in \(Y^*\) and a remainder, with the sum of their norms equal to one. The total mass at \(F\) is at least \((a-a_0)/\|e\|_\infty\). Since \(U\) is infinite there are a fixed \(k\in F\), a fixed \(b>0\), and an infinite set \(S\subset U\) with a chosen extension of the form
\[
       \sigma_s y_s^*\circ\operatorname{ev}_k + R_s,\quad
       \sigma_s\ge b,\quad y_s^*\in S_{Y^*},\quad
       \|R_s\|=1-\sigma_s,\quad s\in S .
\]
This uses only the elementary finite \(\ell_\infty\) splitting.

Choose distinct \(s_j\in S\) having pairwise disjoint open neighborhoods \(U_j\). Indeed take a cluster point of \(S\) all of whose neighborhoods meet \(S\) infinitely often. At each stage separate this point from a new point \(s_j\) in the current neighborhood, retaining a smaller neighborhood for the next step. Choose continuous \([0,1]\)-valued functions \(\phi_j\) supported in \(U_j\) with \(\phi_j(s_j)=1\). Let \(\mathcal A\) be the countable set of eventually constant sequences with entries in a countable dense subset of the unit circle (both signs over the reals). For \(u\in\mathcal A\) the function \(f_u=u_\infty+\sum_j (u_j-u_\infty)\phi_j\) has supremum norm one and \(f_u(s_j)=u_j\).

For each \(u\in\mathcal A\) and \(h\ge1\), choose \(x_h\in B_X\) such that \(\Re x^*x_h>1-1/h\), and \(e_{u,h}\in B_E\) with
\(Te_{u,h}=(1-1/h)f_u x_h\).
Then \(z_{u,h}=e_{u,h}(k)\in B_Y\) satisfies simultaneously for every \(j\)
\[
  1-\Re(\bar u_j y_{s_j}^*(z_{u,h}))\le 2/(hb),\qquad
  |u_j-y_{s_j}^*(z_{u,h})|\le 2/\sqrt{hb}.
\]
The first inequality follows since the remainder reads at most \(1-\sigma_{s_j}\) in absolute value, and the second follows by squaring. In particular there is no need for \(x^*\) to attain its norm.

Let \(Z=\overline{\mathrm{span}}\{z_{u,h}\}\subset Y\). Pass to one subsequence \(j_i\) on which all countably many readings converge. The uniform norm bound extends convergence to all of \(Z\), so \(Pz=(y_{s_{j_i}}^*(z))_i\) is a contraction \(Z\to c\). The closed image of \(B_Z\) under \(P\), meaning \(\overline{P(B_Z)}\), contains every restriction \((u_{j_i})\), hence all of \(\mathcal A\). Indeed any prescribed eventually constant sequence extends to one on the original indices. The closed convex hull of \(\mathcal A\) is \(B_c\), by approximating a convergent sequence by an eventually constant one and using the product of finitely many scalar disks. Therefore \(P\) is a metric quotient by geometric correction. Explicitly for \(\|u\|<1\) choose \(\rho\in(0,1)\) with \(\|u\|/(1-\rho)<1\), lift with error at most \(\rho\|u\|\) and norm at most \(\|u\|\), and repeat on residuals. This contradicts the hypothesis on \(Y\).

## All ordinals

By the estimate, \(Te|_{L'}\) factors contractively through \(e|_{K'}\), and the factor extends to its closed span. Its image contains the open unit ball. To see this, restrictions from a compact Hausdorff space to a closed subset are metric quotients for Banach-valued continuous functions. For any unit ball target choose a finite open cover of the closed subset on whose members its oscillation is small, use corresponding relatively open traces of open sets of the ambient space together with the complement, and take a subordinate partition of unity with sampled values and value zero on the complement. Geometric correction gives the open ball assertion, including when the ambient range Banach space is nonseparable.

Equivalently prove by induction the stronger estimate
\[
       \|(Te)|_{L^{(\beta)}}\|_\infty
       \le\|e|_{K^{(\beta)}}\|_\infty
\]
for every \(e\in E\). At successors apply the one-step estimate on the closure of the preceding restrictions, using the open ball assertion. At limit ordinals use equality between the supremum on the intersection and the infimum of suprema over the nested compacta, by compactness of closed superlevel sets (empty restriction has norm zero). The new closed span again maps by metric quotient. This even handles derivatives becoming empty before a limit.

Conversely if \(c\) is an isometric subquotient of \(Y\), take \(K\) a singleton, \(L=[0,\omega]\), scalar \(X\), and \(\beta=1\). The source derivative is zero while the target derivative has dimension one. For the universal quantifier over all \(X,L,K,\beta\) this is exactly the obstruction. If instead \(X\) is fixed nonzero, the forward implication stands, but the converse would need an additional argument or stronger hypotheses. In particular for \(Y=c\) and nonseparable \(X\) the property for fixed \(X\) is automatic for singleton \(K\), so the displayed universal reading is important.
