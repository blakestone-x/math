# Complete three-dimensional curvature classification of Levinger's spectral-radius homotopy

**Priority correction (28 December 2026):** [Zixuan He WRS-P004679-v1, Dec. 10](https://worldresearchstate.com/research/papers/WRS-P004679/v/1/) Theorems 1–4 establishes the same exact three-dimensional endpoint/one-switch curvature classification and general algebraic interval/sign criterion, with a sharper irreducible-degree bound; Theorem 6 gives the lack of a uniform midpoint width. These pieces are independent rediscovery, not first results. Distinct proposed refinements are every prescribed exact smooth 3×3 inflection location and arbitrarily many prescribed-neighborhood reversals in positive rational higher-dimensional matrices. [Detailed prior comparison](Priority-Editorial-20261228.md). No first full range or exact maximum switch claim.

AI-assisted manuscript, 27 December 2026. Two independent mathematical/source audits passed (audit-a.md and audit-b.md; exact original 12,779 bytes SHA256 48dafba2a0b2b12c720f065136af1aef30a1c72c355fe58202ca233fcf2b0596); priority provisional.

## Source and precise priority boundary

L. Altenberg and J. E. Cohen, *Nonconcavity of the spectral radius in Levinger's theorem*, Linear Algebra Appl. 606 (2020), 201–218, DOI10.1016/j.laa.2020.07.028, arXiv:2007.02618v4 (https://arxiv.org/pdf/2007.02618); direct published author copy https://lab.rockefeller.edu/cohenje/assets/file/444AltenbergCohenNonconcavityLevingersFunctionLinAlgApplic2020.pdf. Introduction and §5 explicitly leave general characterization of the concavity interval and of concave matrix families open. Section2 Eq1 already gives a reducible 3×3 counterexample through a two-dimensional block and a constant block, and the source discusses continuity under irreducible perturbation. Its Theorem11 characterizes constant homotopies by the symmetric Perron vector lying in the skew kernel. Fiedler (1995), cited there, proved midpoint neighborhood concavity, strict in the nonconstant case; Bapat (1987) and Fiedler gave the constant criterion in left/right Perron language. The present work does not claim those statements or the existence of nonconcavity as new. The exact all-3×3 curvature phase diagram, one-switch theorem and endpoint test are He prior; the proposed distinct refinement is realization of every strict midpoint width by strictly positive matrices. This is a complete dimension-three answer, not an unrestricted n-dimensional answer.

Live repo exact source ID 2007.02618 was empty at discovery. Direct current conventional queries by title, Levinger 3×3 concavity classification, rank-two skew, inflection and recent spectral-radius literature, plus targeted indexed Luminary search, identified the original source and known Fiedler/Bapat results but no exact formula of this scope. Specialist archive coverage remains provisional. The earlier project Altenberg mixed-spectrum reduction-switch program is a different source and homotopy.

## Statement

Let A be a nonnegative real 3×3 matrix, S=(A+Aᵀ)/2 and K=(A−Aᵀ)/2. First suppose S is irreducible (this includes all irreducible A; A itself need not be irreducible at |x|=1). The function f(x)=ρ(S+xK) on [-1,1] is even. Let the symmetric eigenvalues be s1>s2≥s3 and the symmetric positive unit Perron vector be v1. If K v1=0, the function is constant, by the credited source theorem (also follows from its positive eigenvector). Otherwise write Kz=k×z for a unique nonzero real 3-vector k, and put
a=kᵀ S k/||k||²,
c=s1−a,
d=s1−s2,
e=s1−s3.
Then 0<c≤e, 0<d≤e. For x∈[0,1) set b(x)=s1−f(x). Define on 0≤b<min(c,d):
h(b)= b(d−b)(e−b)/(||k||²(c−b)),
F(b)=(h'(b))²−2h(b)h''(b).

**Theorem 1.** The Perron branch b:[0,1) is strictly increasing except for its zero derivative at zero, analytic, satisfies x²=h(b(x)), and has h'(b(x))>0. For every x∈[0,1), f''(x) has the opposite sign to F(b(x)), explicitly
f''(x)=−2F(b(x))/(h'(b(x)))³.

1. If a≤s2 (equivalently c≥d), F is strictly positive throughout the relevant interval; f is strictly concave on [-1,1].
2. If a>s2 (equivalently c<d), F is strictly decreasing on (0,c), has F(0)>0 and tends to minus infinity as b↑c. There is a unique b_*∈(0,c) with F(b_*)=0. In the actual homotopy, f is strictly concave wherever b(|x|)<b_*, strictly convex wherever b(|x|)>b_*, and has at most one inflection on each half. Global concavity holds precisely when b(1)≤b_*, where b(1)=s1−ρ(A) by continuity. If it fails, the exact half-width is x_* = sqrt(h(b_*))∈(0,1), and the maximal central concavity interval in the original parameter t=(1−x)/2 is [(1−x_*)/2,(1+x_*)/2]. Equivalently for c<d, global concavity is determined by the sign of F at the one endpoint b(1); the endpoint lies strictly below c. Equality means only a terminal zero of curvature, not a nonconcave interior.

For a nonconstant f with c≥d this includes all possible repeated s2=s3 and endpoint degeneracies; no derivative at a singular reducible endpoint is required. For fixed connected support with S+xK nonnegative on a larger symmetric interval, the same analysis holds on the entire open interval and extends concavity continuously to endpoints.

**Theorem 2.** For every prescribed x_*∈(0,1), some strictly positive real 3×3 A has its unique positive-half inflection at x_* and the negative-half inflection at −x_*. Hence no dimension-three universal nonzero midpoint concavity width exists, even restricting to positive matrices. The source Eq1 block mechanism is credited; the new assertion is every exact smooth transition location and its uniqueness.

## Proof of Theorem 1

The symmetric S is an irreducible nonnegative matrix, so its Perron eigenvalue s1 is simple and s1>s2. S+xK has the same undirected support, with both oriented entries positive wherever S has a positive off-diagonal entry, when |x|<1. Thus it is irreducible there; the positive Perron eigenvalue is algebraically simple and analytic. It is even because transposition replaces x by −x. For its positive right Perron vector u, uᵀKu=0, and so
f(x)=uᵀ S u/(uᵀu)≤s1.
Equality for x≠0 forces u parallel v1 by the spectral theorem and hence K v1=0. Conversely K v1=0 gives the constant function by the positive eigenvector characterization for nonnegative matrices (including endpoints). This establishes the credited constant case independently.

In the nonconstant case k cannot be parallel v1, since that would make K v1=0. Hence a<s1 by the strict top Rayleigh bound. As a≥s3, 0<c≤e.

Diagonalizing the real symmetric S in an orthonormal basis and expanding a 3×3 determinant of its diagonal part plus skew matrix gives
det(λI−S−xK)=(λ−s1)(λ−s2)(λ−s3)+x² kᵀ(λI−S)k
=p_S(λ)+x² ||k||²(λ−a).
Indeed each pair of opposite skew entries contributes its squared magnitude times the remaining diagonal entry, and the purely cubic skew terms cancel. Under orthogonal change the cross-product vector transforms up to orientation sign, which disappears from the quadratic form.

We claim f(x)>max(s2,a) for 0≤x<1. It starts so at x=0. At any first meeting λ with s2 or a, the determinant identity would require both p_S(λ)=0 and λ−a=0, since x≠0. Such λ would then be an eigenvalue for every x. If this eigenvalue agrees with the Perron root at an interior point, its simplicity forces the analytic Perron branch to coincide locally with this constant eigenvalue; the set of coincidences is both relatively open and closed in the connected interval. This would contradict f(0)=s1>λ. So no meeting occurs, proving the claim.

Substitute λ=s1−b into determinant identity. Since λ>a, we get x²=h(b). With λ>s2, 0≤b<min(c,d), and b>0 for x>0. The characteristic derivative at the Perron root is positive: it is the product of differences from the two other eigenvalues, positive whether they are real (both strictly below λ) or a complex conjugate pair. In fact the same argument works for arbitrary dimensions. Differentiating the determinant identity written ||k||²(λ−a)(x²−h(b)), with db/dλ=−1 and at its root, gives
p_λ(λ,x)=||k||²(λ−a) h'(b)>0.
Thus h'>0 on the whole actual branch. Differentiate x²=h(b(x)):
b'=2x/h',
b''=2/h'−4x²h''/(h')³=2F/(h')³.
This yields the curvature formula including x=0, and strict increase for x>0.

To study F, polynomial division gives, with C=||k||²>0 and D=(d−c)(e−c),
C h(b)= b(d+e−c−b)+D b/(c−b).
In particular h'''(b)=6D c/(C(c−b)^4) and
F'(b)=−2h(b)h'''(b).
On the intrinsic interval h>0 except at b=0, while F(0)=(de/(Cc))²>0.
If c≥d then D≤0 (because c≤e), so F is nondecreasing and positive on the whole interval, giving strict concavity. This includes D=0 where F is constant. If c<d, D>0, hence F strictly decreases. In that case C h ∼ Dc/(c−b), C h'∼ Dc/(c−b)^2, C h''∼2Dc/(c−b)^3 as b↑c; consequently F∼−3(Dc/C)²/(c−b)^4→−∞. There is exactly one zero b_* in (0,c). The endpoint limit b(1) is below c in this case, because otherwise h(b(x)) would diverge instead of tending to one. All conclusions follow from b's strict increase, sign formula and continuity at |x|=1. Strict concavity/convexity of the appropriate intervals follows from strict second derivative sign on their interiors, irrespective of endpoint curvature zeros. For the larger nonnegative interval only replace the endpoint bound one by its maximal permitted |x|; interior irreducibility holds because S is connected.

## Proof of Theorem 2

Fix any target ξ∈(0,1). For 0<d0<1/2, let
A0(d0)=[[0,1,0],[0,0,0],[0,0,d0]],
and Aε(d0)=A0(d0)+ε J, with J the 3×3 all-ones matrix and ε>0. This is exactly a symmetric positive perturbation of the source's block example, allowing its scalar block value to vary. Its skew K is independent of d0,ε and nonzero, with cross-product vector on the third axis; since the positive Perron vector of Sε has every coordinate positive, it cannot be parallel to k. Therefore every ε>0 is in the nonconstant case. At ε=0,
f0(x)=max{(1/2) sqrt(1−x²),d0},
with a transverse crossing at x0=sqrt(1−4d0²)∈(0,1). The limiting branch is strictly concave for x<x0 and constant for x>x0, with an upward jump of derivative at x0.

As ε→0, fε→f0 uniformly on [0,1], by continuity of spectral radius uniformly on compact matrix sets. At any fixed x<x0, the limiting positive Perron eigenvalue (1/2)sqrt(1−x²) is simple and strictly dominates the scalar block; for x in a neighborhood of that point analytic implicit continuation of the simple determinant root gives convergence of its derivatives through order two. Therefore fε''(x)<0 for all sufficiently small ε.

For any open interval about x0 (choose it inside (0,1)), f0 violates concavity there: take symmetric small offsets on the left and right of x0, then the left value is strictly above d0 and the right equals d0, while the center equals d0. The strict midpoint inequality in the wrong direction persists for fε by uniform convergence. Therefore fε''>0 at some interior point of that interval for all sufficiently small ε, since otherwise it would be concave there. By Theorem1 it has a unique switch from negative to positive curvature, located between the fixed x<x0 with negative curvature and the positive-curvature point. Taking arbitrarily small neighborhoods proves convergence of that switch to x0. This includes eventual existence of the switch for each chosen fixed d0.

Choose d_- and d_+ in (0,1/2) whose limiting x0 are respectively below and above ξ, separated from ξ by a positive margin. For sufficiently small fixed ε>0, their exact switches still bracket ξ. Hence f_{ε,d_-}''(ξ)>0 and f_{ε,d_+}''(ξ)<0 (label order irrelevant). Vary d0 continuously between them. The positive matrices remain irreducible for all x and all d0, so the simple-root curvature f''(ξ) is continuous in d0. Intermediate value gives d0 for which f''(ξ)=0. Since K v1≠0 throughout this family, Theorem1 ensures this is exactly the unique positive-half inflection, and strict curvature signs hold on both sides. Thus every desired ξ is attained, not merely approximated. In original t coordinates these widths are ξ/2, arbitrary in (0,1/2).

## Disconnected support: all remaining 3×3 matrices

For completeness, permuting coordinates of a disconnected S gives either three singleton blocks (constant f), or one 2×2 block and a singleton diagonal entry c0≥0. The associated two-dimensional branch is
g(x)=(a11+a22)/2 + sqrt(((a11−a22)/2)^2+s12²−x² k12²).
Here s12>0 and |k12|≤s12. If k12=0 this is constant; otherwise g is strictly decreasing for x∈(0,1), strictly concave inside its positive radicand domain and continuously concave to endpoints (including zero radicand at x=1). Then f=max(g,c0). If c0≤g(1), it is globally concave; if c0≥g(0), it is constant. In the strict intermediate case there is a unique crossing per half, with strict concavity on the central interval, constant outside, and an upward derivative jump at the positive-half crossing, violating concavity there. This is precisely the source-known direct-sum obstruction and is only included to make the dimension-three classification exhaustive. The crossing is not a smooth inflection.

No unrestricted higher-dimensional claim; the determinant remains even in x but can have powers beyond x², and the decisive scalar monotonicity above need not persist. The prior-known existence of midpoint concavity and examples of global failure are distinguished from exact classification here. No numerical evidence or computer-specific assumption is required.
