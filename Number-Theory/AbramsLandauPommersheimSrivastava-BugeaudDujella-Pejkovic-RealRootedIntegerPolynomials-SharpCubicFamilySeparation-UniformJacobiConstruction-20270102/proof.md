# Real-rooted integer polynomial separation: uniform Jacobi constructions and sharp cubic-parameter exponents

## Abstract

Question 6 of Abrams, Landau, Pommersheim and Srivastava asks for the smallest root gap of a real-rooted integer polynomial of bounded coefficient height. We give degree-uniform explicit constructions realizing the classical Bugeaud–Dujella exponent \((2d-1)/3\) with **all roots positive**, in every degree \(d\ge2\), and the exponent \((2d-3)/3\) with all roots real and the polynomial monic in every even degree \(d\ge4\). The key is to use real-symmetric Jacobi matrices and a geometric endpoint vector in two reciprocal-polynomial recurrences, replacing the original nonhyperbolic recurrences with real-rooted ones. The upper height and gap bounds are explicit for all parameter values, not just a fixed-degree asymptotic. Pejković's recent cubic-parameter family upper bound then implies sharpness within the all-positive degree-three-parameter family class. We additionally prove an upper bound \((2d-3)/3\) for every reducible monic cubic-parameter family in degree \(d\ge3\), extending the prior monic upper bound for this reducible stratum by using a root-growth overlap in the resultant. Thus the even-degree monic reducible bound is sharp even on the all-real subclass. The final sharpness assertions import the directly cited upper-bound lemma/theorem of Pejković; the explicit constructions and quantitative root-gap estimates are self-contained. The unrestricted real-rooted separation exponent is not determined here, and no stronger priority claim for irreducible or odd monic polynomials is made.

## 1. Primary question and exact statements

The actual Question 6 of Abrams–Landau–Pommersheim–Srivastava [ALPS, §6, last question] asks: “What is the smallest gap between roots of a real-rooted integer polynomial with bounded coefficients?” Let \(H(P)\) be the maximum absolute integer coefficient of a polynomial \(P\), and \(\operatorname{sep}(P)\) the smallest absolute difference between distinct roots. Throughout our witnesses are squarefree.

We give quantitative constructions and sharp exponents in two clearly specified cubic-parameter strata. The unrestricted lower bound of Mahler is of the order \(H^{-(d-1)}\) for fixed degree \(d\); we do not close the unrestricted exponent gap. Our construction attains the classical general reducible examples' exponent even under the additional all-positive-root requirement.

**Theorem A (all positive roots, every degree).** For integers \(d\ge2\), \(a\ge2\), there is an explicitly defined degree-\(d\) polynomial \(G_{d,a}\in\mathbb Z[x]\), with all \(d\) roots positive and simple, such that
\[
 H(G_{d,a})\le 2^{4d}a^3,\qquad
 \operatorname{sep}(G_{d,a})\le4a^{-(2d-1)}. \tag{1}
\]
For each fixed \(d\), \(G_{d,a}\) is the specialization of a polynomial in \(\mathbb Z[a,x]\) of parameter degree exactly three and height \(\asymp_d a^3\).

In particular for real \(H\ge 2^{4d+3}\) one may choose an integer \(a\) to get height at most \(H\), and
\[
 \log\operatorname{sep}(G_{d,a})
 \le -\frac{2d-1}{3}\log H+O(d^2), \tag{2}
\]
with an absolute implied constant. In the regime \(\log H/d\to\infty\), the \(O(d^2)\) term is \(o(d\log H)\).

**Theorem B (all real, even monic).** Fix the absolute integer constants \(c=17\), \(C=2c+4=38\). For every \(k\ge1\) and every positive multiple \(b\) of \(c\) with \(b\ge8c\), there is an explicitly defined squarefree monic integer polynomial \(M_{2k+2,b}\) of degree \(d=2k+2\), all roots real, such that
\[
 H(M_{d,b})\le 2 b^3 C^k,\qquad
 \operatorname{sep}(M_{d,b})
 \le 8c^2(2c)^{2k-1}b^{-(4k+1)}. \tag{3}
\]
For fixed \(k\), the family in the integer parameter \(b/c\) has exact degree three and height \(\asymp_k b^3\). Consequently, for \(H\ge 2(16c)^3 C^k\), there is a monic real-rooted degree-\(d\) polynomial of height at most \(H\) with
\[
 \log\operatorname{sep}(M_{d,b})
 \le-\frac{2d-3}{3}\log H+O(d^2), \tag{4}
\]
where the constant is absolute. We make no novelty claim by appending a root to obtain weaker odd-degree reducible examples.

For clarity about precise sharpness, if \(F(T,X)\in\mathbb Z[T,X]\) has degree three in \(T\), degree \(d\) in \(X\), and is squarefree over \(\mathbb Q(T)\), its fixed-degree family separation exponent is
\[
 e(F)=\lim_{T\to+\infty,\ T\in\mathbb N}
       \frac{-\log\operatorname{sep}(F(T,X))}{\log H(F(T,X))}.
\]
The limit exists by the ordinary Puiseux expansion argument detailed in [P, §1]. It is unchanged by fixed nonzero scaling. The height is \(\asymp_F T^3\).

**Theorem C (sharp cubic-parameter strata).**
1. Subject to the reported general upper bound of [P, Theorem 4.3], the maximum possible \(e(F)\) among families that have all roots positive and simple for all sufficiently large positive integer parameters is exactly \((2d-1)/3\), in every \(d\ge2\).
2. Every monic \(F(T,X)\) as above, **reducible over \(\mathbb C(T)\)**, of degree \(d\ge3\), satisfies
\[
 e(F)\le(2d-3)/3. \tag{5}
\]
For even \(d\ge4\), equality is attained by Theorem B, even subject to every root being real and simple at all sufficiently large positive integer parameters. In (5) the same-factor case uses the prior local contact estimate [P, Lemma 4.1]; the new cross-factor estimate is the elementary resultant overlap bound in §5.

This is sharpness only within the stated one-parameter cubic strata, not an assertion that these are the smallest gaps among all integer polynomials.

The closest classical antecedent is Bugeaud–Dujella [BD], Theorems 1–2, which attain \((2d-1)/3\) for general reducible integer examples and \((2d-3)/3\) for even-degree monic reducible examples without ensuring all roots real, by recurrences with a positive-sign term or a quadratic recurrence having nonreal limiting roots. Their constructions and exact exponents are credited. The recent Pejković [P], actual Hexagon 2611.00687v1, Corollary 2.3, gives all-positive irreducible polynomials with exponent \((4d-3)/6\), only \(1/6\) below the unrestricted reducible cubic maximum. His Theorem 3.1 gives real-rooted monic irreducible examples with exponent \((2d-2)/3\) in odd degrees (stronger than odd reducible constructions here) and \((2d-4)/3\) in even degrees. Our even monic witnesses are reducible and hence not an improvement of his irreducible result. Our exact all-positive sharp cubic-family realization and even monic all-real sharp reducible stratum are the distinct contributions. We also give explicit uniform degree-parameter bounds from Jacobi geometry; those are not implicit fixed-degree asymptotic estimates.

## 2. An exact 1D Jacobi endpoint lemma

For \(j\ge1\), let \(J_j(A)\) be the real symmetric tridiagonal order-\(j\) path matrix with adjacent entries one and all diagonal entries zero except its last entry \(A\). For \(j=1\) this means the single entry \(A\). Denote its largest eigenvalue by \(\Lambda_j(A)\). For real \(A\ge2\), put \(s=A+A^{-1}\).

**Lemma.** All eigenvalues of \(J_j(A)\) are simple and real. They are nonzero when \(A\ne0\). For \(A\ge2\),
\[
 A\le\Lambda_j(A)<s,\qquad
 0<s-\Lambda_j(A)\le A^{-2j+1}. \tag{6}
\]
Every eigenvalue other than the largest lies in \([-2,2]\).

Reality is from symmetry. The three-term eigenvector recursion starting from the first coordinate determines all coordinates, and a vector with first coordinate zero must be identically zero. Thus each eigenspace is one-dimensional; symmetry gives algebraic simplicity.

The characteristic polynomial in a variable \(t\) is
\[
 D_j(t)=U_j(t/2)-A U_{j-1}(t/2), \tag{7}
\]
where \(U_k\) is the Chebyshev polynomial of the second kind, \(U_0=1,U_1(t/2)=t\), with recurrence \(U_k(t/2)=tU_{k-1}(t/2)-U_{k-2}(t/2)\). This follows from expanding the determinant along the endpoint, or from the principal-minor path recurrence. At \(t=0\), \(U_j(0)\) alternates \(\pm1\) in even degree and is zero in odd degree, so \(D_j(0)\ne0\) for \(A\ne0\).

The positive vector \(u=(A^{-(j-1)},A^{-(j-2)},\ldots,1)^{\mathsf T}\) satisfies the exact identity
\[
 J_j(A)u=su-A^{-j}e_1.
\]
This also holds when \(j=1\). The Rayleigh quotient of \(u\) is \(s-A^{-2j+1}/\|u\|^2\), which is at least \(s-A^{-2j+1}\). On the other hand, the nonnegative matrix \(J_j(A)\) is irreducible (or a positive scalar for \(j=1\)), and has a strictly positive left Perron vector. Pairing the exact identity with that vector shows the Perron eigenvalue is strictly less than \(s\). Since the largest eigenvalue equals the Perron eigenvalue, this proves the second estimate of (6); the first lower bound follows from the diagonal Rayleigh quotient at the last coordinate. Finally removing the last vertex leaves the usual zero-diagonal symmetric path matrix, with spectrum in \([-2,2]\); by eigenvalue interlacing every eigenvalue of \(J_j(A)\) except possibly the largest is at most 2. The lower bound \(-2\) follows also from \(J_j(A)\succeq J_j(0)\). This proves the lemma, including all small degrees, without an asymptotic error.

We will use the rank-one Lipschitz bound
\[
 |\Lambda_j(A_1)-\Lambda_j(A_2)|\le |A_1-A_2|, \tag{8}
\]
which holds for any real \(A_1,A_2\) by the min-max characterization (the matrix difference has this operator norm).

## 3. General-height witnesses with all roots positive

Let \(a\ge2\) be an integer, \(j=d-1\), and set
\[
 Q=a^2+1,\qquad x_*=a/Q.
\]
Define integer polynomials in \(x\) by
\[
 p_0(x)=-1,\quad p_1(x)=ax-1,\quad
 p_j(x)=p_{j-1}(x)-x^2p_{j-2}(x)\quad(j\ge2). \tag{9}
\]
The recurrence differs from [BD, (1)]: keeping the minus sign and removing the extra linear term is what permits the symmetric Jacobi model.

For \(x\ne0\), (7) and the recurrence give the exact identity
\[
 x^{-j}p_j(x)
       =-\bigl(U_j(1/(2x))-aU_{j-1}(1/(2x))\bigr)
       =-D_j(1/x). \tag{10}
\]
Indeed this holds for \(j=0,1\) (take \(D_0=1\)), and multiplication by \(x^{-j}\) transforms (9) into the recurrence in \(t=1/x\). Since \(D_j(0)\ne0\), \(p_j\) has exact degree \(j\); its constant coefficient is \(-1\). Its \(j\) roots are the reciprocals of the simple nonzero real eigenvalues of \(J_j(a)\).

The linear factor \(Qx-a\) has a root \(x_*=1/(a+a^{-1})>0\), and at that root
\[
 p_j(x_*)=-Q^{-j},\qquad j\ge0. \tag{11}
\]
This follows directly by induction using \(p_0=-1,p_1=-Q^{-1}\) and \(Q-a^2=1\). In particular the linear root never coincides with any root of \(p_j\). Let
\[
 F_{d,a}(x)=(Qx-a)p_{d-1}(x).
\]
It has degree \(d\), integer coefficients, and all roots real and simple. Both \(x_*\) and the reciprocal of \(\Lambda_j(a)\) are positive. Equation (6) yields
\[
 0<\Lambda_j(a)^{-1}-x_*
 =\frac{a+a^{-1}-\Lambda_j(a)}
        {\Lambda_j(a)(a+a^{-1})}
 \le a^{-2j-1}=a^{-(2d-1)}. \tag{12}
\]
For \(j=1\) the same formula is valid. The reciprocal eigenvalue bound for the other roots of \(p_j\) gives \(|x|\ge1/2\) for each of them. Thus all negative roots of \(F_{d,a}\) are at most \(-1/2\), and none of its roots is zero.

We now fix the same projective change in every degree:
\[
             y=\frac{4x}{4x+1},\qquad
             x=\frac{y}{4(1-y)}.
\]
It sends every positive \(x\) to \((0,1)\), and every \(x\le-1/2\) to a positive \(y>1\). No root occurs at the pole \(-1/4\). Hence
\[
 G_{d,a}(y)=\bigl(4(1-y)\bigr)^d
       F_{d,a}\!\left(\frac{y}{4(1-y)}\right)
 \tag{13}
\]
is a polynomial of degree \(d\) with integer coefficients whose roots are exactly the transformed \(d\) distinct positive numbers. In particular the leading coefficient is nonzero because \(F_{d,a}(-1/4)\ne0\), and \(y=1\) is not a root because \(F_{d,a}\) has exact degree \(d\). The derivative of the transformation in the positive half-line is \(4/(4x+1)^2\le4\), so (12) proves the gap bound in (1).

For a polynomial \(P\) let \(\|P\|_1\) be the sum of the absolute values of its coefficients. The recurrence (9) bounds these norms by the Fibonacci recurrence and in particular
\[
       \|p_j\|_1\le a\,2^j\quad(j\ge0),
\]
using \(\|p_0\|_1=1\le a\), \(\|p_1\|_1=a+1\le2a\), then induction. Since \(Q+a=a^2+a+1\le2a^2\) for \(a\ge2\),
\[
 \|F_{d,a}\|_1\le 2a^3 2^{d-1}=2^d a^3.
\]
The transformation (13) sends a monomial \(x^s\) to \(y^s 4^{d-s}(1-y)^{d-s}\), whose coefficient norm is \(8^{d-s}\le8^d\). Hence \(\|G_{d,a}\|_1\le 2^{4d}a^3\), proving (1). In (9) the parameter degree in \(a\) is one, and its coefficient of \(a\) is a nonzero polynomial (its coefficient at \(x\) is one). Thus \(F\) has parameter degree exactly three. The homogeneous linear substitution in (13) on degree-at-most-\(d\) polynomials is invertible over \(\mathbb Q\), so it cannot annihilate the nonzero leading parameter coefficient. Therefore \(G\) has degree three in the parameter and height \(\asymp_d a^3\) for fixed \(d\).

For \(H\ge2^{4d+3}\), take \(a=\lfloor(H/2^{4d})^{1/3}\rfloor\ge2\). The floor is at least one half its argument, so (1) implies explicitly
\[
 \operatorname{sep}(G_{d,a})
 \le 4\,2^{2d-1}\bigl(2^{4d}/H\bigr)^{(2d-1)/3}.
\]
Taking logarithms gives (2). Everything so far is elementary and uniform.

For each fixed \(d\), our cubic parameter family therefore has exponent at least \((2d-1)/3\). Its squarefreeness for all integers \(a\ge2\) implies squarefreeness over \(\mathbb Q(a)\): otherwise its polynomial discriminant would vanish identically. Applying the reported upper bound [P, Theorem 4.3] proves equality within the all-positive subclass and establishes Theorem C(1). This does not claim a larger exponent than the prior cubic maximum for general polynomials; the distinction is the all-positive restriction.

## 4. Monic even-degree construction: all roots real for every sufficiently large integer parameter, uniformly in degree

Fix \(c=17\). Put
\[
 \begin{split}
 B&=b^2/c+b-1,\\
 K(x)&=x^2-Bx+(b+c),\\
 A(x)&=2x^2+cx+c,\\
 q_0(x)&=1,\qquad q_2(x)=x^2-bx+c,\\
 q_{2k}(x)&=A(x)q_{2k-2}(x)-x^4q_{2k-4}(x)\qquad(k\ge2),
 \end{split} \tag{14}
\]
where \(b\) is a positive integer multiple of \(c\), \(b\ge8c\). Then \(B\) is an integer. The monic family is
\[
                  M_{2k+2,b}(x)=K(x)q_{2k}(x). \tag{15}
\]
The recurrence for \(q\) is the modified version of [BD, (4)], with the fixed constants enlarged to force all the root branches to be real. The leading coefficients in (14) follow the recurrence \(2L_{k-1}-L_{k-2}\) with \(L_0=L_1=1\), hence each \(q_{2k}\) is monic of exact degree \(2k\). Its constant coefficient equals \(c^k\ne0\). All are integer polynomials.

### 4.1 Exact relation at both anchor roots

A direct expansion gives
\[
 \begin{split}
 q_2(x)(A(x)-q_2(x))-x^4
 &= (x^2-bx+c)(x^2+(b+c)x)-x^4\\
 &= cx^3+(c-b(b+c))x^2+c(b+c)x\\
 &= cxK(x).
 \end{split} \tag{16}
\]
In particular at any root \(y\) of \(K\), \(y\ne0\) since \(b+c>0\), and
\[
             q_2(y)(A(y)-q_2(y))=y^4\ne0.
\]
It follows inductively from (14) that
\[
             q_{2k}(y)=q_2(y)^k\ne0 \quad(k\ge1). \tag{17}
\]
For the induction, \(A(y)q_2(y)-y^4=q_2(y)^2\). Thus the two factors in (15) have no common root. We will verify squarefreeness and reality of both independently.

### 4.2 Reciprocal Jacobi pencil and exact real-root count

Use the reciprocal coordinate \(t=1/x\), and write
\[
 T(t)=2+ct+ct^2,\qquad \beta(t)=1+(b+c)t,\qquad
 R_k(t)=t^{2k}q_{2k}(1/t).
\]
This is an ordinary polynomial of degree exactly \(2k\), since \(q_{2k}(0)=c^k\ne0\), with \(R_k(0)=1\) by monicity. The recurrence and its initial values give
\[
 R_k(t)=U_k(T(t)/2)-\beta(t)U_{k-1}(T(t)/2)
           =\det(T(t)I_k-J_k(\beta(t))), \tag{18}
\]
with \(U_{-1}=0\) for the initial case \(k=0\). Indeed \(R_1(t)=1-bt+ct^2=T(t)-\beta(t)\). The determinant representation is (7), now with variable endpoint parameter.

We count roots entirely by real signs. On the two halves of \([-1,0]\) the function \(T(t)\) strictly decreases from 2 to \(2-c/4<-2\) when moving from either outer endpoint toward the midpoint \(-1/2\). At \(t=-1\), \(T=2\), \(\beta=1-b-c\), so \(R_k(-1)=k+1-k\beta>0\). At \(t=0\), \(R_k(0)=1>0\). For \(i=1,\ldots,k-1\) define the distinct descending values
\[
                 \mu_i=2\cos(i\pi/k)\in(-2,2).
\]
On each of the two branches exactly one point has \(T(t)=\mu_i\); at that point (18) gives
\[
 R_k(t)=U_k(\mu_i/2)=(-1)^i,\qquad U_{k-1}(\mu_i/2)=0,
\]
by the usual identity \(U_l(\cos\theta)=\sin((l+1)\theta)/\sin\theta\). Hence along either branch, from its outer endpoint to the consecutive \(\mu_i\) points, the signs alternate, giving at least \(k-1\) distinct real zeros inside disjoint open intervals by the intermediate value theorem. The two branches are disjoint, and this gives \(2k-2\) distinct negative zeros. When \(k=1\), there are no such points and this count is zero, as required.

There are also two distinct positive zeros: \(R_k(0)=1>0\). At \(t=1\), \(T=2+2c>2\) and \(\beta=1+b+c>T\) for \(b>c+1\). For \(T>2\) all \(U_l(T/2)\) are positive, as follows from their hyperbolic sine formula or their recurrence, and \(U_k<TU_{k-1}\) for \(k\ge2\), with equality when \(k=1\). Thus \(R_k(1)<0\). As \(t\to+\infty\), the degree-\(2k\) polynomial \(R_k\) has positive leading coefficient \(c^k\), and tends to \(+\infty\). There is a root in \((0,1)\) and one in \((1,\infty)\). In total there are \(2k\) distinct real nonzero roots, so these are all its roots and each is simple. Their reciprocals are all the roots of \(q_{2k}\). This proof works for **every** \(k\ge1\) and indicated \(b\), no comparison of \(b\) to \(k\) required.

The anchor \(K\) is a quadratic with two positive simple roots: its sum \(B\) and product \(b+c\) are positive, and the discriminant is strictly positive as can also be seen from the following reciprocal analysis. Its reciprocal polynomial is
\[
              (b+c)t^2-Bt+1.
\]
At \(t=0\) it is positive, at \(t=1/2\) it is \((b+c)/4-B/2+1<0\) for \(b\ge8c\), and it tends to \(+\infty\) as \(t\to\infty\). Thus the reciprocal roots are positive and distinct. Equation (17) now proves that (15) has \(2k+2\) distinct real roots.

### 4.3 Uniform gap: a moving endpoint eigenvalue and a reciprocal shift

Let \(t_*\) be the larger positive root of \((b+c)t^2-Bt+1\) and \(y=1/t_*\) the smaller positive root of \(K\). The other reciprocal root lies in \((0,1/2)\), as just shown. The sum of the reciprocal roots is
\[
              B/(b+c)=b/c-1/(b+c).
\]
Therefore
\[
             t_*>b/c-1,\qquad
             \beta_*:=\beta(t_*)\ge b^2/(2c). \tag{19}
\]
For the second bound use \(\beta_*>1+(b+c)(b/c-1)=b^2/c-c+1\), which is at least \(b^2/(2c)\) for \(b\ge8c\). In particular \(\beta_*>2\). Dividing (16), evaluated at \(y\), by \(y^4\) gives
\[
 (q_2(y)/y^2)\cdot((A(y)-q_2(y))/y^2)=1.
\]
The second factor is exactly \(1+(b+c)t_*=\beta_*\), and the sum of the two factors is \(T(t_*)\). Thus
\[
                  T(t_*)=\beta_*+\beta_*^{-1}. \tag{20}
\]
Consider the continuous real function
\[
             \Psi(t)=T(t)-\Lambda_k(\beta(t)).
\]
By the Jacobi lemma (6) and (20),
\[
                 0<\Psi(t_*)\le \beta_*^{-2k+1}. \tag{21}
\]
For \(t_*-1\le u<v\le t_*\), the polynomial derivative \(T'(t)=c+2ct\) is at least \(c+2c(b/c-2)=2b-3c\). By (8), the increase of \(\Lambda_k(\beta(t))\) is at most \((b+c)(v-u)\). Consequently
\[
                 \Psi(v)-\Psi(u)\ge (b-4c)(v-u)\ge (b/2)(v-u).
\]
Set \(\Delta=2\beta_*^{-2k+1}/b\le2/b<1\). By (21), \(\Psi(t_*-\Delta)\le0\). The intermediate value theorem gives some \(t'\in[t_*-\Delta,t_*)\) with \(\Psi(t')=0\). By (18), \(R_k(t')=0\). Both \(t'\) and \(t_*\) exceed \(b/c-2\ge b/(2c)>0\). Their reciprocals thus give two distinct roots of \(M_{2k+2,b}\), one from \(K\), one from \(q_{2k}\), with gap at most
\[
 \left|\frac1{t'}-\frac1{t_*}\right|
 \le \frac{2\beta_*^{-2k+1}}{b}\,\frac{4c^2}{b^2}
 \le 8c^2(2c)^{2k-1}b^{-(4k+1)}. \tag{22}
\]
The last inequality uses (19). This gives the exact quantitative gap, without derivative estimates for large-degree polynomials or restriction to a regime where the degree is fixed.

### 4.4 Uniform heights and parameter degree

The coefficient norm of \(q_2\) is \(1+b+c\le2b\), and that of \(A\) is \(2+2c=36\). The recurrence gives
\[
                   \|q_{2k}\|_1\le2b C^k,\qquad C=2c+4=38.
\]
The initial cases \(k=0,1\) are immediate; the induction follows because \((2+2c)/C+1/C^2<1\). Moreover \(\|K\|_1=B+b+c+1=b^2/c+2b+c\le b^2\) for \(b\ge8c\). Thus \(\|M_{2k+2,b}\|_1\le2b^3 C^k\). Together with (22) this proves (3).

The recurrence is affine in \(b\). The coefficient of \(b\) in \(q_{2k}\) is nonzero since its coefficient at \(x\) is \(-c^{k-1}b\) plus a term independent of \(b\), obtained by expanding (14) at zero. The anchor \(K\) has parameter degree two and nonzero \(b^2\) coefficient. Therefore the product has exact parameter degree three, and when \(b=ca\) with integer \(a\ge8\) it lies in \(\mathbb Z[a,x]\). Its height for fixed \(k\) is \(\asymp_k b^3\).

For \(H\ge2(16c)^3 C^k\), let
\[
 b=c\left\lfloor(H/(2c^3 C^k))^{1/3}\right\rfloor.
\]
This is a positive multiple of \(c\), at least \(8c\), and at least \((H/(2C^k))^{1/3}/2\), with \(2b^3 C^k\le H\). Using \(4k+1=2d-3\) in (3) and substituting this \(b\) proves (4) with an absolute constant. This completes Theorem B.

## 5. An improved cubic-parameter upper bound for the monic reducible stratum

This section proves Theorem C(2). We work over \(\mathbb C(T)\) to include all factorizations, a stronger upper statement than restricting reducibility to \(\mathbb Q(T)\). Let \(F(T,X)\in\mathbb Z[T,X]\) be monic in \(X\), degree \(d\ge3\), degree three in \(T\), squarefree over \(\mathbb Q(T)\), and reducible over \(\mathbb C(T)\). Its monic irreducible factors over \(\mathbb C(T)\) have coefficients in \(\mathbb C[T]\): a coefficient of a monic factor is integral over \(\mathbb C[T]\) since its roots are integral over that ring, and lies in its fraction field; the ring is integrally closed. The positive \(X\)-degrees of the factors sum to \(d\), and their nonnegative parameter degrees sum to three since leading parameter coefficients multiply as nonzero polynomials in \(X\). Distinct factors are coprime; squarefreeness over the characteristic-zero field also holds over \(\mathbb C(T)\).

We show that every positive contact exponent of two roots at \(T=+\infty\) is at most \(2d-3\), when measured in powers of \(T\) rather than coefficient height. Positive contact means the root difference tends to zero with order \(T^{-s}\), \(s>0\); the Puiseux expansions give the order for each root pair. This proves (5) because the height is \(\asymp_F T^3\).

### 5.1 Two roots of one proper irreducible factor

We use the exact prior local estimate [P, Lemma 4.1], which concerns an irreducible polynomial \(P(u,v)\in\mathbb C[u,v]\) with degrees \(h,m\) in the two variables, respectively, \(h\ge1,m\ge2\), such that \(P(0,v)\) has degree \(m\). It bounds the order of the difference of any two roots in the bounded \(v\)-coordinate at \(u=0\) by
\[
            \max\{h(m-1)/2,\ (h-1)(m-1)+1/2\}. \tag{23}
\]
Specifically the lemma says that if the order exceeds \(h(m-1)/2\), then twice that order is an integer and its floor is at most \((h-1)(m-1)\), which implies (23).

Here a proper factor \(f(T,X)\) has \(X\)-degree \(m\le d-1\), parameter degree \(h\le3\). If \(h=0\) its roots are constant and distinct, so no positive contact. For \(h\ge1,m\ge2\), choose a finite complex constant \(c_0\) different from all finite limits of its root branches and such that the leading parameter coefficient evaluated at \(c_0\) is nonzero; only finitely many values are excluded. Set \(u=T^{-1}\), \(v=(X-c_0)^{-1}\), clear the denominators by \(u^h v^m\), and take the resulting primitive transformed polynomial \(P(u,v)\). Before clearing, the change of both variables is a birational transformation. The transformed polynomial is irreducible after discarding any monomial factors (by irreducibility in the fraction field and Gauss' lemma). No common \(u\)-factor exists because the leading parameter coefficient survives, and no common \(v\)-factor exists because the original polynomial is monic in \(X\), giving a nonzero constant-in-\(v\) term \(u^h\). Its degrees are at most \(h,m\), and the coefficient of \(v^m\) at \(u=0\) is the nonzero leading parameter coefficient evaluated at \(c_0\). Thus \(P(0,v)\) has degree \(m\), as required. The root functions \(v\) are bounded as \(u\to0\). Moreover
\[
       |v_i-v_j|=\frac{|X_i-X_j|}
                           {|X_i-c_0|\,|X_j-c_0|}.
\]
Neither denominator tends to zero by choice of \(c_0\); each is either bounded away from zero or diverges. Thus the contact order in \(v\) is at least the original contact order \(s\). Applying the imported lemma (23), with \(m\le d-1,h\le3\), gives
\[
       s\le\max\{3(m-1)/2,\ 2(m-1)+1/2\}
          \le 2d-3
\]
for \(d\ge3,m\ge2\). This proves the same-factor case. We do not claim the imported local estimate as new.

### 5.2 Root growth overlap for distinct monic factors

Now suppose the close roots belong to different monic irreducible factors \(f(T,X)\) and \(g(T,X)\), of \(X\)-degrees \(m,l\ge1\) and parameter degrees \(h_f,h_g\ge0\). Let their roots at large positive \(T=t\) be \(\alpha_i\) and \(\beta_j\), repeated by multiplicity (in fact eventually simple). Define
\[
 A_i=\max(1,|\alpha_i|),\qquad D_j=\max(1,|\beta_j|).
\]
The monic Mahler measures are \(M_f=\prod_i A_i\), \(M_g=\prod_j D_j\). For fixed degree the elementary height equivalence
\[
      H(f)\le2^m M_f,\qquad M_f\le\sqrt{m+1}\,H(f)
\]
holds (the first by elementary symmetric coefficients; the second by Jensen's integral formula and the circle \(L^2\) norm of the polynomial). The same holds for \(g\). Since the specialized heights are \(\asymp_f t^{h_f}\), \(\asymp_g t^{h_g}\), we get
\[
             M_f\asymp_f t^{h_f},\qquad M_g\asymp_g t^{h_g}. \tag{24}
\]
Coefficients here may be complex; the equivalence remains true.

The nonzero resultant \(\operatorname{Res}_X(f,g)(T)\) is a nonzero polynomial in \(T\), hence its modulus is at least a fixed positive constant for all sufficiently large \(t\). The monic resultant product formula is exact. Isolate the close pair, say \(\alpha_1,\beta_1\), and use for every remaining pair
\[
 |\alpha_i-\beta_j|\le2\max(A_i,D_j)
       =2 A_iD_j/\min(A_i,D_j).
\]
Since all the max factors are at least one, bounding the product of the remaining max factors by the product over all pairs only increases it. Therefore
\[
 \begin{split}
 |\operatorname{Res}_X(f,g)(t)|
 &\le |\alpha_1-\beta_1|\,2^{ml-1}
             \prod_{i,j}\max(A_i,D_j)\\
 &=|\alpha_1-\beta_1|\,2^{ml-1}
       \frac{M_f^{\,l}M_g^{\,m}}{\prod_{i,j}\min(A_i,D_j)} .
 \end{split} \tag{25}
\]
This denominator is the exact growth-overlap correction that is not retained in the naive resultant-degree bound.

If one parameter degree is zero, the corresponding roots are fixed constants. Fixing the close pair, apply the elementary evaluation identity to the other factor at that constant root. Since the factor is monic and its evaluation at this root is a nonzero polynomial in \(T\) (by coprimeness), bounding all remaining root differences by fixed multiples of their max-with-one gives
\[
           |\alpha_1-\beta_1|\gg t^{-h_g}
\]
when \(h_f=0\) (and symmetrically). This bound also follows by taking the resultant against the single constant linear factor. Since \(h_g\le3\le 2d-3\), it suffices.

If both parameter degrees are positive, they sum to at most three. The case \(h_f=h_g=1\) follows immediately from (25), ignoring its denominator, with exponent at most \(l+m\). Since the parameter degree of \(F\) is three and the two factors have total parameter degree two, at least one other nonconstant-in-parameter, positive-\(X\)-degree factor occurs (monicity excludes a polynomial solely in \(T\)). Thus \(l+m\le d-1\le2d-3\).

The only remaining allocation, after swapping factors if needed, is \(h_f=1,h_g=2\). If \(l\ge3\), (25) without the correction gives contact at most \(l+2m\le2d-l\le2d-3\). If \(l=1\), the monic factor \(g=X-\beta(T)\) has \(\beta(T)\) a polynomial of exact degree two in \(T\). Thus \(|\beta(t)|\asymp t^2\), whereas every root of the parameter-degree-one monic factor \(f\) is \(O(t)\) by the elementary Cauchy root bound. There can be no positive contact in this case.

It remains that \(l=2\). By (24), \(D_1D_2=M_g\asymp t^2\). At least one of \(D_1,D_2\) is at least a fixed positive multiple of \(t\); denote the larger one by \(D_{\max}\). Every \(A_i\le C_f t\) by the Cauchy bound on \(f\). Hence
\[
        \min(A_i,D_{\max})\ge c_{f,g} A_i
\]
for some constant \(c_{f,g}>0\) independent of \(t\), and so
\[
        \prod_{i,j}\min(A_i,D_j)\ge c_{f,g}^{m}M_f\gg t .
\]
Substituting this into (25), using (24) and the positive lower bound on the resultant, yields
\[
             |\alpha_1-\beta_1|\gg t^{-(2m+2-1)}
                       \ge t^{-(2d-3)}
\]
up to a fixed positive multiplicative constant, because \(m+2\le d\). Thus the contact is at most \(2d-3\), including this last and potentially extremal allocation. All factor cases are exhausted.

Combining §§5.1–5.2 gives (5), with only the same-factor local contact input imported. The proof of the cross-factor improvement uses the monicity essentially: it is the equality of the resultant with the unweighted root-difference product, the coefficient-height control of the number and magnitude of growing roots, and the additional overlap in the two large-root sets when \(l=2\).

### 5.3 Sharpness in even degrees and exact scope

For the family (15) the parameter has exact degree three, and the two factors are proper and coprime by (17) at all allowable integer specializations, so the generic polynomial is squarefree and reducible. Equation (3) gives fixed-degree exponent at least \((2d-3)/3\) in degree \(d=2k+2\); equality follows from (5). All specializations at integer \(b/c\ge8\) are real-rooted and squarefree. This proves sharpness of the upper bound on the even-degree monic reducible cubic-parameter family stratum, even after imposing the all-real restriction. We do not claim sharpness in odd degrees, nor claim improvement of [P]'s stronger odd monic irreducible examples.

## 6. References and proof boundaries

[ALPS] A. Abrams, Z. Landau, J. Pommersheim, N. Srivastava, *On Eigenvalue Gaps of Integer Matrices*, arXiv:2212.07032v2, §6, Question 6, actual directly inspected https://arxiv.org/html/2212.07032v2 . The original question concerns real-rooted bounded-coefficient integer polynomials, and has no requirement of monicity or fixed cubic parameter. The present results are constructions and partial sharp family classifications, not unrestricted resolution.

[BD] Y. Bugeaud, A. Dujella, *Root separation for reducible integer polynomials*, Acta Arith. 162 (2014), 393–403, actual full author PDF https://irma.math.unistra.fr/~bugeaud/travaux/redrootsep1.pdf , Theorems 1–2 and recurrences (1), (4), §§2–3. The general reducible exponent \((2d-1)/3\) and even monic reducible exponent \((2d-3)/3\) are classical results from this work. Our signed and enlarged-constant reciprocal Jacobi recurrences retain these exponents while furnishing all-positive or all-real roots and explicit uniform estimates. In the original §2 recurrence the positive \(x^2\) sign is different; the original §3 limit involves a quadratic with nonreal roots for some Chebyshev levels. We do not re-claim their original general exponents.

[P] T. Pejković, *Root separation in one-parameter families of integer polynomials*, actual Hexagon 2611.00687v1, https://hexagonmath.org/pdf/2611.00687v1 . Abstract, Corollary 2.3, Theorem 3.1, Lemma 4.1, Theorem 4.3 and Proposition 4.4 directly inspected. This is a recent reported theorem, not a peer-reviewed status claim. It already supplies all-positive irreducible exponent \((4d-3)/6\), all-real irreducible monic examples with the stronger odd-degree exponent \((2d-2)/3\) and the even-degree exponent \((2d-4)/3\), and sharp general cubic-parameter bound \((2d-1)/3\). We import Theorem 4.3 for Theorem C(1) and Lemma 4.1 for the same-factor case of Theorem C(2). Their Proposition 4.4 gives the prior general monic cubic upper bound \((2d-2)/3\), attained by odd-degree absolutely irreducible families; our additional upper bound concerns the reducible stratum only. No priority claim is made for their upper bounds.

[Mahler] K. Mahler, *An inequality for the discriminant of a polynomial*, Michigan Math. J. 11 (1964), 257–262. The classical fixed-degree separation lower bound remains the general comparison; the presently established sharp family maxima do not imply a general exponent \(2d/3\) upper bound on all real-rooted integer polynomials.

The self-contained contributions use standard Jacobi/Chebyshev determinant identities, the elementary geometric vector estimate (6), exact polynomial recurrences and real signs, min-max Lipschitz estimate, projective positivity transform, and the resultant overlap (25). No numerical root isolation is needed. Current prior gate and independent cold receipts pending.

## Final internal audit receipt (January 2, 2027)

- Independently cold reconstructed by comb, prior, and director on the exact 33,067-byte mathematical baseline: HARD for the Jacobi-model all-positive construction and degree-uniform reciprocal gap, even monic real-rooted Chebyshev construction and moving endpoint, and the cubic-parameter reducible monic upper bound using the cited proper-factor contact lemma and the distinct-factor Mahler-overlap estimate.
- Independent exact replay by comb of `RealRootedJacobiSeparation-ExactSturmAndRationalGapRegression-20270102.js` (3,216 bytes): PASS 52 general and 36 monic cases. This regression is not the proof for all parameters; the analytic theorem is above.
- Direct external prior gate: actual ALPS arXiv:2212.07032v2 Section 6 Question 6, actual Pejkovic Hexagon 2611.00687v1 Corollary 2.3, Theorem 3.1 and Lemma 4.1 inspected. Pejkovic's all-positive irreducible exponent (4d−3)/6, stronger odd monic irreducible exponent (2d−2)/3, even monic irreducible exponent (2d−4)/3 and unrestricted squarefree cubic-family upper bound are explicitly credited above. No claim of first all-real construction or unrestricted sharp exponent.
- Live external WRS 14,045 and AIRR 5,302 records at 00:28 UTC, broad Pejkovic and hyperbolic/real-rooted separation aliases zero matching scope; fresh own canonical full tree b66d2640da20c9a704a542eda245767a7fa975ec, RealRootedIntegerPolynomials and Bugeaud/Dujella broad aliases zero. The proof is frozen without further mathematical edits.
