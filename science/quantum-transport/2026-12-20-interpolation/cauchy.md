# Logarithmic companions of shifted powers

Fix $\alpha>0$, distinct positive numbers $p_1,\ldots,p_m$, and positive integers $h_j$. Put $d=\sum_j h_j$.

**Theorem.** The following $2d$ functions are an extended Chebyshev system on $(0,\infty)$.
$$
      (r+p_j)^{-\alpha-k},\qquad
      (r+p_j)^{-\alpha-k}\log r,
      \qquad 1\le j\le m,\quad 0\le k<h_j.                       \tag{1}
$$
In other words, a nontrivial linear combination has at most $2d-1$ zeros, counted with multiplicity. In particular, finite positive measures with full support on compact subintervals of positive length have unique positive $d$-point quadrature formulas for (1), with interior nodes and an invertible weight and position Jacobian.

The proof uses a family of signed kernels that have the minor signs of the ordinary Cauchy matrix. A principal-value identity converts the logarithmic columns to these kernels. No claim of priority is made.

## 1. A family with Cauchy minor signs

For $q>-1$ define
$$
             K_q(x,z)=\frac{\min(x,z)^q}{x-z},
                \qquad x,z>0,\quad x\ne z .
$$
For strictly increasing lists $x_1,\ldots,x_n$ and $z_1,\ldots,z_n$ with no common point, we claim
$$
 \operatorname{sgn}\det[K_q(x_i,z_j)]
    =(-1)^{n(n-1)/2}\prod_{i,j}\operatorname{sgn}(x_i-z_j).         \tag{2}
$$

Induct on $n$, starting with the immediate size-one case. If there are $i<k$ and $j<l$ such that the four arguments alternate between lists in increasing order, apply the Desnanot–Jacobi identity. With $D_I^J$ denoting the determinant after deleting the indicated rows and columns, and the empty determinant equal to one, it gives
$$
             D D_{ik}^{jl}=D_i^jD_k^l-D_i^lD_k^j .
$$
By induction the sign of the first product relative to the desired sign on the left is $-\operatorname{sgn}((x_i-z_l)(x_k-z_j))=1$. For the second product it is $-\operatorname{sgn}((x_i-z_j)(x_k-z_l))=-1$. This proves (2) in this case.

Otherwise the merged list has at most three runs. By interchanging the lists if necessary, which takes the matrix to its negative transpose, suppose $a$ of the $x$ points are below all $z$ points and the remaining $b=n-a$ are above all of them. Use
$$
 K_q(x,z)=
 \begin{cases}
   -\displaystyle\sum_{k\ge0} x^{q+k} z^{-1-k},& x<z,\\
     \displaystyle\sum_{k\ge0} x^{-1-k} z^{q+k},& x>z .
 \end{cases}                                                       \tag{3}
$$
Truncate both sums at a common finite order. In the Cauchy–Binet expansion, each nonzero term chooses $a$ exponents from the first series and $b$ from the second. Use increasing $k$ within each series, with the first series first. The coefficient minor in the $x$ arguments has sign $(-1)^{a+b(b-1)/2}$ from the minus signs and the reversed powers in the second block. The evaluation minor in the $z$ arguments has sign $(-1)^{a(a-1)/2}$, since $-1<q$ separates the two exponent lists.

Here we used that a matrix of powers at increasing positive points with strictly increasing real exponents has positive determinant. In logarithmic coordinates this follows from the zero count for exponentials, proved in Section 3, and the positive Vandermonde sign upon coalescing the evaluation points. The product sign above equals $(-1)^{n(n-1)/2+an}$, as required. For large truncation orders at least one nonzero term persists. All terms have the same sign, so passage to the convergent series proves strictness in (2).

We also need coalescent columns. Order the $p_j$ increasingly and take the $d$ columns
$$
       \partial_z^k K_q(x,p_j),\qquad 0\le k<h_j,                 \tag{4}
$$
where the derivative acts on the second variable. At $d$ increasing positive $x$ arguments avoiding the $p_j$, their determinant has the weak sign
$$
       (-1)^{d(d-1)/2}
                   \prod_{i,j}\operatorname{sgn}(x_i-p_j)^{h_j}.
$$
This follows by taking divided differences within distinct groups in (2) and passing to the limit. It is nonzero when all $x$ exceed all $p_j$. Indeed on that region the columns in each group are an invertible triangular combination of $(x-p_j)^{-1},\ldots,(x-p_j)^{-h_j}$. A nonzero combination of those fractions cannot vanish at $d$ points, since its numerator has degree at most $d-1$.

## 2. A principal-value identity

For $q=\alpha-1$ and $r,z>0$ one has
$$
  \operatorname{pv}\int_0^\infty K_q(x,z)(x+r)^{-\alpha}\,dx
       = z^q(z+r)^{-\alpha}\log(r/z).                            \tag{5}
$$
Use $u=x/(x+r)$ and $u_0=z/(z+r)$. Excluding $(z-\epsilon,z+\epsilon)$, make the further substitutions $v=u/u_0$ in the left part and $v=(1-u)/(1-u_0)$ in the right part. After taking out $z^q(z+r)^{-\alpha}$ the result is
$$
    -\int_0^{1-\delta_-}\frac{v^q}{1-v}\,dv+
     \int_0^{1-\delta_+}\frac{v^q}{1-v}\,dv,
$$
where $\delta_- /\delta_+\to (1-u_0)/u_0=r/z$. Splitting $v^q=1+(v^q-1)$ gives the stated logarithm. Integrability at zero uses $q>-1$.

The identity may be differentiated in $r$ any fixed number of times. Near $x=z$ subtract the value of the numerator at the center on a fixed symmetric interval. The difference quotient and all derivatives in $r$ are locally bounded. The tails are integrable uniformly on compact positive parameter ranges, also after differentiation.

Here is the rule needed for derivatives in $z$. Let $R(x)$ be a finite combination of $(x+r)^{-\alpha}$ and its $r$ derivatives at fixed positive $r$. If $R$ has a zero of order at least $h$ at $p>0$, then
$$
 \left.\partial_z^k\operatorname{pv}\int_0^\infty K_q(x,z)R(x)\,dx\right|_{z=p}
         =\int_0^\infty \partial_z^k K_q(x,p) R(x)\,dx,
             \qquad 0\le k<h .                                  \tag{6}
$$
For justification, truncate at $z\pm\epsilon$. In a fixed local window set $x=z+y$ and combine the integrands for $y$ and $-y$. Their sum is
$$
      \frac{z^q R(z+y)-(z-y)^q R(z-y)}{y},\qquad y>0 .
$$
It and all fixed $z$ derivatives are uniformly bounded for small $y$ and $z$ near $p$. Hence the truncated integrals converge with their derivatives. Differentiating the truncations at fixed $x$ gives the integral of $\partial_z^k K_q$ plus moving-boundary terms. The latter at $p$ are $O(\epsilon^{h-k})$, since at most $k-1$ derivatives in total fall on a boundary integrand, with each derivative costing at most one power of $\epsilon$ from an initial order $h-1$. The remaining integrand is $O(|x-p|^{h-k-1})$ there, proving (6).

## 3. The extended zero count

Take an arbitrary list of positive $r$ nodes with multiplicities totaling $2d$. Let $\mathcal L$ be any linear combination of evaluation and consecutive derivatives up to one less than each multiplicity at these nodes. Suppose it annihilates (1). Set
$$
       R(z)=\mathcal L_r[(z+r)^{-\alpha}],\qquad
       L(z)=\mathcal L_r[(z+r)^{-\alpha}\log r].
$$
Both $R$ and $L$ vanish to order at least $h_j$ at each $p_j$. Applying $\mathcal L$ to (5) gives $z^q[L(z)-\log z\,R(z)]$ on the right. Equations (5) and (6) therefore yield
$$
              \int_0^\infty R(x)\partial_z^k K_q(x,p_j)\,dx=0,
                 \qquad 0\le k<h_j.                             \tag{7}
$$

As $\mathcal L$ varies, the functions $R$ form a $2d$-dimensional extended Chebyshev space on the positive half-line. To see this, use
$$
      (z+r)^{-\alpha}=\frac1{\Gamma(\alpha)}
            \int_0^\infty t^{\alpha-1}e^{-zt}e^{-rt}\,dt .
$$
For any row and column node lists of the same size, use consecutive derivatives for each repeated argument. The determinant of the differentiated kernel is the integral over increasing positive $t$ arguments of the product of the two corresponding exponential evaluation determinants against the product of the measures $t^{\alpha-1}dt/\Gamma(\alpha)$. This identity follows by expanding the determinant and permuting the integration variables. All integrals converge absolutely.

Both exponential determinants have constant nonzero sign on the ordered domain. Indeed the functions $t^i e^{-ct}$ for distinct $c$ and consecutive orders $i$ starting at zero form an extended Chebyshev space. They are independent by successively considering the slowest exponential at infinity. Divide out one exponential and differentiate. The resulting space has the same form and loses one dimension. Rolle's theorem with multiplicities then gives the zero count by induction. The integral determinant is therefore nonzero, proving the asserted property for $R$.

The zeros of $R$ at the $p_j$ leave a $d$-dimensional subspace. Choose a basis $R_1,\ldots,R_d$ of it. Dividing by $\prod_j(x-p_j)^{h_j}$ and filling removable values gives an extended Chebyshev space of dimension $d$, by the zero count just proved. Its evaluation determinant has one strict sign on the connected domain of increasing positive arguments. Thus the evaluation determinant of the original basis functions at increasing $x_i$ avoiding the $p_j$ has a fixed sign times
$$
                        \prod_{i,j}\operatorname{sgn}(x_i-p_j)^{h_j}.
$$

Form the integral pairing of this basis with (4). By the same determinant integration identity its determinant is the integral on increasing $x$ of the product of their two evaluation determinants. All entries are absolutely integrable by (6) and the decay at infinity. The two sign factors cancel. The integrand has one weak sign everywhere and is nonzero on the open set above the largest $p_j$. The pairing is nonsingular. Hence (7) implies $R=0$, forcing every coefficient of $\mathcal L$ to vanish. This proves the asserted extended zero count for (1).

## 4. Positive quadrature

Take a positive finite measure with full support on a compact interval of positive length in $(0,\infty)$. Let $v$ be the column of the $2d$ functions in (1). The cone of moment vectors of positive measures on that interval has nonempty connected interior. It is closed since one component of $v$ has a positive lower bound there, and bounded-mass measures on a compact interval are weakly compact. The given moment vector is interior. Otherwise a nonzero supporting linear functional would give a nonnegative function with integral zero against a full-support measure.

Consider the map from $d$ distinct ordered interior nodes and $d$ positive weights to their moment vector. Its derivative is invertible everywhere, since a row dependence would yield a nonzero function with a double zero at all $d$ points. Thus its image is open and lies in the cone interior. It is relatively closed there as well. For a converging sequence of moments take limiting nodes and weights along a subsequence. The weights are bounded by the positive component. A zero weight, collision or endpoint node would give a support whose count, with interior points counted twice and endpoints once, is at most $2d-1$. Impose zeros at those points with these multiplicities and increase a boundary multiplicity as needed to reach $2d-1$. A nonzero member of the space satisfies these homogeneous conditions, and the zero bound ensures it has exactly those zeros. After a sign choice it is nonnegative on the compact interval, forcing the limiting moment to the boundary, a contradiction.

Thus the image is the entire interior. Two different such representations would give a linear dependence among at most $2d$ evaluation columns, impossible by the extended zero count. This proves the quadrature assertion.
