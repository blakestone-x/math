# The local antipodal mean-chord critical exponent is 3, not 5/2
Two independent internal mathematical/source audits passed, 27 December 2026. Historical priority provisional. No accepted erratum or first-priority assertion.

## Source and exact result

Pavel Exner, Martin Fraas and Evans M. Harrell II, *On the critical exponent in an isoperimetric inequality for chords*, Physics Letters A **368** (2007), 1–6 (publisher listing), arXiv:math-ph/0703020v1 https://arxiv.org/pdf/math-ph/0703020. Direct arXiv physical p6, Theorem 2 Eq(7) states the local critical exponent for arc separation u on a length-L closed planar curve equals (4−cos(2πu/L))/(1−cos(2πu/L)). Thus at u=L/2 their threshold is 5/2, expressly claimed also in the abstract. Their proof uses curvature/angle expansions and a Fourier Hessian, and claims the circle fails to be a local maximum above this value. Direct author publication page https://people.fjfi.cvut.cz/exnerpav/papers.html lists the paper and earlier distinct Harrell–Loss addendum, and author's 2007 conference slides reproduce 5/2. The original publisher abstract also confirms this value; the complete published typesetting was not independently retrievable here. A targeted search for a later correction located the 2007 paper itself correcting earlier 2006 work, not a later repair of its own threshold. No priority guarantee.

We prove the true strict local threshold at **antipodal arc separation only** is 3: normalize L=2π. Among all arclength-parametrized planar closed curves close to a circle in the tangent uniform norm, modulo rotations, for each fixed 0<p<3 the circle is a strict local maximizer of
```
J_p(Γ) = (1/(2π)) ∫_0^{2π} |Γ(t+π)−Γ(t)|^p dt.
```
More precisely there is an open C^1-tangent neighborhood (also valid for Lipschitz loops with essentially uniformly close tangent) and c_p>0 such that the normalized functional J_p/2^p is ≤1−c_p||h||²_2 where h is the small real angular deviation of the unit tangent from the circular tangent, normalized to mean zero, and ||·||_2 uses normalized dt/(2π). Equality only h=0, i.e. rigid circle. For p>3 a smooth centrally symmetric family converging in every smooth norm to the circle strictly increases J_p, hence the circle is not a local maximum. In fact the circle is a saddle for p>3 because an explicit higher harmonic decreases it when its frequency is sufficiently large. We do not assert the maximality at p=3, global inequality, or an all-arc-separation replacement for Eq(7). In particular choosing any p strictly between 5/2 and 3 gives a neighborhood of strict maximality, directly contradicting the source assertion in its usual smooth local sense.

Connected relevant source: Dietze–Kachmar–Lotoreichik, *Isoperimetric inequalities for inner parallel curves*, J. Spectr. Theory14(2024),1537–1562, arXiv2311.18413, https://arxiv.org/abs/2311.18413 and direct publisher https://ems.press/content/serial-article-files/48797. Their Proposition5.6 and Remark5.7 establish local p<3 / p>3 phase for nearly circular centrally symmetric radial curves for the centroid moment, and Conjecture1.4 asks the global p≤3 moment inequality for closed centroid-zero Lipschitz curves. For centrally symmetric loops in arclength, Γ(t+π)=−Γ(t) after centering, so mean antipodal chord equals 2^p times centroid moment. Thus their central-symmetry local result is material prior and already suggests the discrepancy with the 2007 threshold. Our full local estimate includes all sufficiently near closed planar loops, without symmetry or radial graph assumption. We do not claim to solve DKL global conjecture.

## 1. Exact tangent-angle Fourier expansion

Identify R² with C and normalize period 2π. The unit tangent of the reference circle is e^{it}. By rigid rotation of a sufficiently tangent-uniform-close curve Γ, write
```
Γ'(t) = e^{it} exp(i h(t)),   h real 2π-periodic, ||h||∞ small, ∫h=0.
```
The small real lift exists by principal argument since tangent ratio stays close to 1. Subtract its mean by rotation, preserving the model and smallness up to factor 2. For Lipschitz loops use the a.e. derivative and essential sup. Periodic closure is exact:
```
E[e^{it}e^{ih(t)}] = 0,
```
where E denotes normalized integration. Expanding exp(i h)=1+i h+O(h²) pointwise gives |h_{−1}|≤C E h² for h_n=E h(t)e^(−int), since E e^{it}=0. Real h gives |h_1|=|h_{−1}|. In particular these forbidden linear modes have squared sum O(||h||∞²||h||²_2), using ||h||_2≤||h||∞. No assumption that closure is only first-order or that arbitrary angle directions are exactly admissible.

At centered chord parameter t, define
```
H g(t) = (1/2) ∫_{−π/2}^{π/2} e^{iv} g(t+v) dv .
```
Then the normalized chord is e^{it} H(e^{ih})(t). Hence J_p/2^p=E |H(e^{ih})|^p, and H1=1. H is bounded in L² and L∞ by π/2 (integral absolute kernel). Its complex Fourier multipliers are the real numbers
```
c_n = sin((n+1)π/2)/(n+1),   c_{−1}=π/2, c_0=1 .
```
Pointwise Taylor gives H(e^{ih})=1+i Hh−(1/2)H(h²)+r with ||r||_1≤C E|h|³≤C||h||∞||h||²_2. Also ||Hh||_2≤C||h||_2, ||H(h²)||_2≤C||h||∞||h||_2 and ||H(e^{ih})−1||∞≤C||h||∞. Thus the ordinary smooth two-real-variable expansion of |1+z|^p at z=0, valid for any fixed p>0 on |z|≤1/2, yields
```
J_p/2^p = 1 + (p/2)[ −E h² + E |Hh|² + (p−2) E (Im Hh)² ]
             + O_p(||h||∞||h||²_2).
```
Indeed the linear term in iHh vanishes because E Hh=E h is real, while Re E H(h²)=E h². Cubic remainder is controlled by ||H(e^{ih})−1||∞ times its squared L² norm; higher corrections in the quadratic term bounded by C||h||∞||h||²_2 using the bounds above. Constants depend on fixed p only.

By Parseval and h_{−n}=conj h_n, each frequency pair n,−n (n≥1) contributes to the quadratic bracket
```
|h_n|² T_n(p)
T_n(p) = c_n²+c_{−n}²−2 + ((p−2)/2)(c_n−c_{−n})² .
```
To verify the coefficient 1/2: the Fourier amplitude of Im Hh at +n is (c_n−c_{−n})h_n/(2i); both signs together contribute (c_n−c_{−n})² |h_n|²/2. This factor is essential.

For odd n≥3 both c_n and c_{−n} vanish (n±1 nonzero even), so T_n(p)=−2. For even n≥2, c_n and c_{−n} have opposite signs, their squared sum is 2(n²+1)/(n²−1)² and squared difference 4n²/(n²−1)². Therefore
```
T_n(p)= 2 n² (p−(n²−1))/(n²−1)²,   n≥2 even.
```
This is the corrected complete antipodal Hessian spectrum. The n=2 zero occurs precisely p=3; n=4 only p=15, etc.

## 2. Strict local maximum and explicit increasing/decreasing curves

Fix 0<p<3. For every n≥2 the quadratic coefficient is strictly negative. They are uniformly bounded away from zero, since T_n→−2 as n→∞ and the finitely many remaining coefficients strictly negative. Let τ_p>0 satisfy T_n≤−τ_p for every n≥2. The n=1 coefficient is finite, but |h_1|²=O(||h||∞²||h||²_2). Mean-zero h gives E h²=2Σ_{n≥1}|h_n|². Thus for sufficiently small angular deviation the complete expansion gives
```
J_p/2^p − 1 ≤ − (p τ_p/4) ||h||²_2 + C_p||h||∞||h||²_2
           ≤ − c_p ||h||²_2 .
```
Absorbing the negligible n=1 correction in the constant is legitimate. This proves strict local maximum under uniform tangent topology, not merely all individual negative second variations. As translations have no effect, tangent rotation is the only normalization used. Any C²-near smooth arclength loop belongs to this neighborhood.

For any even n≥2, take h(t)=ε cos(nt). Then the exact unit tangent satisfies Γ'(t+π)=−Γ'(t) because h(t+π)=h(t). Its integral over a full period is zero **for every ε**, so the resulting integrated curve is closed, smooth and arclength-parametrized. For small ε it is an embedded strictly convex loop: its tangent angle derivative is 1−n ε sin(nt)>0, and it is C¹-close to the circle (or invoke total turning 2π and monotonicity). It is centrally symmetric up to translation because Γ(t+π)+Γ(t) constant. Here h_n=h_{−n}=ε/2, with all others zero, and
```
J_p/2^p=1+(p/8)T_n(p) ε²+O_p(|ε|³).
```
At n=2, T_2=8(p−3)/9, so J_p/2^p=1+p(p−3) ε²/9+O_p(|ε|³). This increases strictly for p>3. For same p choose any even n with n²−1>p to give strict decrease. Thus circle saddle above3. At p=3 the n2 Hessian vanishes and our proof makes no sign claim.

The 2007 Eq(9) uses a coefficient twice as large in the p−2 term relative to the direct Fourier expansion above at half separation. Independently of localizing its algebraic slip, the explicit corrected Hessian and the uniform strict neighborhood for p∈(5/2,3) rigorously contradict the claimed threshold. No numerical test is needed. The DKL local centrally symmetric result is consistent with the corrected threshold and is explicitly credited.

## 3. Priority and scope
Current live repository exact source ID math-ph/0703020 and Exner Fraas Harrell critical exponent queries returned no matching result, broad mean-chord search returned unrelated critical exponents. Direct authors' current paper list, source abstract and arXiv Eq7 examined, targeted conventional exact correction/title and DKL prior search found no later explicit correction of the 2007 value. Specialty registry completeness is not established. No settled novelty or publication claim. This is the antipodal local theorem only; extending to all arc separations or DKL global moment inequality requires separate mathematics. No physical device or spectral ground-state consequence asserted.