# Quantitative fragmentation control and eventual exact connectedness for spectral Riesz-mean optimizers

Blake Stone — January 1, 2027

## Abstract

Frank and Larson [FL26] prove qualitative asymptotic convergence to a volume-one ball for Riesz-mean optimization over disjoint unions of convex domains whenever the Riesz exponent exceeds a dimension-dependent critical threshold. We derive an explicit finite-frequency stability inequality controlling the largest component's isoperimetric deficit, the residual volume and its energy cost. For every exponent at least one and every dimension at least two, the optimization over arbitrary disjoint unions is then *exactly equal*, for all sufficiently large spectral parameters, to the optimization over one convex domain. Every exact union optimizer is connected. A further one-sided argument extends this conclusion to Dirichlet exponents above both the critical order and 11(d−1)/(11(d−1)+1). This is stronger than convergence of the largest component. The argument treats both Dirichlet and Neumann boundary conditions, including exponent one, at which the spectral scaling derivative requires a logarithmic counting remainder. We also record a direct conditional transfer of the newly announced planar Pólya results of Tang–Wang to the expressly conditional all-positive-exponent assertions of [FL26].

## 1. Notation and inputs

Let \(\mathcal C_d\) be the nonempty bounded open convex subsets of \(\mathbb R^d\); \(\widetilde{\mathcal C}_d\) consists of open sets all of whose connected components belong to \(\mathcal C_d\). The union may have countably many components and may be unbounded. We work at total volume one. Fix \(d\ge2\), Riesz exponent \(\gamma>0\), and \(\#=D,N\). Write
\[
 R_\gamma(\Omega,\lambda)=\sum_j(\lambda-\lambda_j^\#(\Omega))_+^\gamma,\qquad
 L_\gamma=\frac{\Gamma(1+\gamma)}{(4\pi)^{d/2}\Gamma(1+\gamma+d/2)},\quad
 b_\gamma=\frac14\frac{\Gamma(1+\gamma)}{(4\pi)^{(d-1)/2}\Gamma(1+\gamma+(d-1)/2)}.
\]
The trace for a union is the sum of those over its components. This follows by the form direct sum; if the Neumann trace is infinite the corresponding domain cannot be a finite near-minimizer. Counting functions at exponent zero count eigenvalues strictly below \(\lambda\). Put
\[
 E=\gamma+(d-1)/2,\qquad s_D=-1,\quad s_N=+1,\qquad
 F_\lambda(\Omega)=s_\#\,\lambda^{-E}
 [R_\gamma(\Omega,\lambda)-L_\gamma|\Omega|\lambda^{\gamma+d/2}].
 \tag{1}
\]
Thus both optimization problems are minimization of \(F_\lambda\) at total volume one. Write \(I(\lambda)\) and \(\widetilde I(\lambda)\) for the infima over \(\mathcal C_d\) and \(\widetilde{\mathcal C}_d\), respectively. Let \(B\) be the unit-volume ball and \(P_B\) its perimeter. Let \(a=(d-1)/d\).

We use the following established inputs, with the exact statements from Frank–Larson, *An asymptotic shape optimization problem for Riesz means of Laplacian eigenvalues*, arXiv:2604.18262, henceforth [FL26]. They define the critical exponent \(\gamma_d^\#\), with \(\gamma_d^\#<1\), in §2; above it the sharp semiclassical inequality holds.

1. Their Theorem 3.3 provides two-term uniform remainders in terms of inradius and perimeter for every bounded convex domain. In particular, in a family with inradius bounded below and perimeter bounded above, for every fixed \(0<\alpha<\min(\gamma,1)\) and sufficiently large \(\lambda\),
\[
 |F_\lambda(K)-b_\gamma P(K)|\le C\lambda^{-\alpha/22}.
 \tag{2}
\]
For Dirichlet this follows directly from their remainder \((r_{\mathrm{in}}\sqrt\lambda)^{-\alpha/11}\). For Neumann their faster power bound with a logarithmic factor (and the term \((r_{\mathrm{in}}\sqrt\lambda)^{1-d}\)) gives (2) as well. Under the same uniform geometric bounds, at every fixed \(\beta>0\),
\[
 R_\beta(K,\lambda)=L_\beta |K|\lambda^{\beta+d/2}
 +O(\lambda^{\beta+(d-1)/2}).
 \tag{3}
\]
For \(\beta=0\), their earlier paper [FL25], arXiv:2410.04769, Theorem 5.2 gives under these bounds the same remainder with the additional factor \(1+\log\lambda\) for \(\lambda\ge2\). These assertions concern uniform estimates over the family, not only the asymptotic expansion of a fixed body.

2. Their Theorem 4.4 says that if \(\gamma>\gamma_d^\#\), then for every convex \(K\) and every \(\lambda>0\), with a positive constant depending on \(\gamma,d,\#\),
\[
 F_\lambda(K)\ \ge\
 \begin{cases}
 \min\{L_\gamma |K|\sqrt\lambda,cP(K)\}, & \#=D,\\
 cP(K), & \#=N .
 \end{cases}
 \tag{4}
\]
The positive-part cutoff in their Dirichlet two-term upper bound is exactly the minimum in (4). In particular all component deficits are nonnegative. Isoperimetry gives \(P(K)\ge P_B |K|^a\). Thus in either case there is \(c_0>0\) such that
\[
 F_\lambda(K)\ge c_0 \min\{|K|\sqrt\lambda, |K|^a\};
 \tag{5}
\]
in the Neumann case the stronger lower bound \(c_0|K|^a\) holds.

3. [FL26] Theorem 4.2(a), including the proof of its two boundary-condition cases, gives: if \(\gamma>\gamma_d^\#\), \(\lambda_j\to\infty\) and \(\Omega_j\) is a volume-one union with \(F_{\lambda_j}(\Omega_j)-\widetilde I(\lambda_j)\to0\), then its largest-volume component converges, modulo translations, to \(B\), has volume tending to one, and has inradius bounded away from zero and perimeter bounded above. Also \(\widetilde I(\lambda)=F_\lambda(B)+o(1)\). The geometric part is explicitly established for the largest component in the source proof (rather than inferred from ordinary Hausdorff convergence of arbitrary distant small components). These inputs are prior and essential.

4. We use the classical quantitative Euclidean isoperimetric inequality of Fusco–Maggi–Pratelli: for each measurable volume-one finite-perimeter set \(K\), some translate \(B+y\) satisfies \(|K\triangle(B+y)|\le C_d\sqrt{P(K)-P_B}\). See *The sharp quantitative isoperimetric inequality*, Ann. Math. 168 (2008), 941–980.

## 2. Finite-frequency control of fragmentation

**Theorem 1.** Fix \(\gamma>\gamma_d^\#\), and \(0<\alpha<\min(\gamma,1)\). There are constants \(\lambda_0,e_0,c,C>0\) depending only on these data and the boundary condition. If \(\lambda\ge\lambda_0\), \(\Omega\in\widetilde{\mathcal C}_d\) has volume one, and
\[
 F_\lambda(\Omega)\le F_\lambda(B)+e,\qquad 0\le e\le e_0,
 \tag{6}
\]
let \(K\) be a largest component and write \(v=|K|=1-\eta\), \(\delta_P=P(K)-P_Bv^a\ge0\), and \(\varepsilon=e+\lambda^{-\alpha/22}\). Then
\[
 \delta_P+\sum_{K_i\ne K} g_\#(|K_i|,\lambda)\le C\varepsilon,
 \tag{7}
\]
where \(g_D(w,\lambda)=\min(w\sqrt\lambda,w^a)\) and \(g_N(w,\lambda)=w^a\). In particular,
\[
 \eta\le
 \begin{cases}
 C\max\{\varepsilon/\sqrt\lambda,\varepsilon^{1/a}\},&D,\\
 C\varepsilon^{1/a},&N.
 \end{cases}
 \tag{8}
\]
The normalized main component \(v^{-1/d}K\) satisfies
\[
 \inf_y |v^{-1/d}K\triangle(B+y)|\le C\varepsilon^{1/2},
 \qquad
 \inf_y d_H(\overline{v^{-1/d}K},\overline B+y)\le C\varepsilon^{1/(2d)} .
 \tag{9}
\]
Here \(d_H\) is ordinary compact Hausdorff distance in (9). The union \(\Omega\), modulo translation, has symmetric-difference distance from \(B\) at most \(C\varepsilon^{1/2}\), and complementary Hausdorff distance from \(B\) at most \(C\varepsilon^{1/(2d)}\). The latter is the Hausdorff distance between the closed complements in \(\mathbb R^d\), also meaningful for an unbounded union. Ordinary Hausdorff distance of the whole union cannot be controlled because a tiny component can be arbitrarily far away.

**Proof.** A largest component exists in every such union: positive component volumes form a finite or countable summable sequence of sum one, hence the maximum is achieved. First fix a positive number \(\eta_0<1/2\) sufficiently small as specified below. There are some \(e_0>0,\lambda_0\) such that all unions in (6) satisfy \(\eta\le\eta_0\), \(r_{\rm in}(K)\ge r_0>0\), \(P(K)\le P_0<\infty\), and \(\operatorname{diam}(K)\le D_0<\infty\), with constants depending only on the fixed data. To verify the uniform statement, choose \(r_0\) below the radius of \(B\), \(P_0>P_B\), \(D_0>\operatorname{diam}(B)\). If no pair \(e_0,\lambda_0\) worked, for each positive integer \(j\) one could choose a violating example with \(e\le1/j\) and \(\lambda\ge j\). But then the source's asymptotic equality \(\widetilde I=F_\lambda(B)+o(1)\) gives the hypothesis of its Theorem 4.2(a). Its largest-component convergence contradicts the violation. Inradius and diameter are continuous under ordinary Hausdorff convergence of convex compact bodies with interior; perimeter is continuous there as well. This proves the uniform claim.

Write \(G=\sum_{K_i\ne K}g_\#(|K_i|,\lambda)\). For every \(w\le\eta\) we have \(w^a\ge w\eta^{-1/d}\). Consequently
\[
 G\ge
 \begin{cases}
 \eta\min(\sqrt\lambda,\eta^{-1/d}),&D,\\
 \eta^a,&N .
 \end{cases}
 \tag{10}
\]
For \(\eta=0\) interpret \(G=0\); all sums are nonnegative. By (4)–(5), (2) on the largest component, and (6) followed by (2) on the ball,
\[
 b_\gamma(P_Bv^a+\delta_P)-C\lambda^{-\alpha/22}
 +c_0 G\le F_\lambda(\Omega)\le b_\gamma P_B+C\lambda^{-\alpha/22}+e.
\]
Since \(v\ge1/2\), \(1-v^a\le C_a\eta\). Therefore
\[
 b_\gamma\delta_P+c_0G\le C\varepsilon+C_1\eta.
 \tag{11}
\]
Choose the previously specified \(\eta_0\) small enough that \(c_0\eta_0^{-1/d}\ge4C_1\) and increase \(\lambda_0\) until \(c_0\sqrt{\lambda_0}\ge4C_1\). Equation (10) implies \(C_1\eta\le(c_0/2)G\). Absorption proves (7), and (8) follows directly from (10). In the Neumann case a union of infinitely many components has infinite trace, so the finite near-minimality condition already excludes it; no convergence issue arises in the sum. In the Dirichlet case the sum is well defined because terms are nonnegative, and (4) bounds each component trace by its volume times the common semiclassical constant.

Now \(P(v^{-1/d}K)-P_B=v^{-a}\delta_P\le C\varepsilon\). Quantitative isoperimetry gives the first assertion in (9). For the second, the normalized main component and the ball both have a uniform interior radius and a uniform diameter bound; after the translating choice from the symmetric-difference inequality, they have uniformly bounded location when the symmetric difference is small (otherwise they are disjoint). We prove the elementary comparison
\[
 d_H(A,A')\le C |A\triangle A'|^{1/d}
 \tag{12}
\]
for these convex compact bodies. If \(x\in A\) has distance \(h>0\) from \(A'\), choose an interior ball of radius \(r\) in \(A\) centered at \(z\), with all its points within uniform distance \(M\) of \(x\). The affine combination \((1-t)x+t B_r(z)\) with \(t=\min(1,h/(2M))\) is contained in \(A\), is a ball of radius \(tr\), and is contained in the ball of radius \(h/2\) about \(x\) when \(h\le2M\). Otherwise take \(t=1\). In either case it lies outside \(A'\) and has volume at least \(c h^d\) using the uniform bound on \(h\). Swapping \(A,A'\) proves (12). Applying (12) proves (9).

To undo normalization, scale about the center of the chosen ball, and compare the resulting radius-\(v^{1/d}\) ball with \(B\); their symmetric-difference volume is \(\eta\), and radius difference is \(O(\eta)\). Adding the other components costs at most another \(\eta\) in symmetric difference. For the complementary Hausdorff bound, ordinary Hausdorff distance between convex compact bodies controls complementary Hausdorff distance of their interiors: for \(x\notin \operatorname{int}A\), choose a supporting separating direction with \(h_A(u)\le\langle x,u\rangle\); if \(x\in\operatorname{int}A'\), its distance to the complement is at most \(h_{A'}(u)-\langle x,u\rangle\le d_H(A,A')\), and exchange the roles for the other direction. The complementary Hausdorff distance between the union and its largest component is at most the greatest inradius of the other components, at most \((\eta/\omega_d)^{1/d}\). Indeed a point in any other open component has distance to the complement equal to its distance to that component's boundary, and that boundary is outside every component of the union. By (8), for \(\lambda\ge1\), small \(\varepsilon\), we have \(\eta\le C\varepsilon\). Thus \(\eta^{1/d}\le C\varepsilon^{1/(2d)}\). These estimates prove the union assertions. \(\square\)

This is a rate for arbitrary near-optimal unions; no existence or a priori finite component number is needed. The rate intentionally uses the conservative uniform remainder in [FL26] and the elementary convex-set comparison (12), not an assertion of optimal Hausdorff exponent.

## 3. Exact eventual single-component optimization

**Theorem 2.** For every fixed \(d\ge2\), \(\gamma\ge1\), and either Dirichlet or Neumann condition, there is \(\Lambda<\infty\) such that for every \(\lambda\ge\Lambda\),
\[
 \widetilde I(\lambda)=I(\lambda).
 \tag{13}
\]
Equivalently the unrestricted disjoint-union maximum of the Dirichlet Riesz mean is exactly its maximum over a single convex domain, and the analogous Neumann minima agree. Every attaining union domain has a single component. The source's existence of convex optimizers [FL26, immediately after Theorem 1.2, citing earlier Lemmas] therefore also yields existence of union optimizers at these parameters.

**Proof.** Fix this exponent. Since \(\gamma_d^\#<1\), Theorem 1 applies. Let \(\rho=\lambda^{-\alpha/22}\), choose \(\lambda\) sufficiently large, and consider any union satisfying \(F_\lambda(\Omega)\le F_\lambda(B)+\rho\). Its largest component \(K\), volume \(v=1-\eta\), has the uniform geometric bounds established in Theorem 1. In particular for each \(\lambda\) we have
\[
 \eta\le C\max(\rho/\sqrt\lambda,\rho^{1/a})\le C'\rho,
 \tag{14}
\]
including Neumann, and \(\eta\le1/2\).

Let \(C=v^{-1/d}K\), a convex body of volume one, and \(\Omega_x=x^{1/d}C\) for \(x\in[v,1]\). This family has the same uniform inradius, perimeter and diameter bounds up to harmless absolute factors. The eigenvalues scale by \(x^{-2/d}\) from those of \(C\). For \(\gamma\ge1\) the finite sum relevant on \(x\in[v,1]\) is absolutely continuous, termwise differentiable almost everywhere. For \(\gamma=1\), the possible threshold crossings are isolated for each positive eigenvalue, so using the strictly-below convention \(R_0\) gives the correct derivative a.e.; the Neumann zero eigenvalue contributes a constant to \(R_\gamma\). At every differentiability point,
\[
 \frac{d}{dx}R_\gamma(\Omega_x,\lambda)
 =\frac{2\gamma}{dx}\{\lambda R_{\gamma-1}(\Omega_x,\lambda)
                 -R_\gamma(\Omega_x,\lambda)\}.
 \tag{15}
\]
The notation \(dx\) in the denominator means the product \(d\cdot x\); it is not a differential. Indeed each active positive eigenvalue \(\xi(x)\) contributes \(2\gamma\xi(x)(\lambda-\xi(x))^{\gamma-1}/(d x)\), and the same identity with zero contribution holds for the zero eigenvalue.

By (3) at both \(\gamma\) and \(\gamma-1>0\), when \(\gamma>1\), the dominant part of (15) is
\[
 \frac{2\gamma}{d x}\, (L_{\gamma-1}-L_\gamma)x\lambda^{\gamma+d/2}
 = L_\gamma\lambda^{\gamma+d/2},
\]
where \(\gamma L_{\gamma-1}=(\gamma+d/2)L_\gamma\). The remaining term is uniformly bounded by \(C_2\lambda^E\). At \(\gamma=1\), use [FL25] Theorem 5.2 for exponent zero, which gives the same bound multiplied by \(1+\log\lambda\). Thus differentiating the volume term in (1) cancels the displayed dominant term and, integrating the absolute-value bound over \(x\in[v,1]\), we obtain
\[
 |F_\lambda(C)-F_\lambda(K)|\le C_2\eta\,\ell_\gamma(\lambda),
 \quad
 \ell_\gamma(\lambda)=
 \begin{cases}1,&\gamma>1,\\1+\log\lambda,&\gamma=1.\end{cases}
 \tag{16}
\]

If \(\eta>0\), (5) and (10) show
\[
 F_\lambda(\Omega)-F_\lambda(C)
 \ge \eta\big[c_0\min(\sqrt\lambda,\eta^{-1/d})
                  -C_2\ell_\gamma(\lambda)\big].
 \tag{17}
\]
By (14), \(\min(\sqrt\lambda,\eta^{-1/d})\ge c_3\lambda^{\alpha/(22d)}\) (decreasing \(c_3\) if necessary). The bracket is positive uniformly for all these near-optimal fragmented unions once \(\lambda\) is sufficiently large. Notice that this proves strict improvement at every positive \(\eta\), however tiny. It avoids assuming differentiability of individual *optimized* eigenvalues with respect to shape, and at \(\gamma=1\) it absorbs the logarithmic counting remainder using polynomial fragmentation control.

Now fix any such \(\lambda\ge\Lambda\). Choose a sequence of volume-one union domains approaching \(\widetilde I(\lambda)\); eventually their deficits are at most \(F_\lambda(B)+\rho\), because \(\widetilde I(\lambda)\le F_\lambda(B)\). For each such union the single volume-one convex body \(C\) has equal deficit if the union is already connected, or strictly smaller deficit by (17) otherwise. Hence \(I(\lambda)\le\widetilde I(\lambda)\); the reverse holds by containment of admissible classes. If any union optimizer had two or more components, it satisfies the same near-ball bound and (17) gives a strict improvement, which contradicts optimality. This proves the result for both boundary conditions. \(\square\)

No claim of eventual exact ball optimality follows: the remaining single-convex optimizer may be another body at a particular finite spectral parameter. Indeed Goel's recent Dirichlet work [G2], Proposition 5.1 of its first public version, exhibits equal-volume smooth ellipsoids having strictly larger Riesz means than the ball at arbitrarily high spectral thresholds for every exponent in (0,2), in every dimension d≥2. His current v3 record maintains the broader spectral nonoptimality and mean-curvature-flow counterexamples. These are his prior results, not asserted anew here. Theorem 1 nevertheless applies throughout the supercritical range. See the following one-sided extension for some subunit Dirichlet exponents. No analogous negative-order upper derivative bound is claimed for Neumann conditions.


### A subunit Dirichlet extension

For Dirichlet conditions, the strict connectedness conclusion also holds for
\[
 \gamma_d^D<\gamma<1,\qquad
 \gamma>\frac{11(d-1)}{11(d-1)+1}.
 \tag{18}
\]
The stronger hypothesis (18) lets the available fragmentation rate absorb the loss in a one-sided derivative estimate. The argument below is independent of the new planar Pólya announcements.

Choose \(0<\alpha<\gamma\) such that \(\alpha>11(d-1)(1-\gamma)\); possible exactly under (18). For a union in the proof of Theorem 2 with \(e\le\rho=\lambda^{-\alpha/22}\), (8) yields the refined bound
\[
 \eta\le C\rho^{1/a}=C\lambda^{-\alpha/(22a)}.
 \tag{19}
\]
Indeed \(\rho/\sqrt\lambda\le \rho^{1/a}\) for \(\lambda\ge1\) since \(\alpha/[22(d-1)]<1/2\). We need a one-sided estimate on the deficit of its dilated largest component. Keep \(C,\Omega_x\) and \(x\in[v,1]\) as in Theorem 2; write \(N_x(s)=\#\{\lambda_j^D(\Omega_x)\le s\}\). [FL25] Theorem 5.2 gives uniformly on \(0\le s\le\lambda\), for \(\lambda\ge2\),
\[
 |N_x(s)-L_0 x s^{d/2}|\le C\lambda^{(d-1)/2}(1+\log\lambda).
 \tag{20}
\]
This follows from its strict-count convention by taking right limits, since the comparison function is continuous. The uniform radius and perimeter bounds handle all \(s\), including small \(s\).

For \(0<\gamma<1\), each spectral summand as a function of \(x\) is still absolutely continuous: at a threshold crossing it behaves like a smooth positive factor times \((x-x_0)_+^\gamma\), whose derivative is integrable. On the compact volume interval there are finitely many potential active eigenvalues. Away from their crossings the exact derivative is
\[
 R_\gamma'(\Omega_x,\lambda)=\frac{2\gamma}{d x}
 \sum_{\lambda_j(\Omega_x)<\lambda}\lambda_j(\Omega_x)
 [\lambda-\lambda_j(\Omega_x)]^{\gamma-1}.
 \tag{21}
\]
We require only a lower bound. Take \(h=\sqrt\lambda(1+\log\lambda)\), so \(0<h<\lambda/2\) for sufficiently large \(\lambda\), and discard all terms with eigenvalue exceeding \(\lambda-h\). The remaining test
\(w(s)=s(\lambda-s)^{\gamma-1}1_{[0,\lambda-h]}(s)\)
has total variation at most \(2\lambda h^{\gamma-1}\), as the uncut weight is increasing and vanishes at zero. Integration by parts for the signed counting error in (20) bounds the discrepancy of its integral by \(C\lambda^{(d+1)/2}(1+\log\lambda)h^{\gamma-1}=C\lambda^{d/2}h^\gamma\). The omitted portion of the semiclassical integral is also at most
\[
 L_0 x\frac d2 \int_{\lambda-h}^{\lambda}s^{d/2}(\lambda-s)^{\gamma-1}\,ds
 \le C\lambda^{d/2}h^\gamma.
\]
The full semiclassical value of (21) is \(L_\gamma\lambda^{\gamma+d/2}\), by the beta integral. Thus
\[
 R_\gamma'(\Omega_x,\lambda)\ge
 L_\gamma\lambda^{\gamma+d/2}
 -C\lambda^{\gamma+(d-1)/2}\lambda^{(1-\gamma)/2}(1+\log\lambda)^\gamma .
\]
In the Dirichlet deficit (1), this is exactly the upper derivative bound needed. Integrating gives
\[
 F_\lambda(C)-F_\lambda(K)\le
 C\eta\,\lambda^{(1-\gamma)/2}(1+\log\lambda)^\gamma.
 \tag{22}
\]
By (19), \(\min(\sqrt\lambda,\eta^{-1/d})\ge c\lambda^{\alpha/[22(d-1)]}\) for \(\eta>0\); the exponent on this lower bound is strictly larger than \((1-\gamma)/2\) by the selected \(\alpha\). Comparing (22) to (5), (10) gives a strict improvement from discarding the other components and dilating \(K\), uniformly for all fragmented unions with \(e\le\rho\) at sufficiently large \(\lambda\). The infimum and exact attainment argument of Theorem 2 applies unchanged. This proves (18).


## 4. Planar Pólya inputs and the older conditional assertions

Theorem 1.3 of [FL26] explicitly makes its full-positive-\(\gamma\) convex convergence theorem in dimension \(d\ge3\) conditional on the sharp Riesz mean of exponent \(1/2\) in dimension \(d-1\). Theorem 1.4 makes its full-positive-\(\gamma\) union convergence theorem conditional on Pólya's counting inequality in dimension \(d\); the equivalence of that Pólya inequality with \(\gamma_d^\#=0\) is stated in their §2.

Since [FL26] appeared in April 2026, Quanyu Tang and Zuoqin Wang have announced the relevant sharp planar results in *Strict Dirichlet Pólya Inequality for Simply Connected Planar Domains*, arXiv:2610.13139, and *Strict Neumann Pólya Inequality for Simply Connected Planar Lipschitz Domains*, arXiv:2612.14211. Their stated domains include all bounded convex planar domains, which are simply connected and Lipschitz. For Dirichlet the strict eigenvalue inequality implies the non-strict counting bound; for Neumann the strict positive-index inequality, with the zero eigenvalue included in the counting function, likewise gives the desired non-strict bound. Integrating the counting inequality with the elementary positive kernel \(\beta(\lambda-t)^{\beta-1}\) for \(\beta>0\) gives the Riesz inequality at exponent \(\beta\). The semiclassical coefficient follows by the beta integral. In particular \(\beta=1/2\) supplies the exact lower-dimensional hypothesis of [FL26] Theorem 1.3 in \(d=3\).

Consequently, conditional on the announced Tang–Wang theorems as stated, the source's all-positive-exponent assertions are unlocked for disjoint unions of convex planar domains and for single convex three-dimensional domains, with both boundary conditions. Our Theorem 1 further gives the quantitative finite-frequency union stability for all \(\gamma>0\) in the plane under the same input. This is a consequence of the new planar results and the explicitly stated [FL26] reduction, not a new Pólya proof. Theorems 1–2 in their unconditional supercritical scope require neither of these recent announcements. In particular Theorem 2 holds unconditionally for all \(\gamma\ge1\) because Frank–Larson's strict critical-exponent bound \(\gamma_d^\#<1\) is established above.

## Related recent work and references

Goel [G1,G2] has also announced substantially broader qualitative Dirichlet asymptotic shape theorems over arbitrary finite-volume open sets, without a convex-component assumption: [G1] covers orders at least one, and [G2] extends the qualitative limit to strictly supercritical orders, in particular the range starting at 19/20 in his reported setting. This is broader geometric scope than [FL26] and the present paper. The present distinction concerns explicit finite-frequency fragmentation estimates and eventual *exact* equality of the convex and disjoint-convex optimizations, including the Neumann case, not first qualitative ball-convergence results for Dirichlet spectra.

- [G1] D. Goel, *Fixed-Volume Shapes Minimizing the Sum of the First N Dirichlet Eigenvalues Converge to a Ball as N Grows*, Hexagon 2612.07153v1, https://hexagonmath.org/pdf/2612.07153v1 ; Dec. 2026 v2 DOI 10.5281/zenodo.25597461.
- [G2] D. Goel, *Drums with the Best Tone Averages Become Round, yet in 3D and Higher Ellipsoids Beat the Ball at Almost Every Eigenvalue Sum*, Hexagon 2612.13025v1, https://hexagonmath.org/pdf/2612.13025v1 ; current v3 Dec. 28 record https://zenodo.org/records/25708388 . Proposition 5.1 in the directly read v1 already gives the arbitrarily high energy nonoptimality in all d≥2 and orders 0<γ<2, stronger than the simple eigencluster-splitting statement alone. The v3 record abstract confirms the broader qualitative and nonoptimality claims.

- [FL26] R. L. Frank and S. Larson, *An asymptotic shape optimization problem for Riesz means of Laplacian eigenvalues*, arXiv:2604.18262, https://arxiv.org/pdf/2604.18262 . Theorems 1.1–1.4, 2.1, 3.3, 4.2 and 4.4; §4 gives largest-component convergence and the asymptotics but not the exact eventual identity (13).
- [FL25] R. L. Frank and S. Larson, *Semiclassical inequalities for Dirichlet and Neumann Laplacians on convex domains*, arXiv:2410.04769, https://arxiv.org/pdf/2410.04769 . Theorem 5.2 gives the uniform counting remainder needed at exponent one.
- N. Fusco, F. Maggi and A. Pratelli, *The sharp quantitative isoperimetric inequality*, Ann. Math. 168 (2008), 941–980.
- Q. Tang and Z. Wang, *Strict Dirichlet Pólya Inequality for Simply Connected Planar Domains*, arXiv:2610.13139, https://arxiv.org/abs/2610.13139 .
- Q. Tang and Z. Wang, *Strict Neumann Pólya Inequality for Simply Connected Planar Lipschitz Domains*, arXiv:2612.14211, https://arxiv.org/abs/2612.14211 .

