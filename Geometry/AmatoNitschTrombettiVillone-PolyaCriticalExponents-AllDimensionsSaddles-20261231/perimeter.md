# The perimeter-normalized Pólya functional is also a saddle at its exceptional exponent in every dimension

Blake Stone — 31 December 2026

This note is a short companion to *The exceptional local transition exponent of the Pólya functional is a saddle in every dimension at least three* and *The exceptional Pólya exponent in the plane: a positive fourth-order direction*. The two earlier finite-residual eigenvalue and torsion expansions apply unchanged. We settle the analogous exceptional exponent for the perimeter-normalized functional in the same source, and correct a missing square in the displayed preprint threshold. Together the three notes close both omitted local classifications in all n≥2.

## 1. Statement, source and threshold

Amato–Nitsch–Trombetti–Villone, arXiv:2601.09592v1, Eq. (6.1), define
  G_q(Ω)=T(Ω)^q Λ(Ω)/P(Ω)^β,    β=[q(n+2)−2]/(n−1).
Here P is perimeter (surface area), T and Λ as before. Their Theorem 6.3, printed p.30, omits the upper transition exponent. The actual PDF is https://arxiv.org/pdf/2601.09592v1#page=30 and was visually inspected. It prints j_{n/2−1}/n−2 at this exponent, with no square on j, where j is the first positive Bessel zero. However, their Remark 5.10 states c_2=n+2−j²/n, and their derivation of Corollary 6.7(iv), printed p.33, uses
  2−q′(n+2)=−4(n−1)(n−c_2)/(3n−1).
Thus the squared formula is what their proof requires. We do not infer whether this typographical issue persists in the journal version (full text inaccessible).

Write x=j²/n. The correct upper transition exponent, uniquely making the degree-two Hessian zero, is
 Q=[2+4(n−1)(x−2)/(3n−1)]/(n+2).              (1)
It exceeds 2/(n+2) because j²>2n (the source Remark 1.7 quotes this classical bound). We prove that the ball is a saddle for G_Q for every integer n≥2, in the exact class S_{δ,γ} of source Definition 1.4, even among smooth strictly convex domains. The source's analogous gap for volume-normalized F_q is explicit in Remark 5.15, last sentence; the earlier notes classify that endpoint. The conclusion here is local only.

## 2. Perimeter expansion and cubic in n≥3

Let f be a real spherical harmonic of degree two, Ω_t the radial graph r=1+t f, and M_i=⟨f^i⟩ with normalized sphere measure. The surface area divided by that of the unit ball is exactly
 ⟨(1+t f)^{n−1} (1+t²|∇_S f|²/(1+t f)^2)^{1/2}⟩.
There is no first-order term (⟨f⟩=0). Since −Δ_S f=2n f, integration by parts gives ⟨|∇_S f|²⟩=2n M2 and ⟨f |∇_S f|²⟩=n M3. Expansion of the exact surface integral through order three therefore yields
 log(P(Ω_t)/P(B))
  = [(n²−n+2)/2] M2 t² + [(n−3)(n²+2)/6] M3 t³ + O(t⁴).    (2)
Indeed the third coefficient is (n−1)(n−2)(n−3)/6+(n−3)n/2. All remainders are uniform since f is fixed smooth, and taking logarithms does not alter these coefficients.

From the earlier dimension-at-least-three note (its expansions apply also to n=2 through cubic), the second and third log coefficients of torsion are (n+2)(n−3) M2/2 and (n+2)(n²−5n+12) M3/6. For the eigenvalue they are (2w+n−1) M2 and −2C M3 with
 w=x−n,   C=(n²−7n+2nx)/6+(n−1)w+w².
Putting y=q(n+2)−2, the quadratic coefficient of log(G_q/G_q(B)), divided by M2, equals
 2x−n−1 + q(n+2)(n−3)/2 − β(n²−n+2)/2
 = 2(x−2)− [(3n−1)/(2(n−1))] y.
This independently verifies (1), and shows that omitting the square in the source's printed exponent changes the asserted transition. In particular the printed value is less than 2/(n+2) (by the source Remark 1.7 upper bound j²<n(n/2+2)), whereas the actual transition is greater.

Set q=Q and β=β_Q. The cubic coefficient divided by M3 is exactly
 D_n(x)=−2[(n²−7n+2nx)/6+(n−1)(x−n)+(x−n)²]
          + Q(n+2)(n²−5n+12)/6
          − β_Q(n−3)(n²+2)/6.                         (3)
Here Q and β_Q are affine rational polynomials in x, while the squared term (x−n)² has coefficient −2. Thus D_n is a nonzero quadratic polynomial with rational coefficients (leading coefficient −2), for each integer n≥3. The classical Siegel theorem that all nonzero zeros of J_ν of rational order ν are transcendental implies x=j²/n transcendental; hence D_n(x)≠0. For precise antecedent see Lorch–Muldoon, *Transcendence of the zeros of Bessel functions*, Int. J. Math. Math. Sci. 18 (1995), DOI 10.1155/S0161171295000706, which records the Siegel result, as in our companion. Choose f=ω_1²−1/n, for which M3=8(n−1)(n−2)/(n³(n+2)(n+4))>0. Then
 log(G_Q(Ω_t)/G_Q(B))=D_n(x) M3 t³+O(t⁴).
For opposite sufficiently small nonzero signs of t this has opposite strict signs. The perturbations are smooth, strictly convex and have zero mean and first harmonic, as justified in the companion. This proves the n≥3 assertion.

## 3. Planar fourth order and opposite direction

In the plane write X=j²=2x, so
 Q=[2+4(x−2)/5]/4=(X+1)/10,   β_Q=4Q−2=(2X−8)/5.
For the perturbation r=1+t f, f=cos(2θ), use the exact coefficients in the planar companion:
 log(T/T(B))=−t²+(11/8)t⁴+O(t⁵),
 log(Λ/Λ(B))=2a t²+(2b−a²)t⁴+O(t⁵),
 with a=1/4+(X/2−2)/2, b>0, and a<.70.
The b>0 conclusion and interval 5.783<X<5.784 were proved entirely rationally there. For perimeter the exact radial formula now gives
 P/P(B)=⟨1+t f + t² f'^2/[2(1+t f)]
                −t⁴ f'^4/[8(1+t f)^3]⟩+O(t⁶).
Expand the denominator factors: ⟨f'^2⟩=2, ⟨f f'^2⟩=0, ⟨f² f'^2⟩=1/2, and ⟨f'^4⟩=6. Thus
 P/P(B)=1+t²−t⁴/2+O(t⁵),
 log(P/P(B))=t²−t⁴+O(t⁵).
Consequently the second coefficient for log(G_Q/G_Q(B)) is 2a−Q−β_Q=0 by (1), while the fourth coefficient is
 2b−a²+11Q/8+β_Q>−.49+11(.5)/8>0,
using b>0, Q>.5, β_Q>0. The perturbation increases G_Q strictly.

For the decreasing direction use r=1+t g with g=cos(4θ), M2=⟨g²⟩=1/2. The second-order eigenvalue and torsion coefficients divided by M2 are 2w_4+1 and 6−4·4=−10, where
 w_4=jJ_4'(j)/J_4(j)=X(8−X)/[8(6−X)]−4.
The planar companion derives these facts using the finite Helmholtz and harmonic torsion expansions and establishes the exact bound w_4<3.43. The perimeter coefficient divided by M2 is 4²/2=8, by expanding the exact radial integral. The combined coefficient is therefore
 2w_4+1−10Q−8β_Q < 2·3.43+1−10(.67)−8(.70)<0.
The strict bounds Q>.67, β_Q>.70 follow immediately from X>5.783 and the formulas above. Thus the perturbation decreases G_Q strictly. Both families again lie in the source nearly spherical class and are strictly convex for sufficiently small nonzero t. This completes the all-dimensional endpoint classification.

## 4. Scope

We retain the source's spectral second-order classification outside the exceptional exponent, after interpreting its upper transition by the squared expression substantiated by its own derivation. We do not claim new proofs of those off-endpoint stability theorems, the global Kohler–Jobin inequality, or a global shape optimization result. This note uses the higher-order finite Helmholtz residual calculations of the two companion notes without any additional spectral regularity assumptions.