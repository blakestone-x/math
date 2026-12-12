# A264947: a finite determinant recurrence and a practical coefficient algorithm

**Scope.** For Hardin's [A264947](https://oeis.org/A264947), the scalar polynomial recurrence (7) below holds for every positive n. It is specified by finite matrices over the rationals, not by fitting the values of the sequence. Its shift order is at most 49,365. This is a large, unexpanded recurrence, not a claim of minimality, practical evaluation by that recurrence, or priority. Section 7 gives a separate practical algorithm, checked through n=128.

[Kauers and Koutschan, JIS 26 (2023), §3.4 and Theorem 4](https://cs.uwaterloo.ca/journals/JIS/VOL26/Koutschan/kout4.pdf#page=15) establish D-finiteness, describe their 80-term computation and ask for a provably correct recurrence. A264946 concerns **three** rows, not this problem. The basic row generating function below is the classical Smirnov-word formula. The use of pole reduction and deformation is related to [Bostan, Lairez and Salvy (2013)](https://arxiv.org/abs/1301.4313); the specific shift construction here is derived directly.

## 1. A small spectral alphabet

Write $x=(x_1,\ldots,x_4)$, $e_i=e_i(x)$ and let $R_n(x)$ enumerate proper rows of length n by color content. Summing the four last-letter recursions gives

$$
\sum_{n\ge0}R_n s^n=\frac{\prod_j(1+x_j s)}
 {1-e_2s^2-2e_3s^3-3e_4s^4},\qquad
24a(n)=\operatorname{CT}_x R_n(x)^4/e_4^n. \tag{1}
$$

Indeed a row ending in j is obtained by appending j to a row not ending in j. All four colors occur in a balanced array for $n\ge1$; dividing by $4!$ imposes their order of first appearance. We count ordered rows.

Use the four roots $l_i$ of $z^4-e_2 z^2-2e_3 z-3e_4$, so $\sum l_i=0$. Work with homogeneous coordinates
$X=(l_1,l_2,l_3,v)$, $l_4=-l_1-l_2-l_3$, $v=e_1$. Now

$$
e_2=-e_2(l),\quad e_3=e_3(l)/2,\quad e_4=-L/3,\quad L=\prod l_i.
$$

Set $H_{ij}=l_i-l_j$ for $i<j$, $H=\prod_{i<j}H_{ij}$, and let $F$ be the discriminant of $z^4-vz^3+e_2z^2-e_3z+e_4$, a homogeneous form of degree 12 in X. Define

$$
C_i=l_i^3+vl_i^2+e_2l_i+e_3-\tfrac13\prod_{j\ne i}l_j,
\qquad R_n=\sum_{i=1}^4\frac{C_i l_i^n}{\prod_{j\ne i}(l_i-l_j)},\quad n\ge1.
$$

This is partial fractions in (1): the amplitude numerator is $\prod_j(l_i+x_j)/l_i=C_i$. The constant polynomial part only affects n=0.

## 2. The five periods

Write $\Omega_X=\iota_E(dX_1\wedge\cdots\wedge dX_4)$, Euler field $E=\sum X_i\partial_i$. For each r in

$$
(0,0,0,4),\ (0,0,1,3),\ (0,0,2,2),\ (0,1,1,2),\ (1,1,1,1)
$$

put $m_i=n(r_i-1)$ and

$$
 h_r=F L\prod_i C_i^{r_i}\prod_{i<j}H_{ij}^{4-r_i-r_j},
\quad W_m=F^{-3/2}H^{-3}\prod_i l_i^{m_i-2},
\quad I_m(h)=\int_\Gamma h W_m\Omega_X. \tag{2}
$$

All $h_r$ are homogeneous of degree $12+4+12+12=40$ and $W_m$ has degree $-44$. Up to constants independent of n, $a(n)$ is a linear combination of $(-3)^n I_m(h_r)$ for these five r.

Here are details ensuring the period argument has no hidden path or branch assumption. In (1) use the homogeneous degree-zero ratio with $x_4=1$ on a three-torus, using $\Omega_x/e_4$ up to sign. Choose distinct generic power-law radii so the finitely many nonzero polynomials $e_4$, the two quartic discriminants and the color differences do not vanish on it: use a weight giving a unique extreme monomial of each, then a sufficiently small common parameter. Nonvanishing of the transfer discriminant as a polynomial follows also from the algebraic independence of the elementary functions. Lift this closed oriented torus to **all** orderings of the transfer roots, with the pullback orientation; divide by 24 for this cover. Call the lifted cycle $\Gamma$, mapping to X. We integrate pullbacks on this cycle throughout. There $\sqrt F$ is chosen as the ordered color Vandermonde. No globally single-valued square root on projective space is needed.

The Jacobian of elementary functions is a Vandermonde (alternating determinant of the correct degree and unit leading coefficient). Thus $de_1\wedge\cdots\wedge de_4$ is proportional both to $\sqrt F\,dx_1\wedge\cdots\wedge dx_4$ and to $H\,dX_1\wedge\cdots\wedge dX_4$; for the latter, take the full root Vandermonde and restrict $\sum l_i=0$ by separating its differential. Contracting with E shows that $\Omega_x/e_4$ becomes a nonzero constant times $H\Omega_X/(L\sqrt F)$. The multinomial expansion of $R_n^4$ now gives (2), with constants absorbing signs and multinomial factors. Before changing the Jacobian, relabeling the ordered roots permutes the sheets, so one representative per partition suffices. Nothing below requires knowing the constants: the same operator annihilates each term separately.

## 3. Deformation and a one-unit shift

Use an indeterminate $u$ and replace the factors in **W only**, leaving $h_r$ fixed. Put $G_j=X_1+jX_2+j^2X_3+j^3X_4$. Interpolate each indicated form linearly, old at $u=0$ and new at $u=1$:

* F to $\sum X_i^{12}$;
* $l_4$ to $G_1$;
* the six $H_{ij}$ in lexicographic order to $G_2,\ldots,G_7$.

Keep $l_i=X_i$ for $i\le3$. In §§3–5 use these deformed factors and the same symbols. The contours stay fixed: for small u all denominators stay nonzero by compactness and the square root continues via the binomial series in $(F(u)-F(0))/F(0)$. For every fixed integer n these periods are analytic at zero.

For a transfer from donor $B=l_b$ ($b\le3$) to $A=l_a$, define a vector polynomial p of degree 40 and polynomial g of degree 39 by the linear prescription in §4:

$$
h=B g+p\cdot\nabla B,\qquad
p(F)=0\ \text{or more generally } F\mid p(F),\qquad
D\mid p(D)\quad(D\text{ any of the other nine linear factors}).
$$

Here $p(D)=p\cdot\nabla D$. Write $\beta_D=m_i-2$ for $D=l_i$ and $-3$ for $D=H_{ij}$. The linear map on degree-40 forms

$$
T_{m,b,a}(h)=A g+
\frac{\operatorname{div}(A p) -\frac32 A p(F)/F+
 A\sum_{D\ne B}\beta_D p(D)/D}{2-m_b} \tag{3}
$$

satisfies
$I_{m+\mathbf e_a-\mathbf e_b}(h)=I_m(T_{m,b,a}h)$.
Indeed the integral of $\operatorname{div}(W_m A p)\Omega_X$ is zero: the vector $W_m A p$ is homogeneous of degree $-3$, so its contraction into the four-volume is a degree-zero three-form. Writing $\alpha=\iota_{W_m A p}(dX_1\wedge\cdots\wedge dX_4)$, its Euler Lie derivative vanishes. Cartan's identity gives $\operatorname{div}(W_m A p)\Omega_X=\iota_E d\alpha=-d(\iota_E\alpha)$. This applies to the chosen branch on the lifted cycle. Expanding the divergence and isolating the donor term gives (3).

## 4. A fully specified invertible 861-column matrix

All calculations use $\mathbb Q(u)$. Restrict to $B=X_b=0$, a plane with three homogeneous coordinates. Call the nine other linear forms $D_i$ in the order of the remaining $l_i$ followed by the $H_{ij}$. Order all tuples and subsets lexicographically; take indices in increasing order unless otherwise stated. For covectors $r,s,t$ let $[r,s,t]$ be the vector of signed minors of the matrix with these rows (alternating signs starting positive). Write $e_j$ for the coordinate covectors, also identified with vectors. All discrete choices of indices below are made at $u=1$ and frozen.

1. Every pair i,j: take $F(\prod_{k\ne i,j}D_k)[\nabla D_i,\nabla D_j,e_s] G_8^{21}$, with s the first coordinate giving a nonzero b-component of the bracket at 1.
2. Every i: on $B=D_i=0$ eliminate the first remaining variable whose coefficient in $D_i$ is nonzero at 1. Call the other two coordinates $\xi=X_a$, $\eta=X_c$ in order. Use $(\prod_{k\ne i}D_k)[\nabla F,\nabla D_i,e_s]\xi^j\eta^{21-j}$, first with $s=c$, $0\le j\le21$, then $s=a$, $0\le j\le10$.
3. Every degree-31 monomial M in the three plane coordinates: take the first variable $X_j$ of exponent at least 11 and use $(\prod_k D_k)(F_j e_b-F_b e_j) M/X_j^{11}$, $F_j=\partial_jF$.

All these degree-40 vectors p satisfy the divisibilities in §3 by construction. Form the coefficient matrix whose columns are $p(B)|_{B=0}$ in the monomial basis. Apply its inverse over $\mathbb Q(u)$ to $h|_{B=0}$ to obtain the coefficients of p in this list. Set $g=(h-p(B))/B$.

To prove full rank at 1, the nine lines in the plane together with $G_8$ have no triple intersection, the Fermat form is nonzero at each of the 36 pair intersections (real points, positive sum of even powers), and its restriction to each line is squarefree. [geometry.py](geometry.py) checks the small determinant and binary gcd tests for all three donors exactly. Coprime homogeneous partials modulo the indicated prime certify coprimality over the rationals by the binary resultant (basis denominators are units there).

The first columns interpolate arbitrary values at the 36 nodes, one at a time: the selected $e_s$ complements the three independent covectors and $G_8$ does not vanish at the node. After removing these values, the restriction to line i is divisible by the other eight line equations, leaving a binary form of degree 32. The second columns realize all such forms and vanish on every other line. Indeed the b-components of the two brackets become nonzero constant multiples of the two binary derivatives $F_\xi,F_\eta$ by the chain rule after elimination. They are coprime of degree 11. A dependence would read $F_\xi U+F_\eta\eta^{11}V=0$ with U of degree 21 and V of degree 10. But $F_\xi(1,0)=12F(1,0)\ne0$ by positivity, so $F_\xi$ is also coprime to $\eta$ and must divide V, forcing both coefficients to vanish. Thus the 33 columns fill degree 32. The remaining polynomial is divisible by all nine lines, leaving a ternary form of degree 31. Every monomial has an exponent at least 11, so the third columns span the rest by the Fermat partials. The dimensions $36+9\cdot33+528=861$ account for every coefficient. Thus the selected minor is nonzero at 1, establishing the required rational inverse; no regularity assumption at the undeformed point is made.

## 5. Scalar recurrence in finite determinant form

Use column states of the periods at the $d=\binom{43}3=12341$ monomials of degree 40, ordered by increasing exponent tuple. For each of the first four patterns, increment n by transferring in order from each zero entry to the excess entries (repeat receiver i exactly $r_i-1$ times if positive, in increasing order). The donors are distinct and each has $m_b=-n$ at transfer. Multiply the state by $-3$ per whole increment to include the factor $(-3)^n$. For the fifth pattern use only the scalar $(-3)^n I_0(h_r)$.

For clarity, to obtain the row matrix of one unit transfer, put the coefficients of $T_{m,b,a}(X^k)$ in row k. Multiply these matrices with the last transfer on the left; m is updated after each transfer. Form the block diagonal matrix M of these four products each times $-3$, and the scalar block $-3$. Define

$$
 N=4d+1=49365,\qquad P(n)=(n+2)^3 M(n).\tag{4}
$$

Its entries have degree at most three in n over $\mathbb Q(u)$ by (3). Let $v_0$ concatenate the four coefficient rows of $h_r$ and a final 1. Define, for $j=1,\ldots,N$,

$$
 v_j(n)=v_0P(n+j-1)P(n+j-2)\cdots P(n).\tag{5}
$$

Let r now denote the first index $1\le r\le N$ for which rows $v_0,\ldots,v_r$ are dependent over $\mathbb Q(u,n)$. This is a bounded, sequence-independent prescription: $v_0\ne0$, and $N+1$ rows in N columns are dependent. Greedily take the first r independent columns S of the first r rows. Put

$$
 q_j=(-1)^j\det (v_i|_S)_{0\le i\le r,\ i\ne j},\qquad
 s=\min_{q_j\ne0}\operatorname{ord}_{u=0}q_j,
 \qquad c_j(n)=[u^s]q_j.\tag{6}
$$

Thus $q_r\ne0$ by the definition of S, and $\sum q_jv_j=0$ by cofactor expansion on S and the full row rank of the restricted first r rows. Each $q_j$ is polynomial in n with coefficients rational in u; taking the lowest Laurent coefficient cannot kill the entire vector. The promised recurrence is

$$
 \boxed{\displaystyle\sum_{j=0}^r c_j(n)
 \left(\prod_{k=0}^{j-1}(n+2+k)\right)^3 a(n+j)=0,\qquad n\ge1.} \tag{7}
$$

Indeed contracting the row relation with **each separate state block** gives this formula with q in place of c for that deformed component: the extra product comes from clearing the scalar denominators in (4) at each step. Taking the coefficient at $u^s$ uses only the constant term of each analytic period. The identical relation therefore holds for their original linear combination. The resulting coefficients have degrees at most $3r(r+1)/2$: row i has degree at most $3i$, the omitted row saves $3j$, and the product restores $3j$. Drop any identically zero end coefficients. At least two coefficients survive, since a single nonzero polynomial cannot annihilate the positive sequence on all positive integers (cyclic rows give a witness).

The determinants in (4)–(7) are **not expanded here**. They specify actual coefficients without a guessed annihilator or any unknown input term. [extract.py](extract.py) describes the literal extraction algorithm; its large full run is not a prerequisite for the invertibility or nonvanishing arguments. No claim is made that this is an economical way to compute the sequence.

## 6. Verification boundaries

The independent checks are structural and numerical, not a symbolic expansion of (7). The geometric rank check verifies the finite nondegeneracy inputs to the proof. The separate [rational audit](audit.py) also checks the spectral Jacobian and row identity, and [direct modular determinants](minor.py) give nonzero residues 28,587, 830,005 and 682,257 for the three specified minors at $u=1$. See [replay instructions](replay.md). The shift identity itself is integration by parts, and no inference of an infinite identity from finitely many values is used.

## 7. A practical algorithm

Let $B_n(q)=[x^q]R_n^2$. Then

$$
 24a(n)=\sum_{q_1+\cdots+q_4=2n,\ 0\le q_i\le n} B_n(q)B_n(n\mathbf 1-q).
$$

[balanced.cpp](balanced.cpp) keeps two-row counts at sorted q with an ordered last-symbol pair i,j. The opposite pair has the same count by swapping rows. From $q-e_i-e_j$, take the total, subtract the two forbidden last-symbol marginals, then add back the pair. Sorting permutes the last-symbol indices with the colors; ties are immaterial by color symmetry. Start with one empty pair and zero marginals. A single color occurs at most $2\lceil n/2\rceil$ times across both rows. Multiply each sorted split by its number of distinct permutations. This uses $O(n^3)$ stored integers and $O(n^4)$ arithmetic operations through width n apart from dictionary lookup and the final inner products. Integers have $O(n)$ bits.

[lag.cpp](lag.cpp) independently uses the polynomial products $P_{n,d}=R_nR_{n-d}$ for $0\le d\le4$. Enumerate the first four widths directly. For $n>4$ and $d=4,3,2,1,0$ in this order, (1) gives

$$
P_{n,d}=\sum_{k=2}^4(k-1)e_k P_{n-\min(d,k),|d-k|}.
$$

For d=0 the needed lagged products at n have already been computed. This differs from the last-symbol transition but shares the final two-row split. Both programs give [the same 128 exact values](terms.txt), including every one of [Koutschan's 80 b-file terms](https://oeis.org/A264947/b264947.txt). The added 48 are an extension of that file, not a priority claim.
