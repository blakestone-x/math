# Algebraic coordinates, prime sums and rotation counts

The constants below are uniform in the generators. The dimension of a coefficient box stays fixed. These reductions alone give no bound on how many distinct radii a pin sees.

## 1. Specialization with bounded degree and polynomial height

Let $N\ge2$ and let $z_1,\ldots,z_r$ be complex generators. Write $v(a)=\sum_{j=1}^r a_j z_j$. Take a finite set $S\subset\mathbb Z^r$ containing zero with $\max_{a\in S}\|a\|_\infty\le N^C$. There are complex algebraic integers $w_j$ in a single conjugation-stable number field $K$ such that

$$
[K:\mathbb Q]\le D_r,\qquad
\max_{j,\sigma:K\hookrightarrow\mathbb C}|\sigma w_j|\le N^{O_{r,C}(1)},
\qquad |\operatorname{disc} K|\le N^{O_{r,C}(1)}.
$$

For $v'(a)=\sum_j a_j w_j$ and all $a,b\in S$ the comparison of $|v'(a)|$ with $|v'(b)|$ is the same as the comparison of $|v(a)|$ with $|v(b)|$, including equality and comparison with zero. We may take $K$ normal. The degree bound is independent of $C$ and $|S|$.

For example, for a symmetric progression with coefficient box $B=\prod_j[-L_j,L_j]\cap\mathbb Z^r$, take $S=16B$ (dilation of the box). This preserves differences of all pairs from $8B$, all their distance comparisons and all coincidences, so injectivity on $8B$ is preserved. For nonsymmetric boxes one can simply include every required difference. A common translation is immaterial. One can enlarge $S$ by any other polynomially bounded coefficient vectors. The assertion does not preserve rational independence outside the chosen finite tests.

### A sampling lemma

For fixed $k,d$ consider any finite family of integer polynomials in $k$ real variables, of degree at most $d$ and coefficient absolute values at most $H\ge2$. Every realized simultaneous sign pattern has a real algebraic sample point. Its coordinates lie in a common field of degree $O_{k,d}(1)$, have absolute values $\le H^{O_{k,d}(1)}$ under every embedding, and have a common positive integer denominator $\le H^{O_{k,d}(1)}$ clearing them into algebraic integers. No bound on the number of polynomials enters these estimates.

Here is the cylindrical decomposition argument, using all minors to simplify the treatment of exceptional fibers. For the projection and lifting method see [M. Coste, *An introduction to semialgebraic geometry*, Theorem 2.19 and the subsequent construction](https://users.fmf.uni-lj.si/cimpric/courses04/seminar/SAG.pdf). We give the bounds needed here explicitly.

Induct on $k$, with the zero-dimensional space a single point. Write the last variable as $T$. Put all coefficient polynomials into a projection family on the first $k-1$ variables. For every pair of polynomials include the minors of their Sylvester matrix, and also do this for each polynomial and its $T$-derivative. Include the matrices for all possible truncations of the degrees, so the actual specialized degrees can be used whenever a leading coefficient vanishes. Only pairs of positive degrees need matrices. A nonzero constant has no roots. Ignore identically zero projection polynomials. Each matrix has bounded size, so degrees remain bounded and coefficient sizes are $H^{O_{k,d}(1)}$ regardless of the length of the list.

Inductively partition the base into connected cells of constant signs for this projection family, with a sample per cell. On each cell a specialized polynomial either vanishes identically in $T$ throughout the cell or has constant degree. The degree of the greatest common divisor of two nonzero specialized polynomials is constant, by the ranks read from the minors. Indeed the kernel of the Sylvester map $(A,B)\mapsto Af+Bg$ for $\deg A<\deg g,\ \deg B<\deg f$ consists of multiples of $(g/h,-f/h)$ by polynomials of degree less than $\deg h$, with $h=\gcd(f,g)$. In particular each nonconstant polynomial has a constant number of distinct complex roots by the derivative test.

Locally around any base point, take disjoint small disks around the distinct roots of the whole nonzero family. Each polynomial has the same number of roots with multiplicities in each disk as at the base point, by continuity of roots (or Rouché's theorem on the finitely many boundaries). For an individual polynomial, splitting a distinct root would increase its number of distinct roots, since no roots in different disks can merge. Hence its roots persist with the same multiplicities. A coincidence of roots belonging to two polynomials cannot break either. Such a break decreases their gcd degree and no new common root can form locally. Conjugation now keeps every real root real. It follows by connectedness that the combined distinct real roots give continuous ordered sections above the cell, with constant membership in each polynomial's zero set. The graphs and the open intervals between them, including the two outer intervals, are connected cells carrying constant signs. If there are no roots the full cylinder is one such cell.

Sample over the chosen base sample by taking the relevant root, the midpoint of two neighboring roots, an extreme root shifted out by one, or zero in a root-free fiber. At most two roots, each of bounded degree over the base field, are needed. To check the height bounds, substitute the base sample and clear coefficient denominators by a bounded power of its common denominator. Each nonzero specialized polynomial then has algebraic integer coefficients of polynomial size at every embedding. For its leading coefficient $a\ne0$, the nonzero integer $|\operatorname{Norm}(a)|$ is polynomially bounded. The other conjugates are polynomially bounded too, so every conjugate of $a$ is bounded below in absolute value by an inverse polynomial. The elementary root bound $1+\max_{j<d'}|a_j/a|$ in degree $d'$ therefore bounds all conjugates of every selected root. For any such root $t$, $at$ is integral by scaling its equation to a monic one, and $\operatorname{Norm}(a)/a$ is integral by the characteristic polynomial of $a$. Thus the integer $|\operatorname{Norm}(a)|$ clears $t$. The previous common denominator, at most two new denominators and a factor two suffice at this lift. This proves the induction.

### Application to distances

Use $k=2r$, taking real and imaginary coordinates $X_j,Y_j$ of the generators. Include all differences of the quadratic forms

$$
Q_a(X,Y)=\left(\sum_j a_jX_j\right)^2+
          \left(\sum_j a_jY_j\right)^2,\qquad a\in S.
$$

Their coefficients are bounded by $4N^{2C}$. Sample the signs realized by the original generators. Adjoin $i$ and pass to the normal closure, increasing the bounded degree by at most a bounded factorial after adjoining $i$. Multiply all sampled generators by the same positive integer denominator. This preserves all tests and gives the asserted algebraic integers. To bound the discriminant, take integral generators of the field consisting of the cleared sampled coordinates, their conjugates and $i$. Products of at most $[K:\mathbb Q]-1$ of these, including the empty product, span $K$. Indeed the successive spans grow in dimension until stable under all generators. Select a basis from the products. Its trace discriminant is a nonzero integer of polynomial size by the embedding bounds and is a multiple of the field discriminant by the square-index formula.

In particular any nonzero $v'(a)$ in the chosen box has integral norm of absolute value between $1$ and $N^{O_{r,C}(1)}$. Every conjugate therefore has absolute value between an inverse polynomial and a polynomial. This observation applies even when the original generators had unbounded height.

## 2. Uniform sum over degree-one primes

Let $F$ be any number field of degree $d$, $\Delta=|\operatorname{disc}F|$, and $B\ge A\ge1$ with $A\ge c(d+\log\Delta)$, where $c>0$. Write $\mathrm N$ for ideal norm. Then

$$
\sum_{A<\log\mathrm N\mathfrak p\le B}\frac{1}{\mathrm N\mathfrak p}
\le \log(B/A)+O_c(1).
$$

The sum includes all prime ideals and so bounds the subsum of residue degree one. If $F$ has an involution, choosing one prime from each two-element orbit of degree-one primes in this interval replaces the right side by $\tfrac12\log(B/A)+O_c(1)$, since the two norms coincide. For such a choice $\mathcal T$ one also has

$$
\prod_{\mathfrak p\in\mathcal T}
(1-1/\mathrm N\mathfrak p)\gg_{c,d}\sqrt{A/B}
$$

by summing the quadratic remainder in the logarithm over at most $d$ primes above each rational prime.

This is the argument of [L. Price, *A proof of the planar Erdős distinct distances conjecture*, Lemma 23.1](https://hexagonmath.org/2612.03581v1). We record it separately to isolate the analytic input. The explicit formula in [H. Kadiri, *Explicit zero-free regions for Dedekind zeta functions*, §2.1.2](https://www.cs.uleth.ca/~kadiri/articles/zero-free-region-Dedekind-June07-2011.pdf#page=7) reads, for real $1<s\le2$,

$$
-\frac{\zeta_F'}{\zeta_F}(s)
=-\sum_\rho\Re\frac1{s-\rho}+\tfrac12\log\Delta
+\frac1s+\frac1{s-1}+\frac{\gamma_F'}{\gamma_F}(s)
\le \frac1{s-1}+\tfrac12\log\Delta+O(d).
$$

The sum is over nontrivial zeros. The sign follows from $\Re\rho\le1$ and the last term is $O(d)$ on this real interval by the gamma factors. With $y_{\mathfrak p}=\log\mathrm N\mathfrak p$, the positive logarithmic derivative series at $s=1+1/V$ gives

$$
\sum_{y_{\mathfrak p}\le V}\frac{y_{\mathfrak p}}{\mathrm N\mathfrak p}
\ll_c V\qquad(V\ge A),
$$

since $e^{-y_{\mathfrak p}/V}\ge e^{-1}$ there. Integrate the explicit-formula bound from $1+1/B$ to $1+1/A$. Keep only first powers in the interval of interest in the positive series. The resulting weighted sum has weights $e^{-y_{\mathfrak p}/B}-e^{-y_{\mathfrak p}/A}$ and upper bound $\log(B/A)+O_c(1)$. Replacing the first exponential by one costs $O_c(1)$ by $1-e^{-t}\le t$ and the preceding estimate at $B$. Removing the second costs $O_c(1)$ by partitioning into $2^jA<y_{\mathfrak p}\le2^{j+1}A$, where the reciprocal mass is $O_c(1)$ and the exponential is at most $e^{-2^j}$. This proves the estimate without assuming the global distance claim in Price's manuscript.

## 3. A uniform count for algebraic multipliers

For an algebraic number $u$ of degree $e$ with primitive irreducible integer polynomial of positive leading coefficient $a$ and roots $u_1,\ldots,u_e$, use the absolute multiplicative height

$$
H(u)^e=a\prod_{j=1}^e\max(1,|u_j|).
$$

For $T\ge1$ the total number of algebraic numbers of degree $\le D$ and height $\le T$ is at most

$$
\sum_{e=1}^D e\left(2\lfloor 2^e T^e\rfloor+1\right)^{e+1}
\ll_D T^{D(D+1)}.
$$

Every coefficient is bounded by $2^eT^e$ by the elementary symmetric functions, and each polynomial supplies at most $e$ roots.

In particular, let $u$ lie in any field of degree at most $D$. If $|\sigma u|\le M$ for all embeddings, $M\ge1$, and its denominator ideal $\mathfrak b=\{x\in\mathcal O_F:xu\in\mathcal O_F\}$ has norm $b\le T$, then $bu$ is integral since $b$ annihilates $\mathcal O_F/\mathfrak b$. Substituting $bX$ in the monic minimal polynomial of $bu$ and dividing by the content bounds the primitive leading coefficient of $u$ by $b^e$. Thus $H(u)\le MT$ and the above list has size $O_D((MT)^{D(D+1)})$. This estimate counts the multipliers across fields as well as inside any one field.
