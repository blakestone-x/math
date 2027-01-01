# Infinitely many exactly preserved boundary Laplace eigenspaces: exact arithmetic progression rigidity and branched-cover classification

Abstract. Let \(M\) be a smooth connected compact oriented Riemannian surface with nonempty smooth boundary and let \(\Lambda\) be its scalar Dirichlet-to-Neumann operator. We classify the possible infinite sets of positive boundary Laplace eigenvalues whose **entire eigenspaces** are invariant under \(\Lambda\). Such a set exists only for one or two boundary components; in the two-component case the boundary lengths are equal. Write \(L\) for their common length and \(E_n\) for the boundary modes of frequency \(2\pi n/L\). There is a unique positive integer \(g\) such that \(E_n\) is invariant if and only if \(n\) is a positive multiple of \(g\); there are no finite exceptions. Moreover, either the invariant set is infinite or it contains at most \(\lfloor(2h+k-1)/2\rfloor\) distinct positive eigenspaces, where \(h\) is the genus and \(k\) the number of boundary components. This arithmetic progression is explained by an explicit proper holomorphic map of degree \(g\), to a disc or ellipse in the one-boundary case, or to a circular annulus in the two-boundary case. These maps have exact angular boundary traces specified below, and conversely those traces imply the claimed block invariance. In particular, if the eventual gcd of the invariant frequencies is one, there is full commutation and the known exact geometric classification follows. For every genus and every \(g\ge2\), one-boundary examples with precisely this progression exist by branched covers of the disc with simple zeros. The proof uses the finite-dimensional period obstruction to harmonic conjugation, a sign identity for holomorphic products, cyclic/dihedral fixed fields of rational Laurent functions, and a meromorphic holomorphic-differential ratio that removes every potential finite exception. Unlike an eventual-all-frequency assumption, the hypothesis here initially permits arbitrarily sparse infinite sets and detects genuine positive-genus cases.

## 1. Scope and precise result

Let \(D\) be positively oriented arc-length differentiation on each boundary circle and \(L_b=-D^2\). The positive spectrum of \(L_b\) is the union of the positive circle spectra. Denote
\[
 {\cal I}=\{\lambda>0:\lambda\in\operatorname{spec}L_b,\quad
                  \Lambda(\ker(L_b-\lambda))\subseteq\ker(L_b-\lambda)\}.
\]
The smooth domain of the scalar DtN includes all these finite-dimensional eigenspaces. Denote the number of boundary components by \(k\), their lengths by \(L_j\), and the genus by \(h\).

**Theorem 1.** Suppose \({\cal I}\) is infinite. Then \(k\in\{1,2\}\) and all boundary components have a common length \(L\). With \(w_j=e^{2\pi i s_j/L}\), where \(s_j\) is positively oriented arc length with arbitrary origin, let
\[
 E_n=\bigoplus_{j=1}^k\operatorname{span}_{\mathbb C}(w_j^n,w_j^{-n}),\qquad
 I=\{n\ge1:\Lambda E_n\subseteq E_n\}.
\]
There is a unique positive integer \(g\) such that
\[
                         I=g\mathbb N. \tag{1}
\]
There are no finite exceptions, every invariant block is good in the harmonic-conjugation sense defined in §2, and \(g\) equals the gcd of every tail of \(I\).

There is a nonconstant holomorphic function \(H\) on the interior of \(M\), smooth up to the boundary, with one of the following properties:

* \(k=1\): for some \(b\in\mathbb C\), \(|b|<1\), its boundary trace is \(H=w_1^g+bw_1^{-g}\). It is a proper holomorphic map of degree \(g\) to the open ellipse with positively oriented boundary \(z+bz^{-1}\), \(|z|=1\). At \(b=0\) this is the unit disc.
* \(k=2\): after labelling the components and choosing origins as above, for some \(b\in\mathbb C\), \(0<|b|<1\), the two boundary traces are \(H=w_1^g,\ b w_2^{-g}\). It is a proper holomorphic map of degree \(g\) to \(\{|b|<|z|<1\}\).

In both cases there are no boundary branch points. Conversely, a smooth holomorphic function with these traces implies \(\Lambda E_{mg}\subseteq E_{mg}\) for every positive integer \(m\). The degree in a converse presentation need not be the minimal \(g\) unless the eventual gcd also equals that degree.

If the eventual gcd is one, \(M\) has genus zero and its DtN commutes with the entire boundary Laplacian. It is therefore one of the disc, logarithmic oval or flat cylinder, up to the boundary-preserving conformal equivalence (\(\sigma\)-isometry) of Speciel [1,2]. In particular coprime preserved frequencies imply full commutation whenever there exists a good block.

**Theorem 2.** For every integer \(h\ge0\) and every integer \(g\ge2\), there exists a smooth compact connected oriented Riemannian surface of genus \(h\), one boundary component and suitable smooth metric with actual \(I=g\mathbb N\), with no finite exceptions, and minimal covering degree exactly \(g\). For positive genus they show that infinite preservation alone does not imply full commutation.

These conclusions are distinct from earlier full commutation and eventual-all-frequency rigidity. Speciel's original 2025 preprint Open Problem 1.12 (published 2026 Open Problem 1.6) was already resolved by his September 2026 revision [2, Theorem B, Proposition 3.3], which uses holomorphic immersion, boundary Gauss–Bonnet and an argument principle. An earlier companion [3] proved full rigidity when every sufficiently high eigenspace is invariant, using the holomorphic period-defect and Fourier-product method, including the equal-length observation. We explicitly build on its method here. The additional new task is to classify an arbitrary infinite subset of exactly invariant eigenspaces, without assuming any additive closure, neighboring frequencies or eventual density one. The cyclic/dihedral fixed-field step, replacement of Fourier projection by the sign of holomorphic energy, branched coverings, exact progression, and elimination of all finite exceptions via holomorphic differentials address this distinction.

**Corollary 3 (finite/infinite alternative).** For any such surface, if more than \(\lfloor(2h+k-1)/2\rfloor\) distinct positive eigenspaces are preserved, then the set is infinite and Theorem 1 applies. Thus either there are at most that many preserved positive eigenspaces or there is an exact arithmetic progression as above. For \(k=1,2\), \(h+1\) preserved positive-frequency blocks suffice; if their indices have gcd one, there is full commutation.

## 2. Holomorphic trace criterion and the period defect

All arguments use the conformal structure induced by the oriented metric. Let \(f\) be a smooth complex-valued boundary function and \(F=U+iV\) its harmonic extension, real and imaginary parts \(U,V\). Then
\[
 F\text{ is holomorphic}\ \Longleftrightarrow\ \Lambda f=-iDf. \tag{2}
\]
The necessity is the Cauchy–Riemann boundary identities \(Dv=\Lambda u\), \(\Lambda v=-Du\). For sufficiency, Green's identity gives
\[
 \int_M (|dU|^2+|dV|^2)=\int_{\partial M}\bar f\Lambda f
     =\int_{\partial M}(u\,Dv-v\,Du)=2\int_M dU\wedge dV .
\]
The difference of the first and last terms is the integral of the squared Cauchy–Riemann errors in oriented local orthonormal coordinates, so vanishes only for a holomorphic extension. In particular for any smooth holomorphic \(F\), its energy is
\[
 {\cal E}(F)=\int_{\partial M}\bar f(-iD)f\ge0,
 \tag{3}
\]
and is zero exactly when \(F\) is constant, because \(M\) is connected. If a smooth holomorphic function vanishes on a boundary component, it vanishes identically: both tangential and normal derivatives vanish there by (2), and harmonic boundary Cauchy uniqueness applies; equivalently use a local conformal half-disc chart and Schwarz reflection of the zero trace. The same uniqueness for meromorphic identities with potential isolated interior poles will be used after clearing denominators by smooth holomorphic functions.

We first show that every \(\lambda\in{\cal I}\) belongs to the positive spectrum of every boundary component. Suppose it is an eigenvalue on one component but not on another. Take a nonzero real Laplace eigenfunction on the first and extend by zero on the others. Its normal derivative on the second must vanish by invariant eigenspace membership; its value is already zero. Harmonic boundary Cauchy uniqueness then contradicts the nonzero first trace. It follows that all lengths are commensurate. Indeed one common positive frequency gives each \(L_j\) as a positive integer multiple of \(2\pi/\sqrt\lambda\). There is a smallest common positive frequency \(\omega_0\) with
\[
 \bigcap_{j=1}^k (2\pi/L_j)\mathbb N=\omega_0\mathbb N,\qquad
 \ell_j=\omega_0 L_j/(2\pi)\in\mathbb N,\quad \gcd(\ell_1,\dots,\ell_k)=1.
 \tag{4}
\]
For example, first express the reciprocal lengths as rational multiples of a common positive frequency unit; the intersection is then the least common multiple of finitely many integer multiples after clearing denominators. If all \(\ell_j\) had a common divisor greater than one, \(\omega_0\) divided by it would still be a common positive frequency, contrary to minimality.

Write \(S=\{n\in\mathbb N:n^2\omega_0^2\in{\cal I}\}\). Its blocks are real dimensions \(2k\), consisting of sine/cosine modes of angular indices \(n\ell_j\) on component \(j\). Consider the real algebraic direct sum \({\cal V}\) of these entire blocks for \(n\in S\). It has no constant Fourier coefficients on any component. Define
\[
                     T=D^{-1}\Lambda\quad\hbox{on }{\cal V},
\]
where \(D^{-1}\) denotes the componentwise zero-mean antiderivative. Each preserved block is invariant under both factors, hence under \(T\). For harmonic extension \(U\) of \(u\in{\cal V}\), the closed real one-form \(*dU\) defines a linear period class in \(H^1_{\rm dR}(M;\mathbb R)\). The latter has dimension \(B=2h+k-1\). If its class is zero, a global harmonic conjugate \(V\) exists and has trace
\[
 v=Tu+c,\qquad \Lambda v=-Du
\]
with a vector of componentwise constants \(c\). Since \(\Lambda\) is self-adjoint and the positive-frequency blocks in \({\cal V}\) are invariant, \(\Lambda c\) is orthogonal to \({\cal V}\). The other terms \(\Lambda Tu\) and \(Du\) belong to \({\cal V}\). Thus \(\Lambda Tu=-Du\), giving \(T^2u=-u\). We do not assume that arbitrary independent constants can be subtracted from a harmonic conjugate; the above invariant-subspace argument is the reason they disappear.

Consequently \(T^2+1\) vanishes on the kernel of a linear map into a space of dimension \(B\), so
\[
                    \operatorname{rank}(T^2+1)\le B. \tag{5}
\]
It is block diagonal on the algebraic direct sum. Moreover on each real preserved block \(\Lambda\) is symmetric positive definite (its quadratic form is harmonic extension energy and the only global kernel consists of constants). Thus
\[
 T\ \sim\ \Lambda^{1/2}D^{-1}\Lambda^{1/2}
\]
on that real block. The latter is real skew-symmetric since \(D\) and its inverse are skew-adjoint on the block. It is nonsingular, so its eigenvalues occur in pairs \(+i\alpha,-i\alpha\), \(\alpha>0\), and it is diagonalizable over \(\mathbb C\). The rank of \(T^2+1\) on this block is therefore even. It is either zero or at least two.

Call a preserved block good if \(T^2=-1\) there. Equations (5) and the direct sum give:
\[
  \text{all but at most }\lfloor(2h+k-1)/2\rfloor
          \text{ preserved blocks are good}. \tag{6}
\]
In particular the good set is infinite.

For a good block of common frequency \(n\omega_0\), the \(-i\) eigenspace of \(T\) in its complexification is exactly the holomorphic trace space by (2), and has complex dimension \(k\) since \(T\) is real and \(T^2=-1\). Write the coefficients of a trace in this space as \(a=(a_i)\), \(d=(d_i)\), with
\[
                      f_i=a_i w_i^{n\ell_i}+d_i w_i^{-n\ell_i},
 \qquad w_i=e^{2\pi i s_i/L_i}.
\]
Equation (3) gives
\[
   {\cal E}(F)=n\omega_0\sum_i L_i(|a_i|^2-|d_i|^2). \tag{7}
\]
A nonzero such trace cannot be a constant. Projection onto \(a\) is thus injective, hence bijective by dimension. There is a matrix \(C_n\) such that \(d=C_na\), a strict contraction in the norm \((\sum_i L_i|a_i|^2)^{1/2}\). For every \(j\) let \(F_n^j\) be the holomorphic extension of the corresponding vector \(a=e_j\); it has trace
\[
             F_n^j|_{\partial_i M}=\delta_{ij}w_i^{n\ell_i}
                                    +(C_n)_{ij}w_i^{-n\ell_i}.
 \tag{8}
\]
Every off-diagonal entry is nonzero: otherwise \(F_n^j\) vanishes identically on component \(i\ne j\), but its positive trace coefficient on component \(j\) is one.

## 3. One good block forces at most two components and equal lengths

Fix any good block \(n\), and distinct \(j,l\). The trace of the holomorphic product \(F_n^j F_n^l\) on each component has only a constant and a negative-frequency term, because the positive-frequency product coefficient is \(\delta_{ij}\delta_{il}=0\). Its energy by (3) is thus
\[
       -2n\omega_0\sum_i L_i |(C_n)_{ij}(C_n)_{il}|^2\le0 .
\]
It must be zero and the product constant. Therefore every row of \(C_n\) has at most one nonzero entry. All \(k-1\) off-diagonal entries of each row must be nonzero, proving \(k\le2\). This argument uses no hypothesis at frequency \(2n\); in particular it holds for a sparse set with no additive closure whatsoever.

When \(k=2\), both diagonal entries vanish and both off-diagonal entries are nonzero. Formula (8) now reads
\[
 F_n^1=(w_1^{n\ell_1},c_n w_2^{-n\ell_2}),\qquad
 F_n^2=(d_n w_1^{-n\ell_1},w_2^{n\ell_2}).
\]
Their product is constant, with boundary values \(d_n\) and \(c_n\), so \(d_n=c_n\ne0\). Both functions have no zeros in \(M\). The argument principle applied to \(F_n^1\) gives total boundary winding \(n\ell_1-n\ell_2=0\). Thus \(\ell_1=\ell_2=1\) by (4), and \(L_1=L_2\). The strict contraction in (7) strengthens to \(0<|c_n|<1\). When \(k=1\), \(\ell_1=1\) from (4) trivially. Henceforth use common length \(L\) and the notation in Theorem 1. Equation (6) gives at most \(h\) bad blocks in either case.

Let \(S_0\subseteq I\) be the infinite good set, and put
\[
                             g=\gcd S_0 .
\]
This is a positive integer and is the gcd of some finite subset of \(S_0\): enumerate its members and successively take gcds, a decreasing chain of positive divisors of the first member which eventually stabilizes. We show \(g\mathbb N\subseteq I\). Since every good block index is a multiple of \(g\), all indices of \(I\) outside \(g\mathbb N\) are bad, at most \(h\), and we obtain the intermediate finite-exception conclusion \(I=g\mathbb N\cup J\), \(|J|\le h\). The progression already gives the tail gcd and uniqueness directly. Section 6 then excludes every element of \(J\).

## 4. Two components: the annular covering

For every \(n\in S_0\), set \(F_n=F_n^1\). It is holomorphic and nowhere zero even on the boundary; its trace is \((w_1^n,c_n w_2^{-n})\), \(0<|c_n|<1\). Select \(n_1,\dots,n_s\in S_0\) and integer exponents \(p_1,\dots,p_s\) with \(\sum_jp_j n_j=g\), and define
\[
                   H=\prod_{j=1}^s F_{n_j}^{p_j},\qquad
                   b=\prod_{j=1}^s c_{n_j}^{p_j}.
\]
Negative exponents are harmless since there are no zeros. Thus \(H\) is smooth holomorphic and nowhere zero with trace \((w_1^g,bw_2^{-g})\). For any \(n\in S_0\), put \(m=n/g\). The nowhere-zero holomorphic function \(F_n/H^m\) equals one on the first boundary, hence identically one by boundary uniqueness. In particular \(c_n=b^m\), and \(0<|b|<1\).

Maximum modulus applied to \(H\) and \(1/H\), with strictness by nonconstancy, gives \(|b|<|H|<1\) in the interior. For any point \(z\) strictly between these circles, \(H-z\) has winding \(g\) on the first oriented component and zero on the second, since that component lies on the smaller circle. The argument principle counts exactly \(g\) preimages with multiplicities. The map is proper by continuity on compact \(M\) and the specified boundary moduli, and has no boundary critical points since the tangential derivative there never vanishes. It is thus a degree \(g\) holomorphic branched covering of the circular annulus.

For every \(m\ge1\), the two smooth holomorphic functions \(H^m\) and \(b^m/H^m\) have traces
\[
             (w_1^{mg},b^m w_2^{-mg}),\qquad
             (b^m w_1^{-mg},w_2^{mg}).
\]
Together with their conjugates these span \(E_{mg}\): the graph matrix is off-diagonal with entries \(b^m\), a strict contraction, and the intersection with its conjugate is zero. To verify the last assertion directly, if the coefficients in one graph satisfy \(d=Ca\), membership in the conjugate graph gives \(a=\bar C d\), hence \(\|a\|\le\|C\|^2\|a\|\) and \(a=d=0\). Formula (2) says \(\Lambda\) acts as \(-iD\) on the holomorphic graph and \(+iD\) on the conjugate graph, preserving the entire block. Thus every \(mg\) belongs to \(I\) as claimed.

## 5. One component: rational fixed fields replace frequency addition

Here \(k=1\). For every \(n\in S_0\) there is a uniquely normalized smooth holomorphic \(F_n\) with trace
\[
                  f_n(w)=w^n+c_n w^{-n},\qquad |c_n|<1.
 \tag{9}
\]
These are nonconstant Laurent polynomials. Introduce an independent rational variable \(z\) and the field
\[
       K=\mathbb C(f_n(z):n\in S_0)\subseteq\mathbb C(z).
\]
There is a well-defined injective field homomorphism from \(K\) to the meromorphic functions on the interior of \(M\) sending \(f_n(z)\) to \(F_n\). Indeed any rational expression involves finitely many generators. A polynomial identity among their rational traces is an identity of their holomorphic functions, by smooth boundary uniqueness. A polynomial expression with nonzero rational trace is not the identically zero holomorphic function. Clearing denominators gives both well-definedness and injectivity. The boundary trace of a lifted rational expression agrees with it wherever its finitely many denominator zeros do not vanish on the boundary.

Fix \(n_0\in S_0\). The finite extension
\(\mathbb C(z)/\mathbb C(f_{n_0}(z))\)
is Galois:

* If \(c_{n_0}=0\), it is the cyclic group of rotations \(z\mapsto\zeta z\), \(\zeta^{n_0}=1\). The degree is \(n_0\), the degree of the monomial rational map.
* Otherwise it has degree \(2n_0\): \(z^{n_0}+c_{n_0}z^{-n_0}\) has numerator and denominator coprime and rational-map degree \(2n_0\). Choose \(a_0\) with \(a_0^{n_0}=c_{n_0}\). The \(2n_0\) distinct maps \(z\mapsto\zeta z\) and \(z\mapsto\zeta a_0/z\), \(\zeta^{n_0}=1\), fix this function. They exhaust the extension automorphisms, proving it is Galois with a dihedral group (for \(n_0=1\) this is simply an order-two group).

Here we used the elementary rational-map degree identity \([\mathbb C(z):\mathbb C(R(z))]=\deg R\), e.g. the generic equation \(P(z)-tQ(z)=0\) has this degree and is irreducible over \(\mathbb C(t)\) when \(P,Q\) are coprime. Irreducibility follows by the degree-one dependence on \(t\): any nontrivial factor independent of \(t\) would divide both \(P\) and \(Q\). Thus there is no omitted transcendence assumption.

Since \(K\) is intermediate, it is the fixed field of the subgroup \({\cal G}\) fixing all \(f_n\). A rotation \(z\mapsto\zeta z\) fixes \(f_n\) if and only if \(\zeta^n=1\), by comparison of the positive coefficient. Hence the rotation subgroup has precisely order \(g=\gcd S_0\). Its fixed field is \(\mathbb C(z^g)\), as is seen by the degree and the explicit invariant map.

If \({\cal G}\) has no reflection, \(K=\mathbb C(z^g)\). If it has one reflection \(z\mapsto a/z\), then the entire reflection coset is obtained by composing it with these rotations. The invariance of \(f_n\) under it is equivalent to
\[
                              c_n=a^n\quad(n\in S_0). \tag{10}
\]
In particular \(a\ne0\) and \(|a|<1\). The function \(z^g+a^g z^{-g}\) is invariant under the full \({\cal G}\); its rational-map degree \(2g\) is precisely the subgroup order. Thus its generated field is \(K\). This classification does not need any sum or difference of the frequencies to belong to \(S_0\).

We next lift a rational generator of \(K\) to \(M\) and show it is holomorphic and has exact smooth boundary traces, including wherever a particular rational representation has denominator zeros. This last verification is included to avoid assuming an analytic boundary parametrization.

### 5.1 The rotation-only case

The field generator \(z^g\) has a meromorphic lift \(H\). Fix \(n\in S_0\) and \(m=n/g\). By the field identity,
\[
              F_n=H^m+c_n H^{-m}. \tag{11}
\]
When \(c_n=0\), this means simply \(F_n=H^m\). In all cases poles of \(H\) in the interior are impossible, since the right-hand positive power would then have a pole not canceled by the other term. If any \(c_n\ne0\), zeros of \(H\) are also impossible. For that case
\[
                         H^{2m}-F_nH^m+c_n=0. \tag{12}
\]
When \(c_n=0\) we have the monic equation \(H^m-F_n=0\) instead. Thus \(H\) is bounded on \(M\)'s interior, by the elementary root bound for a monic polynomial with bounded coefficients. It has continuous boundary values \(w^g\) except possibly the finite zeros of the denominator of a chosen rational expression on the boundary.

We justify that it extends continuously even at these finitely many points. At any such boundary point \(x\), the continuous coefficient polynomial in (12), or the monic equation in the zero case, has a finite set of complex roots at \(x\). For an arbitrarily small radius choose disjoint neighborhoods of its distinct roots with diameter below that radius. On a sufficiently small connected relative interior half-neighborhood of \(x\), boundedness and continuity of the coefficients force \(H\) into their union: otherwise a subsequence would converge to a nonroot of the limiting polynomial. By continuity inside the connected half-neighborhood it lies in just one of the disjoint neighborhoods. This selected root must be \(w(x)^g\), because nearby nonsingular boundary points have the exact continuous target value \(w^g\), and their interior approximants lie in the same half-neighborhood. Letting the radii shrink proves \(H\to w(x)^g\). We use ordinary smooth boundary charts here; no analyticity of arc length was assumed.

The bounded holomorphic function is now continuous on compact \(M\) with a smooth boundary trace. Its real and imaginary parts coincide by the maximum principle with the smooth harmonic extensions of those traces, so it is smooth up to the boundary. Its trace has modulus one and degree \(g\). If any \(c_n\ne0\), \(H\) is nowhere zero by (11), and maximum modulus applied to \(H\) and \(1/H\) would give \(|H|=1\) throughout the interior, contrary to nonconstancy. It follows that all \(c_n=0\) in this rotation-only case.

Thus \(H\) is a proper degree \(g\) holomorphic map to the unit disc, since its boundary trace is \(w^g\) and the argument principle counts \(g\) zeros of \(H-z_0\) for every interior point \(z_0\) of the disc. Maximum modulus excludes any exterior or circle value at an interior point. For every \(m\ge1\), \(H^m\) is holomorphic with trace \(w^{mg}\); its conjugate and (2) give exact preservation of \(E_{mg}\).

### 5.2 The reflection case

Set \(b=a^g\), \(0<|b|<1\). The generator
\(z^g+bz^{-g}\)
of \(K\) has a meromorphic lift \(H\). Define the monic polynomials \(P_m\) for \(m\ge1\) by \(P_0(x)=2,\ P_1(x)=x,\ P_{m+1}(x)=xP_m(x)-bP_{m-1}(x)\). Then
\[
 P_m(t+bt^{-1})=t^m+b^m t^{-m},\qquad
                              P_m(H)=F_{mg}\quad(mg\in S_0).
 \tag{13}
\]
The first identity follows directly by recurrence; the second is the lifted field identity using (10). The monic relation excludes all poles of \(H\) in the interior and gives a uniform bound there from any one preserved \(mg\). The same connected half-neighborhood root argument from §5.1 now applies with limiting boundary value \(w^g+bw^{-g}\), giving that exact continuous trace also at denominator zeros and smoothness up to the boundary.

The map \(\xi\mapsto \xi+b\bar\xi\) is an invertible orientation-preserving real-linear map of the plane, with determinant \(1-|b|^2>0\). Its unit-circle image is a smooth embedded ellipse, simple closed and positively oriented. The boundary trace of \(H\) traverses that ellipse positively \(g\) times. The argument principle therefore gives exactly \(g\) preimages counted with multiplicities for every point of the open ellipse, and none for every exterior point. Since \(H\) is a nonconstant holomorphic interior map, it cannot take a point on the ellipse boundary at an interior point (its open image would meet the exterior). This proves properness and degree \(g\), with no boundary critical points by the nonvanishing tangential derivative of its stated trace.

Finally for every \(m\ge1\), \(P_m(H)\) is smooth holomorphic with trace \(w^{mg}+b^m w^{-mg}\), and its conjugate has independent trace because \(|b^m|<1\). The two span \(E_{mg}\), and (2) again forces \(\Lambda E_{mg}\subseteq E_{mg}\).

This establishes the covering theorem and the intermediate tail classification with finitely many potential exceptional blocks. It also proves its converse directly: if given any function with the stated traces, the same explicit powers or Chebyshev-polynomial construction and their conjugates establish exact preservation of all multiples of its covering degree. The argument principle used above is valid on arbitrary bordered Riemann surfaces: remove small disjoint discs around the finitely many interior zeros of a holomorphic function nonvanishing on the boundary, integrate its closed logarithmic derivative, and each small circle contributes its zero multiplicity. No simple connectedness is assumed.

If \(g=1\), the proper map has exactly one preimage counted with multiplicity of every point in the specified target. It is then a conformal bijection and gives genus zero. In addition every positive-frequency block is preserved and self-adjointness preserves their orthogonal complement, the zero eigenspace of \(L_b\). Hence full commutation holds. Speciel's full classification [2] yields the precise \(\sigma\)-isometry assertion of Theorem 1; we neither re-claim its priority nor need it in the sparse-frequency proof.

## 6. Holomorphic differential ratios remove every finite exception

### 6.1 The meromorphic ratio from an arbitrary invariant block

Use the notation of the preceding sections. All boundary circles now have common length \(L\), put \(\omega=2\pi/L\), and write \(w_j=\exp(i\omega s_j)\) with oriented positive arc length \(s_j\). Let \(n\in I\) be any invariant block. Choose the complex-valued boundary function with trace \(w_1^n\) on component one and zero on any other component. Write \(u\) for its complex-valued harmonic extension. Exact invariance implies on component one
\[
                  \Lambda u|_{\partial_1 M}
                     =\omega(A w_1^n+B w_1^{-n}), \tag{14}
\]
for some \(A>0\) real and \(B\in\mathbb C\). Here \(\Lambda u\) denotes the outward normal derivative of the harmonic extension. Indeed taking the boundary inner product of its original trace with \(\Lambda\) applied to that trace yields \(\omega L A\), real and strictly positive by Green's energy identity. The other component, if present, has zero original trace and a normal trace in its modes \(\pm n\).

Although \(u\) need not be the real part of a globally single-valued holomorphic function, its complex \((1,0)\)-differential \(\partial u\) is a globally well-defined holomorphic one-form because \(u\) is harmonic. It is smooth up to the boundary by elliptic regularity. For positive unit tangent \(D\) and outward unit normal \(\nu\), the complex structure satisfies \(JD=-\nu\), so
\[
       \partial u(D)=\tfrac12(du(D)-i\,du(JD))
                    =\tfrac12(Du+i\Lambda u).
\]
In particular on component one,
\[
                  \partial u(D)=\frac{i\omega}{2}
                          \big((n+A)w_1^n+B w_1^{-n}\big). \tag{15}
\]
The coefficient \(n+A\) is nonzero. Notice that this uses positivity of \(\Lambda\), not the good-block property.

The earlier covering \(H\) of degree \(g\) is a nonconstant holomorphic function, smooth up to the boundary and with nonzero boundary tangential derivative. Hence
\[
                                   Q=\frac{\partial u}{dH}
\]
is a global meromorphic function on the interior, smooth in a boundary collar (the denominator does not vanish there). In the one-boundary ellipse case, the trace of \(H\) is \(w_1^g+b w_1^{-g}\) with \(|b|<1\), allowing \(b=0\). On the first boundary in the two-component annulus case the trace of \(H\) is \(w_1^g\). Consequently the trace of \(Q\), with variable \(z=w_1\), is the rational function
\[
 \begin{split}
             Q_1(z)&=\frac{(n+A)z^n+B z^{-n}}
                                {2g(z^g-bz^{-g})}
                &&(k=1,\ |b|<1),\\
             Q_1(z)&=\frac{(n+A)z^n+B z^{-n}}
                                {2g z^g}
                &&(k=2). \tag{16}
 \end{split}
\]
All denominators are nonzero on the first boundary. No statement about single-valued harmonic primitives was required.

### 6.2 Rational field and lifting through the first boundary

Denote by \(H_1(z)\) the first-boundary rational trace of \(H\), and form the intermediate field
\[
                 K'=\mathbb C(H_1(z),Q_1(z))\subseteq\mathbb C(z).
\]
It admits an injective field map into the meromorphic functions of \(M\), sending these generators to \(H,Q\). To check this carefully despite possible interior poles of \(Q\), first multiply a polynomial expression in \(H,Q\) by a sufficiently large power of \(dH\), interpreted as a holomorphic tensor differential. The result is a global smooth holomorphic section of a tensor power of the canonical cotangent line bundle. If the polynomial identity has zero rational first-boundary trace, this section vanishes on that boundary. In a local conformal chart near a boundary arc, its scalar holomorphic coefficient is smooth and has zero boundary values, hence vanishes by Schwarz reflection; the identity theorem for holomorphic sections then gives global vanishing. Equivalently \(H,Q\) are both smooth and holomorphic in a boundary collar, so one may first use scalar boundary uniqueness there and then the global meromorphic identity theorem. A denominator with nonzero rational first-boundary trace is not identically zero meromorphically, establishing the field map after clearing rational denominators. Any lifted rational expression has its specified trace on the first boundary away from finitely many zeros and poles of its rational denominator. This suffices for the monic-root boundary argument below.

Let \(d=\gcd(g,n)\). The extension \(\mathbb C(z)/\mathbb C(H_1)\) is cyclic if \(H_1=z^g\), dihedral if \(H_1=z^g+bz^{-g}\), \(b\ne0\), exactly as in §5. Every rotation \(z\mapsto\zeta z\) in the Galois group has \(\zeta^g=1\). The denominator of (16) is invariant under it. Because the positive numerator coefficient \(n+A\) is nonzero, this rotation fixes (16) if and only if \(\zeta^n=1\). Therefore the subgroup fixing \(K'\) has a rotation part of exactly order \(d\).

In the cyclic case the fixed field is \(K'=\mathbb C(z^d)\). In the dihedral case, either this is still the fixed field (no reflection survives) or a reflection \(z\mapsto a/z\) survives, satisfying \(a^g=b\), and
\[
                 K'=\mathbb C(z^d+a^d z^{-d}).
\]
The invariance and rational-map degree \(2d\) of this generator identify the fixed field; its parameter satisfies \(|a|<1\). These assertions hold also for \(g=1\), when \(d=1\) immediately.

### 6.3 Reduction of the covering degree

Let \(H'\) be the meromorphic lift of the generator just determined. Put \(m=g/d\). We show it is in fact a smooth holomorphic map with one of the covering traces of [1] of degree \(d\).

First suppose the original \(H_1=z^g\), so \(H'\) lifts \(z^d\). The identity
\[
                                 (H')^m=H \tag{17}
\]
shows that \(H'\) has no interior poles and is bounded; the right side is bounded. Its first boundary target trace is \(w_1^d\). It is smooth up to the boundary even if its rational expression has denominator zeros there: as in §5.1, the monic polynomial (17), with continuous coefficients, forces a unique root limit at each boundary point. For completeness, in a sufficiently small connected relative interior half-neighborhood the bounded solutions are contained in arbitrarily small disjoint neighborhoods of the distinct limiting roots. Since \(H'\) is continuous there, precisely one root is selected consistently. On the first boundary that root is \(w_1^d\), by approaching nearby points with nonzero rational denominators. Thus the trace is continuous, and with the given smooth boundary value harmonic regularity gives smoothness up to that boundary.

If \(k=1\), \(H'\) is a disc covering of degree \(d\) by maximum modulus and the argument principle, as required. If \(k=2\), the earlier \(H\) is nowhere zero with traces \((w_1^g,bw_2^{-g})\), \(0<|b|<1\). Equation (17) gives \(H'\ne0\) in the interior, and the same monic-root argument on the second boundary gives continuous boundary limits there as well: at each point the limiting roots are nonzero, simple and distinct, and the connected half-neighborhood forces one continuously selected root. No information about rational denominators on the second boundary is needed for this part. The identity on that component is
\[
               (H'w_2^d)^m=b .
\]
The continuous function \(H'w_2^d\) on the connected boundary circle therefore has a constant value \(b'\), with \((b')^m=b\) and \(0<|b'|<1\). This gives the smooth target trace \((w_1^d,b'w_2^{-d})\). Both real and imaginary parts of \(H'\) are smooth on compact \(M\) by smooth Dirichlet regularity after the continuous trace extension, and the maximum modulus and argument principle from §4 give an annulus covering of degree \(d\).

Next suppose the original \(H_1=z^g+bz^{-g}\) with \(b\ne0\). If no reflection survived, \(H'\) lifts \(z^d\), and the field identity becomes
\[
                         H=(H')^m+b(H')^{-m}. \tag{18}
\]
This excludes both poles and zeros of \(H'\). Its polynomial \((H')^{2m}-H(H')^m+b=0\) gives a uniform bound and, just as above, a smooth trace \(w_1^d\) on the single boundary. The maximum modulus principle applied to \(H'\) and \(1/H'\) implies \(|H'|=1\) throughout \(M\), impossible for the nonconstant \(H'\) with winding \(d\). Hence a reflection must survive.

In this case \(H'\) lifts \(z^d+a^d z^{-d}\), with \(|a|<1,\ a^g=b\). Put \(b'=a^d\). The monic polynomials \(P_j\) with \(P_0=2,\ P_1=x,\ P_{j+1}=xP_j-b'P_{j-1}\) yield
\[
                                   H=P_m(H'). \tag{19}
\]
Hence \(H'\) has no poles and is bounded; the monic-root argument extends its given first-boundary trace \(w_1^d+b'w_1^{-d}\) smoothly. The ellipse and argument-principle proof in §5.2 gives the degree \(d\) proper ellipse covering.

In every admissible case the converse of §§4–5 now implies
\[
                                d\mathbb N\subseteq I.
\]
But the preceding sections already give \(I=g\mathbb N\cup J\) with a finite exceptional set. If \(d<g\) and \(d\mid g\), there are infinitely many positive multiples of \(d\) which are not multiples of \(g\), violating finiteness of \(J\). Thus \(d=g\) necessarily. Since \(d=\gcd(g,n)\), every \(n\in I\) is divisible by \(g\). The reverse containment is already known, completing the proof of Theorem 1.

Moreover for any \(n=mg\), the explicit holomorphic powers or ellipse-polynomial functions of the original \(H\) and their conjugates span \(E_n\) by §§4–5. Equation \(\Lambda f=-iDf\) on the holomorphic traces and its conjugate thus gives \(T^2=-1\) on the entire block. This proves the stronger good-block assertion and removes even the possibility of low nonmultiple exceptions in positive genus.


### 6.4 Finite/infinite alternative

The finite-rank period argument in §2 applies without change to a finite collection of preserved positive eigenspaces. If their number exceeds \(\lfloor(2h+k-1)/2\rfloor\), at least one block is good. Section 3, which uses only one good block, gives \(k=1\) or \(2\) and the common boundary length. In the one-component case, the holomorphic function of that good block has trace \(w_1^n+c_nw_1^{-n}\), \(|c_n|<1\), and is directly a degree \(n\) proper holomorphic covering of its disc/ellipse by the argument principle. In the two-component case, (8) and the product argument give a nowhere-zero holomorphic function with trace \((w_1^n,c_n w_2^{-n})\), \(0<|c_n|<1\), directly a degree \(n\) proper annular covering. The converse power or polynomial construction in §§4–5 forces every positive multiple of \(n\) to be invariant. Thus the set is infinite, and Theorem 1 now applies with its exact progression \(g\mathbb N\). For \(k=1,2\) the threshold is \(h+1\) blocks, and \(g\) divides every index in any such collection; if their gcd is one then \(g=1\) and full commutation follows. This proves Corollary 3.

## 7. Sharp positive-genus examples

Fix \(g\ge2\) and \(h\ge0\). Here is a standard explicit branched-cover construction sufficient for Theorem 2. Choose \(g-1+2h\) distinct branch points in the open unit disc, all nonzero. Assign simple transposition monodromies \((1\,2),(2\,3),\ldots,(g-1\,g)\) to the first \(g-1\) branch points, and assign \(h\) successive pairs \((1\,2),(1\,2)\) to the remaining points. The fundamental group of a disc punctured at these points is free on sequential loops around the punctures, with their product giving the boundary loop (up to orientation; its inverse also has the same cycle type). These assignments define a connected \(g\)-sheeted cover of the punctured disc because the transpositions generate a transitive permutation group. Completing at a simple transposition puncture inserts a local branched coordinate whose projection is \(u\mapsto u^2\) on the two transposed sheets and ordinary coordinate discs on unramified sheets. Pull back the complex structure elsewhere and use these local charts. This gives a smooth compact connected bordered Riemann surface \(M\) and a holomorphic branched covering \(F:M\to\overline{\mathbb D}\) of degree \(g\), unramified in a boundary collar and at each preimage of zero.

For clarity, the same construction can be described by slitting the disc along disjoint arcs from punctures to distinct boundary points, taking \(g\) copies and cross-gluing sides of each slit according to the assigned transposition. It is the usual covering-space construction, with the completed local charts specified above. The product of the first \(g-1\) consecutive transpositions is a \(g\)-cycle, and each subsequent pair cancels. Thus the boundary is a single circle, of covering degree \(g\). Euler characteristic by the branched-cover formula is
\[
                      \chi(M)=g-(g-1+2h)=1-2h.
\]
This formula also follows by triangulating the base with all branch points vertices and lifting the triangulation, losing one vertex per simple branch point while edges and faces lift \(g\) times. Since \(M\) has one boundary, its genus is \(h\).

Choose any smooth positive conformal metric on \(M\) whose restriction to the boundary satisfies \(ds=g^{-1}d\arg F\), taking the positive pullback differential along the oriented boundary. This is a smooth strictly positive length element because the map is unramified and orientation-preserving there; the positive conformal factor giving this element extends smoothly to the interior from a collar. The total length is \(2\pi\) and, choosing the origin, the exact trace is \(F=w^g\). By the converse in Theorem 1 all multiples of \(g\) are preserved, and all such blocks are actually good because their holomorphic graph and conjugate span the block and (2) gives \(T^2=-1\).

Apply Theorem 1 to this surface, writing \(g_*\) for its eventual gcd. Since every \(mg\) is good, \(g_*\mid g\). The good set has at least one pure monomial trace (indeed all the above multiples), so its fixed-field classification must be rotation-only: a reflection cannot fix a positive monomial. Thus it gives a global holomorphic function \(H_*\) with boundary \(w^{g_*}\). By uniqueness
\[
                             F=H_*^{\,g/g_*}.
\]
If \(g_*<g\), every zero of \(F\) would have multiplicity at least \(g/g_*>1\). Yet zero is not a branch value by construction, so there are \(g\) simple zeros. This contradiction proves \(g_*=g\) exactly. Section 6 now gives actual \(I=g\mathbb N\) in every genus. For \(h>0\), this also demonstrates the difference between sparse invariance and full commutation without appealing to a possible lack of explicit eigenvalue formula on the cover.

## 8. Status, limitations and checks

The result concerns **exact preservation of full individual positive boundary Laplace eigenspaces**, an operation on eigenspaces rather than on the ordered Steklov spectrum. It does not assert that a single shared eigenfunction suffices, that approximate commuting blocks imply such a covering, or a classification of the finite invariant sets below the threshold in Corollary 3. The finite exceptional count is only an intermediate bound: §6 removes every exception in the infinite regime. The final progression and its minimal degree are exact. We do not assume an additive pattern in the given infinite set; that pattern is deduced. Positive genus is not in conflict with the known full commutation theorem because a covering of degree \(g>1\) has genuinely missing high frequencies. All surfaces are oriented and connected with smooth boundary and metric.

The exact source [2] was inspected: its Theorem B and Proposition 3.3 concern full commutation. The earlier companion [3] was directly read and explicitly requires invariance of every eigenspace above a threshold; its finite period-defect argument is the starting point of §2 here. The sparse variant is strictly different, as illustrated by the branched covers in §7; the new fixed-field step handles arbitrary sparse sets without closure under addition, and the holomorphic differential ratio in §6 excludes all finite exceptions. Initial direct broad registry and current prior search found no matching sparse arithmetic progression/branched cover classification, with the exact full and cofinite antecedents credited. The covering proof and the differential-ratio reduction passed three independent cold mathematical checks, including the finite-exception elimination, field lifting and boundary root estimates. The final independent live registry/current literature check found no matching sparse classification; the earlier own-repository cofinite proof is directly inspected and immutably cited below.

## References

[1] R. Speciel, Surfaces with commuting boundary Laplacian and Dirichlet-to-Neumann map, [arXiv:2503.00270](https://arxiv.org/abs/2503.00270), J. Spectr. Theory 16 (2026), 1281–1292, DOI [10.4171/JST/617](https://doi.org/10.4171/JST/617), Theorem 1.9 and Open Problem 1.12 of the initial preprint, Open Problem 1.6 in the published version.

[2] R. Speciel, Geometric rigidity from the Dirichlet-to-Neumann operator, [arXiv:2608.05577v2](https://arxiv.org/abs/2608.05577v2), September 26, 2026 revision, Theorem B and Proposition 3.3, full oriented-surface commutation classification.

[3] High-frequency boundary spectral invariance forces exact DtN commutation, December 28, 2026, [prior proof](https://github.com/blakestone-x/math/blob/694616f30fe7daa67ebfdb1335bc465a38ed5cc0/Analysis/Speciel-DtN-Eventual-Spectral-Invariance-Rigidity-20261228/Proof.md), §§2–6. Exact eventual-all-frequency rigidity, finite-dimensional period obstruction and Fourier multiplication approach, not a first full-commutation result.

[4] A. Girouard, M. Karpukhin, M. Levitin and I. Polterovich, The Dirichlet-to-Neumann map, the boundary Laplacian, and Hörmander's rediscovered manuscript, J. Spectr. Theory 12 (2022), 195–225, [arXiv:2102.06594](https://arxiv.org/abs/2102.06594).

[5] M. Belishev, The Calderón problem for two-dimensional manifolds by the BC-method, SIAM J. Math. Anal. 35 (2003), DOI [10.1137/S0036141002413919](https://doi.org/10.1137/S0036141002413919). Classical reconstruction and boundary holomorphic algebra.
