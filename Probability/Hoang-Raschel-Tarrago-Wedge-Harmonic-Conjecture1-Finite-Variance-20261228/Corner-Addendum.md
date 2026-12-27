# Dini-free corner argument for the positive wedge harmonic candidate
Companion editorial replacement for analytic growth estimates in §5 of exact main note Proof.md, 24306B SHA841df7577f1e6eeb22086621c2b5ef0d233b0093b3232767e9a4eca92919c214. Main probabilistic proof and entire gluing unchanged. This addendum avoids relying on the precise equivalent in HRT Lemma7(i), which might require a Dini condition on boundary tangents in its classical conformal citation. We need not decide whether exact equivalent holds in every finite-variance case. We independently prove the weaker growth sufficient for the theorem; no new corner asymptotic claimed.

## 1. Lipschitz boundary patch from finite-variance kernel
Use notation of main §5 and source HRT Lemmas1–3. Near tip 1 the boundary is z(v)=η(e^{iv})e^{iv}, with positive real η→1 from below, v→0. Write η=e^{-u(v)}, u≥0, and S=ξ1+ξ2, D=ξ1−ξ2. Coordinate exchange symmetry implies the kernel equation for this root becomes
   G(u,v)=E[e^{u S} cos(vD)]−1=0.
Because S≤2, all first and second derivatives are continuous for u≥0 near (0,0) by finite second moments; bound e^{uS}≤e^{2u}, and factors up to |S|²+|D|² integrable. Mean zero, swap symmetry and nondegenerate covariance give, as (u,v)→(0,0) in this halfplane,
   G(u,v)=(E S²/2)u²−(E D²/2)v²+o(u²+v²),
   G_u=(E S²)u+o(√(u²+v²)),
   G_v=−(E D²)v+o(√(u²+v²)).
At positive v on the root u(v), these force u(v)/v→d=√(E D²/E S²)>0: if u/v→0 or infinity division by u²+v² contradicts leading equation, and subsequences then solve the stated ratio. G_u≠0 for small positive v, so implicit derivative u'=-G_v/G_u→d. Thus z'(v)→−d+i as v↓0. Lower side is conjugate, derivative similarly. In particular near 1 the boundary is a Lipschitz graph x=g(y) over imaginary coordinate y with two uniformly bounded side derivatives, meeting at a strict corner; its interior is x<g(y) locally. This also reestablishes θ=2 arctan(1/d) and symmetric inward direction, agreeing with HRT (1.16). In a sufficiently small tip neighborhood actual domain lies inside any wider sector |arg(1−z)|<θ/2+δ, with strict inward angular margin; narrow and wide sectors as usual from two tangent rays. Hence (8) of main remains valid without Dini smoothness.

## 2. Only crude polynomial bound globally
Let f be a conformal map from unit disk onto D_c with f(1)=1, equivalently f(ζ)=ψ^{-1}((1+ζ)/(1−ζ)) using the source ψ and its boundary normalization. Carathéodory gives homeomorphism up to boundary. Since D_c locally at 1 has Lipschitz graph x=g(y), reflect in that graph by R(x,y)=(2g(y)−x,y), a bi-Lipschitz orientation-reversing map in a graph patch. Extend f from a small neighborhood of ζ=1 inside the unit circle to outside the circle by
    f_ext(ζ)=R(f(1/\bar ζ)).
Shrink the neighborhood so f and reflected values lie in the graph patch. This is continuous across circle and one-to-one: interior and exterior map to opposite sides of graph, each branch injective, and boundary homeomorphic. It is locally quasiconformal: on each side it is conformal or composition of two orientation-reversals and bi-Lipschitz reflection, with bounded distortion; on the circle the pieces match continuously. The usual Sobolev gluing across a smooth arc applies (the conformal injection has finite local Dirichlet integral by area formula, and the reflected composition too, so matching traces give W^{1,2}; a.e. bounded distortion then extends across measure-zero arc). Thus f_ext is a local quasiconformal homeomorphism at ζ=1. Classical local Hölder regularity of quasiconformal inverse (Mori theorem, any compact interior patch) gives
    |1−ζ| ≤ C |1−f(ζ)|^η
for some η>0, all ζ near1 within disk including tangential approach. No sharp η needed. For t in right halfplane, ζ=(t−1)/(t+1), so |1−ζ|=2/|t+1| ≍1/|t| as |t|→∞. Consequently z=ψ^-1(t) satisfies
    |1−z| ≥ c |t|^{-1/η}.                       (A)
This is only a crude polynomial lower bound on distance, sufficient to turn an entire function of bounded power growth at z=1 into a polynomial in t.

For symmetric h, main (12) and (6),(8), finite-variance kernel cancellation give |F(ψ(z))|≤C|1−z|^{−β−1−ε}. Combined with (A), |F(t)| ≤ C(1+|t|)^M for some finite M in right halfplane. Oddness extends this to left and continuity to axis. Entire F therefore is a polynomial by Cauchy estimates. No sharp complex-direction corner exponent used.

## 3. Real radial bound forces degree one
Choose any q<β sufficiently close to β. In a small tip neighborhood actual domain fits strictly inside sector |arg(1−z)|<π/(2q). The function
    b(z)=Re(1−z)^q = |1−z|^q cos(q arg(1−z))
is positive harmonic there, and bounded below by c|1−z|^q by strict angular margin. The harmonic function u(z)=Re[1/ψ(z)] is positive in D_c, continuous to the local tip and its sides, vanishes on them because ψ takes purely imaginary values on the boundary and ψ(1)=∞. The neighborhood can be chosen to avoid the finite boundary point where ψ=0. On the outer circle of radius r0 around tip u is bounded, b bounded below. By maximum principle in the tip intersection, u(z)≤C b(z)≤C|1−z|^q. Along real r↑1, ψ(r)>0 real, so
    ψ(r) ≥ c(1−r)^{-q}.                          (B)
This comparison only uses a wider sector, not exact power-law equivalent. If polynomial F had degree m≥2, then |F(ψ(r))|≥c ψ(r)^m≥c(1−r)^−(m q) for r close enough. But diagonal bound as above gives O((1−r)^−(β+1+ε)). Choose ε<β−1 and q<β with 2q>β+1+ε. Contradiction. Therefore degree≤1, same sign and h1 identification as main §5. This proves symmetric uniqueness even if source Lemma7 exact equivalent requires stronger regularity.

For antisymmetric h_a dominated by h_s, construct entire even F_a as in main. Since |H_a(z,0)|≤H_s(|z|,0)≤H_s(|z|,|z|), and K(z,0) uniformly bounded, equations (6),(8),(A) again give a global polynomial-growth bound, so F_a is a polynomial. On real r↑1, after symmetric result, use exact formula
    H_s(r,0)=C[ψ(r)+ψ(0)]/K(r,0)
and K(1,0)<0; ψ(0) finite, so
    |F_a(ψ(r))|=|K(r,0)H_a(r,0)|≤|C|[ψ(r)+ψ(0)].
As ψ(r)→∞ this forces polynomial degree≤1 with no upper radial asymptotic needed. Evenness means constant; h_a=0. Thus all conclusions of main §5 follow with only source Jordan/kernel pairing, local finite-variance implicit derivative, standard quasiconformal local Hölder and elementary real-sector barrier. Source Lemma7(ii) (analyticity near 0 for p11=0) can still be used, unrelated to Dini tip problem; source Thm1 defines h1 formally, and equality of analytic generating functions follows by identity on D_c interior, continuing to 0. This companion is a robustness replacement, not extra named solve.
