# A positive leading coefficient at the five-mark collision-free edge

December 19, 2026. Independently internally audited.

Let \(e=1-(7/25)\lambda\), \(D_0=7/25\), and let \(p(\lambda)\) denote the limiting probability of maximum cardinality in the [five-mark random model](../critical-window-random-lattice-law-3812/theorem.md) as projected in the [review packet](../five-mark-review-and-replay-3955/manuscript.md). Then
\[
p(\lambda)\sim C e^{23/2}\quad(e\downarrow0)
\]
with the finite strictly positive coefficient \(C\) given below. This is a limit for the already-limiting random model, not a finite-degree moving-window assertion.

Use span \(R\) and ordered normalized middle weights \(v=(v_1,v_2,v_3)\). From the density in 3812, the span density is \(20R^3(1-R)\), conditional on \(R\) the ordered middle normalized weights have constant density \(6\) on their ordered simplex, and the independent gcd variable has \(\mathbb P(G=1)=1/\zeta(4)\). The sheared projected lattice is Haar at covolume \(D=R/(G\lambda)\) by 3955. Necessarily \(G=1\) for small \(e\). Put \(\alpha=v_1,\ \delta=1-v_3,\ \ell=1-\alpha-\delta\), and \(s=(v_2-v_1)/\ell\). The shape reflection \(v\mapsto\mathbf1-(v_3,v_2,v_1)\) preserves the original gauge under coordinate reversal, changes \(s\) to \(1-s\), preserves all densities and Haar, and exchanges the two edge patches. We compute the \(s\to0\) contribution and double it. In the changes
\[
 R=1-e r,\qquad \alpha=e a,\qquad \delta=e b,\qquad s=e\sigma
\]
the joint weight density on \(dr\,da\,db\,d\sigma\), including \(G=1\), is
\[
 \frac{120}{\zeta(4)}e^5 (1-er)^3\,r(1-ea-eb).
\]
Here the Jacobian from \((\alpha,\delta,s)\) to \(v\) has absolute value \(\ell\). The shell covolume satisfies \(D=D_0+eD_0(1-r)+O(e^2)\).

## One chart for each distinct endpoint lattice

Let \(\mathcal B\) contain one representative basis for each **distinct** endpoint-critical lattice in physical \((X,Y,Z)\) space; these are the finite orbit classified by [the full critical-lattice theorem](../five-mark-full-critical-lattice-classification-3959/theorem.md). Do not count different bases of the same lattice. A representative can be chosen from the two 3941 charts and their continuing coordinate reflections, so a signed basis is allowed. Use disjoint local lattice neighborhoods of all these points after identifying covolume fibers by homogeneous scaling. In the chart of \(B_*\in\mathcal B\), write \(h_j=N_s(Bm_j)-1\) for its six smooth contact residuals in physical units, and choose any three linear complementary basis-entry coordinates \(w\), shifted to be zero at \(B_*\). Take covariant complements under continuing reflections so the local Taylor bounds are uniform (only finitely many charts). By 3941 and 3926 these are local coordinates, and
\[
 |\det B|=D_0+\gamma s+\sum_{j=1}^6\mu_j h_j+Q(w)
      +O\!\left((s+\|h\|)^2+(s+\|h\|)\|w\|+\|w\|^3\right),
\]
with \(\gamma,\mu_j>0\) and positive definite quadratic form \(Q\) on the tangent coordinates. The chart dependency on shape \(s\) is included in this expansion. Haar probability on each fixed covolume lattice space has a smooth positive density in shell coordinates \((h_1,\ldots,h_5,w)\), solving for \(h_6\). This follows from the local diffeomorphism of signed determinant level and lattice quotient by the discrete integer basis action, and the smooth invariant volume on \(\mathrm{SL}_3(\mathbb R)\), transported by scaling the determinant. Let \(J_*>0\) denote this density at \(s=0,D=D_0,h=w=0\), with respect to \(dh_1\cdots dh_5\,dw\); the quotient measure is normalized Haar probability. This convention fixes the coefficient without needing an auxiliary normalization of ambient matrix Lebesgue measure.

Set \(h_j=e u_j\), \(w=\sqrt e\,z\). Calling \(S\) the sum of the three unsheared coordinates, for the \(j\)-th endpoint contact write \(P_j=X_j+Y_j/2\) and \(T_j=Z_j\); thus \(S_j=P_j+T_j\). Define
\[
 L_j(a,b)=
 \begin{cases}
 a|P_j|+b|T_j|,&P_jT_j<0,\\
 0,&P_jT_j>0.
 \end{cases}
\]
No \(P_j\) or \(T_j\) vanishes at the six smooth contacts, and these sign properties are unchanged in the local chart. Before taking the limit the actual loss \(N_s-N_v\) at these contacts is exactly \(\alpha|S-u_s\cdot x|+\delta|u_s\cdot x|\) when the two signed endpoint contributions oppose, and zero when they agree, for sufficiently small nearby parameters. This follows by expanding the two absolute values in \(N_v\) with \(u_s=(0,s,1)\), using \(v=\alpha\mathbf1+\ell u_s\); the relation is \(v\cdot x=(1-\delta)(u_s\cdot x)+\alpha(S-u_s\cdot x)\). Thus the limiting six conditions are \(u_j\ge L_j(a,b)\). The sixth coordinate is eliminated by the limiting determinant budget
\[
 u_6=\frac{D_0(1-r)-\gamma\sigma-Q(z)-\sum_{j=1}^5\mu_j u_j}{\mu_6}. \tag{1}
\]

There is exactly one further contact pair, represented by \(m_0=e_2+e_3\) in each named chart (the inverse-row bounds and 124-vector exact census establish this; see also the companion endpoint chart checks). Let \(\mathcal F_*\) be the active facet forms of \(N_0\) at \(B_*m_0\), and \(T_*z\) the tangent basis displacement at \(s=h=0\). Define the degree-one function
\[
 \Phi_*(z)=\max_{F\in\mathcal F_*} F(T_*z\,m_0).
\]
The compressed gauge at the seventh contact is \(1+\sqrt e\,\Phi_*(z)+O(e)\) for bounded scaled coordinates. Shape variation and using the actual uncompressed weights instead alter it by \(O(e)\), by Lipschitzness. Thus its limiting condition is \(\Phi_*(z)\ge0\). The map \(z\mapsto T_*z\,m_0\) is invertible: for \(A_1\), extracting the tangent matrices from 3926 and applying the fixed endpoint shear gives, before the common physical scale and with denominator two, the matrix with rows \((5,-2,-2),(0,2,2),(-1,1,-3)\), of determinant \(-40\); for \(A_2\) the doubled matrix from 3941 has rows \((0,5,-5),(4,-6,6),(0,2,2)\), of determinant \(-80\). Continuing spatial reflections preserve invertibility. Consequently every active facet has a nonzero linear form in \(z\) and \(\{\Phi_*=0\}\) is contained in a finite union of planes. Also \(\{\Phi_*>0\}\) contains a nonempty open cone. All noncontact inequalities remain slack uniformly in a sufficiently small chart, by finiteness of the possible short points in local lattice bases.

Define \(\mathcal R_*\subset\mathbb R^{12}\) using variables \((r,a,b,\sigma,u_1,\ldots,u_5,z)\), with \(0\le r\le1,\ a,b,\sigma\ge0\), the six inequalities \(u_j\ge L_j(a,b)\) after substituting (1), and \(\Phi_*(z)\ge0\). A chart-independent coefficient formula is
\[
 \boxed{C=\frac{240}{\zeta(4)}\sum_{B_*\in\mathcal B}J_*
            \int_{\mathcal R_*} r\,dr\,da\,db\,d\sigma\,du_1\cdots du_5\,dz.}
\]
Changing a local complement, the order of the residual elimination, or the basis of the same lattice leaves its summand unchanged: it is the limit of that lattice neighborhood's contribution normalized by \(e^{23/2}\), as proved next. The set of summands has one member per distinct lattice, not per symmetry transform.

## Compact localization and dominated convergence

Compression gives \(K_s\)-admissibility and \(\Delta(s)-D_0\gg\min(s,1-s)\) from 3954 and the audited 3941 outward slope. Hence \(r\in[0,1]\) and \(s=O(e)\) in the left patch. From the uniform inscribed Euclidean ball, the shortest vector is uniformly bounded below in all covolume-normalized admissible lattices; Mahler compactness and \(s\to0,\ D\to D_0\) imply all left-patch admissible lattices eventually lie in the finitely many disjoint chart neighborhoods. Local positivity in the determinant expansion, or the integrated derivative and tangent Hessian proof of 3941, gives \(h_j=O(e)\), \(w=O(\sqrt e)\), since \(h_j\ge0\). These are uniform over the finitely many charts.

For any chart at least one smooth contact has \(P_j,T_j\) opposed and nonzero. For an explicit check, up to global sign in the physical reflections fix the sign on \(X\). At \(A_1\), when the reflections on \(X,Y\) agree, \(e_1-e_2\) gives opposite signs before the \(Z\) reflection and \(e_2\) same signs; when they disagree, use \(e_3\) and \(e_2\) respectively. At \(A_2\), use \(e_2\) and \(e_3\) for both \(X,Y\) choices. This covers either sign on \(Z\). On that contact the convex distance inequality from convexity in the original compression gives loss at least \((1-\ell)\operatorname{dist}(u_s\cdot x,[\min(0,S),\max(0,S)])\), **without** any initial smallness assumption on \(\alpha,\delta\). Indeed the function \(t\mapsto (|t|+|S-t|)/2\) is \(|S|/2+\operatorname{dist}(t,[\min(0,S),\max(0,S)])\); distance to this interval is convex and vanishes at both 0 and \(S\). The distance at the chosen contact is bounded away from zero near the endpoint. The original \(N_v\)-admissibility then forces \(\alpha+\delta=O(e)\). Hence all scaled variables lie in a single bounded box. The same budgets show \(\mathcal R_*\) is bounded: the opposing contact makes both \(\sum\mu_j L_j(1,0)>0\) and \(\sum\mu_j L_j(0,1)>0\).

The density \(J\) in shell coordinates tends uniformly to \(J_*\) on the bounded scaled chart boxes; scaling these eight coordinates contributes \(e^{5+3/2}\). The implicit determinant budget converges uniformly to (1) in this box. It exists there for small \(e\) by the nonzero sixth derivative, regardless of whether the resulting residual is admissible. The six smooth contact and seventh contact conditions converge pointwise off the finite union of their limiting equality sets, which all have measure zero: the first five are affine hyperplanes in their own \(u_j\), the sixth has a nonzero derivative in \(r\), and the seventh is covered by the hyperplane argument above. Boundaries in the weight variables have measure zero too; the middle ordering is automatic in the interior of the left scaled patch for small \(e\). Thus bounded dominated convergence gives each contribution exactly as written. Positivity follows by taking \(0<r<1\) bounded away from its endpoints, all three scaled weight coordinates sufficiently small and positive, \(z\) sufficiently small in the open cone \(\Phi_*>0\), and the five free residuals above their shifted lower bounds but small enough that \(u_6>L_6\). This gives an open region of strictly positive measure on which the density has positive limit. Finiteness follows from the bounded region and finite orbit. The other endpoint gives the same answer by reflection. This completes the asymptotic statement.
## A deterministic consequence: every near-optimal ruler clusters 3+2

For any fixed constant \(M\), suppose \(\{0,p_1,p_2,p_3,b\}\) has distinct unordered \(h\)-term sums and \(b\le D_0(h+1)^3+M(h+1)^2\). Then, up to reflection, \(p_1,p_2,b-p_3=O_M(h^2)\). In particular, all five marks lie in two endpoint clusters, of sizes three and two, whose widths are \(O_M(h^2)\). This is necessary, not a converse or a uniqueness assertion.

Indeed use the projected lattice from [3954](../five-mark-exact-diameter-3954/theorem.md), rescaled by \(h+1\), of determinant \(b/[g(h+1)^3]\), where \(g=\gcd(p_1,p_2,p_3,b)\). Admissibility and \(D_0>0\) give \(g=1\) for all sufficiently large \(h\), and the determinant excess is \(O_M(1/h)\). The same compact localization, tangent bound and compression loss apply with \(1/h\) in place of \(e\), without any probabilistic assumptions. They give \(s,\alpha,\delta=O_M(1/h)\) on one reflected half, and \(b=O_M(h^3)\) yields the claimed widths.

The original proof here characterizes the prefactor by a finite integral. The [revised review manuscript](../five-mark-review-and-replay-3955/manuscript.md#5-closed-prefactor-and-certified-evaluation) evaluates it in closed form and certifies \(0.158820398291\le C\le0.158820398292\). Its [remainder estimate](../five-mark-review-and-replay-3955/manuscript.md#6-error-estimate-and-reproduction) also gives \(p(\lambda)=Ce^{23/2}+O(e^{12})\) in the limiting model, not in a finite-degree moving window. The underlying classification is computer-assisted; the limiting integration is analytic. Neither result is externally refereed or formally verified.
