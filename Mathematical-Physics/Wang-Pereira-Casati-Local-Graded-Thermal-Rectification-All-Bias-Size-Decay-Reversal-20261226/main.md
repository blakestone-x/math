# Sharp finite-size rectification decay and a temperature-driven direction reversal in the graded local-conduction model

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `e552d8e24a6b5abfa5c636153f53b055e87531822c5028ead522ad74d334ebba`. No external peer review or settled priority.

Independently internally audited mathematical result, 26 Dec 2026. Primary J. Wang, E. Pereira, G. Casati, *Thermal rectification in graded materials*, Phys. Rev. E 86 (2012) 010101(R), DOI10.1103/PhysRevE.86.010101, arXiv:1207.1169. Their exact local conduction ansatz Eq(3) for graded systems is analyzed perturbatively for small temperature gradients in Eqs(6)–(8); they also report microscopic collision-model simulation in Fig4 with rectification apparently independent of system size over finite tested sizes. We analyze Eq(3) as a **mathematical steady constitutive law**, for arbitrary fixed positive endpoint temperatures. The result gives exact vanishing rates and all-bias leading coefficients, plus thermal-bias direction reversal even for a fixed monotone grade. It is not a theorem about their underlying microscopic bar-and-bullet dynamics, not a refutation of their finite-size observations, and not a claim about real hardware. It shows that persistent macroscopic rectification cannot follow from the separable local ansatz alone under the stated boundedness hypotheses. Prior separability no-go in continuum is established by D. B. Go, M. Sen, *On the Condition for Thermal Rectification Using Bulk Materials*, J. Heat Transfer 132 (2010) 124502, DOI10.1115/1.4002286. Earlier Pereira, *Sufficient conditions for thermal rectification in graded materials*, Phys. Rev. E83 (2011)031106, arXiv1101.4590, already discusses coexistence of normal conductivity and non-decaying rectification in the small-gradient related local model; original Wang et al Eq(8) implies inverse-square size behavior in its small-bias approximation for bounded smooth fixed profiles. All these are credited explicitly. Distinct contribution is exact discrete all-bias estimates, complete leading formula with sharp rates, and sign reversal construction.

## 1. Model and main theorem

Use n bonds and n+1 site temperatures \(T_0,\ldots,T_n\), with fixed endpoints \(T_L,T_R\in[a,b]\subset(0,\infty)\), \(T_L\ne T_R\). Positive site material coefficients \(C_i\in[c_0,c_1]\), \(c_0>0\), may depend on n. Let f be a positive \(C^2\) function on [a,b] (the source is \(f(T)=T^\alpha\), specifically \(\alpha=1/2\) for their collision model). The exact source Eq(3) law in this notation says the steady current F is constant across every bond:
\[
 F=\frac{C_i f(T_i)+C_{i+1}f(T_{i+1})}{2}(T_i-T_{i+1}),\quad 0\le i<n.
\]
We restrict to physical positive steady states. Such states exist with all temperatures in [a,b], and every positive solution is monotone between its endpoint temperatures (since each bond conductance is positive). Under the uniform bounds above, for all sufficiently large n the solution is unique. Define scaled signed current \(J_n=nF\). Define \(J_n^+\) with hot left \(T_H\), cold right \(T_C<T_H\), and \(J_n^-\) with interchanged ends, without rearranging coefficients. The source relative rectification is
\[
 \mathfrak r_n=\frac{J_n^++J_n^-}{-J_n^-}.
\]
This equals (K−K')/K' using source conductivities K=J_n^+/(T_H−T_C), K'=−J_n^-/(T_H−T_C).

With constants depending only on the fixed temperatures, positive uniform coefficient bounds and f,
\[
 |\mathfrak r_n|\le \frac{C(1+\operatorname{TV}(C_i))}{n^2},
 \qquad \operatorname{TV}(C_i)=\sum_{i=0}^{n-1}|C_{i+1}-C_i|.
 \tag{1}
\]
Thus arbitrary bounded positive arrays have O(1/n) rectification, uniformly bounded total variation gives O(1/n²), and both orders are sharp (specific examples below). These conclusions require no smooth profile or small total temperature bias.

For a fixed positive \(C\in C^1[0,1]\), \(C_i=C(i/n)\), let
\[
 \Phi(t)=\int^t f(s)\,ds,\quad H=\Phi(T_H)-\Phi(T_C)>0,\quad
 R=\int_0^1 C(x)^{-1}dx,\quad J=H/R,
\]
and \(r(x)=\int_0^x C^{-1}\). Let the forward and reverse continuum temperature profiles be
\[
 \Phi(T_+(x))=\Phi(T_H)-Jr(x),\quad
 \Phi(T_-(x))=\Phi(T_C)+Jr(x).
\]
Then exact finite-bias asymptotic coefficient
\[
 \lim_{n\to\infty} n^2\mathfrak r_n=
 \frac{1}{JR}\int_0^1\left[
 \frac{J^3}{12 C^3}
 \left(\frac{f''(T_+)}{f(T_+)^3}-\frac{f''(T_-)}{f(T_-)^3}\right)
 -\frac{J^2 C'}{4 C^3}
 \left(\frac{f'(T_+)}{f(T_+)^2}+\frac{f'(T_-)}{f(T_-)^2}\right)
 \right]dx .
 \tag{2}
\]
For \(f(t)=t^\alpha,\alpha>0\) this has a simple sign criterion for monotone grades. If C decreases (so low-bias forward current is larger) and \(\alpha\ge1\), the coefficient is positive for every nonconstant grade and every fixed positive bias. For \(0<\alpha<1\), define \(\Phi(t)=t^{\alpha+1}/(\alpha+1)\) and ratio \(z=(T_H/T_C)^{\alpha+1}\). If
\[
 \frac{4z}{(z+1)^2}\ge \frac{2(1-\alpha)}{\alpha+5},
 \tag{3}
\]
the sign remains strictly positive for every nonconstant decreasing \(C\in C^1\). If the opposite strict inequality holds, there exist smooth nonconstant monotone decreasing positive profiles with *negative* coefficient, at any chosen distinct positive endpoint material coefficients. For each such fixed profile the usual small-temperature-bias direction is positive while the selected large-bias direction is negative, for all sufficiently large n in each comparison. This is genuine direction reversal **of a vanishing discrete rectification effect**, not a macroscopic diode with nonzero limiting rectification. Source exponent \(\alpha=1/2\): reversal is possible whenever \(T_H/T_C>(10+\sqrt{99})^{2/3}\) (e.g. 9). Reverse the material profile for the symmetric sign statements. If C constant, rectification exactly zero by spatial reversal. No claim for α≤0 beyond formula (2).

## 2. Existence, bounds and uniqueness without small total bias

Fix endpoint temperatures. For a candidate vector of interior temperatures in the compact cube [min ends,max ends], freeze positive bond conductances \(g_i=(C_i f(T_i)+C_{i+1}f(T_{i+1}))/2\). The resulting linear resistor chain with frozen conductances has unique monotone solution given by reciprocal-conductance cumulative interpolation between the ends. As a function of the candidate vector it is continuous, maps cube to itself, and Brouwer gives a fixed point solving the nonlinear law. Positivity of conductances makes all successive drops have the sign of F; if endpoints differ, F has their difference sign and all temperatures lie between ends. This also rules out any other physical positive solution outside that interval.

Write \(d_i=T_i-T_{i+1}\), \(D=T_L-T_R\) signed. Because each actual \(g_i\) is uniformly bounded above and away from zero,
\[
 D=F\sum_i g_i^{-1},\qquad
 |F|\le C/n,\quad |F|\ge c/n,\quad \max_i |d_i|\le C/n.
 \tag{4}
\]
Constants uniform over all allowed C arrays and fixed endpoints (and both orientations).

For large n uniqueness follows from local monotonicity. The function \(G_i(x,y)=\frac12(C_i f(x)+C_{i+1}f(y))(x-y)\) has positive partial derivative in x and negative derivative in y whenever |x−y|≤ε_0, uniformly over coefficient bounds and x,y∈[a,b], by positivity and bounded f'. For large n every solution's adjacent differences satisfy this bound. Given two solutions A,B, if \(F_A>F_B\), equality of initial temperatures implies \(T^A_1<T^B_1\) by the strictly decreasing second partial. Inductively if \(T_i^A\le T_i^B\) but \(T_{i+1}^A\ge T_{i+1}^B\), the straight line segment between the two pairs stays in |x−y|≤ε_0 (convex strip) and within temperature interval. Integrating the two partial derivative signs gives \(F_A\le F_B\), contradiction. Therefore \(T_{i+1}^A<T_{i+1}^B\) for every i, violating equal terminal temperatures. Interchange A,B excludes unequal fluxes. If fluxes equal, comparing next temperatures at fixed current site by same strict derivative gives equality successively. This proves uniqueness for sufficiently large n; no uniqueness assumption for small n is needed.

## 3. Exact discrete Kirchhoff calculation and uniform no-go

Let \(\bar C_i=(C_i+C_{i+1})/2\), \(e_i=(C_i-C_{i+1})/[2(C_i+C_{i+1})]\). Divide exact flux by \(\bar C_i\):
\[
 \frac F{\bar C_i}=\frac{f(T_i)+f(T_{i+1})}{2}d_i
       +e_i\big(f(T_i)-f(T_{i+1})\big)d_i .
\]
The signed trapezoid error
\[
 Q_i=\frac{f(T_i)+f(T_{i+1})}{2}d_i-\big(\Phi(T_i)-\Phi(T_{i+1})\big)
\]
satisfies \(|Q_i|\le\|f''\|_\infty |d_i|^3/12\), and more precisely \(Q_i=f''(T_i)d_i^3/12+o(|d_i|^3)\) uniformly as d→0 by uniform continuity of f''. The correction from unequal neighboring coefficients is bounded by \(C|C_i-C_{i+1}|d_i^2\). Define
\[
 R_n=\frac1n\sum_i\bar C_i^{-1},\qquad
 E_n=\sum_i[Q_i+e_i(f(T_i)-f(T_{i+1}))d_i].
\]
Summation telescopes exactly:
\[
 J_n R_n=\Phi(T_L)-\Phi(T_R)+E_n,\qquad
 |E_n|\le C\frac{1+\operatorname{TV}(C_i)}{n^2}.
 \tag{5}
\]
This follows directly from (4). \(R_n\in[1/c_1,1/c_0]\) and is same in both bias orientations. Add the two (5) identities, their endpoint terms cancel. Divide by −\(J_n^-\), bounded away from0 by (4). This proves (1) for every n and every physical solution, not just unique large n. The known continuum separability result is recovered as limit: no nonzero large-n rectification possible under bounded C, f on a fixed temperature interval. The sharper no-go for discrete laws with rough or smooth grading is the point of (1).

## 4. Exact smooth-grade second-order coefficient

Now \(C_i=C(i/n)\) with \(C\in C^1\). TV bounded; R_n→R; equation (5) gives signed \(J_n\to J_\pm=\pm J\). Apply the same telescoping identity to every prefix of bonds. The error is uniformly O(1/n²) because the absolute sum is bounded by the same estimate. Uniform Riemann sums give
\[
 \max_{0\le i\le n}|\Phi(T_i)-(\Phi(T_L)-J_\pm r(i/n))|\to0 .
\]
Strict positivity of f ensures uniform inverse continuity, so temperatures converge uniformly on the grid to T_±. The flux equation implies
\[
 \max_{i<n}\left|n d_i-\frac{J_\pm}{C(i/n)f(T_\pm(i/n))}\right|\to0
\]
because each conductance tends uniformly to that local value and nF→J_±. Uniform difference quotient \(n(C_i-C_{i+1})\to -C'(i/n)\). By §3 trapezoid expansion,
\[
 n^3[Q_i+e_i(f(T_i)-f(T_{i+1}))d_i]
 =
 \frac{J_\pm^3 f''(T_\pm(i/n))}{12 C(i/n)^3f(T_\pm(i/n))^3}
 -
 \frac{J_\pm^2 C'(i/n) f'(T_\pm(i/n))}{4 C(i/n)^3f(T_\pm(i/n))^2}
 +o(1)
\]
uniform i, since \(f(T_i)-f(T_{i+1})=f'(T_i)d_i+O(d_i^2)\). Summing yields the obvious Riemann integral limit of n²E_n in each direction. In (5), endpoint terms cancel exactly on addition (so no expansion of R_n beyond convergence is necessary). Divide by \((-J_n^-)R_n\to JR\); this is formula (2).

In particular for fixed nonconstant monotone profile and smooth f with \(f'(T_0)\ne0\), when the hot/cold temperatures approach common \(T_0\) with small difference D>0, the numerator in the integral (2) is
\[
 -\frac{J^2 f'(T_0)}{2f(T_0)^2}\int_0^1\frac{C'}{C^3}\,dx+o(J^2)
 =\frac{J^2 f'(T_0)}{4f(T_0)^2}(C(1)^{-2}-C(0)^{-2})+o(J^2).
\]
The trapezoid term is O(J³), and the temperature-dependent correction tends uniformly to its common limit. Thus coefficient sign at small bias is positive for f increasing and C decreasing, matching source Eq8. Since the displayed endpoint difference is nonzero, the O(n^-2) order is sharp in bounded-TV arrays. We do not claim first discovery of the low-bias sign or its order.

## 5. All-bias sign analysis and explicit reversal

Fix f(t)=t^\alpha, α>0, \(\Phi(t)=t^{\alpha+1}/(\alpha+1)\). Use normalized resistance coordinate \(u=r(x)/R\in[0,1]\), so \(dx=R C\,du\). Let \(K=\Phi(T_H), L=\Phi(T_C), H=K-L=JR\), and define
\[
 A_+(u)=K-Hu,\quad A_-(u)=L+Hu,\quad
 h(u)=A_+(u)^{-1}+A_-(u)^{-1},\quad
 g(u)=C(x(u))^{-2}.
\]
Then h is positive, symmetric about 1/2, with equal endpoint value \(h_0=1/K+1/L\) and strict minimum \(h_{\min}=4/(K+L)\) at1/2. Its derivative is \(H(A_+^{-2}-A_-^{-2})\). The f derivative ratios in (2) are
\[
 f''(T_\pm)/f(T_\pm)^3=\frac{\alpha(\alpha-1)}{(\alpha+1)^2} A_\pm^{-2},\qquad
 f'(T_\pm)/f(T_\pm)^2=\frac{\alpha}{\alpha+1} A_\pm^{-1}.
\]
Also \(C^{-3}dx=R g\,du\), \(C'C^{-3}dx=-\frac12 dg\). Consequently the integral numerator of (2), denoted \(\mathcal E\), becomes
\[
 \mathcal E=\frac{J^2\alpha}{\alpha+1}
 \left[\frac{\alpha-1}{12(\alpha+1)}\int_0^1 gh'\,du+
            \frac18\int_0^1 g'h\,du\right].
 \tag{6}
\]
Integration by parts yields the equivalent
\[
 \mathcal E=\frac{J^2\alpha}{\alpha+1}
 [\,a_\alpha h_0(g(1)-g(0))+b_\alpha\int_0^1 g'h\,du\,],
\quad
 a_\alpha=\frac{\alpha-1}{12(\alpha+1)},\quad
 b_\alpha=\frac{\alpha+5}{24(\alpha+1)}>0 .
 \tag{7}
\]
For decreasing nonconstant C, g nondecreasing nonconstant, and \(\int gh'=\int g'(h_0-h)\ge0\). Therefore α≥1 gives strict positive via (6). For 0<α<1, (7) shows positivity iff the g'-weighted average \(h/h_0\) is larger than \(-a_\alpha/b_\alpha=2(1-\alpha)/(\alpha+5)\); negative iff smaller, equality iff coefficient zero. This is the full sign criterion at order n^-2 for monotone smooth profiles. Since g' is continuous nonnegative and positive on some open interval, its weighted average is strictly larger than \(h_{\min}/h_0\). This ratio is \(4KL/(K+L)^2=4z/(z+1)^2\) for \(z=K/L\). Hence (3) suffices for strictly positive coefficient for all such profiles, including equality in (3).

Conversely if that ratio is strictly smaller than threshold, choose any smooth g>0 with fixed endpoints g0<g1, g' nonnegative, positive and supported in a sufficiently small neighborhood of u=1/2 where \(h/h_0\) strictly below threshold. For instance any nonnegative smooth compactly supported bump scaled to integrate g1−g0, then g its cumulative integral. Such a g corresponds to an actual fixed smooth physical material profile: put \(c(u)=g(u)^{-1/2}\), \(x(u)=\int_0^u c(v)dv/\int_0^1 c(v)dv\), then \(C(x)=c(u(x))\). The map is strictly increasing smooth diffeomorphism of [0,1], C positive nonincreasing with specified endpoints, and indeed \(r(x(u))/R=u\). The weighted criterion in (7) is negative. For the same fixed physical C (equivalently same g, which is temperature-independent), as T_H/T_C↓1 the h ratio→1 uniformly, exceeding the threshold, so small fixed positive bias gives a positive coefficient. Formula (2) implies corresponding opposite signs of actual discrete rectification for all sufficiently large n at those two chosen biases. Continuity of steady currents as a function of end temperatures under unique large-n solutions (compactness and uniqueness) also implies a reversal threshold somewhere between, but no exact finite-n location or uniqueness of threshold asserted.

For α=1/2 threshold equals 2/11 and z=(T_H/T_C)^{3/2}. The strict reversal condition simplifies to z²−20z+1>0, i.e. z>10+\sqrt{99}. At T_C=1,T_H=9, z=27 gives \(h_{\min}/h_0=108/784=27/196<2/11\). This explicit example makes reversal possible with any chosen coefficient contrast, however the magnitude still vanishes as n^-2. It does not refute any small-bias prediction or constitute measured diode performance.

## 6. Sharpness of the O(1/n) order under non-smooth bounded grading

To show that the weaker order for arbitrary bounded arrays cannot be improved, sample a fixed periodic sequence with period3: \(C_i=(1,2,4)\) cyclically. More generally any fixed positive period, with bonds wrapping at the period boundary. Let
\[
 r_*=\text{period mean of } 2/(C_i+C_{i+1}),\quad
 d_*=\text{period mean of }2(C_i-C_{i+1})/(C_i+C_{i+1})^3.
\]
Here \(r_*>0\) and \(d_*=(2/3)(-1/27-1/108+3/125)\ne0\) (strictly negative). Uniform constants in (4),(5) give signed \(J_n\to \pm J_*= \pm H/r_*\), with H as in §1. Prefix resistance sums divided by n converge uniformly to \(r_* x\) by bounded periodic partial-sum remainder. Prefix total error O(1/n) as above. Thus the temperatures converge uniformly to profiles \(\Phi(T_{*,+}(x))=K-Hx,\ \Phi(T_{*,-}(x))=L+Hx\). At each bond \(g_i=\bar C_i f(T_i)+O(1/n)\), giving \(d_i=F/(\bar C_i f(T_i))+O(1/n^2)\) uniformly. Hence
\[
 Q_i+e_i(f(T_i)-f(T_{i+1}))d_i
 = F^2\frac{2(C_i-C_{i+1})}{(C_i+C_{i+1})^3}\frac{f'(T_i)}{f(T_i)^2}
 +O(n^{-3}).
\]
Trapezoid error O(n^-3), and bounded f derivatives suffice for the remaining approximation. Averaging the periodic coefficients against the uniformly converging continuous profile (split into complete periods or use bounded partial sums) therefore yields
\[
 n E_n^\pm\to J_*^2 d_*\int_0^1 f'(T_{*,\pm}(x))/f(T_{*,\pm}(x))^2\, dx.
\]
Both integrals equal each other by reflection \(T_{*,-}(x)=T_{*,+}(1-x)\). If f strictly increasing with f'>0 on endpoint interval, this common integral is positive. Adding (5) and dividing by \((-J_n^-)R_n\to J_*r_*\) gives
\[
 n\mathfrak r_n\longrightarrow
 \frac{2J_*d_*}{r_*}\int_0^1 f'(T_{*,+})/f(T_{*,+})^2\,dx\ne0.
\]
Thus arbitrary bounded material arrays can have true order1/n rectification even at fixed finite bias, and cannot enjoy the bounded-TV order1/n² uniformly. The cyclic array is not a monotone grade; its relevance is sharpness of universal bounded-array theorem (1).

## 7. Interpretation and prior gate

Persistent size-independent rectification in the source finite microscopic simulations cannot be extrapolated from the bounded separable local constitutive Eq(3) with fixed smooth grading and endpoint temperatures: that exact discrete law enforces \(O(n^{-2})\) decay and the continuum separable limit has zero rectification, as established earlier in the bulk literature. This does not show that simulations are wrong; microscopic effects, nonseparable local law, correlations, nonlocal transport or size-dependent material contrast can violate the ansatz assumptions. Our controlled model isolates the limitation and gives a temperature-bias sign diagnostic and exact leading coefficient, not a device design or experimental verification.

Direct primary arXiv1207.1169 Eq3, Eq8 and Fig4 statements verified. Exact source internal repo ID and note search zero before investment. Primary prior Go–Sen 2010 DOI10.1115/1.4002286 continuum nonseparability criterion and Pereira2011 arXiv1101.4590 nondecaying versus normal transport small-gradient analysis credited. Conventional current exact author/size-dependence/finite-bias queries found those and relevant thermal chain work, no exact all-bias discrete coefficient and monotone-grade high-bias sign reversal theorem identified. Priority provisional and independent cold verification required. No external repository write or outreach.