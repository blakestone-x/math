# Orbital chromatic roots with even automorphism groups are dense in the full interval from one to infinity

## Abstract

For every real number \(a\ge1\), there are 2-connected finite simple graphs equipped with automorphism groups consisting exclusively of even permutations whose orbital chromatic polynomials have real roots arbitrarily close to \(a\). This answers the density question of Cameron and Kayibi (2007), independently of any conjectural number theory. On the formerly missing interval the graphs can even be complete bipartite graphs \(K_{2,p}\), and the group is an affine Frobenius group on the prime-sized side. The mechanism is a sharp transition in its cycle-index evaluation controlled by the smallest number of nonfixed cycles of an affine multiplier. We also give a first-order asymptotic for the resulting unique interior root.

## 1. Source and scope

Cameron and Kayibi, *Orbital chromatic and flow roots*, Combinatorics, Probability and Computing 16 (2007), 401–407, DOI [10.1017/S0963548306008200](https://doi.org/10.1017/S0963548306008200); [author preprint](https://webspace.maths.qmul.ac.uk/p.j.cameron/preprints/orbitalroots.pdf). Their second orbital-root question is listed as H59 on [Cameron's research problem list](https://cameroncounts.github.io/web/QM/oldprob.html). The source asks whether roots for 2-connected graphs with groups consisting of even permutations are dense in the positive interval from one onward. The ordinary chromatic case already supplies density from 32/27 onward, while their complete bipartite example with cyclic group of prime order supplies roots converging to one. We credit both antecedents. The result here fills the interval between them and, in fact, covers the larger interval (1,3/2) using only K2,p. The separate source question about comparison of largest ordinary and orbital roots was disproved in subsequent literature and is not addressed here. No classification of all individual algebraic orbital roots is claimed.

For a finite graph X and G ≤ Aut(X), the orbital chromatic polynomial O_{X,G}(q) counts G-orbits of proper q-colourings for positive integer q. Burnside gives the polynomial identity
\[
 |G|O_{X,G}(q)=\sum_{g\in G}\chi_{X/g}(q).
\qquad \text{(1)}
\]
Here X/g is formed by identifying vertices in each cycle of g; loops make its chromatic polynomial zero. All groups below fix two vertices and permute the independent remaining vertices, so no loop occurs.

## 2. Exact affine construction

Let p be an odd prime and r a positive even divisor of p−1. Put d=(p−1)/r and let D be the unique order-d subgroup of the cyclic group F_p^*. On X=K_{2,p}, fix the two vertices of the size-two part and let G act on the p independent vertices by the maps
\[
 x\mapsto ax+b,\qquad a\in D,\ b\in\mathbb F_p.
\]
Then |G|=pd. The identity has p cycles on that part. Each nonidentity translation has one cycle. If a has order e>1, the affine permutation has a unique fixed point and is conjugate to multiplication by a; the other p−1 points split into (p−1)/e cycles of length e. Since (p−1)/e=r(d/e) is even, the number of cycles is odd. All translations likewise have odd cycle counts, including the identity. The sign of a permutation of p points with c cycles is (−1)^{p−c}, hence every element of G is even, also as a permutation of the full graph.

Define the unnormalized polynomial recording these cycle counts:
\[
 F(t)=(p-1)t+t^p+p\sum_{\substack{e\mid d\\ e>1}}\varphi(e)t^{1+(p-1)/e}.
\qquad \text{(2)}
\]
The coefficient pφ(e) counts the p possible translations for each of φ(e) multiplicative coefficients of order e. In particular F(1)=pd, and F is odd. Each quotient graph in (1) is K_{2,c} where c is the number of cycles on the independent part. For such a graph the exact ordinary chromatic polynomial is
\[
 \chi_{K_{2,c}}(q)=q(q-1)^c+q(q-1)(q-2)^c.
\]
Indeed, the two fixed vertices have either the same colour, or two different colours. Substituting (2) into (1) gives
\[
 pd\,O_{X,G}(q)=q\{F(q-1)+(q-1)F(q-2)\}.
\qquad \text{(3)}
\]
For q=1+y and 0<y<1, oddness gives the zero condition
\[
 F(y)=yF(1-y),\qquad
 \frac{J(y)}{F(1-y)}=1,\quad J(t)=F(t)/t.
\qquad \text{(4)}
\]
The quotient in (4) is continuous and strictly increasing: J(t) has nonnegative coefficients, is positive for t≥0, and F(t) is strictly increasing for t≥0. Its limit at y=0 is (p−1)/(pd)<1 and its value at y=1/2 is 2. Consequently there is exactly one root y_{p,d} in (0,1), and it belongs to (0,1/2). The derivative of that quotient is strictly positive in (0,1), so this root is simple. The graph K_{2,p} is 2-connected and planar.

## 3. All possible transition locations

Fix any y_0∈(0,1/2). Let t_0=1−y_0∈(1/2,1) and λ=−log t_0>0. Along the even positive integers r tending to infinity, choose primes
\[
 e^{\lambda r}\le p_r\le 2e^{\lambda r},\qquad p_r\equiv1\pmod r,
 \qquad d_r=(p_r-1)/r.
\qquad \text{(5)}
\]
Such choices exist for every sufficiently large even r by the classical Siegel–Walfisz prime number theorem in arithmetic progressions: setting X=e^{λr}, the modulus r is O(log X), the residue 1 is coprime to r, and the main term on [X,2X] is asymptotic to X/(φ(r)log X), which dominates the uniform error of size O_A(X exp(−c_A√log X)) for r≤(log X)^A, say A=2. This is an unconditional classical theorem; no effective choice of starting r is needed for density.

It follows that
\[
 \frac{\log p_r}{r},\quad \frac{\log d_r}{r},\quad
 \frac{\log\varphi(d_r)}r\longrightarrow\lambda.
\qquad \text{(6)}
\]
For the last conclusion, φ(d)≥d2^{-ω(d)} from the Euler product, and if d has k distinct prime divisors, d≥(k+1)!; hence ω(d)=o(log d) as d→∞.

Normalize J from (2) by p−1:
\[
 \frac{J(t)}{p-1}=1+\frac{t^{p-1}}{p-1}
 +\frac p{p-1}\sum_{\substack{e\mid d\\e>1}}\varphi(e)t^{r d/e}.
\qquad \text{(7)}
\]
For fixed t∈(0,t_0), the sum is at most d t^r because every exponent is at least r and the sum of the totients over divisors of d is d. By (6), this tends to zero. The other nonconstant term tends to zero as well. For t∈(t_0,1), the term e=d is present eventually and equals φ(d)t^r, which tends to infinity by (6). Thus
\[
 J(t)/(p-1)\to
 \begin{cases}1,&0<t<t_0,\\+\infty,&t_0<t<1.\end{cases}
\qquad \text{(8)}
\]

For any fixed y strictly below y_0 with y>0, we have y<t_0 and 1−y>t_0, so by (8) the ratio in (4) tends to zero. For any fixed y strictly above y_0 and below 1/2, both y and 1−y lie below t_0, and (8) shows that the ratio tends to 1/(1−y)>1. Its unique crossing therefore converges to y_0. In particular, for every a∈(1,3/2), one can take y_0=a−1, and the simple real roots of (3) converge to a.

## 4. First-order location of the root

The estimates also yield a more precise description. Write y_r=y_{p_r,d_r}. We have just proved y_r→y_0. For any fixed t<t_0 the estimate in the subcritical part of (8) is uniform on [0,t], so J(y_r)/(p_r−1)→1. Put t_r=1−y_r→t_0. Every proper divisor e<d has d/e≥2. Thus the contribution in (7) of all e<d (other than the constant term) is at most d t_r^{2r}, which tends to zero, because its logarithm divided by r is asymptotic to λ+2 log t_0=−λ. The identity term t_r^{p−1}/(p−1) also tends to zero. Equation (4) gives
\[
 1+o(1)=t_r\left(1+\frac p{p-1}\varphi(d)t_r^r+o(1)\right),
\]
and consequently
\[
 \varphi(d_r)(1-y_r)^r\longrightarrow \frac{y_0}{1-y_0}.
\qquad \text{(9)}
\]
Equivalently let u_r=φ(d_r)^{-1/r}→t_0. Taking logarithms in (9) gives r log(t_r/u_r)→log(y_0/t_0). Since t_r=u_r exp(O(1/r)), this implies
\[
 r\{y_r-(1-u_r)\}\longrightarrow -t_0\log(y_0/t_0).
\qquad \text{(10)}
\]
This correction uses the actual totient of d and makes no assertion about a finer uniform error in the prime selection (5).

## 5. Full density theorem

The preceding construction establishes density throughout (1,3/2), hence all of [1,3/2] lies in the closure of the root set. Thomassen's classical theorem, *The zero-free intervals for chromatic polynomials of graphs*, Combinatorics, Probability and Computing 6 (1997), 497–506, gives density of real ordinary chromatic roots on [32/27,∞). The same density can be achieved using 2-connected graphs: using the standard block factorization of the chromatic polynomial, any root larger than one of any finite simple graph is a root of one of its 2-connected blocks (single edges and isolated vertices contribute only roots zero or one). The trivial automorphism group consists solely of even permutations and gives the ordinary chromatic polynomial in (1).

Since 32/27<3/2, the union of these two families proves:

**Theorem.** The closure of the real orbital chromatic roots obtained from finite simple 2-connected graphs and groups of even automorphisms contains the entire interval [1,∞). In fact the planar complete bipartite graphs K2,p with the affine even groups above already have simple interior roots dense in [1,3/2].

The standard ordinary density theorem is used only beyond the overlap. At no point is a uniform random automorphism or an asymptotic estimate for the full chromatic polynomial required.

## 6. Research provenance and verification

The original 2007 proof and questions, Cameron's H59 list and his lecture exposition were directly consulted. The cyclic prime-action example, Burnside polynomial identity, standard ordinary density theorem and classical Siegel–Walfisz estimate are antecedents. The new claim is the affine subgroup threshold construction and the resulting completion of the historical orbital density question, together with the explicit correction (9)–(10). Independent cold audits by two other internal mathematical reviewers reconstructed the complete proof, including the first-order correction. The current source searches found the original question still listed and the distinct 2013/2014 largest-root comparison counterexample; the raw WRS 14,045-entry and AIRR 5,212-entry title/metadata searches found no matching affine-density theorem. The cached own-repository check found no matching title/path; fresh main-tree check is left to the release editor. No unconditional priority claim is made.
