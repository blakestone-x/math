# When do random colored rooted trees lose rigidity?

**Status.** Classical proof for review. This is a joint-limit extension, not a priority claim for either OEIS conjecture. Both the number of vertices and the number of colors tend to infinity.

## Statement

Take a uniformly random **isomorphism class** of nonplane rooted trees on $n$ vertices with each nonroot vertex given one of $k$ named colors. All automorphisms preserve the root and colors. This is not a uniformly colored labeled Cayley tree. Write $A(n,k)$ for the number of classes ([A242249](https://oeis.org/A242249)), and $B(n,k)$ for the number with trivial automorphism group ([A255517](https://oeis.org/A255517)).

If $n/k\to\lambda<\infty$, the automorphism group converges in law to

$$
(C_2)^Z,\qquad Z\sim {\rm Poisson}(\lambda e^{-2}).
$$

With probability tending to one, **all** its generators can be taken to be disjoint transpositions of equally colored sibling leaves. In particular $B/A\to\exp(-\lambda e^{-2})$. More generally, without a restriction on relative growth,

$$
\log(B/A)=-n/(e^2 k)+O(n/k^2+1/k+1/n).
$$

There is a hierarchy beyond this first transition. At every vertex group its children by the colored rooted isomorphism type of the entire branch descending from the child, including that child's color. Count one occurrence per group (not per subset of copies). Let $X_{j,q}$ count groups of branch size $j$ and multiplicity at least $q$ across the tree. For fixed positive integer $h$, consider **all** $(j,q)$ with $j\ge1$, $q\ge2$, $j(q-1)=h$. Put

$$
L=n/k^h,\qquad c_{j,q}=\frac{j^{j-1}}{j!}e^{-jq}.
$$

* For bounded $L$, the joint law is within $O_h((1+L)/k+1/n)$ in total variation of independent Poisson laws of means $L c_{j,q}$ (for $L$ in any fixed bounded range).
* If $L\to\infty$, center each coordinate at its **actual expectation** and divide by $\sqrt{L c_{j,q}}$. The vector converges to independent standard normals. Both expectation and variance are asymptotic to $L c_{j,q}$.

For example at $n\sim k^2$, triples-or-larger of identical leaves and doubles-or-larger of identical two-vertex branches are asymptotically independent, with means $e^{-3}$ and $e^{-4}$.

## Marked multiset equation

Temporarily color the root too. This multiplies each count by $k$ without changing the statistics. Let $F(z,\mathbf u)$ sum $z^{|T|}\prod u_{j,q}^{X_{j,q}(T)}$ over these types, with fixed $k,h$. At most one $q$ is marked for a given size. Write $f_j(\mathbf u)=[z^j]F(z,\mathbf u)$; powers of vectors are componentwise.

For a possible child type of weight $t$ including internal marks, the multiset factor is $(1-(1-u_{j,q})t^q)/(1-t)$ if marked at this size and $1/(1-t)$ otherwise. Taking logarithms, and using $x=kz$, $Y(x,\mathbf u)=F(x/k,\mathbf u)$, gives

$$
Y=x\exp(Y+H),\qquad
H=\sum_{m\ge2}\frac{F((x/k)^m,\mathbf u^m)}m
-\sum_{j,q}\sum_{m\ge1}
\frac{(1-u_{j,q})^m}{m} f_j(\mathbf u^{qm})(x/k)^{jqm}.
$$

We will also mark a single variable $u$ for **all** groups with multiplicity at least two, writing $X_*$ for their count. Then the second sum is $\sum_{m\ge1}(1-u)^m F((x/k)^{2m},u^{2m})/m$. No repeat anywhere is equivalent to rigidity: recursively each child must be rigid and distinct from each sibling.

## Size of the perturbation

Uniformly for $|x|\le1$, all $|u_i|\le2$, and large enough $k$, $H$ is analytic and $O_h(k^{-1})$. Indeed there are at most $4^s k^s$ types of size $s$ by ordering the children and bounding plane trees. There are at most $s-1$ marks since each marked group uses distinct child edges. Thus the size-$s$ contribution to $F((x/k)^m,\mathbf u^m)$ is bounded by $(4\cdot 2^m/k^{m-1})^s$. This geometric bound also handles the extra factors $3^m$ in the second sum with exponent $qm$ in place of $m$.

Write $H_0=H(x,\mathbf 1)$. For the level-$h$ vector,

$$
H-H_0=k^{-h}\sum_{j,q}(u_{j,q}-1)\frac{j^{j-1}}{j!}x^{jq}
+O_h(k^{-h-1}). \tag{1}
$$

Indeed any type carrying a mark has at least $1+jq\ge h+2$ vertices. Hence the first sum changes only by $O_h(k^{-h-2})$. In the second sum $j\le h$, so the child itself carries no mark. For fixed $j$, $f_j(\mathbf 1)=k^j j^{j-1}/j!+O_j(k^{j-1})$: when colors are distinct choose a set of $j$ colors and apply Cayley's rooted labeled tree count; repetitions cost at least one free color. Terms with $m\ge2$ are $O_h(k^{-h-1})$. This proves (1). For $X_*$, the same formula holds with just $(j,q)=(1,2)$, $h=1$: the size-one term gives the leading correction and all sizes at least two in the second sum contribute $O(k^{-2})$. Bounds on $x$ derivatives on smaller disks follow by Cauchy's estimate.

## Uniform coefficient estimate

Let $r=e^{-1}$ and let $\rho=\rho(\mathbf u)$ solve $\rho\exp(H(\rho,\mathbf u))=r$ near $r$. This is a simple root analytic in the marks, uniformly $r+O_h(1/k)$, by Rouché's theorem on a small fixed circle about $r$ and the implicit function theorem. Then

$$
[x^n]Y(x,\mathbf u)=
\frac{\sqrt{1+\rho H_x(\rho,\mathbf u)}}{\sqrt{2\pi}}\,
\rho^{-n} n^{-3/2}(1+O_h(n^{-1})). \tag{2}
$$

Here are details of uniformity, since fixed-color asymptotics alone would not justify the conclusion. Let $T(w)=w\exp T(w)$ be the solution vanishing at zero, so $Y=T(x\exp H)$. By Lagrange inversion and Stirling, $T$ converges absolutely on $|w|\le r$, with $T(r)=1$ by the real inverse of $t e^{-t}$. At every other boundary point $|T|<1$ by strict triangle inequality, hence analytic continuation there. At $r$, inverting the quadratic turning point gives a convergent Puiseux series starting $1-\sqrt{2}\sqrt{1-w/r}+O(1-w/r)$ in a slit neighborhood.

In the coordinate $v=x/\rho$, the inner map divided by $r$ is $g(v)=v\exp(H(\rho v)-H(\rho))$, uniformly close to the identity with its first two derivatives on $|v|\le 1.2$. It fixes 1, and $(1-g(v))/(1-v)$ is uniformly $1+O_h(1/k)$ there. Thus on a fixed disk $|v|<1+\delta$ excluding the cone $|\arg(v-1)|\le\pi/4$, the composition is analytic for all sufficiently large $k$: near 1 the quotient keeps the image off the slit, and away from 1 use compactness of the continued closed unit disk away from 1, choosing $\delta$ small. Its expansion through degree one in $1-v$ has square-root coefficient $-\sqrt{2g'(1)}$ and uniform remainder $O_h(|1-v|^{3/2})$. Subtract the constant and linear polynomial and apply [Flajolet–Odlyzko singularity transfer](https://doi.org/10.1137/0403019) on this common domain (the contour bounds are uniform). Since $g'(1)=1+\rho H_x(\rho)$ this proves (2).

## Limits

Use the analytic logarithm near 1 for the ratio $\rho(\mathbf1)/\rho(\mathbf u)$. Its logarithm equals $H(\rho(\mathbf u),\mathbf u)-H_0(\rho(\mathbf1))$. By (1) and $H_0'=O_h(1/k)$ this first implies $\rho(\mathbf u)-\rho(\mathbf1)=O_h(k^{-h})$ by absorption, then

$$
\log\mathbb E\prod_i u_i^{X_i}
=L\sum_i c_i(u_i-1)+O_h(L/k+1/k+1/n). \tag{3}
$$

Indeed take the ratio in (2), using the logs of its near-one prefactor ratio and relative errors; this specifies an analytic log even for large $L$. The estimate holds on the full polydisk, also for $X_*$ with the single first-level constant. At $u=0$ for $X_*$ this gives the claimed log rigidity ratio.

For bounded $L$, exponentiate (3) and use Cauchy's coefficient bound on circles of radius $3/2$; the resulting geometric majorant sums over all multi-indices, proving the total variation assertion. For $L\to\infty$, substitute $u_i=\exp(t_i)$ near zero. Cauchy's estimates give the same error bound for first and second derivatives at zero and an $O_h(L)$ bound for all third derivatives in a smaller neighborhood. The claimed mean and covariance asymptotics follow. After subtracting the exact linear terms, setting $t_i=\mathrm i s_i/\sqrt{L c_i}$ leaves $-\sum_i s_i^2/2+o(1)$ for each real vector $s$, proving the Gaussian limit.

Finally, when $n/k$ is bounded, the expected number of repeated nonleaf groups is $\mathbb E(X_*-X_{1,2})=O(1/k+1/n)$ by taking one derivative of (3) for each statistic. Leaf groups with at least three copies have expectation $O(n/k^2+1/k+1/n)$ by level two. With probability tending to one neither occurs. The only possible automorphisms then permute equal leaf pairs independently, proving the group assertion.

## Scope and checks

Václav Kotěšovec's 2014 and 2015 OEIS conjectures concern growth constants asymptotic to $ke$. Left to Solve already lists Lean-accepted proofs, with statement verification pending when checked: [A242249, Adventure-Works-LLC](https://lefttosolve.com/p/oeis-a242249) and [A255517, cdev9](https://lefttosolve.com/p/oeis-a255517). Those displayed targets are not the joint-limit laws here. [Olsson and Wagner (2023)](https://doi.org/10.1007/s44007-023-00064-z) studied automorphism group size in particular for ordinary rooted Pólya trees using generating functions. The extension here concerns growing colors, uniform isomorphism classes, and the hierarchy of local repeats; no exhaustive novelty or formal-verification claim is made.

Run `python3 verify.py`. The two Euler transforms check the initial OEIS antidiagonals. Explicit multisets of recursively indexed types independently test marked log-derivative coefficients at signed integer marks, including simultaneous level-two marks. The final ratios use exact integer counts before rounding. Finite checks do not establish the asymptotics.
