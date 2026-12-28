# The signed q-metallic coefficients are eventually strictly log-concave for every metallic index n≥2

Internally audited mathematical manuscript, 28 December 2026. Analytic proof uniform for n≥100, exact finite integer Rouché certificate for 2≤n≤99; no numerical approximation used as proof.

## 1. Source, theorem, and attribution

Emmanuel Pedon, *Analytical properties of q-metallic numbers*, current final preprint arXiv:2604.19898v2 (27 Oct 2026, to appear in Arnold Math J.), https://arxiv.org/abs/2604.19898v2 and https://arxiv.org/pdf/2604.19898v2. In §7 p.32, displayed (7.1)–(7.2), he extends the formal notions of log-convexity/concavity to signed real sequences by their basic three-term inequalities. Proposition 7.2 gives eventual log-convexity for the q-golden ratio n=1 from the known RNA sequence. For n≥2 the source explicitly reports inability to prove a result even though experiments for 2≤n≤100 mostly show eventual log-concavity; n=19 was exceptional through coefficient index 10000. The exact text is rendered current PDF lines 2825–2837. This is the source's explicit empirical open direction, not a numbered conjecture. His §5 establishes singularity-analysis estimates (Theorem5.2) and identifies dominant singularities explicitly only n≤3 (Lemma5.1). We credit both and do not claim those estimates new.

Write φ_n=(n+√(n²+4))/2 and let Φ_n(q)=[φ_n]_q=Σ_{l≥0}κ_l(φ_n) q^l be its source q-deformation. In the exact source notation
```
Φ_n(q) = [R_n(q)+sqrt(P_n(q))]/(2q),
R_n(q)=q[n]_q+(1+q^n)(q−1),
P_n(q)=R_n(q)^2+4q=(1−q+q²) Q_n(q).
```
Here [n]_q=Σ_{j=0}^{n−1}q^j and the analytic square root is chosen with constant coefficient 1 so the apparent pole at 0 is removable.

**Theorem.** For every integer n≥2 the polynomial P_n has precisely two roots of smallest modulus, each simple and nonreal, conjugates ζ_n and conjugate ζ_n. Their modulus ρ_n lies in (0,1). Consequently for each n≥2 there exists l_0(n) such that
```
κ_l(φ_n)^2 > κ_{l−1}(φ_n)κ_{l+1}(φ_n)  for every l≥l_0(n).
```
This is exactly the strict version of source signed log-concavity (7.2), not the log-concavity of absolute values. No uniform-in-n coefficient-index cutoff or claim of all-l inequality. It resolves the source's exceptional n=19 as well.

As a further asymptotic root corollary for n→∞,
```
n(1−ρ_n) = log(4n/√3) − log log(4n/√3) + o(1).
```
For the lower-half-plane dominant root ζ_n, arg ζ_n=−π/3−φ_phase(n)/n+o(1/n), where φ_phase(n) is the representative in (−π,π) of −π/2−πn/3. These corollaries do not claim the q-Hurwitz lower-bound conjecture is new: Etingof–Ovsienko arXiv:2608.06761v1 already proves the general real-radius lower bound, and Ren's 2022 earlier metallic paper has a 2023 corrigendum. Our result concerns exact dominant pair structure, radius asymptotic and the signed coefficient inequalities.

## 2. Sparse root transformation

For any complex y, set q=−y², N=2n, σ=(-1)^n, and define
```
A(y)=y²+y+1,    B(y)=y²−y+1,
F_n(y)=σ y^N A(y)+ B(y).
```
Multiply R_n by (1−q) using the finite geometric sum:
```
(1−q)R_n(q)=−q²+3q−1−q^n(q²−q+1).
```
Substituting q=−y², one obtains the exact polynomial identities
```
(1+y²)[R_n(−y²)+2y] = −B(y) F_n(y),
(1+y²)[R_n(−y²)−2y] = −A(y) F_n(−y).
```
In fact A(y)B(y)=y^4+y²+1=1−q+q². Multiplying gives
```
(1+y²)^2 Q_n(−y²) = F_n(y) F_n(−y).
```
All roots of A,B,1+y² are on the unit circle, and for any |y|<1 the product identity gives a bijection between Q_n roots q of modulus <1 and F_n roots y of modulus <1, with q=−y². Indeed y≠0, so each q has two opposite square roots of −q. Both y and −y cannot be F_n roots inside the open disk: subtract F_n(y)−F_n(−y)=2y(σ y^N−1), and |y|<1 precludes σ y^N=1. Multiplicities are preserved because the map has nonzero derivative and the other factor is nonzero. Thus the claimed smallest-modulus conjugate-pair property of P_n follows from the analogous property of F_n inside the unit disk, provided the latter pair is not on the real or imaginary axis. We now prove it.

## 3. All n≥100: exact local holomorphic contraction, with uniform constants

Set N=2n≥200, y_0=e^{iπ/3}, y_1=conjugate y_0, L=log(2N/√3). Let φ be the principal argument of σ y_0^N/i, so
```
φ ≡ −π/2−πn/3 mod 2π,
φ ∈ {±π/6, ±π/2, ±5π/6}.
```
For complex s near 0, define
```
h(s)= [tanh(s/2)/(s/2)] · [tanh(iπ/3−s/2)/(i√3)],   h(0)=1.
```
It is analytic and nonvanishing for |s|≤0.15, hence has analytic logarithm H(s)=log h(s) with H(0)=0. Indeed the potential zeros/poles of these two tanh terms (apart from the removable first zero) are at distance ≥π/3 from s=0. Its derivative is
```
H'(s)= 1/sinh(s)−1/s −1/sinh(2iπ/3−s).
```
The first term difference at s=0 is understood by continuity. On |s|≤0.15, the series gives |sinh s−s|≤0.168|s|³, and |sinh s|≥0.996|s|. Hence the modulus of the first two terms combined is at most 0.026. The third denominator has modulus at least √3/2−0.15 cosh(0.15)>0.714 (since the modulus of cosh(a+ib) is at most cosh a for real a,b). So
```
|H'(s)|<1.5,   |H(s)|≤1.5 |s|    for |s|≤0.15.       (3.1)
```
All decimals in these strict bounding constants are exact terminating rationals and can be verified by the Taylor series with geometric tail bound.

Now write y=y_0 exp(−z/N). Factor the ratio:
```
B(y)/A(y)
 = (y−y_0)/(y+y_0) · (y−y_1)/(y+y_1)
 = −tanh(z/(2N)) tanh(iπ/3−z/(2N))
 = −i√3 z h(z/N)/(2N).
```
Therefore F_n(y)=0 in this local parameterization is equivalent to
```
z e^z h(z/N)=exp(L+iφ).
```
For Re z>0 and |z/N|≤0.15, using the principal logarithm Log z on the right half-plane, this is equivalent to
```
z + Log z + H(z/N)=L+iφ+2π i k,   k∈Z.             (3.2)
```
We construct a solution z_0 to the k=0 equation. Let c=L−log L+iφ, take the closed complex disk |z−c|≤1.5. The following elementary inequalities hold for every N≥200:
```
5.4<L;        L/N<5.5/200;       (L+1.5)/N<7/200;
L−log L>3.7; |c|≤L;
|Log(c)−log L|<0.73.
```
For the first bounds evaluate L at N=200 (5.4<L(200)<5.5), then note L/N and (L+1.5)/N decreasing. The inequality for |c| follows from 2L log L−(log L)²> (5π/6)² at L≥5.4, with increasing left side. For the last inequality, log(L/|c|) is between zero and log[L/(L−log L)]≤log[5.4/(5.4−log5.4)]<0.375, and |arg c|≤arctan[(5π/6)/3.7]<0.617; combine as sqrt(0.375²+0.617²)<0.73.

The fixed-point map T(z)=L+iφ−Log z−H(z/N) on this disk has derivative bounded by 1/2.2+1.5/200<0.463 since Re z>2.2 and |z|/N≤(L+1.5)/N<0.035. At the center,
```
|T(c)−c| ≤ |log L−Log c|+|H(c/N)| <0.73+1.5·5.5/200 <0.772.
```
Thus |T(z)−c|<0.772+0.463·1.5<1.5 throughout; Banach's contraction theorem gives the unique fixed point z_0 in the disk, with Re z_0>2.2. Write x_0=Re z_0, v_0=Im z_0. From (3.2),
```
x_0=L−log|z_0|−Re H(z_0/N) ≤L−log2.2+1.5·7/200 <L−0.73.
```
Since arg z_0 has the same sign as v_0, imaginary parts imply |v_0|≤|φ|+1.5·7/200<2.68. Consequently |z_0|²<(L−0.73)²+2.68²<L² for L≥5.4. Now the real equation improves lower bound
```
x_0≥ L−log L−1.5L/N>3.7−0.04125>3.65.
```
So y_* = y_0 exp(−z_0/N) is a root of F_n strictly inside the unit circle. It and its conjugate are nonreal and have nonzero real parts because |z_0|/N<L/N<0.0275, so y_* is near y_0 (which lies away from either axis).

### Excluding every other root of equal or smaller modulus

Let y be any F_n root with |y|≤|y_*|<1. It has A(y)≠0. Then
```
|B(y)/A(y)|=|y|^N≤|y_*|^N
           =√3 |z_0 h(z_0/N)|/(2N)
           ≤(√3/(2N)) L exp(1.5L/N).
```
Of the two numerator roots y_0,y_1 choose the closer; by reality of F_n coefficients, replacing y by its conjugate if needed reduces to y closer to y_0. Then |y−y_1|≥|y_0−y_1|/2=√3/2, while |A(y)|=|y+y_0||y+y_1|≤4. Hence
```
|y−y_0| ≤4 (L/N) exp(1.5L/N) <4.17L/N ≤0.114675.
```
It follows that s=−Log(y/y_0) satisfies |s|≤−log(1−|y−y_0|)<0.123, using the convergent log series in the disk around 1. Set z=Ns=x+iv, so x≥x_0. The exact transformed equation applies, and comparing moduli gives
```
|z| exp(x) |h(z/N)| = |z_0| exp(x_0) |h(z_0/N)|,
|z|≤|z_0| exp(1.5L/N + 1.5·0.123) <1.26L.
```
This improves |z/N|<1.26·5.5/200=0.03465, and repeating yields
```
|z|≤L exp(1.5·5.5/200+1.5·0.03465)<1.10L.          (3.3)
```
Every candidate root thus obeys (3.2) for some k, with |H(z/N)|<0.046 and |H(z_0/N)|<0.042.

Suppose first k≠0. Put a=|v|, b=|v_0|. Since x≥x_0>0, the imaginary part of (3.2), the same sign of v and arg z, and the possible principal phases imply
```
a+arctan(a/x_0) ≥ a+arctan(a/x)
   ≥ 2π−|φ|−0.046,
b+arctan(b/x_0) ≤ |φ|+0.042.
```
The difference between RHS bounds is >2π−2|φ|−0.09≥π/3−0.09. The function u↦u+arctan(u/x_0) is increasing with derivative ≤1+1/x_0. Hence
```
a−b ≥ (π/3−0.09)/(1+1/3.65)>0.74.                (3.4)
```
Compare real parts of (3.2) at z,z_0:
```
log(|z|/|z_0|)
 = −(x−x_0)+Re[H(z_0/N)−H(z/N)]
 ≤ (1.5/N)|z−z_0|
 ≤ (1.5/N)[(x−x_0)+(a+b)].
```
The first inequality discards the nonpositive term −(x−x_0), and uses (3.1) along the line segment inside the small disk. But since x≥x_0 and (3.4) holds, |z|>|z_0|, and (3.3) gives the reverse strict lower bound
```
log(|z|/|z_0|)
 ≥ (|z|²−|z_0|²)/(2|z|²)
 ≥ [2x_0(x−x_0)+(a−b)(a+b)]/[2(1.1L)²].
```
For every N≥200,
```
0.74 N >3(1.1L)²,
2x_0 N >3(1.1L)².
```
The former follows at N=200 from L<5.5 and then monotonic decrease of L²/N (L>2); the latter follows from x_0>3.65. As a+b>0, the lower bound is strictly larger than the previous upper bound, contradiction. Thus k=0.

Finally if k=0, the two z,z_0 solutions are in the convex region Re z≥x_0, |z|≤1.1 L, on which derivative of Log z+H(z/N) has modulus ≤1/3.65+1.5/200<0.3. Subtract the identical fixed-point equations and integrate along their line segment; |z−z_0|≤0.3|z−z_0|, hence z=z_0. The derivative of the left side of (3.2) differs from 1 by <0.3, so the root is simple in z, thus also in y. Together with the conjugation choice, every F_n root of modulus at most |y_*| is y_* or its conjugate. Both are simple and off either axis. This is the exact desired dominant-pair statement for every n≥100. No asymptotic-only estimate, unknown threshold or blanket reliance on a Lambert W approximation occurs in this proof.

### Radius and angle asymptotics

The same estimates give |v_0|≤2.68, x_0=L−log L+O(1), x_0/L→1. Since |H(z_0/N)|≤1.5L/N→0, real and imaginary parts of (3.2) now yield
```
x_0=L−log L+o(1),    v_0=φ+o(1).
```
The lower-half-plane root in q is ζ_n=−y_*², modulus exp(−2x_0/N)=exp(−x_0/n) and argument −π/3−v_0/n for all sufficiently large n. Expand 1−exp(−x_0/n)=x_0/n+O(x_0²/n²), giving the two corollaries stated above.

## 4. All remaining finite n: exact certificate

Companion executable JavaScript: [exact root-disk certificate](root-disk-certificate.js) (4,791 bytes). It constructs and certifies all roots of F_n for each 2≤n≤99. Run it with modern Node.js or V8. The exact acceptance result is 98 complete root-disk certifications PASS, including n=19. Floating Aberth iterations only propose rational centers; no numerical root approximation is trusted for proof. The following explains every exact check.

Let D=10^12, r=100/D=10^-10. For a given polynomial F_n of degree d=2n+2, propose d complex rational centers c_j=(a_j+i b_j)/D, a_j,b_j integers, from numerical root approximations. Compute exact Gaussian integer numerators f_j=D^d F_n(c_j) and p_j=D^{d−1} F'_n(c_j) via finite polynomial powers. For each j choose rational R=J/1000 with J positive integer by rounding a floating norm upward plus buffer, verify exactly |c_j|+r<R via squared integer comparison (selected positive J makes R>r). Exact nonnegative numerator M=Σ_{k≥2}|coef(k)| k(k−1) J^{k−2}1000^{d−k} gives a bound on |F''_n| inside the disk equal to M/1000^{d−2}. Check the two inequalities
```
16 |f_j|² < 100² |p_j|²,
[2·100·M·D^{d−2}]² < |p_j|² 1000^{2(d−2)}.
```
These are respectively |F(c_j)|< r|F'(c_j)|/4 and r sup_bound(|F''|)<|F'(c_j)|/2. On the circle radius r, integrating the second derivative along straight segments yields Taylor remainder ≤(r²/2)sup_bound(|F''|)<r|F'|/4. Thus linear F'(c_j)(z−c_j) strictly dominates the constant and remainder on the circle. By Rouché each disk contains exactly one zero with multiplicity. All pair distances between centers are checked >2r (squared integer comparison); all d disjoint disks exhaust the degree and all roots simple. This certifies all roots, not simply approximate location of two special ones.

The first two centers are checked to be exactly conjugate (integer real parts equal, imaginary parts negatives), both coordinates farther than r from zero, and the first disk wholly inside the unit disk (squared modulus bound). Because polynomial real, their unique roots are conjugates, neither on real nor imaginary axis. For every other center verify norm<2 and squared norm larger than first by more than 8r. Since sums of these norms <4, it follows that the modulus difference between centers exceeds 2r, and hence the corresponding root disks have strictly larger moduli. The BigInt check for the squared norm difference is exactly norm2(c_jD)−norm2(c_0D)>8·100·D. Thus the first conjugate pair are the only smallest-modulus roots. The floating sort and candidate norm used to propose R matter only to passing these exact checks; an inaccurate proposal would fail.

For n=19 the illustrative center moduli are 0.9352935463275 and 0.9353000479794 for the two nearest conjugate pairs (root-disk radii 10^-10). In the q-plane dominant modulus is their square, and the relative gap between the two pairs is unusually tiny, consistent with the source's long transient. This does not prove a precise l_0(19) or predict all intermediate signs. The exact checks prove eventual behavior nevertheless. This range includes n=2,3 also proved explicitly by source Lemma5.1, but we credit source's earlier results not new root discovery there. Together with §3 it leaves no metallic index n≥2 uncovered.

## 5. Signed log-concavity from the dominant pair

Fix n≥2. The root bijection of §2 and §§3–4 yield precisely two simple conjugate nonreal roots ζ=ρ e^{iθ}, bar ζ of P_n of smallest modulus ρ∈(0,1), with θ not zero modulo π. Their simple square-root singularities in Φ_n are genuine: the factor 1/(2q) is analytic and nonzero there and R_n polynomial cannot cancel a square-root branch. Choose analytic continuation of the original square root near these roots from the disk using radial slits; it has nonzero local leading coefficients. Source Theorem5.2 Eq(5.8) gives, or standard two-singularity Darboux/Puiseux transfer independently implies, with a nonzero complex a,
```
κ_l(φ_n) = ρ^{-l} l^{-3/2}[a e^{-ilθ}+bar a e^{ilθ}+O(1/l)]
         = ρ^{-l} l^{-3/2}[b cos(lθ+ψ)+O(1/l)]
```
for real ψ and b=2|a|>0. Error is absolute in the normalized brackets, not relative to the possibly very small cosine. This follows directly from source simple-root singularity asymptotics with conjugate-consistent branches, or the local term a arising from the nonzero Puiseux sqrt coefficient divided by Γ(−1/2). No unknown Diophantine bound on cosine needed.

For l→∞ and n fixed, the same expression at l±1, with (l−1)^−3/2(l+1)^−3/2=l^-3(1+O(l^-2)), gives
```
ρ^{2l} l^3 [κ_l^2−κ_{l−1}κ_{l+1}]
 = b²[cos²(lθ+ψ)−cos(lθ+ψ−θ)cos(lθ+ψ+θ)] + O(1/l)
 = b² sin²θ + O(1/l).
```
The limit is strictly positive. This proves eventual strict inequality even when some coefficients are zero or near zero. For n=1 it does not apply (real dominant root), and source's known eventual log-convexity is separate. Full signed classification as requested.

## 6. Source and prior safeguards

Original q-deformation by Morier-Genoud–Ovsienko, source defining quadratic, reciprocal discriminants, singularity transfer (Flajolet–Odlyzko) and source explicit n=2,3 roots are acknowledged. Xin Ren arXiv:2110.14342 and 2022 DOI10.1007/s40993-022-00336-7 radius work was corrected in DOI10.1007/s40993-023-00448-8 (2023); no claim of a new proof of Hurwitz-type general lower bound (Etingof–Ovsienko arXiv2608.06761v1 direct Aug 2026 already proves it). Distinct present result is dominant-root structure all metallic indices, asymptotic radius and angular phase, and eventual strict signed log-concavity including n19. Han–Pedon arXiv2502.05993 and 2610.36132 plus direct TrueTuring https://the-omega-institute.github.io/trureturing-mdbook/Problems/han-pedon-metallic-hankel-shift.html and https://the-omega-institute.github.io/trureturing-mdbook/Library/Combinatorics/han2025hankel.html address shifted Hankel determinants of arbitrarily high determinant sizes, not this coefficient-wise three-term eventual inequality. Credit context instead of claiming novelty of anything in Hankel project.

Current arXiv v2 and final status checked. Exact ID 2604.19898 default-branch blakestone-x/math search returned zero. Indexed searches of exact title/ID, signed log-concavity, n19, root modulus and Lambert W plus WRS/Hexagon/AIProofWatch/LTS/Diderot/TrueTuring/certXiv/Zenodo returned original and related but distinct Hankel and q-Hurwitz papers; no exact same eventual signed result located. Pedon author MaRDI publications and Han official publications https://irma.math.unistra.fr/~guoniu/papers/index.html list current related Hankel followups, not signed-log theorem. Priority remains provisional pending independent expert review and further direct registry screen. No external submission, researcher contact or claim of acceptance.

The finite checker verifies rational inequalities in exact arithmetic (BigInt), not formal Lean certification; the remaining analytic proof is self-contained modulo classical contraction and singularity transfer. Two independent mathematical audits and director reconstruction passed, including a separately replayed exact certificate for every n=2,...,99. External review and priority remain provisional.


## Formal verification
[Actual exceptional n=19 complex dominant pair](Actual-N19-Root-Lean/README.md) is fully checked, including all 40 exact disjoint root disks, simplicity, exhaustion, modulus comparison and transfer to P19. All-index sparse algebraic transfer and eventual signed inequality conditional on normalized oscillatory convergence are also checked. The general all-index analytic dominant-root and singularity arguments remain prose.
