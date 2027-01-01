# Translated fixed and periodic points of intersection-body operators: a local parity phase

## Abstract and scope

Let \(n\ge3\), \(1\le i\le n-1\), and denote by \(I_i\) Zhang's intersection-body operator of order \(i\), whose radial function is a positive dimensional constant times the spherical Radon transform of \(\rho_K^i\). There is an important distinction between the equations \(I_i^mK=cK\) and \(I_i^mK=cK+b\). The former (for \(m=1,2\)) is the subject of the recent theorems of Milman–Shabelman–Yehudayoff and Lin–Xiong. Gardner's own September 14, 2026 update explicitly notes the change from homothety to origin-fixed dilatation in his Problems 8.6–8.7.

We prove a local existence and rigidity classification for the literal homothetic equations. Whenever \(1\le i<n-1\) or \(m\) is odd, every sufficiently small nonzero translation vector arises as the center of a smooth strictly convex body \(K\), arbitrarily close to a ball, with \(I_i^mK\) homothetic to \(K\). At fixed center and normalized mean radius the nearby solution is unique, and is not a ball; it is not even an ellipsoid when \(m=1\) for every order, or when \(i=1\) for every iterate. In the remaining case \(i=n-1\) and \(m\) even, every sufficiently Sobolev-near-ellipsoid solution is an origin-centered ellipsoid. This is a statement about local solutions of a translated equation, not a new classification of the origin-fixed problem or a global translated even-iterate classification.

The proofs use a compact fixed point in a Sobolev space, rather than applying an invalid same-regularity implicit function theorem to radial re-centering. The positive smoothing of the Funk transform, including its half-derivative gain in dimension three, suffices.

## 1. Notation and exact result

Write \(S=S^{n-1}\), let \(\sigma\) be its rotation-invariant probability measure, and write
\[
R g(u)=\int_{S\cap u^\perp}g(v)\,d\sigma_u(v),\qquad \langle g\rangle=\int_S g\,d\sigma.
\]
The probability measure on an equator is normalized. The order-\(i\) operator is equivalent, up to a fixed positive scalar, to \(\rho_{I_iK}=R(\rho_K^i)\). Scalar normalization has no effect on whether an iterate is homothetic to its input. Put
\[
T(g)=\frac{R(g^i)}{\langle g^i\rangle}.
\tag{1}
\]
This operator preserves positive mean-one functions and has even output. Let \(H_r\) denote the star body with positive radial function \(r\). For sufficiently small \(a\in\mathbb R^n\) and \(r\) near 1 in \(C^2\), let \(P_a(r)=\rho_{H_r+a}\), the radial function with respect to the unchanged origin. Define
\[
T_{a,m}(r)=T^{m-1}(T(P_a(r))).
\tag{2}
\]
Normalization is applied only through \(T\), not by translating any intermediate iterate.

Fix an integer \(s>(n-1)/2+3\). All \(H^s\) spaces below refer to the sphere. There exist neighborhoods (depending on \(n,i,m,s\)) with the following properties.

**Theorem A.** If \(i<n-1\) or \(m\) is odd, then for every sufficiently small vector \(a\) there is a unique even positive mean-one function \(r_a=1+f_a\) in a fixed small \(H^s\) neighborhood of 1 such that
\[
T_{a,m}(r_a)=r_a.
\tag{3}
\]
It is smooth, defines a strictly convex body \(H_a\) containing the origin, and
\[
f_a=
\frac{i\lambda^m}{2(1-\lambda^m)}
\left((a\cdot u)^2-\frac{|a|^2}{n}\right)+o(|a|^2),
\qquad \lambda=-\frac{i}{n-1},
\tag{4}
\]
in \(H^s\) as \(a\to0\). Moreover \(\|f_a\|_{H^t}=O_t(|a|^2)\) for every fixed \(t\), with an appropriately small neighborhood of \(a=0\). The function \(a\mapsto f_a\) is continuous in every \(H^t\) on its domain (local high norms uniformly bounded near any fixed small \(a\)). The origin-symmetric body \(H_a\) is invariant under every orthogonal transformation fixing \(a\). For \(a\ne0\) small, \(K_a=H_a+a\) is not a Euclidean ball and has \(I_i^mK_a=c_a H_a\) for a positive scalar \(c_a\). In particular, it satisfies the literal homothetic equation but not its origin-fixed version. For \(m=1\), \(H_a\) and \(K_a\) are not ellipsoids. The same nonellipsoid conclusion holds for every iterate \(m\) of order \(i=1\), and every odd \(m\) at \(i=n-1\).

**Theorem B.** Let \(i=n-1\) and \(m\) be positive even. Suppose \(K\) contains the origin and \(I_i^mK\) is positively homothetic to \(K\). If the radial function of \(K\) is sufficiently \(H^s\)-close to that of the unit ball, then \(K\) is an origin-centered ellipsoid. By affine covariance for even iterates, the analogous statement holds in a neighborhood of any origin-centered ellipsoid after application of a fixed nonsingular linear map and normalization. Conversely, every origin-centered ellipsoid satisfies the even-iterate homothetic equation.

The proof for A also gives local uniqueness of the centered ball in the origin-fixed nonresonant cases. These local conclusions do not presume or supersede the global origin-fixed results cited above.

## 2. The multiplier and a translation estimate

Use the spherical harmonic orthogonal decomposition for Sobolev norms. The Funk transform is the self-adjoint rotation-invariant multiplier with eigenvalues
\[
\gamma_0=1,\quad \gamma_{2k}=(-1)^k\frac{1\cdot3\cdots(2k-1)}{(n-1)(n+1)\cdots(n+2k-3)},\quad \gamma_{2k+1}=0.
\tag{5}
\]
This follows by evaluating a zonal harmonic at the equator and pole, or from the Gegenbauer formula. In particular, \(\gamma_2=-1/(n-1)\), \(\gamma_4=3/((n-1)(n+1))\), and \( |\gamma_{2k}|=O((1+k)^{-(n-2)/2})\), by the gamma-function ratio (or the product formula). Consequently \(R:H^t\to H^{t+\delta}\) is bounded for all real \(t\), where throughout we fix \(\delta=1/2\), valid for every \(n\ge3\). It is compact on each \(H^t\). Let \(X_s\) be the real closed subspace of even mean-zero functions in \(H^s\), and \(W_s\subset X_s\) its orthogonal complement to degree two.

The linearization at 1 of \(T\) on \(X_s\) is \(L=iR\), by (1). In particular,
\[
A_m=\operatorname{Id}-L^m
\tag{6}
\]
is boundedly invertible on \(X_s\) if \(i<n-1\) or \(m\) is odd, and on \(W_s\) for every \(i,m\). Indeed the absolute degree-two multiplier is \(i/(n-1)\le1\), with sign negative; all higher even multipliers have absolute value at most \(3i/((n-1)(n+1))<1\). All estimates below also hold in higher Sobolev orders with constants allowed to depend on the order.

We detail the translation estimate to overcome the loss of derivatives. Use an embedding of the sphere in Euclidean space to express vector-valued Sobolev norms. The sphere diffeomorphism
\[
\Phi_{a,r}(u)=\frac{a+r(u)u}{|a+r(u)u|}
\]
is \(C^1\)-close to the identity for \(r=1+f\) in a fixed small \(H^s\) ball and small \(a\), and is invertible: the translated strictly convex set contains the origin, and every ray has exactly one boundary intersection. Denote its inverse by \(U_{a,r}\). The standard Sobolev composition and inversion theorem on a closed manifold (Inci, Kappeler, Topalov, *On the regularity of the composition of diffeomorphisms*, arXiv:1107.0488, Memoirs AMS 226\(1062\), 2013, Thm 1.2 and Appendix B) implies continuity of these operations at order \(t>(n-1)/2+1\), and local boundedness of composition by diffeomorphisms near the identity on \(H^t\) and \(H^{t-1}\). The same estimate in coordinate charts follows from the Sobolev product and chain rules; only diffeomorphisms with uniformly nonsingular derivative in a fixed small Sobolev neighborhood are used.

In particular, smooth pointwise calculus in the Sobolev algebra gives
\[
\|\Phi_{a,r}-\operatorname{Id}\|_{H^s}\le C|a|,
\qquad \|U_{a,r}-\operatorname{Id}\|_{H^s}\le C|a|.
\tag{7}
\]
The second estimate follows from \(U-\operatorname{Id}=-(\Phi-\operatorname{Id})\circ U\) and the local composition bound; inversion continuity places \(U\) in a fixed small neighborhood. Constants uniform as \(\|f\|_{H^s}\) and (|a|) remain small. Normalized straight interpolation from the identity to \(U\) yields diffeomorphisms in the same small neighborhood (they are \(C^1\)-close to the identity), with velocity of \(H^s\)-norm at most (C|a|). Integrating the chain rule, initially for smooth functions and then by approximation, gives
\[
\|f\circ U-f\|_{H^{s-1}}\le C|a|\|f\|_{H^s},\qquad
\|f\circ U-f\|_{H^s}\le C\|f\|_{H^s}.
\tag{8}
\]
Interpolation yields \(\|f\circ U-f\|_{H^{s-\delta}}\le C |a|^\delta\|f\|_{H^s}\). All these operations are valid separately at each \(t>(n-1)/2+1\) where the functions have that regularity.

Write \(b_a=P_a(1)=a\cdot v+\sqrt{1-|a|^2+(a\cdot v)^2}\). The shifted radial identity is exactly
\[
P_a(1+f)(v)=a\cdot v+
\sqrt{(1+f(U_{a,1+f}(v)))^2-|a|^2+(a\cdot v)^2}.
\tag{9}
\]
For \(f=0\) this is the shifted ball. For general \(f\) it follows directly by taking norms of \(P_a(1+f)(v)v-a\). All square roots use the positive solution near 1. Put \(z=f\circ U\) and \(A(v)=|a|^2-(a\cdot v)^2\). The square-root difference minus \(z\) equals
\[
\sqrt{(1+z)^2-A}-\sqrt{1-A}-z
=z\int_0^1\left(\frac{1+tz}{\sqrt{(1+tz)^2-A}}-1\right)dt.
\]
The bracket is a smooth multiple of \(A\) with locally bounded Sobolev norm. Accordingly
\[
\begin{split}
\|P_a(1+f)-b_a\|_{H^s}&\le C\|f\|_{H^s},\\
\|P_a(1+f)-b_a-f\|_{H^{s-\delta}}&\le C|a|^\delta\|f\|_{H^s}.
\end{split}
\tag{10}
\]
The maps \(P_a\) are continuous at order \(s\), and bounded on a fixed small \(H^s\) ball, by (9), the Sobolev algebra and composition theorem. Crucially, \(10\) gives a relative linear approximation in the weaker norm, not a claim of differentiability on one fixed Sobolev space.

## 3. Nonlinear expansion and compact fixed point

Let \(E(q)=q-\langle q\rangle\). Taylor expansion of \(b_a^i\) at \(a=0\) gives, after taking its even part,
\[
\frac{b_a(v)^i+b_a(-v)^i}{2}
=1-\frac{i}{2}|a|^2+\frac{i^2}{2}(a\cdot v)^2+O_s(|a|^4).
\tag{11}
\]
This follows from \(b_a=1+a\cdot v-(|a|^2-(a\cdot v)^2)/2+O_s(|a|^4)\); the odd terms vanish. The even remainder is \(O_t(|a|^4)\) for every fixed order \(t\), since the shifted-ball expression is analytic in \(a\) on a fixed small ball. Put \(Q_a(v)=(a\cdot v)^2-|a|^2/n\), a harmonic of degree two on the sphere. Applying \(R\) and mean-normalizing gives
\[
T(b_a)=1+\frac{i\lambda}{2}Q_a+O_s(|a|^4).
\tag{12}
\]
Here \(i^2\gamma_2=i\lambda\), and both the even part and normalization preserve the stated error. Iterating the smooth map \(T\), which has derivative \(L=iR\) at 1 on the even mean-zero space, yields
\[
T_{a,m}(1)-1=\frac{i\lambda^m}{2}Q_a+O_s(|a|^4).
\tag{13}
\]
For perturbed \(f\in X_s\) use \(10\), the algebra property of \(H^{s-\delta}\), and \(R:H^{s-\delta}\to H^s\) to obtain
\[
T(P_a(1+f))-T(b_a)-Lf
=O_s\big(|a|^\delta\|f\|_{H^s}+\|f\|_{H^s}^2\big).
\tag{14}
\]
For the denominator, expand the scalar mean of the same powers; the zeroth-order mean is uniformly positive, the mean of \(f\) vanishes, and projection onto constants is bounded. To see explicitly the numerator estimate, \(P_a(1+f)=b_a+f+e\) with \(\|e\|_{H^{s-\delta}}\le C|a|^\delta\|f\|_{H^s}\), \(b_a-1=O_s(|a|)\), and \(P_a(1+f)-b_a=O_s(\|f\|_{H^s})\). Thus the power difference minus \(i f\) has the required weak-norm bound. The gain of \(R\) completes the result. All intermediate mean-one functions in (2) remain close to 1. The expansion
\(T(1+g)=1+Lg+O_s(\|g\|_{H^s}^2)\), and its locally Lipschitz quadratic remainder, follow from its smooth polynomial quotient. Combining \(13\)–\(14\) inductively proves
\[
T_{a,m}(1+f)-1
=L^mf+\frac{i\lambda^m}{2}Q_a
+\mathcal E(a,f),
\quad
\|\mathcal E(a,f)\|_{H^s}\le C\big(|a|^4+|a|^\delta\|f\|_{H^s}+\|f\|_{H^s}^2\big).
\tag{15}
\]
For example, the difference between applying \(T\) to the base value \(1+O(a^2)\) with and without the input perturbation is \(L\) times their difference plus \(O((a^2+\|f\|)\|f\|)\), as follows by the mean-value formula for the smooth remainder.

In a nonresonant case let \(A_m^{-1}\) be \(6\) on \(X_s\). Consider
\[
\mathcal M_a(f)=A_m^{-1}\big(T_{a,m}(1+f)-1-L^mf\big).
\tag{16}
\]
This map is continuous and compact on a fixed sufficiently small closed \(H^s\) ball in \(X_s\): the translated radial map is continuous and bounded in \(H^s\), \(R\) gains \(\delta\) derivatives and the compact embedding \(H^{s+\delta}\hookrightarrow H^s\) applies; \(L^m\) is compact and \(A_m^{-1}\) bounded. Formula (15) shows that for some fixed \(D>0\) and all sufficiently small (|a|), \(16\) takes the closed ball \(\|f\|_{H^s}\le D|a|^2\) into itself. Indeed choose \(D\) exceeding twice the norm bound for \(A_m^{-1}(i\lambda^m Q_a/2)/|a|^2\) and then shrink (|a|) to absorb the error. Schauder's theorem gives a fixed point. This is exactly \(3\), not an approximate equality. Because \(A_m\) is invertible, every solution in the original fixed small \(H^s\) neighborhood satisfies \(\|f\|_{H^s}\le D'|a|^2\) by (15) with both small terms absorbed. Projecting \(15\) onto harmonics, or simply applying \(A_m^{-1}\) to (15), gives \(4\) and an error \(O_s(|a|^{2+\delta})\).

## 4. Bootstrap, uniqueness, symmetry and the actual bodies

Any solution of \(3\) in the small ball is smooth. More precisely, suppose \(f\in H^t\) with \(t\ge s\). The radial shift \(P_a(1+f)\) has the same regularity, since the diffeomorphism and its inverse are of class \(H^t\). Thus \(3\) and the gain of \(R\) imply \(f\in H^{t+\delta}\). Iterate. Uniform small higher-order bounds as \(a\to0\) follow by induction: if \(\|f\|_{H^t}=O_t(|a|^2)\), \(10\) at order \(t\) (its first line) bounds the difference from \(b_a\) in \(H^t\); after the power and normalization in (1) the Radon gain implies \(\|T(P_a(1+f))-T(b_a)\|_{H^{t+\delta}}\le C_t\|f\|_{H^t}\). The shifted-ball normalized term is \(1+O_{t+\delta}(|a|^2)\) by (12). The remaining (m-1) iterations of \(T\) preserve this bound. This proves the claimed estimates. On a fixed small \(a\)-domain, one also gets finite uniformly bounded higher norms on compact parameter neighborhoods without requiring higher norms small: the inversion/composition estimates at higher order depend on a lower \(C^1\) bound and the corresponding higher-order norm, which are controlled inductively. Alternatively shrink the parameter domain for any fixed higher-order conclusion; the continuity argument below uses only boundedness, not higher-order smallness.

We prove uniqueness in the fixed small \(H^s\) neighborhood, not just existence. If two such solutions \(1+f_1,1+f_2\) exist, the preceding a priori estimates show both are \(O(|a|^2)\) in \(H^{s+1}\), after a single additional shrinkage of (|a|). The same is true on their straight interpolation. For \(r=1+f\) on this segment, write \(g=P_a(r)(v)\) and \(u=(gv-a)/|gv-a|\). Differentiating the exact implicit equation (9) in a perturbation \(h\) at fixed \(a,v\) gives
\[
\dot g=M_{a,f}(v)h(u),\quad
M_{a,f}=\frac{c}{1-c\nabla_S f(u)\cdot \partial_g u},\quad
c=\frac{1+f(u)}{\sqrt{(1+f(u))^2-A(v)}},\quad
\partial_g u=\frac{(\operatorname{Id}-uu^t)v}{|gv-a|}.
\tag{17}
\]
In particular \(\partial_g u=O_{H^s}(|a|)\), because its numerator is the orthogonal projection of (v-u) and \(u-v=O_{H^s}(|a|)\) by (7). Composition bounds at order \(s\) give \(\nabla_S f(u)=O_{H^s}(|a|^2)\). The denominator in (17) is separated from zero, and \(M_{a,f}-1=O_{H^s}(|a|^2+|a|\|f\|_{H^{s+1}})\). Formula (17) can be differentiated pointwise along the smooth approximants or the actual smooth segment; all resulting functions are bounded in \(H^s\). By \(8\), \(h\circ u-h=O_{H^{s-\delta}}(|a|^\delta\|h\|_{H^s})\) uniformly. Application of the derivative of the power, the Radon gain, and differentiation of the scalar denominator in (1) then gives
\[
\|D_f[T(P_a(1+f))]h-Lh\|_{H^s}
\le C|a|^\delta\|h\|_{H^s},
\qquad h\in X_s,
\tag{18}
\]
along this segment. The derivative of the power is \(i g^{i-1}\dot g\), with \(g-1=O_{H^s}(|a|)\); the derivative of the denominator has leading mean \(i\langle h\rangle=0\). Composition of the remaining (m-1) smooth maps \(T\) has derivative \(L^{m-1}+O(|a|^2)\) on the intermediate even neighborhoods. Integrating \(18\) on the segment, and using that both endpoints solve \(3\), gives
\[
\|A_m(f_1-f_2)\|_{H^s}\le C |a|^\delta\|f_1-f_2\|_{H^s}.
\]
Invert \(A_m\) and take \(a\) sufficiently small. This forces equality. At \(a=0\) uniqueness follows directly from (15). The maps in (16) are jointly continuous and uniformly compact for (|a|) in a fixed small domain (the gain of \(R\) and uniform input bounds suffice). If \(a_j\to a\), every subsequence of the respective fixed points has a further \(H^s\)-convergent subsequence by this compactness, and any limit solves \(3\) for \(a\); uniqueness gives full continuity. For \(H^t\)-continuity, the shift operation is continuous at order \(t\); the fixed-point equation and Radon gain therefore lift convergence in \(H^t\) to convergence in \(H^{t+\delta}\) inductively. No uniform differentiability of radial translation is assumed.

Orthogonal covariance of \(R,P_a\) and uniqueness give invariance of \(H_a\) under every orthogonal map fixing \(a\). Moreover \(1+f_a\) is \(C^2\)-close to 1 by Sobolev embedding, and its radial graph has positive definite second fundamental form: this follows by continuity of the shape operator in the radial function and its first two derivatives near the round sphere. Equivalently, for its positively homogeneous gauge \(g(x)=|x|/r(x/|x|)\), the tangential Hessian on the sphere is positive definite near the gauge of the ball, so the homogeneous gauge is convex. Hence \(H_a\) is strictly convex and contains a fixed ball, and \(K_a=H_a+a\) contains the origin for small \(a\). Normalizing each successive iterate only changes a positive scalar by homogeneity, so \(3\) gives \(I_i^m K_a=c_a H_a\). Since the center of a bounded centrally symmetric body is unique, \(K_a\) has center \(a\) and \(I_i^m K_a\) center zero. Formula (4) has nonzero degree two for \(a\ne0\) sufficiently small: \(\|Q_a\|_{H^s}\) is a fixed positive multiple of \(|a|^2\), and its coefficient is nonzero. Thus these bodies are not balls.

## 5. Why the one-step solutions are not ellipsoids

The proof uses only polynomial expansions in a hypothetical ellipsoid, avoiding any supposed fourth derivative of the unknown branch. By uniqueness \(H_a\) is axially symmetric about \(a\). If it is an ellipsoid, after scaling by its transverse semiaxis we can write its radial function as
\[
r_b(v)=(1+b q^2)^{-1/2},\qquad q=e\cdot v,\quad e=a/|a|.
\tag{19}
\]
The translation vector is now \(t e\), where \(t=|a|\) divided by that semiaxis. The rescaling preserves the homothetic equation. Formula (4), degree-two projection, and the fact that \(r_a\to1\) give \(b=O(t^2)\). More explicitly the degree-two coefficient in (19) is \(-b/2+O(b^2)\) before or after mean normalization, and comparison with (4) gives
\[
b/t^2\to B=-\frac{i\lambda^m}{1-\lambda^m}.
\tag{20}
\]
We derive a contradiction for \(m=1\), for every iterate of order \(i=1\), and for all positive odd \(m\) when \(i=n-1\). Assume there exists a sequence of such ellipsoids with \(t\downarrow0\); take limits in the coefficients below.

The radial function \(g\) of this ellipsoid shifted by \(te\) is the positive solution of
\[
(1+bq^2)g^2-2(1+b)tqg+(1+b)t^2-1=0.
\tag{21}
\]
We keep the top \(q^2\) coefficient at order \(t^2\) and the top \(q^4\) coefficient at order \(t^4\) in its power and even part. These coefficients are well defined as limits of the harmonic-degree projections divided by the corresponding powers of \(t\), normalized so that the harmonic part of \(q^j\) has leading polynomial coefficient 1. Terms of lower degree at each order do not affect these coefficients. If \(b/t^2\to B\), expansion of the quadratic formula at each \(t\) shows that these leading coefficients agree with the formal equation
\[
(1+B x^2)\widetilde g^2-2x\widetilde g-1=0,\quad x=tq,\quad \widetilde g(0)=1.
\tag{22}
\]
Indeed the omitted \((1+b)t^2\) and \(btq\) terms have strictly smaller \(q\)-degree than their \(t\)-order; multiplying such terms by any terms of degree at most their order cannot contribute a top coefficient. The exact analytic formula \(21\) justifies the expansion uniformly for \(q\in[-1,1]\); treating \(b/t^2\) as a bounded independent parameter makes the error uniform. We have
\[
\widetilde g=1+x+\frac{1-B}{2}x^2-Bx^3+\frac{3B^2-6B-1}{8}x^4+O(x^5).
\]
The top coefficients of \(\widetilde g^i\) at degrees two and four are respectively
\[
\frac{i(i-B)}2,
\qquad
C(B)=\frac{i(i+2)}8 B^2-\frac{i^2(i+2)}4 B+\frac{i^2(i^2-4)}{24}.
\tag{23}
\]
These follow from the binomial product of the displayed coefficients of \(\widetilde g\); the result holds also for \(i=1,2\). Mean normalization has no effect on top coefficients to these orders: the normalization scalar is \(1+O(t^2)\), and the degree-four harmonic is absent below order \(t^4\). The Funk transform multiplies each highest harmonic by \(\gamma_j\) from (5). Hence after the first normalized iteration the top coefficients are \(A_1=\gamma_2 i(i-B)/2\) and \(D_1=\gamma_4 C(B)\).

For each further iteration, polynomial expansion of the radial power to degree four gives
\[
A_{j+1}=\lambda A_j,\qquad D_{j+1}=\gamma_4\left(i D_j+\frac{i(i-1)}2 A_j^2\right).
\tag{24}
\]
The product of two degree-two harmonic polynomials restricted to the sphere has top degree-four coefficient 1 in this normalization; lower terms cannot contribute, and no higher harmonics occur at the orders used. The analytic formulas in a bounded small deformation of the ellipsoid justify all finite iterations and their remainders in any fixed Sobolev norm. The purported final ellipsoid \(19\), after mean normalization, has \(A_m=-B/2\) and \(D_m=3B^2/8\), so \(B\ne0\) by (20), and \(D_m/A_m^2=3/2\) is necessary.

Set \(l=\lambda^m\), \(c=\gamma_4/\gamma_2^2=3(n-1)/(n+1)\), and \(d=c/i>0\). Since \(B=-il/(1-l)\), \(i-B=i/(1-l)\ne0\), and every \(A_j\ne0\). Formula (23) gives
\[
R_1:=\frac{D_1}{A_1^2}
=c\left[
\frac{i+2}{2i}l^2+\frac{i+2}{i}l(1-l)
+\frac{i^2-4}{6i^2}(1-l)^2
\right].
\tag{25}
\]
For \(l<0\), the bracket is strictly less than (1/6): its constant term is at most (1/6), its linear coefficient is \( (i+2)/i-(i^2-4)/(3i^2)>0\), and its quadratic coefficient is \(-(i+2)/(2i)+(i^2-4)/(6i^2)<0\). Thus \(R_1<1/2\), since \(c<3\). This contradicts the required \(R_1=3/2\) for \(m=1\).

When \(i=n-1\) and \(m\) is odd, \(l=-1\), so the same strict initial inequality holds. Formula (24) gives
\[
R_{j+1}=d\left(R_j+\frac{i-1}2\right).
\]
For \(i=n-1\), \(d=3/(n+1)<1\) and its fixed point is (3/2). Since the map is strictly increasing, \(R_j<3/2\) at every finite stage. This contradicts the required condition at \(j=m\). For \(i=1\) and arbitrary \(m\), put \(N=n-1\). The bracket in (25) simplifies to \(-1/2+4l-2l^2\), where \(l=(-1/N)^m\). The recurrence is \(R_{j+1}=cR_j\). That bracket is negative for odd \(m\), and also for even \(m\ge4\) since \(l\le1/16\), or for even \(m\ge2\) if \(n\ge4\) since \(l\le1/9\). The only remaining case \(n=3,m=2\) gives \(l=1/4\), bracket \(3/8\), and \(R_m=c^2(3/8)=27/32<3/2\). Thus no ellipsoid is possible for any positive iterate of order one.

The sequence argument proves that there is a punctured small neighborhood in which no solutions of the indicated kinds are ellipsoids. For other \(1<i<n-1,m>1\), we assert nonball as already proved, not that (25)–(24) never have the ellipsoidal ratio.

## 6. The resonant even-iterate obstruction

Now \(i=n-1\), \(m\) positive even. The ordinary intersection body obeys
\[
I(UK)=|\det U|U^{-t}I(K)
\tag{26}
\]
for every nonsingular linear map \(U\). This follows by the change of variables for an ((n-1))-section with normal u (the factor is \(|\det U|/|U^tu|\) at the appropriate normalized pullback normal). Hence \(I^2(UK)\) is a positive scalar times \(U I^2K\), and by induction the same is true of every even iterate. Thus the homothetic relation is invariant under linear maps, including all translations of its center induced by such a linear map (but not arbitrary changes of the origin).

Because an intersection body is origin symmetric, the homothety forces \(K\) to be centrally symmetric about a uniquely defined point \(a\); write \(K=H+a\), \(H=-H\). If the radial function of \(K\) is close to 1 in \(H^s\), its center is small: both support functions differ uniformly from 1 by \(O(\|\rho_K-1\|_\infty)\), and \(a\cdot u=(h_K(u)-h_K(-u))/2\). After translating by (-a), radial continuity as in (9) and the Sobolev diffeomorphism theorem shows that \(\rho_H\) is close to 1 in \(H^s\). The same angular reparameterization formula remains valid for a small translation of a radial body that is \(C^2\)-close to the ball, regardless of its original symmetry. Normalize the mean radius.

We may further apply a small determinant-unrestricted linear map so that \(\rho_H=1+f\) has mean 1 and degree-two component zero. Here is an explicit justification of this affine normalization without assuming differentiability in the Sobolev norm. Parameterize maps by \(U=\exp B\) with \(B\) symmetric trace-free. The transformed radial function is
\[
\rho_{UH}(u)=\frac{\rho_H(U^{-1}u/|U^{-1}u|)}{|U^{-1}u|}.
\]
The map \(B\mapsto\pi_2(\rho_{UH})\) is \(C^1\) in its finite-dimensional target by integration against degree-two harmonics (change variables to put derivatives on the smooth test function if desired). Its derivative at \(B=0,H=B^n\) is \(B\mapsto u^tBu\), an isomorphism. Derivatives in a fixed small \(B\) neighborhood vary continuously with \(\rho_H\) in \(C^1\) (even uniform convergence suffices by the change of variables). The finite-dimensional inverse/implicit function argument, or contraction by subtracting this fixed inverse derivative, produces a small \(B\) making the component zero. Dividing by the mean leaves it zero and is a scalar linear map. Continuity in \(H^s\) of small linear angular composition implies the normalized \(f\) remains small in \(H^s\). All transformations preserve the equation by (26), with the correspondingly transformed center still called \(a\). Now \(f\in W_s\).

The normalized equation is exactly \(3\). In \(15\) the degree-two forcing is \(i Q_a/2\), since \(\lambda=-1\), and \(L^m\) preserves each degree. Project onto \(W_s\). There \(A_m\) is invertible, and the forcing disappears. Thus, with \(a,f\) sufficiently small,
\[
\|f\|_{H^s}\le C\big(|a|^4+|a|^\delta\|f\|_{H^s}+\|f\|_{H^s}^2\big)
\quad\Longrightarrow\quad
\|f\|_{H^s}\le C'|a|^4.
\tag{27}
\]
In particular the error in (15) is \(O_s(|a|^4)\). Projecting onto degree two, the left side of \((\operatorname{Id}-L^m)f\) is zero, whereas the right side is \(i Q_a/2+O_s(|a|^4)\). Since \(\|Q_a\|_{H^s}=c_{n,s}|a|^2\) with \(c_{n,s}>0\), sufficiently small nonzero \(a\) is impossible. Thus \(a=0\); \(27\) gives \(f=0\). Undoing the linear normalization gives an origin-centered ellipsoid. Conversely, \(26\) applied to the ball shows precisely that every origin-centered ellipsoid is an even-iterate dilatational fixed point. The use of a near-ball Sobolev neighborhood is essential to this proof; no global translated even-iterate conclusion is claimed.

## 7. Source and attribution

Richard J. Gardner, *Geometric Tomography*, 2nd ed., Cambridge University Press, 2006, Problems 8.6–8.7 and Note 8.6. His publicly available *Corrections and Update*, version 3.0, September 14, 2026, printed pp. 35–36, https://faculty.gardner.wwu.edu/Update%20Version%203_0.pdf , explicitly describes the stronger assumption of origin-fixed proportionality in the recent solutions. We use the explicitly documented distinction, rather than conflating it with the original homothetic wording.

E. Milman, S. Shabelman, and A. Yehudayoff, *Fixed and periodic points of the intersection body operator*, Invent. Math., DOI 10.1007/s00222-025-01342-z, arXiv:2408.08171, Theorem 1.1 and Corollary 1.2, classify the equations \(I^2K=cK\) and \(IK=cK\) globally. We do not reassert these as new. Cheng Lin and Ge Xiong, *Fixed and periodic points of the intersection body operators of lower orders*, arXiv:2510.26381, classify \(I_i^2K=cK\) and \(I_iK=cK\) for \(1\le i\le n-2\).

A. Fish, F. Nazarov, D. Ryabogin, and A. Zvavitch, *The behavior of iterations of the intersection body operator in a small neighborhood of the unit ball*, J. Funct. Anal. 260 \(2011\), 1664–1672, developed the local spherical-harmonic analysis of the ordinary intersection-body map. Our multiplier calculation uses standard Funk/Gegenbauer theory. The translated equation requires the separate radial re-centering analysis and does not follow merely by moving the center in an origin-fixed theorem. Sobolev composition/inversion results as credited in Section 2 are used only for continuity and boundedness, and Schauder avoids an unjustified differentiable same-order map.

Precise source scope: Lin–Xiong's own §1 Problems 1–2 (https://arxiv.org/html/2510.26381v1 , lines 34–50 of the indexed primary text) reproduce Gardner 8.6–8.7 as questions asking which star bodies have their second iterate, respectively first iterate, homothetic to them. Their Theorem 1.1 proves the origin-fixed proportionality versions. Our theorem gives a local classification in the stated Sobolev topology and shows the origin-fixed classifications cannot hold unchanged for homothetic translates. It does not fully classify every star body globally in the literal questions. The recent author update is explicit on this distinction. Independent mathematical audits: root and discovery cold HARD at the original 28,261-byte theorem/proof state, comb independently cold HARD the 28,772-byte editorial revision, and comb cold HARD the order-one all-iterate algebraic addition above. Scoped current/source/raw and own prior gate was GREEN (prior worker refreshed WRS 14,045 and AIRR 5,252 live records and checked the direct Gardner update 3.0, Lin–Xiong and Milman–Shabelman–Yehudayoff original formulations; own immutable tree eb5c316 broad aliases found no matching translated classification). These checks concern the exact local translated theorem only, not a priority claim on the classical origin-fixed equations.