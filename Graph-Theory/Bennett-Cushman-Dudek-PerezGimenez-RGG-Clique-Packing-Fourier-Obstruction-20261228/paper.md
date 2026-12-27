# A Fourier obstruction to almost-perfect clique packings in random geometric graphs

Two independent internal mathematical/source audits passed ([A](audit-a.md), [B](audit-b.md)); priority provisional. This is a strong necessary dimension bound for source Question 2, **not** a complete classification of the minimum packing dimension.

## 1. Source and statement

Patrick Bennett, Ryan Cushman, Andrzej Dudek, Xavier Perez-Gimenez, *Almost-perfect packings and Tuza's conjecture in the random geometric graph*, arXiv:2606.09736v1 (8 June 2026), direct https://arxiv.org/pdf/2606.09736, §6 physical p25 Question 2 asks to determine or bound the dimension d_0(F) allowing almost-perfect F-packing in a suitable radius range. For clique K_t they derive a lower bound \(\Omega(\log t/\log\log t)\) from Theorem 6 and Remark 19. Their geometric graph models are iid uniform points in the unit cube or flat unit torus in \(\mathbb R^d\), with edges at Euclidean distance at most r; packing means edge-disjoint copies; almost-perfect means covering proportion 1−o(1) of all graph edges. Their source defines the useful radius range informally after Theorem 4; here we state precise obstructions valid on every vanishing-radius sequence and (for torus) fixed small radii as well. In particular they apply in any dimension whose claimed source range includes its small-radius dense regime, where nr^d→∞. No assertion about cube radii bounded away from zero or wrapped torus cliques at large radii is made.

Fix d≥1,t≥3, let r=r_n>0 with r_n→0 and n²r_n^d→∞. On the torus one may alternatively take any radius sequence with r_n≤r_0<1/3 and n²r_n^d→∞. Let P_n be the largest proportion of edges in the geometric graph covered by pairwise edge-disjoint K_t copies (define zero if graph empty). Put ν=d/2 and
\[
\phi_d(u)=\Gamma(1+\nu)(2/u)^\nu J_\nu(u),\quad \phi_d(0)=1,
\quad
b_d=-\min_{u\ge0}\phi_d(u)>0 .
\]
Then for every ε>0, with probability→1,
\[
\boxed{\ P_n\le \min\left\{1,\ \frac{1-b_d}{1-1/(t-1)}+\varepsilon\right\}.\ } \tag{1}
\]
Consequently a necessary condition for almost-perfect K_t-packing in this regime is \(t\le 1+b_d^{-1}\), with no exceptions for fixed d or t. When violated, (1) gives a strictly positive uncovered-edge proportion. The exact obstruction constant is
\[
b_d=-\Gamma(1+\nu)\left(2/j_{\nu+1,1}\right)^\nu J_\nu(j_{\nu+1,1}), \tag{2}
\]
where j_{\mu,1} denotes the first positive zero of J_\mu.

Write a_1<0 for the first negative zero of the Airy function Ai, \(a=2^{-1/3}|a_1|\), \(A=\sqrt{2\pi}\,2^{2/3}\mathrm{Ai}'(a_1)/e>0\). As d→∞,
\[
\boxed{\ b_d\sim A\,\nu^{-1/6}(2/e)^\nu e^{-a\nu^{1/3}}.\ } \tag{3}
\]
Hence, as t→∞, for any dimension d permitting almost-perfect packing along such dense, local radius sequences,
\[
\log t \le \tfrac d2\log(e/2)+a(d/2)^{1/3}+\tfrac16\log(d/2)-\log A+o(1),
\]
and in particular its minimal such dimension obeys
\[
\boxed{\ d_0(K_t)\ge \big(2/\log(e/2)-o(1)\big)\log t.\ } \tag{4}
\]
Natural logarithms; leading coefficient approx. 6.52. This is a necessary lower bound, not an asymptotic equivalent, and does not claim that the logarithmic dimension order is attainable. No simultaneous t,d,n limit taken; first n→∞ at fixed d,t, then t→∞ in the necessary condition.

The one-dimensional bound implies already that t≥6 cannot have almost-perfect packing. It does not decide whether K4 or K5 admits it.

## 2. Empirical edge-feature law

Let g:B_2^d→[-1,1] be any bounded continuous even function and for each unordered potential edge ij define A_ij=1{distance≤r_n} and B_ij=A_ij g(z_ij), where z_ij is the signed displacement divided by r_n, using minimal representative on the torus (ties null). Evenness makes orientation irrelevant.

For cube, distribution of the difference X_i−X_j is density \(\prod_{k=1}^d(1-|x_k|)_+\) on [−1,1]^d. For torus when r_n<1/2 the lifted difference is uniform on [−1/2,1/2)^d; the radius ball lies inside it. Hence
\[
E A_{ij} \sim \kappa_d r_n^d,\qquad E B_{ij}/E A_{ij}\to
\frac1{\kappa_d}\int_{B_2^d}g(z)\,dz
\]
in the stated cube regime and exactly the same ratio for the stated torus regime; torus first equivalent is exact equality. Here κ_d is unit ball volume.

Variance: disjoint index pairs give independent variables. For a shared endpoint i, conditional on X_i the other coordinates independent, and the edge probability for each bounded by κ_d r_n^d (cube by boundary truncation, torus equality). Thus \(E|B_{ij}B_{ik}|\le\kappa_d^2r_n^{2d}\), and the same bound holds for the absolute product of the means. Single terms variance≤κ_d r_n^d. Consequently for both sums over all pairs, variance is \(O_d(n^2r_n^d+n^3r_n^{2d})\). Dividing by \((\binom n2 \kappa_d r_n^d)^2\) gives \(O_d((n^2r_n^d)^{-1}+n^{-1})→0\). Therefore with probability tending to one the graph is nonempty and
\[
\frac{\sum_{i<j}B_{ij}}{\sum_{i<j}A_{ij}}\ \longrightarrow\
\frac1{\kappa_d}\int_{B_2^d}g(z)\,dz
\quad\text{in probability}. \tag{5}
\]
No uniform-in-g convergence or adaptive choice of feature needed; use a single deterministic g for each d.

## 3. Clique positive definiteness and the packing obstruction

For a clique with vertex positions \(x_1,\ldots,x_t\) in Euclidean space and every k∈R^d,
\[
0\le\left|\sum_{j=1}^t e^{i k\cdot x_j/r_n}\right|^2
=t+2\sum_{i<j}\cos(k\cdot (x_i-x_j)/r_n).
\]
Thus the mean of cos over all its edges is at least −1/(t−1). On torus if r_n<1/3 the clique has consistent Euclidean lifts: fix first vertex, represent every other displacement from it by vectors of norm≤r_n, so any lifted pair difference has norm≤2r_n. If this differs from the minimal displacement of norm≤r_n by a nonzero integer vector, that vector has norm≤3r_n<1, impossible. Thus (exactly) all clique pair differences equal their minimal reps. In cube no lift issue.

Choose g(z)=cos(k·z). For any family of edge-disjoint cliques covering fraction p, the packed edges contribute at least −p/(t−1) to the full graph's mean; the rest contribute at least −(1−p). Therefore
\[
\text{full edge mean}\ge -1+p(1-1/(t-1)).
\]
This holds simultaneously for every possible packing of the sampled graph (even adaptive). By (5) its full edge mean tends in probability to \(\phi_d(\|k\|)\), characteristic function of the uniform ball (by rotation and the standard Bessel integral, or integrate the first-coordinate density proportional to (1−z²)^{(d−1)/2} on [−1,1]). Take k of deterministic length minimizing it, prove (1). Since \(\phi_d\) is continuous, \(\phi_d(0)=1\), tends to zero at infinity by Riemann–Lebesgue, and has a negative value as shown below, minimum exists and is negative. This proof makes no assumption about a particular packing algorithm or about shape/configuration convergence.

## 4. Exactly minimizing the radial feature

Classical Bessel identity \((u^{-\nu}J_\nu(u))'=-u^{-\nu}J_{\nu+1}(u)\). Thus \(\phi_d\) decreases strictly from 1 to its first positive stationary point \(u_*=j_{\nu+1,1}\). At that point the recurrence \(J_{\nu+1}'(u)=J_\nu(u)-(\nu+1)J_{\nu+1}(u)/u\) gives \(J_\nu(u_*)=J_{\nu+1}'(u_*)<0\). Indeed J_{\nu+1} positive just right of zero, stays positive until first positive zero, and crosses strictly downward by uniqueness of the second-order Bessel ODE at positive u (a zero with zero derivative would identically vanish). Therefore \(\phi_d(u_*)<0\). The normalized Bessel ODE is
\[
f''+(d+1)f'/u+f=0,\quad f=\phi_d,\quad u>0.
\]
Its energy \(E=f^2+(f')^2\) has derivative \(-2(d+1)(f')^2/u\le0\). For u≥u_* this yields \(|f(u)|≤\sqrt{E(u_*)}=|f(u_*)|\). For u≤u_* monotonicity proves same lower bound, so first stationary point is global minimum and (2) holds. No numerical optimizer or unproved extremum assertion. Bessel recurrences and differential equation are classical NIST DLMF Ch10 §10.6 and §10.2.

For d=1, \(\phi_1(u)=\sin u/u\). It suffices to take \(u=3\pi/2\), giving \(\phi_1=-2/(3\pi)<-1/5\) by classical \(\pi<10/3\). Thus for t≥6 the condition fails strictly. For t=3 the source theorem already provides positive result in d1; this is not new.

## 5. Classical Airy asymptotic gives sharp Fourier-obstruction constant

This section uses known special-function formulas, not novel Bessel asymptotics. Direct NIST DLMF §10.21(vii), equations 10.21.32, 10.21.34, 10.21.40, https://dlmf.nist.gov/10.21.E32, https://dlmf.nist.gov/10.21.E34, https://dlmf.nist.gov/10.21.E40, give
\[
j_{\mu,1}=\mu+a\mu^{1/3}+O(\mu^{-1/3}),
\quad
J_\mu'(j_{\mu,1})\sim -2^{2/3}\mathrm{Ai}'(a_1)\,\mu^{-2/3}.
\]
The derivative expression in DLMF uses \(1/(\pi M(a_1))=\mathrm{Ai}'(a_1)>0\) from Airy Wronskian at its first zero (\(M=\sqrt{\mathrm{Ai}^2+\mathrm{Bi}^2}\)); equivalently define the positive constant as 1/(πM(a_1)). Put μ=ν+1. Then \(j_{\nu+1,1}=\nu+1+a\nu^{1/3}+O(\nu^{-1/3})\); replacing \((\nu+1)^{1/3}\) by \(\nu^{1/3}\) incurs O(ν^-2/3). Consequently
\[
\nu\log(j_{\nu+1,1}/\nu)=1+a\nu^{1/3}+O(\nu^{-1/3}),
\]
because the square term in log expansion is O(ν^-1/3) after multiplication by ν. Stirling yields
\[
\Gamma(1+\nu)(2/j_{\nu+1,1})^\nu
\sim \sqrt{2\pi\nu}(2/e)^\nu e^{-1-a\nu^{1/3}}.
\]
Using the derivative recurrence at the zero gives exactly (3). As d→∞, b_d→0. If a sequence t→∞ permits candidate dimensions d, then d→∞ since for each fixed dimension b_d>0, and \(t≤1+1/b_d\). Taking logs gives the displayed inequality after (3), hence (4). The constant is sharp for the optimized single Fourier-feature obstruction, not claimed sharp for actual d_0.

## 6. Alternate real-space obstruction (optional check)

This weaker bound gives an independent elementary consistency check. For any Euclidean clique scaled to diameter≤1, its empirical probability measure μ (t equal point masses), and uniform B_s probability density f_s, with s∈(0,1/2), convolution density μ*f_s has support diameter≤1+2s. By isodiametric inequality (or Brunn–Minkowski on its difference set) the support volume ≤κ_d(1/2+s)^d. Cauchy–Schwarz gives \(\int(\mu*f_s)^2≥1/[\kappa_d(1/2+s)^d]\). Expansion of its square gives diagonal contribution \(1/[t\kappa_d s^d]\) and off-diagonal average of the continuous even nonnegative kernel \(h_s=f_s*f_s\), supported B_{2s}, with mass 1. For a packing covering 1−o(1), this off-diagonal average over the cliques tends by (5) to \(1/\kappa_d\); use bounded g normalization and the vanishing uncovered proportion. Thus
\[
t\le\frac{s^{-d}-1}{(1/2+s)^{-d}-1}.
\]
Choose \(s=1/2-(\log 2)/d\) (for large d). Then \(s^{-d}\sim4\cdot 2^d\) and \((1/2+s)^{-d}\sim 2\), so \(t≤(4+o(1))2^d\). This also yields log-order lower bound but weaker than §5. This argument holds for any symmetric norm ball B by Brunn–Minkowski applied to difference of the support (volume ≤Vol(B)(1/2+s)^d). Likewise the Fourier inequality (1) holds in any fixed norm provided the radius tends to zero, by replacing φ with the actual characteristic function of uniform unit norm ball, without the radial Bessel asymptotic. No arbitrary norm packing-dimension classification.

## 7. Priority and review boundaries

Source lower bound \(\Omega(\log t/\log\log t)\) and its geometric short-edge argument fully credited. The new change is the nonnegative squared Fourier amplitude of each packed clique, compared with the full graph's uniform local edge measure via bounded-feature LLN. Source has no such Bessel formula or improved logarithmic lower in Question2; current ordinary/source-specific cross-search for 2606.09736 and clique packing Fourier/Bessel obstruction found source and related random graph results but no direct equivalent. Live repo exact source ID returned zero at initial check; direct current indexed searches do not certify global priority. Bessel/Airy asymptotics explicitly classical and credited above. Independent reviewers confirmed exact source assumptions, LLN and order limits. No claim of resolving all of Question2 or intermediate-density Tuza Question1, no sufficiency for t≤1+1/b_d, no higher-dimensional clique graph approximation construction.
