# Uniform optical-clock comparison for the unclipped pulse-side curvature peak

Blake Stone — December 31, 2026. Addendum to the conditional optical return clock large- and moderate-deviation law.

## 1. Scope and theorem

The parent note derives large and moderate deviations for the optical return clock \(V_d=4L H_{z(y)}(d)\) on a compact product chart of the reported vacuum-collapse family of OpenAI (family 390, Part VI). It does not infer exponential equivalence of physical curvature peaks from the linewise bounded comparison in Proposition 20.2. This addendum verifies the needed uniform comparison for the particular unclipped experiment \(P_d(y)=P(e^{-d},\infty)\), with no finite stopping clock, on sufficiently small compact incoming-label charts.

Use the [immutable Part VI primary source](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/Vacuum-gravitational-collapse-VI-Black-hole-formation-and-the-concealment-of-vacuum-singularities-December-30-2026/paper.pdf), in particular its actual sections 19.2.2, 19.9.4, 19.10.2–19.10.4 and 20.1–20.3. All geometric existence and comparison inputs are conditional on these reported results.

**Theorem.** Fix the complementary coordinate of the family in section 20.3, so the early core is common to all \((b,y)\). Fix any interior label of the disk satisfying the source's Proposition 19.23. On some relatively compact neighborhood \(Y\) of that label there are \(M<\infty,d_0<\infty\) for which
\[
 |P(e^{-d},\infty;y)-4L H_{z(y)}(d)|\le M
 \qquad(y\in Y,\ d\ge d_0). \tag{A1}
\]
Here the peak is the log of \(1+|K|\) maximized over all visible events, or either sign separately as in section 20.3, and one may also restrict reception to a fixed sky direction. In particular the exact large- and moderate-deviation laws and real cumulant formula in the parent note apply to this physical pulse-side peak for bounded-positive-density label laws on compact product charts contained in \(Y\). We make no corresponding uniform assertion for finite stopping clocks; the parent note's explicit comparison requirement remains for that experiment.

## 2. Uniform contact gap, with no clock

Write \(h=b-C(y)>0\), and use the source's notation on the handoff slice \(G\): \(q_G\) is depth from the edge on the retained side, \(x\) is the gap strictly exterior to the auxiliary horizon, and
\[
 q_G=x+g_{h,y}(\omega).
\]
Proposition 19.23(1) reports the unique nondegenerate maximum of the opposite gap and strict transverse crossing \(\delta'(b)<0\); part (3) gives continuous dependence of \(C(y)\), and the proposition asserts persistence of these strict margins and the phase tests in high norms with first parameter derivatives. Lemma 19.3 states continuous choices of compact slabs and markings in high finite orders and the corresponding first-parameter-derivative result on compact finite-dimensional parameter blocks with a fixed core. Section 19.9.4 gives precisely such fixed-core parameter families, including the contact and rank conditions. Thus on a sufficiently small compact label neighborhood \(Y\), and after choosing a uniform small \(h_0>0\), the contact gap has a uniform positive lower Hessian bound in directions near its unique minimum, with uniformly bounded upper Hessian, and its minimum increases at a rate bounded above and away from zero as \(h\) increases from zero. Away from a fixed small neighborhood of the moving contact direction it is bounded away from zero uniformly by compactness and uniqueness.

In detail, let \(\omega_{*,y}\) be the direction at \(h=0\), and \(\omega_{h,y}\) the continued minimum, with \(\operatorname{dist}(\omega_{h,y},\omega_{*,y})\le C_1 h\) by the implicit function theorem and the uniform inverse Hessian and first mixed derivative bounds. Taylor's formula and transversality give, near this minimum,
\[
 c_1 h+c_2\operatorname{dist}(\omega,\omega_{h,y})^2
 \le g_{h,y}(\omega)\le
 C_2 h+C_3\operatorname{dist}(\omega,\omega_{h,y})^2.
\]
The distance inequality \((a-b)^2\ge a^2/2-b^2\) absorbs the \(O(h^2)\) error into the \(h\) term after shrinking \(h_0\). The away-from-minimum estimate extends this two-sided comparison over the compact sphere (enlarging the upper constant and reducing the lower). We obtain uniformly in \(y\in Y,0<h\le h_0,\omega\),
\[
 g_{h,y}(\omega)\asymp h+\operatorname{dist}(\omega,\omega_{*,y})^2. \tag{A2}
\]
This is exactly the local gap comparison used in source equation (20.4), now with constants uniform on the shrunken chart.

For the unclipped experiment \(D=\infty\), there is no matching to a clock and no first-arrival time estimate needed. At \(h>0\) the full auxiliary future null infinity is retained (Proposition 19.26, \(\delta\le0\)); positive exterior gap \(x>0\) gives timelike access to every receiving generator, as used explicitly at the beginning of section 20.3.1, and not being in the strict exterior excludes such access. Thus on \(G\), eligibility requires \(q_G\ge c(h+\operatorname{dist}(\omega,\omega_{*,y})^2)\), and a sufficiently large constant multiple is sufficient, with the actual strict gap \(x>0\). This is the source's criterion in section 20.3.2 with \(a=h+e^{-D}=h\). Its constants are uniform by (A2); in particular no family-uniform bounds on the distant infalling clock or optical delay are required.

## 3. Uniform transport to the common core

We justify uniformity in the finite transport step rather than assuming it from the linewise conclusion. The proof of (20.5)–(20.6) in section 20.3.2 uses a finite cover of the compact intervening null horizon by regular charts with temporal functions, depth coordinate \(Q\), and transported angular labels \(\vartheta\). It chooses strict ellipticity/temporality margins, a positive quadratic angular cost and bounded transition derivatives. The compact slab and the high-order metrics and markings are continuous in the parameters by the reported Lemma 19.3; the horizon segments are given by finite geodesic dependence in these charts. At the reference line, shrink the charts slightly so that each needed transition, compact segment, and next-section crossing has margin. By this continuity the same finite collection after transport works uniformly on a sufficiently small neighborhood of parameters and therefore on its compact closure. In particular, the uniform strict convexity of the causal velocity ellipsoids and temporal margin give a single inequality
\[
 Q'\le c_3 Q-c_4|\vartheta'|^2,\qquad c_4>0,
\]
on all those charts, with uniformly bounded constants and depths compared by factors bounded above and below. This is the actual strict differential inequality of section 20.3.2; the coefficients arise from the finite-order metric bounds and the strictly positive angular quadratic form. For the null direction maximizing depth velocity the source also obtains \(Q'=O(Q)\) and angular displacement \(O(Q)\); these are uniform by the same finite-order bounds and tangency. Integration over the fixed finite number of bounded coordinate-time intervals yields necessary angular error \(O(\sqrt q)\) and sufficient transported matching with error \(O(q)\), uniformly.

The map following the generators between \(G\) and section zero is a diffeomorphism varying by \(O(h)\) from its \(h=0\) value at fixed \(y\), uniformly by the same compact finite-parameter derivative control and regular crossings. The \(h=0\) map sends \(\omega_{*,y}\) to \(z(y)\); its bi-Lipschitz bounds are uniform by regularity and compactness. Inserting (A2) into precisely the two transport estimates of section 20.3.2 now proves its equations (20.5)–(20.6) uniformly:
\[
 \text{eligible}\ \Rightarrow\ q\ge c_5(h+\operatorname{dist}(\theta,z(y))^2),
 \qquad
 q\ge C_5(h+\operatorname{dist}(\theta,z(y))^2)\ \Rightarrow\text{eligible},
 \tag{A3}
\]
on a uniform small-depth neighborhood of section zero. Here the sufficient constant is chosen large enough to preserve the strict positive gap after the \(O(q)\) angular errors, exactly as in (20.6). This proves the only finite-slab eligibility input needed for the infinite core argument.

## 4. Uniform infinite core comparison and curvature normalization

The source states at the start of section 20.3 that the early core is common to all \((b,y)\) for the fixed complementary coordinate. The phase, section zero, maps \(F_i\), costs \(b_i\), and all core geometric estimates in sections 20.2 and 20.3.3.1 are therefore shared; only the address \(z(y)\) varies. The bounds (20.1), including the positive lower cost, angular Lipschitz bound and uniformly bounded derivatives, are independent of that address. In section 20.3.3.2 (Proposition 20.3), the infinite propagation proof uses (A3) at section zero, estimates (20.7)–(20.8) in the common core, and summation of geometric series with exponents \(\nu<\mu/2\). Since (A3) is uniform, all constants of that proof can be chosen uniformly in \(y\); the geometric sums and the reduction of the fixed small collar depth \(q_*\) do not depend on the address. In particular its necessary estimate (20.9) and sufficient test (20.10), both at \(D=\infty\), hold uniformly:
\[
 h\lesssim q e^{-B_n(z(y))+O(\sqrt q)}
 \quad\text{if a collar point at depth }q\le q_*\text{ is eligible},
\]
\[
 h\le c_6 e^{-B_n(z(y))}\ \Rightarrow\
 (q_*,z_n(y))\text{ is eligible on section }n,
\]
where \(c_6>0\) is fixed.

Set \(h=e^{-d}\). By the uniform positive lower step cost, replacing \(d\) by \(d+O(1)\) changes \(H_z(d)\) by \(O(1)\) uniformly in \(z,d\). The collar comparison therefore gives uniform upper and lower eligible section bounds around \(L H_{z(y)}(d)\). The remaining near-core steps in section 20.3.4 are shared geometry: every sufficiently deep eligible interior or exterior emission must reach a collar section at logarithmic scale within a bounded difference of its emission logarithmic scale; this uses the common one-way overlap, strict radial lower bound, and the periodic convergence (section 20.2.1). Conversely the compact periodic finite-window signal test reaches every angle at fixed small depth on some section with time within a fixed difference of the emission scale; it transfers to every sufficiently deep common translate, independent of the address. Thus the time cutoff bounds of the proof of Proposition 20.2 are uniform. The periodic curvature upper bound and a recurring signed test event bounded away from zero in the rescaled periodic geometry are shared as well (section 20.3.4, final paragraphs and section 29.2.1). The last eligible translate of the signed test has logarithmic curvature \(4L H_z(d)+O(1)\) in the uniform lower bound, while the upper bound for all eligible events near the singularity is \(4L H_z(d)+O(1)\).

Finally, the source's section 19.10.4.3 explicitly states that on the remaining visible set after excluding the core beyond a fixed large depth, the physical curvature bound is **locally uniform in the news parameters \((b,y)\) at fixed complementary parameter \(s\)**. Choose the depth cutoff common to the preceding estimates. On our smaller compact neighborhood and \(0\le h\le h_0\), a finite local cover gives a single bound there. This is the potentially noncompact outside-core part of the comparison; it does not follow merely from local metric convergence and is supplied by the cited specific source statement. Because \(H_z(d)\asymp d\) uniformly, this bounded outside contribution cannot alter the large-\(d\) upper or lower log-peak comparison. Taking \(d_0\) large enough that \(e^{-d_0}\le h_0\) and the common deep tests apply proves (A1).

All receiving directions enter only through the strict-exterior eligibility test and the source's push-up access to every generator, so the same proof includes the whole visible region, with either sign or \(|K|\), and any fixed direction. This reasoning deliberately omits the finite-clock part of Proposition 20.2, in which additional uniform calibration of the varying distant clocks would be required.

## 5. Consequence

Choose the parent note's compact interior product chart inside the local neighborhood \(Y\), possible at any nonexceptional label by Lemma 20.15 and the contact address local diffeomorphism. With its sampling law the deterministic bound (A1) gives exponential equivalence at both deviation scales and changes a fixed-\(\theta\) logarithmic moment generating function by at most \(|\theta|M\). The parent note's exact rate, pressure root, and moderate law are therefore valid for the actual unclipped pulse-side calibrated peak on that family. The result is conditional on the reported family and its geometric inputs; it is not a claim about generic vacuum collapse, actual astronomical measurements, or arbitrary absolutely continuous sampling. No new general Gibbs or inverse-process theorem is claimed.
