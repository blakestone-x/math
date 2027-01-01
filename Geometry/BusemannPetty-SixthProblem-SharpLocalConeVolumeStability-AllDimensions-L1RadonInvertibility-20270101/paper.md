# A sharp local stability theorem for the sixth Busemann–Petty problem in every dimension

## Abstract and theorem

The sixth Busemann–Petty problem (1956) asks which origin-symmetric convex bodies minimize the largest inscribed central-section cone volume relative to the body's volume. Ellipsoids are conjectured minimizers in every dimension n>=3. Ryabogin, Tatarko, Yaskin and Zvavitch recently solved this problem globally in dimension three (arXiv:2612.37716v1, December 22, 2026), by a sharp inequality for the polar of the intersection body. Their same paper demonstrates that this stronger polar-volume inequality is false arbitrarily close to the ball in every dimension n>=5. That does not disprove the actual sixth problem.

We show that the actual sixth inequality holds in a full Banach–Mazur neighborhood of the ellipsoids in every dimension n>=3, with strictness and a sharp quantitative stability exponent. The result requires no boundary regularity, and works even in the higher dimensions where the stronger polar-volume inequality fails locally.

Let K be an origin-symmetric convex body in R^n, let B denote the Euclidean unit ball, let κ_j denote the volume of the j-dimensional Euclidean unit ball, and write
```
A_K(u)=|K intersect u^perp|_{n-1},
D(K)=(κ_n/κ_{n-1}) max_{u in S^{n-1}} h_K(u) A_K(u)/|K| - 1.
                                                               (1)
```
Here h_K is the support function. The largest cone based on K intersect u^perp and with vertex in K has volume h_K(u)A_K(u)/n, so D is the normalized deficit in the sixth problem. On every centered ellipsoid D=0 by affine invariance.

Use the origin-symmetric Banach–Mazur distance
```
d_BM(K,B)=inf{lambda>=1: E subset K subset lambda E
                       for a centered ellipsoid E},
delta(K)=d_BM(K,B)-1.
```

**Theorem.** For every fixed n>=3 there are constants c_n>0 and eta_n>0 such that every origin-symmetric convex body K with delta(K)<=eta_n satisfies
```
D(K) >= c_n delta(K)^((n+1)/2).                        (2)
```
In particular the sixth Busemann–Petty inequality holds locally around the ball, with equality precisely for ellipsoids.

The exponent (n+1)/2 is optimal. For the explicitly truncated balls
```
K_t = B intersect {|x_n|<=1-t}, 0<t<1-1/sqrt(2),
```
one has the exact identities
```
max_u h_{K_t}(u)A_{K_t}(u) = κ_{n-1},
d_BM(K_t,B)=sqrt(2-(1-t)^2).
                                                               (3)
```
As t tends to zero,
```
D(K_t) ~ [2^((n+3)/2) κ_{n-1}/((n+1)κ_n)]
             delta(K_t)^((n+1)/2).                    (4)
```
Thus no uniform positive lower bound with a smaller power of the Banach–Mazur distance excess is possible, even arbitrarily close to the ball. We do not claim an optimal coefficient in (2), nor a global theorem for arbitrary distant bodies in dimensions n>=4.

### Exact source and prior scope

- H. Busemann and C. M. Petty, *Problems on convex bodies*, Math. Scand. 4 (1956), 88–94, Problem 6, p91.
- D. Ryabogin, K. Tatarko, V. Yaskin and A. Zvavitch, *Solutions to the sixth and eighth Busemann-Petty problems in R^3*, arXiv:2612.37716v1, https://arxiv.org/pdf/2612.37716 . Their introduction pp1–2 formulates the exact normalized cone problem and affine covariance; Theorems 1–2 settle the global sixth problem in dimension three; Theorem 3 solves the eighth problem in that dimension. Section 6 and Theorem 11 analyze the stronger polar-intersection functional and prove counterexamples in n>=5 arbitrarily near the ball. The Radon multipliers used below are classical and also explicitly given in their Eq (6.1). The present theorem does not purport to extend their polar-volume inequality.
- M. Alfonseca, F. Nazarov, D. Ryabogin and V. Yaskin, *A solution to the fifth and the eighth Busemann-Petty problems in a small neighborhood of the Euclidean ball*, Adv. Math. (2021), arXiv:2101.08384, https://arxiv.org/abs/2101.08384 . This proves local rigidity for the different fifth (constant cone function) and eighth (curvature equation) problems; it is an important antecedent for local harmonic techniques. Their rigidity result does not assert the sharp lower bound on the **maximum** in the sixth problem. Isotropic normalization and linearization of the Radon transform are standard and used in their work.
- H. Martini, Z. Mustafaev and S. M. Zarbaliev, *Some new minimax inequalities for centered convex bodies*, Aequationes Math. 99 (2025), 1143–1152, DOI 10.1007/s00010-024-01109-6, https://link.springer.com/article/10.1007/s00010-024-01109-6 . Their introduction distinguishes the maximum problem BP6 from the corresponding maximum of the minimum, which they address. No first claim is made for the affine invariance, the cone interpretation, or the classical Radon transform.

The scope claimed here is the actual sixth problem locally in every n>=3, including a sharp nonsmooth Banach–Mazur stability exponent and exact truncated-ball witness. The proof below is independent of the stronger polar-intersection-body quantity.

## 1. Affine invariance and near-ball normalization

For an invertible linear map T, u in S^{n-1} and v=T^T u/|T^T u|, one has
```
h_{TK}(u)=|T^T u| h_K(v),
A_{TK}(u)=|det T| A_K(v)/|T^T u|.
                                                               (5)
```
The first identity is the support-function transformation rule. For the second, T maps K intersect v^perp to TK intersect u^perp, and its (n-1)-dimensional volume Jacobian on v^perp is |det T| |T^{-T}v|=|det T|/|T^T u|. The map u→v is bijective. Since |TK|=|det T||K|, (5) proves affine invariance of D; the Banach–Mazur distance is invariant by definition.

We may therefore put K into a convenient near-ball position. Given delta=delta(K)>0 small, first choose a linear image satisfying
```
B subset K subset (1+2delta)B,
```
using the infimum definition (when delta=0 the body is an ellipsoid and the conclusion follows from (5); the usual compactness argument for Banach–Mazur distance identifies its equality case). Define its unnormalized coordinate second-moment tensor in spherical form
```
M = integral_{S^{n-1}} rho_K(u)^(n+2) u u^T dσ(u),
```
with dσ the spherical probability measure. Up to a positive scalar this equals integral_K x x^T dx, by polar coordinates. Since rho_K lies between 1 and 1+2delta, the eigenvalues of nM lie between 1 and (1+2delta)^(n+2), because integral uu^T dσ=I/n. Apply A=(nM)^(-1/2). The covariance tensor integral_{AK} x x^T dx=|det A| A (integral_K x x^T dx) A^T is a scalar multiple of I. Also A has singular values between (1+2delta)^(-(n+2)/2) and 1, so its new radial function lies in a shell whose radii are both 1+O_n(delta). A final ordinary dilation makes its mean radial function equal to one and retains isotropy. Write, in this final position,
```
rho_K = 1+f,     integral f dσ=0,     ε=||f||_infty.
                                                               (6)
```
Then f is continuous and even, epsilon<=C_n delta for all sufficiently small delta, and covariance isotropy holds exactly. Conversely B(1-epsilon) subset K subset B(1+epsilon) when epsilon<1, so
```
delta <= (1+epsilon)/(1-epsilon)-1 <= 4epsilon
                                                               (7)
```
if epsilon<=1/2. Thus epsilon is quantitatively comparable to delta in this normalization, except the trivial ellipsoid case where both are zero.

Importantly, isotropy almost removes the degree-two spherical harmonic in an L1 sense sufficient even for nonsmooth K. Let pi_2 be spherical harmonic projection onto degree two. Every degree-two harmonic on the sphere is u^T Q u with Q symmetric trace free. Covariance isotropy gives
```
pi_2((1+f)^(n+2))=0.
```
Expanding for |f|<=epsilon<=1/2 gives
```
(1+f)^(n+2)=1+(n+2)f+e,
|e(u)|<=C_n epsilon |f(u)|.
```
Since pi_2 annihilates constants and is bounded on L1 (its continuous finite-rank kernel is bounded), we obtain
```
||pi_2 f||_1 <= C_n epsilon ||f||_1.                    (8)
```
All Lp norms here and below are with respect to probability measure dσ. There is no differentiability or implicit-function theorem assumption in this normalization.

## 2. An L1 lower bound for the linearized cone operator

Define the normalized spherical Radon transform R by probability averaging over the equator perpendicular to u. It is positive, R1=1, preserves the spherical integral and is a contraction on L1. It is self-adjoint under pairings (by the symmetry of the uniform perpendicular pair law) and commutes with rotations; all these facts first follow for continuous functions and extend to L1 as appropriate. For every even spherical harmonic degree l=2k its real scalar multiplier is
```
gamma_l=(-1)^k product_{j=1}^k (2j-1)/(n+2j-3).
                                                               (9)
```
In particular gamma_0=1, gamma_2=-1/(n-1) and gamma_4=3/[(n-1)(n+1)].

Put
```
L = I+(n-1)R.
```
It annihilates all degree-two harmonics. We prove directly that it has a bounded inverse on the even L1 subspace orthogonal to degrees zero and two. The point of L1 rather than just L2 is that a one-sided maximum might arise from a sharp negative dimple; an L2 norm alone would not give the optimal stability exponent without further work.

Let pi_l be the projection onto the finite-dimensional harmonic space H_l, with dimension d_l. The addition theorem kernel satisfies |Z_l(u,v)|<=d_l for probability normalization: the sum of squares of an orthonormal basis at any point equals d_l by rotation invariance and integration, and Cauchy–Schwarz bounds the mixed kernel. Thus
```
||pi_l g||_infty <= d_l ||g||_1.
                                                               (10)
```
The standard dimension formula gives d_l=O_n((1+l)^(n-2)). From the product (9) one has |gamma_{2k}|<=C_n (1+k)^(-(n-2)/2): write each factor as 1-(n-2)/(n+2j-3), use log(1-x)<=-x and compare the harmonic sum with a logarithm. Also the absolute values decrease with every successive even degree, so |gamma_l|<=gamma_4 for all even l>=4. Since n>=3, we have
```
(n-1)gamma_4=3/(n+1)<1.
                                                               (11)
```

Let W be the closed subspace of even L1 functions with pi_0 and pi_2 zero. For g in W and integer j>=6, the harmonic series for R^j g converges absolutely in the uniform norm, because (10) gives majorant
```
||g||_1 sum_{l>=4 even} d_l |gamma_l|^j
```
and this sum is finite already for j=6: its terms are O_n(l^(-2(n-2))). The series indeed equals R^j g as an L1 function, since the multipliers and self-adjointness give identical harmonic moments, and finite spherical polynomials are dense in continuous functions. Equality as L1 functions follows from uniqueness of signed finite measures under continuous test functions. This justifies the series without assuming the original L1 harmonic expansion converges pointwise.

Using monotonicity of |gamma_l| and gamma_4 gives, for j>=6,
```
||(n-1)^j R^j g||_1
 <= [(n-1)^6 sum_{l>=4 even} d_l |gamma_l|^6]
       ((n-1)gamma_4)^(j-6) ||g||_1.
                                                               (12)
```
For smaller j, use the L1 contraction. Consequently the operator series
```
T = sum_{j>=0} (-(n-1)R)^j
```
converges absolutely in operator norm on W and, by multiplying finite partial sums and taking the limit, is the inverse of L on W. In particular there exists b_n>0 depending only on n such that
```
||L g||_1 >= b_n ||g||_1  for all g in W.
                                                               (13)
```
One can take b_n as the reciprocal of the summed finite and geometric operator norm bound from (12). We need only its strict positivity.

Apply this to g=f-pi_2 f in (6). It belongs to W because f has mean zero and is even. Since L(pi_2 f)=0, equation (8) implies, for epsilon sufficiently small depending only on n,
```
||L f||_1=||L g||_1
  >= b_n ||g||_1
  >= b_n (1-C_n epsilon)||f||_1
  >= (b_n/2)||f||_1.                                   (14)
```
This is the required stable lower bound for the linearized cone operator after normalization.

## 3. Local sixth inequality and L1 stability

In normalized coordinates write
```
v=|K|/κ_n=integral (1+f)^n dσ.
```
Because f has mean zero, Taylor's formula and epsilon<=1/2 give
```
|v-1| <= C_n epsilon ||f||_1.                          (15)
```
The central section function is given exactly by polar integration in each hyperplane:
```
A_K(u)=κ_{n-1} R((1+f)^(n-1))(u).
```
Positivity and L1 contraction of R imply the following L1 expansion, uniform for epsilon small:
```
(1+f) R((1+f)^(n-1)) = 1+L f + e_1,
||e_1||_1 <= C_n epsilon ||f||_1.                     (16)
```
Indeed write (1+f)^(n-1)=1+(n-1)f+e_0 with |e_0|<=C_n epsilon |f|. Multiplying its Radon transform by 1+f, the error consists of (n-1)f Rf, R e_0 and f R e_0. Each has the stated L1 bound by epsilon, contraction and the triangle inequality.

Set
```
G=(1+f) R((1+f)^(n-1)) - v.
```
Equations (15)–(16) give
```
||G-L f||_1<=C_n epsilon ||f||_1.
                                                               (17)
```
Moreover integral Lf=(1+(n-1))integral f=0 because R preserves the mean. Thus
```
|integral G|<=C_n epsilon ||f||_1.                    (18)
```
Together with (14), this proves
```
||G||_1>= (b_n/2-C_n epsilon)||f||_1.
```
For any real function G on a probability space, its positive part G_+ satisfies
```
integral G_+ = (||G||_1+integral G)/2.
```
Choosing epsilon small enough in terms of n and b_n, the preceding bounds yield
```
max_{u} G(u) >= integral G_+ >= c'_n ||f||_1.           (19)
```
If f=0 the assertion is trivial. Otherwise continuous G has strictly positive maximum by the bound (since integral G_+>0). This also justifies max G>=integral G_+ in the nontrivial case; a negative everywhere function would have integral G_+=0, but the displayed lower bound excludes that.

Convexity is not needed for the next elementary comparison beyond the definition of the support and radial functions: any body with origin in its interior satisfies h_K(u)>=rho_K(u), by taking its point rho_K(u)u. The Radon section factor is positive. Consequently
```
max_u h_K(u) R(rho_K^(n-1))(u)-v
 >= max_u G(u)
 >= c'_n ||f||_1.
```
By (1), the left side divided by v is exactly D(K). Since v is bounded above in the near-ball shell, we have proved
```
D(K) >= c''_n ||f||_1                                  (20)
```
in the volume-moment normalized position of Section 1, with no differentiability hypothesis on K. In particular an ellipsoid is the unique local equality case after restoring affine invariance. This step bypasses the polar-volume inequality entirely.

## 4. From radial L1 to the sharp Banach–Mazur power

It remains to bound the normalized radial L1 deviation below in terms of epsilon=||f||_infty. Because rho_K lies between 1-epsilon and 1+epsilon, K contains the ball of radius 1-epsilon. At least one of the two following cases occurs by the definition of epsilon (and compactness of the sphere).

Inward point: suppose rho_K(u)=1-epsilon for some u. A supporting hyperplane at (1-epsilon)u must be perpendicular to u: its unit outward normal nu has (1-epsilon)u dot nu>=1-epsilon because the inner ball is contained in K, and this forces nu=u. Thus for any v with angle θ from u and cos θ>0,
```
rho_K(v) <= (1-epsilon)/cos θ.
```
For θ<=sqrt(epsilon)/8, say, cos θ>=1-epsilon/128, which gives rho_K(v)<=1-epsilon/2 for 0<epsilon<=1/4. (Indeed (1-epsilon)/(1-epsilon/128)<=1-epsilon/2.) Therefore |f|>=epsilon/2 on a spherical cap of angular radius proportional to sqrt(epsilon).

Outward point: suppose rho_K(u)=1+epsilon. The convex hull of this point and the entire inner ball contains the ball with center a u and radius b where
```
a=(3/4)(1+epsilon),  b=(1/4)(1-epsilon).
```
This follows by taking all convex combinations with weights 3/4 and 1/4. For r=1+epsilon/4 and direction v at angle θ from u,
```
|r v-a u|^2=(r-a)^2+2ar(1-cos θ).
```
For epsilon<=1/4, one has r-a=1/4-epsilon/2 and
```
b^2-(r-a)^2
 = (epsilon/4)(1/2-3epsilon/4) >= (5/64)epsilon.
```
Also a r <= (3/4)(5/4)(17/16)<1. Hence for θ<=sqrt(epsilon)/8, the additional term is <=ar θ^2<=epsilon/64, smaller than the positive gap. Thus r v is inside the displayed ball, hence in K, and rho_K(v)>=1+epsilon/4 on this entire cap.

On S^{n-1} the probability measure of a cap of small radius c sqrt(epsilon) is >=c_n epsilon^((n-1)/2). This follows directly by spherical coordinates integrating sin^(n-2) θ for θ in a small interval. In either case,
```
||f||_1 >= c_n epsilon^((n+1)/2).
                                                               (21)
```
Combining (20), (21) and (7), and using epsilon<=C_n delta from the normalization to ensure all smallness conditions whenever delta<=eta_n for sufficiently small fixed eta_n>0, proves (2). The exponent arises from an extremal radial deficit of height epsilon on an angular cap of radius sqrt(epsilon); no smoothness is imposed on K.

## 5. Sharpness: exact truncated-ball witness and its affine distance

Let 0<t<1-1/sqrt(2) and put c=1-t, K_t=B intersect {|x_n|<=c}. Since K_t subset B, for every u, h_{K_t}(u)<=1 and A_{K_t}(u)<=κ_{n-1}. There is a direction attaining both bounds: take u=(e_1+e_n)/sqrt(2). Its unit point u belongs to K_t because |u_n|=1/sqrt(2)<c, so h=1. In the perpendicular hyperplane u^perp, the maximum possible |x_n| over x in the unit central section is |P_{u^perp}e_n|=1/sqrt(2)<c. Thus the entire unit (n-1)-ball cross section survives the truncation and A=κ_{n-1}. Consequently the first equality of (3) holds.

We compute its exact centered Banach–Mazur distance to B. In direction u let z=u_n^2 in [0,1]. Then
```
rho_{K_t}(u)^(-2)=g(z)=max(1,z/c^2).
```
A centered ellipsoid has equation x^T Q x<=1 with Q positive definite, and radial inverse square u^TQu. The sandwich E subset K_t subset lambda E is equivalent to
```
g(z)<=u^T Q u<=lambda^2 g(z) for all u.
                                                               (22)
```
If such a Q exists, average it over the symmetry group O(n-1) on the first coordinates and reflection in the last coordinate. The inequalities (22) are linear in Q and invariant under these rotations/reflections, so the averaged positive definite matrix also satisfies (22). It has quadratic form a+(b-a)z for scalars a,b>0. At z=0 and z=1, the lower bound in (22) forces a>=1 and b>=1/c^2. Thus every such averaged quadratic form dominates pointwise the chord
```
Q_*(z)=1+(c^(-2)-1)z.
```
This chord in turn dominates the convex function g(z) (it connects its endpoint values). Hence the minimal possible lambda^2 is exactly max Q_*(z)/g(z): it is necessary by pointwise domination, and sufficient taking this positive definite diagonal matrix.

For 0<=z<=c^2 the ratio is 1+(c^(-2)-1)z, increasing to 2-c^2. For c^2<=z<=1 it equals c^2/z+1-c^2, decreasing from 2-c^2 to 1. Its maximum is therefore 2-c^2, proving the second equality of (3):
```
d_BM(K_t,B)=sqrt(2-c^2)=sqrt(1+2t-t^2).
```
In particular delta(K_t)=t+O(t^2).

The removed volume consists of two spherical caps:
```
κ_n-|K_t|=2κ_{n-1} integral_{1-t}^1 (1-z^2)^((n-1)/2) dz
 ~ [2^((n+3)/2) κ_{n-1}/(n+1)] t^((n+1)/2).
```
For the last estimate put z=1-a, so 1-z^2=2a-a^2, and integrate a from 0 to t. Since the maximum cone product is exactly κ_{n-1},
```
D(K_t)=κ_n/|K_t|-1
      =(κ_n-|K_t|)/|K_t|.
```
As |K_t| tends to κ_n and delta(K_t)~t, this is exactly the asymptotic (4). Hence the stability power in (2) is optimal. This completes the proof.

## Source and review scope

The actual recent arXiv:2612.37716v1 theorem statement and its Eq (6.1) and Section 6 were directly checked. It resolves BP6 globally in n=3 but gives higher-dimensional counterexamples only to the stronger polar-intersection-functional inequality, not to BP6. The present result is a local BP6 inequality with a sharp Banach–Mazur stability power for every n>=3. The classical Radon spectral multipliers, affine covariance, and isotropic normalization are explicitly prior. The truncated-ball exact Banach–Mazur calculation and L1 norm argument are provided in full. Fresh current searches for the actual sixth-problem local cone-volume stability and all-dimensional sharp exponent found no matching result; they returned the credited fifth/eighth local rigidity, 2024 minimax paper, and recent three-dimensional global answer. Broad own repository filename searches and raw WRS 14,045/AIRR 5,212 entries likewise found no matching local-sixth stability result. Three independent peer cold reviews of the full 20,324-byte mathematical text passed, including direct source/multiplier scope, L1 inverse via harmonic powers, isotropic normalization with the degree-two residual, positive-part maximum, both convex cap estimates, exact averaged quadratic ellipsoid optimization and cap-volume asymptotic. This final revision changes only the source and review receipt.
