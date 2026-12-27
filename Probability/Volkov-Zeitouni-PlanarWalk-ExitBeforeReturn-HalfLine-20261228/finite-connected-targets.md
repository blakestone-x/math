# Volkov planar walk: finite/unbounded targets unified by exact discrete capacity and all-size geometric regimes

Two independent mathematical/source audits passed ([A](finite-audit-a.md), [B](finite-audit-b.md)); priority provisional.

Companion to the prior-derived proof of the Volkov–Zeitouni planar half-line conjecture and unbounded connected shape-limit theorem, frozen SHA b6cd6575cf28c1601af4dc5dda179d0ac22d66fd083d8ea34fabc59f54a11618. Primary source Volkov, Statist. Probab. Lett. 76 (2006) 891–897, DOI 10.1016/j.spl.2005.10.020, printed p.897, https://lucris.lub.lu.se/ws/portalfiles/portal/4739529/4588687.pdf#page=8 . This companion gives the complete uniform connected-target diameter interpolation plus shape-dependent constants. It is not a second named conjecture resolution.

All walks are simple nearest-neighbor walks on \(\mathbb Z^2\). Let \(A\subset\mathbb Z^2\setminus\{0\}\) be nonempty, \(T_A=\inf\{n\ge1:S_n\in A\}\), \(T_0^+\) the positive first return to zero, \(q(A)=P_0(T_A<T_0^+)\), \(r=d(0,A)\), and \(D=\operatorname{diam}A\) (possibly infinity). Set
\[
 c=\frac2\pi,\qquad c_0=\gamma+\frac32\log2.
\]
The standard potential kernel \(a\) satisfies \((P-I)a=1_{\{0\}}\), \(a(0)=0\), and \(a(z)=c(\log|z|+c_0)+O(|z|^{-2})\) uniformly as \(|z|\to\infty\). We use the direct normalization in Lawler–Limic, *Random Walk: A Modern Introduction*, Prop.4.4.2 and Thm.4.4.4, https://www.math.uchicago.edu/~lawler/srwbook.pdf#page=88.

## 1. Statements

**Theorem D (every finite target, exact equality).** For finite nonempty \(A\), let \(\nu_A\) be its discrete logarithmic equilibrium probability and \(\mathcal C(A)\) its discrete capacity in the normalization
\[
 \mathcal C(A)=\max_{\nu\in\mathcal P(A)}
 \sum_{x,y\in A}\nu(x)\nu(y)a(x-y).
\]
Then
\[
 q(A)^{-1}=E_0a(S_{T_A})+\sum_{y\in A}\nu_A(y)a(y)-\mathcal C(A). \tag{1}
\]
This holds for every finite target, connected or not. For singleton \(A=\{z\}\), it recovers the classical exact identity \(q(A)^{-1}=2a(z)\).

**Theorem E (uniform all-distance/diameter interpolation).** There is an absolute constant such that every finite or unbounded nearest-neighbor-connected target with \(r\ge1\) satisfies
\[
 q(A)^{-1}
 =c\left[\log r+\log^+\!\left(\frac r{D\vee1}\right)\right]+O(1), \tag{2}
\]
where the second term is zero for \(D=\infty\). This is uniform over all shapes and positions. Thus for finite connected targets whose distances \(r\to\infty\) and \(\log(D\vee1)/\log r\to\alpha\in[0,\infty]\),
\[
 q(A)\log r\to\frac{\pi}{2(1+(1-\alpha)^+)}.
\]
It interpolates from the remote-singleton constant \(\pi/4\) to the macroscopic/unbounded-target constant \(\pi/2\).

**Theorem F (exact connected discrete-capacity scaling).** Suppose \(A_n\) are finite nearest-neighbor-connected sets and \(t_n\to\infty\). After arbitrary lattice translations, suppose \(K_n=t_n^{-1}A_n\) converge in compact Hausdorff distance to a compact nondegenerate set \(K\) (hence a continuum, with positive logarithmic capacity). Write
\[
 \log\operatorname{cap}_{\log}(K)
 =\sup_{\mu\in\mathcal P(K)}\iint\log|u-v|\,d\mu(u)d\mu(v)
\]
with the classical logarithmic normalization. Then
\[
 \mathcal C(A_n)=c\left(\log t_n+c_0+\log\operatorname{cap}_{\log}(K)+o(1)\right). \tag{3}
\]
The scaled discrete equilibrium probabilities converge weakly to the classical equilibrium probability \(\mu_K\). Proof below controls the diagonal singularity, which is essential since each discrete set as a subset of \(\mathbb R^2\) has ordinary logarithmic capacity zero.

**Theorem G (shape refinements of all three regimes).**
(i) If finite targets have \(D=o(r)\), \(r\to\infty\), then
\[
 q(A)^{-1}=c(2\log r+2c_0)-\mathcal C(A)+o(1). \tag{4}
\]
No connectivity needed here. If also \(D\to\infty\), targets connected and translated \(D^{-1}A\) converge in compact Hausdorff distance to \(K\), then
\[
 q(A)^{-1}=c\left(2\log r-\log D+c_0-\log\operatorname{cap}_{\log}(K)+o(1)\right). \tag{5}
\]

(ii) If finite connected targets scale to compact nondegenerate \(K\) at distance \(r_*:=d(0,K)>0\), namely \(A_L/L\to K\) in compact Hausdorff distance with \(L\to\infty\), then
\[
 q(A_L)^{-1}=c\left[\log L+c_0+
 E_0\log|B_{\tau_K}|+
 \int_K\log|y|\,d\mu_K(y)-\log\operatorname{cap}_{\log}(K)+o(1)\right]. \tag{6}
\]
Here \(B\) is planar Brownian motion started at zero and \(\tau_K\) its first hit of \(K\).

(iii) If finite connected targets satisfy \(D_L/L\to\infty\) and their scaled distance functions converge locally uniformly to that of a nonempty closed set \(K\) with \(0<d(0,K)<\infty\), then
\[
 q(A_L)^{-1}=c\left[\log L+c_0+ E_0\log|B_{\tau_K}|+o(1)\right]. \tag{7}
\]
This is precisely the unbounded connected shape-limit formula of the parent manuscript, now also allowing finite targets with diverging relative diameter. In (ii) and (iii) the scaled terminal hit locations converge in law to \(B_{\tau_K}\), and all fixed absolute logarithmic radial moments converge. The conditional law given first-excursion success equals the unconditional eventual terminal law exactly, by the renewal identity proved in the parent.

## 2. Exact finite identity and equilibrium

The identity is an application of classical capacity theory. In particular Lawler–Limic §6.6, Lemma 6.6.4 equation (6.47), https://www.math.uchicago.edu/~lawler/srwbook.pdf#page=147, gives the constant equilibrium potential on \(A\); Lemma 6.6.7(b) on printed p.149 directly provides the connected-set logarithmic diameter order. We prove the relevant variational representation as well, to make the subsequent scaling proof self-contained. These underlying estimates are material prior, not novelty claims.

For finite \(A\) the displayed energy maximum exists, being a continuous quadratic function on a compact simplex. Choose a maximizer \(\nu_A\), write \(E_A=\mathcal C(A)\), and \(U_A(z)=\sum_y \nu_A(y)a(z-y)\). Varying the measure towards any point mass \(\delta_x\), \(x\in A\), gives the first derivative \(2(U_A(x)-E_A)\le0\), hence \(U_A\le E_A\) on \(A\). Averaging against the optimizer yields equality on its support. Since \(U_A(z)\to+\infty\) as \(|z|\to\infty\) and \((P-I)U_A=\nu_A\), \(U_A\) is harmonic off that support. If a value below \(E_A\) occurred, the global minimum would be attained off the support. At that point harmonic averaging forces every nearest neighbor to share the minimum, and iteration along nearest-neighbor paths either reaches the support, a contradiction, or forces the whole lattice to share the minimum, contradicting growth at infinity. Therefore \(U_A\ge E_A\) everywhere and in particular \(U_A=E_A\) at every point of \(A\). This argument does not require uniqueness of the discrete optimizer.

Equality to the standard discrete capacity normalization follows directly from Lawler–Limic (6.47): their probability harmonic measure from infinity has potential equal to their cap(A) on \(A\); cross-averaging that identity with \(\nu_A\), and \(U_A=E_A\) against their probability measure, gives cap(A)=E_A. Translation invariance of our expression is immediate.

For any \(y\in A\), the function \(b_y(z)=a(z)-a(z-y)\) is bounded on the lattice for fixed \(y\): the logarithmic difference tends to zero at infinity, and the remaining finitely many values are finite. It satisfies \((P-I)b_y=1_{\{0\}}-1_{\{y\}}\). Stop the resulting martingale at \(m\wedge T_A\). No visit to \(y\) occurs before the stopped time. Since \(T_A<\infty\) almost surely by recurrence, boundedness of \(b_y\) and monotone convergence of occupation counts give
\[
 E_0\sum_{j<T_A}1_{\{S_j=0\}}
 = E_0[b_y(S_{T_A})]-b_y(0)
 = a(y)+E_0[a(S_{T_A})-a(S_{T_A}-y)].
\]
The left side is \(1/q(A)\) by the geometric-excursion argument. Average over \(y\sim\nu_A\); the final term \(E_0U_A(S_{T_A})\) is \(E_A\), since \(S_{T_A}\in A\). This proves (1). Define the nonnegative function
\[
 g_A(z)=U_A(z)-\mathcal C(A),
\]
harmonic off \(A\) and zero on it, the same logarithmic Green-at-infinity function as in classical planar capacity theory. Then (1) also reads \(q(A)^{-1}=E_0a(S_{T_A})+g_A(0)\).

## 3. Uniform geometry and all-size law

For finite connected \(A\) with \(D\ge1\),
\[
 \mathcal C(A)=c\log D+O(1)
\]
uniformly, directly implied by the cited Lawler–Limic Lemma 6.6.7(b), translating to a diameter endpoint and using one site per integer annulus. Here is a short alternative energy proof. The upper bound follows from \(|x-y|\le D\) and the uniform bound \(a(z)\le c\log(|z|\vee1)+C\). For a lower bound choose a diameter endpoint \(x_0\) and a nearest-neighbor path inside \(A\) to the other endpoint. For each integer \(j=0,\ldots,\lfloor D\rfloor-1\), choose one point of that path at distance in \([j,j+1)\) from \(x_0\). These points are distinct; their uniform measure \(\lambda\) has the ball bound
\[
 \lambda(B(z,s))\le C(s+1)/D
\]
for any \(z\in\mathbb R^2,s\ge0\) (at most \(2s+3\) distinct radial integer shells can meet such a ball), with an enlarged constant if \(1\le D<2\). For any fixed \(z\), integrate the negative part of \(\log((|Y-z|\vee1)/D)\), \(Y\sim\lambda\), over \(s=D e^{-u}\), \(0\le u\le\log D\). The ball bound gives an absolute constant since \(\int_0^{\log D}(e^{-u}+1/D)\,du\) is bounded. Thus the log energy is at least \(\log D-C\); apply \(a(x)\ge c\log(|x|\vee1)-C\) to get the capacity bound. For \(D=0\), the target is a singleton and the capacity is zero.

If \(D\le r\), every point of \(A\) has norm between \(r\) and \(r+D\le2r\). In (1) both hit and equilibrium potential expectations therefore equal \(c\log r+O(1)\) uniformly. Subtracting the above capacity order gives (2) for \(D\le r\). If \(D>r\), choose a nearest target point \(x_0\), and a path in \(A\) from \(x_0\) to distance at least \(r/2\) from \(x_0\) (some point sits at distance at least \(D/2>r/2\)). Stop this path at its first distance at least \(r/4\), obtaining a finite connected subset \(A'\subset A\) with \(d(0,A')=r\) and diameter between \(r/4\) and \(r/2+2\). For \(r\ge4\) this is at most \(r\), and (2) for \(A'\) gives \(q(A)^{-1}\le q(A')^{-1}=c\log r+O(1)\) by monotonicity. The opposite bound follows from reaching radius \(r\) before any possible hit of \(A\): \(q(A)\le P_0(\tau_r<T_0^+)\). The finite ball killed Green martingale gives the reciprocal of the latter as \(E_0a(S_{\tau_r})=c\log r+O(1)\), since the exit norm is between \(r\) and \(r+1\). For \(1\le r<4\), a nearest target point is accessible before return along a path of uniformly bounded length, so the reciprocal is uniformly bounded, as is the expression in (2). This also covers unbounded connected \(A\) by the same finite path construction (or the parent Beurling proof). Theorem E follows.

## 4. Proof of connected discrete-capacity scaling

Write \(t=t_n\), \(K_n=t^{-1}A_n\) after translations. Since \(A_n\) is connected by steps of size one and \(t\to\infty\), the Hausdorff limit \(K\) is connected: the connected unions of its lattice edges are within \(1/t\) of the sets \(K_n\), hence converge to \(K\), and a compact Hausdorff limit of connected compact sets is connected. Nondegeneracy implies some orthogonal projection of \(K\) contains an interval of positive length, so a probability with uniform projected coordinate, choosing a measurable point in each compact fiber, has finite logarithmic energy from below (Euclidean distance is at least projected distance, and the uniform interval double-log integral is finite). Thus \(\operatorname{cap}_{\log}(K)>0\). We use the classical existence and uniqueness of the continuum logarithmic equilibrium probability on a nonpolar compact set; equivalently one can define it as the unique maximizing probability for the log energy. Its finite energy guarantees no atoms. These are standard logarithmic potential theory facts, not new here.

On pairs of normalized lattice points define
\[
 K_t(u,v)=c^{-1}a(t(u-v))-\log t-c_0.
\]
Its unscaled optimal energy is exactly \(c^{-1}\mathcal C(A_n)-\log t-c_0\). Away from the diagonal, \(K_t(u,v)=\log|u-v|+O(t^{-2}|u-v|^{-2})\) by the potential kernel estimate. Globally,
\[
 K_t(u,v)\ge \log(|u-v|\vee t^{-1})-C. \tag{8}
\]
We prove convergence of the maximizing energies and maximizers.

**Upper bound.** For any fixed \(\varepsilon>0\), the truncated kernel \(k_\varepsilon(u,v)=\log(|u-v|\vee\varepsilon)\) is continuous and bounded on the common compact containing all \(K_n\). Uniformly for lattice pairs,
\[
 K_t(u,v)\le k_\varepsilon(u,v)+o(1) \qquad(t\to\infty). \tag{9}
\]
Indeed for unscaled distances at least \(M\), the asymptotic error is at most \(C/M^2\) and the logarithm is bounded above by its truncation; for distances below \(M\) (including zero), \(K_t\le C_M-\log t\), eventually below \(\log\varepsilon\). First choose \(M\) large, then \(t\) large. This proves the uniform limsup form of (9). Along any subsequence of equilibrium measures with weak limit \(\nu\), Hausdorff convergence gives support in \(K\); weak convergence of product probabilities and (9) imply
\[
 \limsup [c^{-1}\mathcal C(A_n)-\log t-c_0]
 \le \iint k_\varepsilon(u,v)\,d\nu(u)d\nu(v).
\]
As \(\varepsilon\downarrow0\), the truncated kernels decrease to log distance, and monotone convergence applied after subtraction from a common upper bound gives the log energy, possibly \(-\infty\). The right side is at most \(\log\operatorname{cap}_{\log}(K)\).

**Lower bound with local radial smearing.** Let \(\mu=\mu_K\), a non-atomic maximizing continuum probability. Fix a small \(\delta>0\) with \(8\delta<\operatorname{diam} K\). For each \(x\in K\), select a nearest normalized lattice point \(p_n(x)\in K_n\), with deterministic tie-breaking. The maximal selection distance \(\epsilon_n\to0\). Inside the connected lattice target there is a path from the unscaled point \(t p_n(x)\) to a point at distance at least \(\operatorname{diam}A_n/2\) from it, which is larger than \(2\delta t\) for large \(n\). Select one point along this path in every integer radial shell \([j,j+1)\), \(j=0,\ldots,\lfloor\delta t\rfloor-1\), about \(t p_n(x)\). Choices depend only on the selected lattice center and may be made deterministically, so the resulting conditional probability \(\lambda_{n,x}\) (uniform over the scaled selected points) is measurable in \(x\). Its support lies within \(\delta+\epsilon_n\) of \(x\) and it obeys
\[
 \lambda_{n,x}(B(z,h))\le C(h+t^{-1})/\delta
\]
for every scaled center \(z\) and \(h\ge0\), with absolute \(C\), by the same radial shell counting.

For \(U\sim\lambda_{n,x}\) and any fixed \(v\), apply (8) and integrate the negative logarithm relative to \(\delta\), using the ball bound for \(h=\delta e^{-s}\) up to \(s=\log(\delta t)\). The integral is at most \(C\int_0^{\log(\delta t)}(e^{-s}+(\delta t)^{-1})ds\le C'\) for \(\delta t\ge2\). Hence
\[
 E[K_t(U,v)]\ge\log\delta-C'
\]
uniformly in \(x,v,n\). The same lower bound holds conditional on any two continuum parents \(x,y\), after drawing \(U,V\) independently from their respective smears.

Choose the discrete probability \(\mu_n=\int \lambda_{n,x}\,d\mu(x)\). For continuum pairs with \(|x-y|\le4\delta\), their conditional expected \(K_t(U,V)\) is at least \(\log\delta-C'\ge \log|x-y|-C'-\log4\) (the zero-distance case is harmless as \(\mu\) has no atoms). For pairs with \(|x-y|>4\delta\), and \(n\) large so \(2\epsilon_n\le\delta\), the generated points satisfy
\[
 |U-V|\ge |x-y|-3\delta \ge |x-y|/4,
\]
and thus their conditional expected kernel is at least
\[
 \log|x-y|+\log(1-3\delta/|x-y|)-O((t\delta)^{-2}).
\]
This follows from the uniform off-diagonal potential expansion since \(|U-V|>\delta\). Integrate over independent parents with law \(\mu\). For fixed \(\delta\) let \(n\to\infty\); the two errors apart from \(O((t\delta)^{-2})\) are bounded below by minus a constant times \(\mu^{\otimes2}\{|x-y|\le4\delta\}\) and the integral of \(\log(1-3\delta/|x-y|)\) on the far pairs. As \(\delta\downarrow0\), the first tends to zero by absence of atoms, and the second tends to zero by dominated convergence (bounded between \(\log(1/4)\) and zero). We obtain
\[
 \liminf_n \iint K_t\,d\mu_n\,d\mu_n\ge \iint\log|x-y|\,d\mu(x)d\mu(y)
 =\log\operatorname{cap}_{\log}(K),
\]
interpreting the liminf through the two-stage construction: for each \(\delta\), the maximum is at least the corresponding test measure energy, then let \(\delta\downarrow0\). This proves the required liminf for the maxima. The upper bound proves convergence, and any weak cluster point of discrete maximizing measures must itself maximize the continuum logarithmic energy. By the standard uniqueness of the continuum optimizer all scaled discrete maximizers converge to \(\mu_K\). This proves (3).

## 5. Shape refinements and local finite Beurling control

If \(D=o(r)\), all target points lie in \([r,r+D]\) in radial norm; (5) of the parent potential expansion makes both potential expectations in (1) equal \(c(\log r+c_0)+O(D/r+r^{-2})\). This proves (4), and (3) with \(t=D\) gives (5) when assumed.

We next record how the parent hit-position convergence proof extends to finite connected targets in regimes (ii) and (iii). For a finite connected target of diameter \(D\), and any starting point \(z\notin A\) at distance \(r_z\), choose a nearest point \(a\in A\). Some other target point is at distance at least \(D/2\) from \(a\), hence distance at least \(D/2-r_z\) from \(z\). Paths within \(A\) from \(a\) to this point ensure radial unit annulus occupation about \(z\) from \(\lceil r_z\rceil\) up to every integer radius below \(D/2-r_z\). Augment the set at radii below the first and above the last by arbitrary lattice points, and apply the prior Lawler–Limic 2004 Beurling estimate (Thm.1, https://arxiv.org/pdf/math/0403309#page=3) to the relevant intervening annulus. In particular there are absolute constants such that
\[
 P_z(\tau_s^{(z)}<T_A)\le C\sqrt{r_z/s},
 \qquad 4(r_z+1)\le s\le D/4,\quad r_z\le D/16, \tag{10}
\]
where \(\tau_s^{(z)}\) is exit from the open radius-\(s\) ball centered at \(z\). The annulus from \(\lceil r_z\rceil\) to \(s/2\) is occupied because \(s/2\le D/8\) and the far point exceeds \(7D/16\). Rounding and small scales are absorbed in the absolute constant. Crucially the bound is uniform over the target and starting point. Only this finite-radius version is needed below.

In regime (ii), the scaled diameters tend to a strictly positive value, the target limits compact Hausdorff, and Brownian motion hits \(K\) almost surely since \(K\) is a nonpolar planar compact set (positive logarithmic capacity and planar recurrence). In regime (iii), Brownian finiteness follows exactly by the parent proof: for any fixed radius \(R\) the discrete bound (10) at scale \(RL/2\) applies eventually, since \(D_L/L\to\infty\), and the Donsker path comparison bounds Brownian probability of avoiding \(K\) until it reaches radius \(R\) by \(C/\sqrt R\); let \(R\to\infty\).

For either regime the hit-position convergence proof from the parent works unchanged after the following explicit substitution. Use the walk stopping time \(\sigma_L^\eta=\inf\{m:d(S_m,A_L)\le\eta L\}\). Uniform path convergence in a Skorokhod coupling and uniform local convergence of distance functions give
\[
 \lim_{\eta\downarrow0}\limsup_L P(|L^{-1}S_{\sigma_L^\eta}-B_{\tau_K}|>\varepsilon)=0
\]
by lower avoidance before the Brownian hit and upper closeness at its hitting time; the detailed proof in the parent does not require connectedness, only these convergences and Brownian hit finiteness. The walk's stopping point has distance at most \(\eta L\) to \(A_L\). For fixed sufficiently small \(\varepsilon>0\) with \(4\varepsilon<\liminf D_L/L\), and then \(\eta\ll\varepsilon\), (10) controls movement from that stop until actual absorption by \(C\sqrt{\eta/\varepsilon}\) at displacement scale \(\varepsilon L\) (accounting for one-step overshoot). Strong Markov is used only at the walk stopping time. Letting \(\eta\downarrow0\) proves \(L^{-1}S_{T_A}\Rightarrow B_{\tau_K}\). Arbitrarily small \(\varepsilon\) meet the diameter restriction, which suffices for convergence in probability in the coupling and hence weak convergence. This is valid even if \(K\) is rough.

In regime (ii) all terminal radii divided by \(L\) lie in a fixed compact subinterval of \((0,\infty)\), so log expectation and all absolute log moments converge immediately. The same compact support bound and weak convergence of the scaled equilibrium measures from Theorem F yield \(\sum \nu_{A_L}(y)\log(|y|/L)\to\int_K\log|y|\,d\mu_K(y)\). The potential expansion applied uniformly to both expectations in (1), and (3) with \(t=L\), gives exactly (6).

In regime (iii), \(r_L=d(0,A_L)\sim r_* L\) and \(D_L/r_L\to\infty\). Hit radii are at most \(r_L+D_L\le2D_L\). Bound their upper tail by (10) with \(s\) proportional to the lesser of the terminal-radius threshold and \(D_L/4\). For thresholds between a sufficiently large constant times \(r_L\) and \(D_L/4\) use \(s\) one unit below the threshold, so exceeding it implies strictly earlier exit before absorption. For larger thresholds up to \(2D_L\), use \(s=D_L/8\), giving \(C\sqrt{r_L/D_L}\le C'\sqrt{r_L/\text{threshold}}\) on this bounded factor range; beyond \(2D_L\) the tail is zero. This gives the same uniform exponentially decaying upper log-radius tails as the unbounded parent; lower radii are uniformly bounded away from zero after dividing by \(L\). Hence all log moments converge under the hit-position limit.

It remains to show the extra finite-target term \(g_{A_L}(0)\) in (1) vanishes. Put \(R=D_L/8\), stop at \(T_{A_L}\wedge\tau_R\). On the ball and its exit boundary, \(|z-y|\le3D_L\) for \(y\in A_L\) and large \(L\). Therefore \(U_{A_L}(z)\le c\log D_L+C\), while capacity is at least \(c\log D_L-C\) by the uniform connected capacity estimate. The nonnegative \(g_{A_L}\) is consequently bounded by an absolute constant on that ball, harmonic off \(A_L\), zero on it; stopped harmonic averaging gives
\[
 0\le g_{A_L}(0)\le C P_0(\tau_R<T_{A_L})\le C'\sqrt{r_L/D_L}=o(1)
\]
by (10). Inserting this and the Brownian hit-log expectation in (1) gives (7). This completes all cases claimed.

## 6. Attribution and independent review boundary

The exact discrete framework is classical: Lawler–Limic Prop.4.4.2/Thm4.4.4, §6.6 Lemma6.6.4 Eq6.47 on equilibrium potential and Lemma6.6.7(b) for connected logarithmic capacity (all directly verified); classical continuum logarithmic energy/capacity and equilibrium uniqueness are standard. Comets–Popov–Vachkovskaia's *Two-dimensional random interlacements and late points for random walks* also uses the same capacity normalization via the potential kernel and harmonic measure from infinity. No new capacity definition or novelty claimed for the logarithmic diameter order itself. Parent covers exact old Volkov source statement, direct Uchiyama 2010 half-line hitting-law prior with erratum, and Lawler–Limic 2004 Beurling theorem. The present contributions are explicit all-size exit-before-return interpolation and shape-dependent reciprocal constants, with a direct variational proof for exact connected discrete-capacity scaling and explicit finite-to-unbounded correction. Related discrete conformal approximation and potential-theory results may directly imply some or all statements; priority is provisional and the program should be described as prior-aware rather than claiming a new capacity mechanism. No claim for disconnected target shape scaling (where Hausdorff convergence alone can fail), nor for arbitrary long-jump walks. No extra named solve beyond the parent source program. Independent mathematical and source audits passed.
