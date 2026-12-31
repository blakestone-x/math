# Exact minimal size of quadratic almost-Kakeya sets in dimension three over every finite field

## Abstract

For every prime power q and every polynomial map F:F_q²→F_q² of total degree at most two, the image of (s,x)↦(s,sx+F(x)) has cardinality at least q((q+1)/2)² for odd q and q²(q+2)/4 for even q. These values are exact, attained by the standard pair of squares in odd characteristic and by distinct shifted squares in even characteristic. No triangularity or separability is assumed. The key observation is a rigidity alternative involving the polar bilinear form and, in characteristic two, the pure-square part: either the exceptional directions are few, leaving a strong Cauchy–Schwarz bound, or two such directions force the quadratic map to be separable after a common linear change of coordinates. The theorem resolves the second-order gap of Bukh–Chao within this bounded-degree nontriangular class, and actually determines the exact finite minimum there.

## 1. Scope and prior

Bukh–Chao, *Sharp density bounds on the finite field Kakeya problem*, Discrete Analysis 2021:26, DOI 10.19086/da.30707, arXiv:2108.00074v2, §3 Theorem 1′ and §4, https://arxiv.org/pdf/2108.00074v2 , prove that all almost-Kakeya sets in F_q³ have size at least q³/(2−1/q)². Their §4 explicitly asks about the second-order gap with the standard odd-field upper construction q((q+1)/2)², whose relative coefficient of q^{-1} is 2 instead of the lower bound's 1. The present result concerns the exact minimum only for maps of degree at most two. In particular, the entire first-order polynomial conjecture of Slavov arXiv:1410.3701 is already covered by Bukh–Chao's general theorem and is not claimed as new. The companion *The sharp second-order density of triangular almost-Kakeya sets* proves a different structural extension for arbitrary functions triangular in any common basis; that manuscript is not needed for the separable argument below.

## 2. Theorem

Let F=F_q be a finite field of order q. For a polynomial map P:F²→F² whose coordinate polynomials have total degree at most two, set

    K_P={(s,sx+P(x)): s∈F, x∈F²}.

Then

    |K_P|≥q((q+1)/2)² if q is odd,
    |K_P|≥q²(q+2)/4   if q is even.                       (1)

For odd q the bound is attained by P(x_1,x_2)=(x_1²,x_2²), because for fixed s each coordinate of the output then ranges over a translate of the squares, exactly (q+1)/2 possibilities. This standard construction is credited to the literature as in Bukh–Chao. For even q take P(x_1,x_2)=(x_1²+a x_1,x_2²+c x_2) with a≠c. For s=a or c, one coordinate is bijective and the other two-to-one; at all other slopes both coordinates are two-to-one. The total size is (q−2)q²/4+2q²/2=q²(q+2)/4. This shifted-square construction and block balancing are explicit antecedents in the recent Munim Technologies manuscript, https://github.com/munimtechnologies/kakeya-small-fields , §§3–4 and §8. The exact quadratic lower bound and rigidity are the contributions here.

## 3. Odd characteristic proof

For the lower bound we write P(x)=Q(x)+Ax+b, where Q is homogeneous quadratic, A is linear and b is constant. Define the symmetric bilinear polarization

    B(w,h)=Q(w+h)−Q(w)−Q(h).

Because the characteristic is odd, B(h,h)=2Q(h). If Q is identically zero as a polynomial then B is zero; conversely B=0 implies Q=0. We distinguish these cases.

### 3.1. Affine maps

If Q=0 the image size for fixed s is q^{rank(sI+A)}. If the characteristic polynomial of A has no root in F, all sI+A are invertible, and |K_P|=q³. If it has one root, it splits (the matrix is 2×2); there is then either one or two exceptional values of s. With exactly one singular value, the total is at least (q−1)q²+1. With two distinct singular values, each singular matrix has rank one (its other eigenvalue is nonzero), so the total is (q−2)q²+2q. Both are at least q((q+1)/2)² for every q≥3. For the second, the difference is

    (q−2)q²+2q−q(q+1)²/4 = q(3q−7)(q−1)/4≥0.

For the first, its difference is (q−1)q²+1−q(q+1)²/4 = (3q³−6q²−q+4)/4. At q≥3, this is at least (3q²−q+4)/4>0 since 3q³−6q²≥3q². Thus the affine case is proved.

### 3.2. Counting collisions

Assume now that B≠0. Let N count ordered pairs of inputs to the map (s,x)↦(s,sx+P(x)) that have identical outputs. For equal inputs x=w this counts exactly q³ diagonal pairs, one for each (s,w). For unequal inputs, put h=x−w≠0. The equality of outputs is equivalent to

    s h + B(w,h)+Q(h)+Ah=0.                              (2)

For fixed (w,h), equation (2) determines at most one s; it has exactly one solution iff B(w,h)+Q(h)+Ah is in the line Fh. Equivalently, with the standard determinant of two column vectors in F², it holds iff

    det(h,B(w,h)) + det(h,Q(h)+Ah)=0.                    (3)

Call a projective direction [h]∈P¹(F) exceptional if det(h,B(w,h))=0 for every w. Such a direction is defined independently of the representative nonzero h, since the determinant is homogeneous of degree two in h. For a fixed standard basis e_1,e_2 of the w-space, exceptionality is precisely the simultaneous zero set of the binary homogeneous quadratics

    d_i(h)=det(h,B(e_i,h)),  i=1,2.

At least one of these polynomials is nonzero. Indeed, if both are identically zero, then for each i the linear map T_i:h↦B(e_i,h) has det(h,T_i h)=0 as a polynomial. A 2×2 linear map with this identity is scalar, by inspecting the coefficients of h_1²,h_1h_2,h_2². Thus B(w,h)=ℓ(w) h for a linear functional ℓ. Symmetry gives ℓ(w)h=ℓ(h)w for all h,w, and if ℓ were nonzero, taking w with ℓ(w)≠0 and a nonzero h∈ker ℓ would contradict this equality. So B=0, excluded. Since a nonzero homogeneous binary quadratic has at most two projective roots over any field, the number e of exceptional directions is at most two.

For a nonexceptional direction and each chosen nonzero representative vector h (there are q−1 vectors in the direction), (3) is a nontrivial affine linear equation in w_1,w_2. It has exactly q solutions w, and for every such solution there is a unique s. Thus each nonexceptional direction contributes exactly q(q−1) ordered unequal-input collisions.

In an exceptional direction, B(w,h) belongs to Fh for every w. Taking w=h gives 2Q(h)∈Fh, hence Q(h)∈Fh because q is odd. So condition (3) is now equivalent to Ah∈Fh, independent of w. An exceptional direction is therefore either an effective exceptional direction (A preserves it, in which case it contributes exactly q²(q−1) collisions) or an ineffective one (no collisions).

### 3.3. The rigidity alternative

If there are two effective exceptional directions, choose a basis u,v on these two distinct lines. Exceptionality gives

    B(u,u)∈Fu, B(v,v)∈Fv,
    B(u,v)∈Fv, B(v,u)∈Fu.

As the lines intersect only at zero and B is symmetric, B(u,v)=B(v,u)=0. Since Q(h)=B(h,h)/2, Q in this basis has the form

    Q(xu+yv)=α x² u + β y² v.

Effectiveness also gives Au∈Fu and Av∈Fv, so A is diagonal in this same basis. Translating by the constant b does not affect image sizes. For each s, the output map in this basis is therefore the direct product of two univariate maps

    x↦α x²+(s+a)x,   y↦β y²+(s+c)y.

If α and β are both nonzero, each univariate map has image size b_0=(q+1)/2 for every s by completing the square, so |K_P|=q b_0² exactly.

If exactly one coefficient (say α) is zero, the corresponding map is linear, has image size q except for one s, and has image size 1 for that s. The other coordinate has image size b_0 for all s. Their total is b_0((q−1)q+1)≥q b_0², since (q−1)q+1−q b_0=(q−1)(q−2)/2≥0. If both vanish the earlier affine case applies. The common basis change preserves the cardinality of K_P: x↦T x and the output vector↦T^{-1} of the same s-slice cancel the scalar term sI. Thus (1) holds for every map in the two-effective-directions case.

Otherwise at most one effective exceptional direction exists. With e≤2 and e_eff≤min(e,1), the preceding exact collision descriptions give

    N=q³+(q+1−e)q(q−1)+e_eff q²(q−1)
      ≤ q³+q²(q−1)+q²(q−1)
      = 3q³−2q².                                       (4)

The inequality also covers e=0, because then N=q³+(q+1)q(q−1)=2q³−q≤3q³−2q² for q≥2, equivalently q(q−1)²≥0. If e≥1, then q+1−e≤q and e_eff≤1, giving (4) immediately.

There are exactly q³ input pairs (s,x). By Cauchy–Schwarz applied to the output fibre sizes,

    |K_P| ≥ q^6/N ≥ q^4/(3q−2).                         (5)

For q≥5 this is strictly greater than q(q+1)²/4: after multiplication by positive denominators this reduces to q³−4q²+q+2>0, evident from q≥5. For the only remaining odd field q=3, (5) reads |K_P|≥81/7>11, and integrality gives |K_P|≥12=q((q+1)/2)². This completes the lower bound.

For q≥5, the argument also gives an exact extremizer classification among quadratic maps: equality forces two effective exceptional directions, and the separable case analysis then forces both quadratic coefficients in that basis to be nonzero. Conversely any such separable map attains equality, including arbitrary linear diagonal terms and constants. Over q=3 the theorem gives the exact minimum but this classification is not asserted.

## 4. Even characteristic proof

First consider q=2. The statement holds for every function P, not only quadratic. There are two s-slices, each nonempty. If either is a singleton then the map x↦sx+P(x) is constant at that slope, so the other slope differs from it by the identity on F² and is a bijection with image size 4. The total is then 5. Otherwise both slice images have size at least 2, giving total at least 4=q²(q+2)/4. Hence assume q≥4.

Use the same decomposition P=Q+Ax+b and the same polar form B. Equation (2), the collision criterion (3), and the diagonal count q³ hold unchanged. In characteristic two B is alternating: B(h,h)=0. On a two-dimensional space it has the form

    B(w,h)=det(w,h) c

for a fixed vector c. This follows by expanding B in a basis, using alternation and bilinearity; in characteristic two the minus sign in the determinant equals the plus sign.

### 4.1. Affine maps and nonzero polar form

If Q=0, the affine counts in §3.1 remain valid over even fields: either all slices bijective, exactly one singular slice of image size at least 1, or exactly two singular slopes of rank one. For q≥4, both (q−1)q²+1 and (q−2)q²+2q are strictly greater than q²(q+2)/4. For the latter the difference is q(3q−4)(q−2)/4>0, and for the former the difference is q²(3q−6)/4+1>0.

Suppose now B≠0, so c≠0. Exactly one projective h-direction is exceptional in the sense of §3.2: it is Fc. For any other direction h, choose w with det(w,h)≠0; then B(w,h) is a nonzero multiple of c, not parallel to h. Thus (3) is a nontrivial affine linear equation in w and has exactly q solutions. For the unique exceptional direction, simply bound the number of w by q² for each h, without assuming equation (3) is automatically satisfied. With q+1 projective directions and q−1 nonzero vectors in each, the collision count is at most

    N≤q³+q·q(q−1)+q²(q−1)=3q³−2q².

Cauchy–Schwarz gives |K_P|≥q^4/(3q−2)≥q²(q+2)/4. The last comparison is equivalent to (q−2)²≥0, and is strict for q≥4.

### 4.2. Pure squares and effective directions

The remaining case is B=0 but Q≠0. Then both homogeneous coordinate polynomials of Q are pure squares, with no x_1x_2 terms. In particular Q(t v)=t² Q(v) for every vector v and scalar t, and under any linear change of coordinates over F the pure-square property is preserved by characteristic two. The homogeneous cubic

    C(v)=det(v,Q(v))

is a nonzero polynomial. In fact, if Q=(a x_1²+b x_2²,c x_1²+d x_2²), then C=c x_1³−a x_1²x_2+d x_1x_2²−b x_2³, which vanishes identically only when Q=0. (The minus signs denote the field operations, also in characteristic two.) Therefore C has at most three projective roots. Write D(v)=det(v,Av), a homogeneous quadratic, allowed to be identically zero.

For h=t v, t∈F^\times, the collision condition (3) is

    t C(v)+D(v)=0.

An effective direction is a projective v with C(v)=D(v)=0. It contributes q−1 choices of t and all q² choices of w. For any direction with C(v)≠0 there is at most one possible t∈F^\times (computed from D(v)); for an ineffective root of C no t works. Let r be the number of effective directions.

If r≤1, there are at most 2q−1 possible nonzero vectors h which can give a collision: for r=1 there are q−1 on the effective line and at most one in each of the remaining q directions; for r=0 there are at most q+1≤2q−1. Thus

    N≤q³+q²(2q−1)=q²(3q−1).

Cauchy–Schwarz gives |K_P|≥q^4/(3q−1). For q≥8 this is strictly greater than q²(q+2)/4, since the inequality reduces to q²−5q+2>0. For q=4 the same bound equals 256/11>23, so the integer cardinality is at least 24=q²(q+2)/4. Together with the already treated q=2, this proves the lower bound whenever r≤1.

If r≥2, take two distinct effective directions as a basis. By the pure-square property and effectiveness of these two directions, Q and A are diagonal in this basis in the sense

    Q(xu+yv)=α x² u+β y² v,    Au=a u, Av=c v.

Indeed Q of each basis vector lies on its own line; no cross term occurs because Q is pure-square. Thus as in §3.3 the image is a direct product at fixed s of two univariate maps, now α x²+(s+a)x and β y²+(s+c)y.

When both α,β are nonzero, each coordinate image has q elements at its exceptional slope and q/2 otherwise, since the corresponding additive polynomial has kernel size 1 or 2. If a≠c the resulting size is q²(q+2)/4, and if a=c it is (q−1)q²/4+q²=q²(q+3)/4, strictly larger. When one of α,β is zero, say α=0, its coordinate is linear with image size 1 at s=a and q otherwise. If a=c the total size is (q−1)q²/2+q=q³/2−q²/2+q; if a≠c it is (q−2)q²/2+q²+q/2=q³/2+q/2. Both exceed q²(q+2)/4 for q≥4, since the smaller minus the target is q(q−2)²/4>0. Both coefficients cannot vanish in the present Q≠0 case.

This completes the proof of (1) in even characteristic. It also determines all extremizers for even q≥8: the affine and nonzero-polar cases are strict, and the r≤1 case is strict, so the map must be separable by a common linear basis change as above, with both quadratic coefficients nonzero and the two linear coefficients distinct. Conversely every such map attains the minimum. The theorem asserts the exact minimum for q=2 and 4 without claiming a classification of the extremizers in those two small fields.

## 5. Conclusion and priority scope

The theorem is an exact finite-field improvement on the Bukh–Chao lower bound for the nontriangular class of all degree-two polynomial maps in dimension three. The q³/4 leading scale and the standard unshifted square construction were already known; the balanced shifted-square construction is elementary. The collision count and linear-algebra dichotomies above give the stronger exact lower bounds, with rigidity/equality classifications for odd q≥5 and even q≥8. No unrestricted second-order almost-Kakeya claim is made.

Bukh–Chao arXiv:2108.00074v2 §3–4 supplies the general almost-Kakeya leading bound and the odd-field second-order question. The older Slavov conjecture is credited as covered by that theorem. The recent Munim Technologies manuscript, https://github.com/munimtechnologies/kakeya-small-fields , §§3–4 and §8, develops shifted-square block balancing, one-coordinate pair counting and entropy-product/quotient bounds; these are antecedents. The exact degree-two cardinality lower bound in dimension three and its rigidity classification are the distinct results here.
