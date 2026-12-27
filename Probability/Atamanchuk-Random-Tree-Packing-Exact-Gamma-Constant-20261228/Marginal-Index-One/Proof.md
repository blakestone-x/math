# Marginal index-one offspring packing: sharp inverse asymptotic for the local exponential-edge sin-tree

Same-program candidate companion, 28 Dec 2026, to exact general critical offspring law `Atamanchuk-Briend-Donderwinkel-Herrera-RandomTree-Packing-GeneralCriticalOffspring-ExponentialEdge-SinTree-Exact-AllRadius-TypeODE-Stable-RegularVariation-Inversion-Companion-20261228.md` 14411B (dual internal audits). Source ABDH arXiv:2610.40150v1 §§3–4 https://arxiv.org/html/2610.40150v1 arbitrary-arity merger and edge extension prior, source's conditioned finite-variance universality prior, Pith arithmetic factor16 correction already prior. This is only exact asymptotic of local backward-spine model with Exp(1) edges, not a new conditioned-tree/global theorem. Parent exact ODE now treated as dependency. Current targeted source/title/PGF/packing index-one searches did not find this sharp inverse; priority provisional. No additional named solve count.

## 1. Statement

Let ξ be critical nondegenerate integer offspring (Eξ=1, P(ξ=1)<1), G its PGF, D(h)=G(1−h)−1+h. As in parent, D(0)=0, D(h)>0 and increasing for h>0, D(h)/h→0, and the mean canonical packing count m_s on one root edge of the backward-spine tree satisfies
  s/2=I(m_s):=∫_0^1 [D(h)^2+4m_s²]^(-1/2) dh.                       (1)
Assume now D is regularly varying at 0 of index **one** (the marginal finite-mean/infinite-variance critical regime). Define
  J(v)=∫_v^1 dh/D(h), 0<v≤1,  v_s=J^(-1)(s/2).
Since J is strictly decreasing continuous from∞ to0 (D(h)≤h), v_s well-defined for every s>0. Then the exact sharp asymptotic is
  m_s ~ D(v_s).                                                     (2)
In particular, with δ_s=D^(-1)(2m_s), δ_s~2v_s. Merely using I(m)~J(D^-1(2m)) would NOT establish (2), because J varies slowly and a relative asymptotic error is insufficient for multiplicative inversion. The exact constant emerges from a boundary-layer difference of soft and sharp cutoff, as below.

## 2. Exact boundary correction

Write m=m_s→0 as s→∞ by (1), δ=D^-1(2m)→0. Subtract J(δ) from (1) and scale h=δu:
 D(δ)/δ [I(m)−J(δ)]
 = ∫_0^{1/δ} { [1+R_δ(u)^2]^(-1/2)−1_{u≥1}/R_δ(u) }du,
 where R_δ(u)=D(δu)/D(δ).
For each u>0, R_δ(u)→u by RV1. On 0<u<1 the integrand has absolute value≤1. For u≥1, R≥1 by monotonicity, and
  |[1+R²]^(-1/2)−1/R|
   =1/[R sqrt(1+R²)(sqrt(1+R²)+R)]≤1/(2R³).
For 1≤u≤h0/δ, fixed sufficiently small h0>0, Potter's bound gives R_δ(u)≥C u^(1−ε), with ε∈(0,2/3), so a fixed integrable majorant C' u^(-3(1−ε)). For h0/δ≤u≤1/δ, monotonicity gives R≥D(h0)/D(δ); this tail contributes at most O(D(δ)^3/δ)=o(1) since D(δ)≤δ. Thus dominated convergence including the moving tail yields
  D(δ)/δ [I(m)−J(δ)] → ∫_0^∞ [(1+u²)^(-1/2)−1_{u≥1}/u] du = log2.       (3)
The last identity is lim_{R→∞}(arsinh R−log R)=log2.

By uniform convergence of RV on the compact ratio interval [1/2,1],
  J(δ/2)−J(δ)=∫_{δ/2}^δ dh/D(h)
  ~ [δ/D(δ)]∫_{1/2}^1 du/u = [δ/D(δ)] log2.
Combining with (3) and I(m_s)=s/2 gives the sharper absolute error
  s/2 = J(δ/2)+o(δ/D(δ)).                                         (4)
This precision, unlike ordinary relative equivalence, permits exact inverse asymptotics.

Indeed write w=δ/2. RV gives w/D(w)~δ/D(δ). For every fixed a>0,
  J(aw)−J(w) ~ −[w/D(w)] log a                                   (5)
when a≠1 (a=1 is identity), by scaling the short integral and compact uniform RV convergence. Hence for any fixed 0<ε<1, (4),(5) imply
  J((1+ε)w)<s/2<J((1−ε)w)
for sufficiently large s, using nonzero logarithmic constants. The strictly decreasing J yields
  (1−ε)w<v_s<(1+ε)w.
Thus v_s/w→1. Uniform compact RV then D(δ)=D(2w)~2D(w)~2D(v_s), and m_s=D(δ)/2 proves (2). No de Bruijn conjugacy or unsupported slowly varying inverse claim.

## 3. Genuine offspring examples and the logarithmic scale

The hypothesis is compatible with a genuinely critical finite-mean offspring distribution; it is not a formal D impossible for PGFs. Fix b>0 and choose C>0 sufficiently small. For integer k≥2 set q_k=C/[k(log k)^(1+b)], and q_1=1−Σ_{k≥2} q_k. Small C ensures 0<q_2<q_1<1. Set P(ξ=0)=1−q_1 and P(ξ=k)=q_k−q_{k+1} for k≥1. Then ξ is a valid nondegenerate law with Eξ=Σ_{k≥1}q_k=1, and its tail is q_k=P(ξ≥k). Summation of the geometric series in each outcome, then monotone exchange, gives the exact PGF identity
  D(h)/h = Σ_{k≥1} q_k [1−(1−h)^(k−1)].                          (6)
For R=1/h→∞, the sum of q_k over k≥R is asymptotic (C/b)(log R)^(-b) by integral comparison. Terms k≤R contribute at most h Σ_{k≤R} k q_k=O((log R)^(-1-b)); the last bound follows by splitting at √R, where the early contribution O(√R/R) is negligible and the late log≥.5logR. For the loss above R due to (1−h)^(k−1), split into slabs k∈[jR,(j+1)R] for j≥1; each slab q sum is O((log R)^(-1-b)/j), and the factor ≤C' e^-j, giving total O((log R)^(-1-b)). Integer roundoff around R contributes O(q_floor R) and is negligible. Thus
  D(h) ~ (C/b) h (log(1/h))^-b.
This is RV1, D(h)/h→0. More generally if D(h)~ c h/(log(1/h))^b with c>0, b>0, then integral comparison yields
  J(v)~[log(1/v)]^(b+1)/[c(b+1)].
Hence
  log(1/m_s) ~ [c(b+1)s/2]^(1/(b+1)).
This last log-equivalence is a convenient stretched-exponential scale statement; the sharp multiplicative law remains (2) with the **actual** D in J. Replacing D by a mere asymptotic equivalent inside J generally changes the inverse by a non-negligible multiplicative factor, so no stronger expression from c,b alone is asserted.

## 4. Scope

This completes the regular-variation index range 1≤α≤2 for the local exact ODE when D is RV; index>1 formula in parent, marginal index1 here. No arbitrary non-RV asymptotic beyond exact integral, no global conditioned heavy-tail theorem or stable CRT transfer. Source deterministic packing recursion and conditioned finite-variance limit prior; Pith factor16 already credited in binary parent. Independent mathematical audit required.
