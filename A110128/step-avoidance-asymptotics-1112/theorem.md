# The rectangular dinner table: full expansions and directed integrality

## Statement and scope

Let $r,s$ be fixed positive integers and $\pi$ a uniform permutation of $1,\ldots,n$. Let $X$ count indices $1\le i\le n-r$ for which $\pi(i+r)-\pi(i)=s$ (directed, $w=1$) or $|\pi(i+r)-\pi(i)|=s$ (absolute, $w=2$). For every fixed $M\ge0$,

$$
\mathbb E(1+u)^X=e^{wu}\left(\sum_{a=0}^M C_a(r,s,w;u)n^{-a}+O(n^{-M-1})\right). \tag{1}
$$

This is uniform on compact sets of complex $u$. The coefficients are polynomials, symmetric in $r,s$, of total degree at most $a$ in those two variables and degree at most $2a$ in $u$. For directed differences, **every coefficient of $C_a$ as a polynomial in $u$ is an integer** for integer $r,s$. At $u=-1$ this proves the all-orders integrality suggested by the integer coefficients noted for [A189281](https://oeis.org/A189281), and gives the complete [A110128](https://oeis.org/A110128) expansion without assuming the conjectured recurrence. Coefficient extraction at $u=z-1$ gives the full expansion for every fixed number of violations as well.

The first avoidance coefficients $C_0,C_1,C_2$ are

- directed: $1,\ r+s-1,\ (r(r-1)+s(s-1))/2$;
- absolute: $1,\ 2(r+s-2),\ 2(r^2+rs+s^2-2r-2s)$.

For $r=s=2$, the absolute coefficients through order ten after the factor $e^{-2}$ are
$$
1,4,8,68/3,242/3,1692/5,72802/45,2725708/315,16083826/315,186091480/567,32213578294/14175.
$$
The next two are $2620164054016/155925$ and $61699558213516/467775$. For directed $r=s=2$ the coefficients through order twelve after $e^{-1}$ are
$$
1,3,2,1,0,3,26,101,124,-1409,-13266,-59103,-9448.
$$

[Tauraso, The Dinner Table Problem: The Rectangular Case, Theorem 4.1](https://arxiv.org/pdf/math/0507293) treats the fixed equal-step absolute asymptotic. The quadratic formulas and longer lists in OEIS are credited to Václav Kotešovec (the A110128 list uses Manuel Kauers's guessed operator). For the broader family see [Spahn and Zeilberger](https://arxiv.org/abs/2211.02550), [Padhi](https://arxiv.org/abs/2608.11290), and [the separate formal proof for A189281](https://itsdavis.com/solved-conjectures/results/kauers-koutschan-recurrence/). This is an asymptotic and arithmetic theorem, **not** a proof of the [order-24 A110128 recurrence](https://lefttosolve.com/p/oeis-a110128) or a priority assertion. For equal steps the general formulas also apply to [A117574](https://oeis.org/A117574), [A189255](https://oeis.org/A189255), [A189256](https://oeis.org/A189256), [A189271](https://oeis.org/A189271), [A189282](https://oeis.org/A189282), [A189284](https://oeis.org/A189284), and [A189285](https://oeis.org/A189285).

## 1. Labeled rods

Write $(x)_k=x(x-1)\cdots(x-k+1)$ for the falling factorial, with $(x)_0=1$. A selected set of $k$ edges in the $r$ position paths (residue classes modulo $r$) has $b$ nonempty runs of lengths $\ell_i\ge1$ edges, $\sum\ell_i=k$. Each run uses $\ell_i+1$ vertices. Because a permutation cannot double back, its image is a straight run on one of the $s$ value paths, in $w$ possible orientations.

Let $D_r(\ell)$ count placements of these $b$ **labeled** rods on the position paths, disjoint in vertices but allowed to touch end to end without a gap. If all paths have at least $k+b$ vertices, then, with $e_i$ the elementary symmetric functions of the lengths in edges,

$$
D_r(\ell)=(n-k)_b\sum_{i=0}^b\frac{(1-r)_i e_i(\ell)}{(n-k)_i}. \tag{2}
$$

To prove this, put $W(z)=\sum y_i z^{\ell_i+1}$ and let $T=1-W(T)$ near 1. On a single path of $N$ vertices, any subset $J$ of $a$ labeled rods has $(N-\sum_{j\in J}\ell_j)_a$ placements by contraction to $a$ marked singletons. This is the coefficient of $\prod_{j\in J}y_j$ in $T^{-N-1}/(1+W'(T))$. Indeed the latter is the residue of $z^{-N-1}/(z-1+W(z))$ on a small circle about 1; expanding there in small $y$ gives
$(-1)^a a!\binom{\sum_{j\in J}\ell_j+a-N-1}{a}$, as claimed. This algebraic coefficient identity also holds for arbitrary integer $N$, even when not interpreted as a placement.

Multiply the $r$ single-path expressions and extract the squarefree coefficient of all labels. The product is
$$
\frac{T^{-n-1}}{1+W'(T)}
\left(1+\sum_i\ell_i y_iT^{\ell_i+1}\right)^{1-r},
$$
since $T(1+W'(T))=1+\sum\ell_i y_iT^{\ell_i+1}$. Choosing a subset $S$ of $i$ labels in the last factor gives $(1-r)_i\prod_{j\in S}\ell_j$ and shifts the remaining exponent to use $N=n-\sum_{j\in S}(\ell_j+1)$. The first factor supplies $(n-k-i)_{b-i}$ on the remaining labels. Summing proves (2).

## 2. Exact binomial moments and the asymptotic expansion

For $2k\le\lfloor n/\max(r,s)\rfloor$, consider both independent placements, quotient by label order and complete the permutation freely on unused vertices:
$$
\mathbb E\binom Xk=\sum_{b=0}^k\frac{w^b}{b!}
\sum_{\ell_1+\cdots+\ell_b=k\atop \ell_i\ge1}
\frac{D_r(\ell)D_s(\ell)}{(n)_{k+b}}. \tag{3}
$$
The empty composition applies only at $k=b=0$. An additional adjacency between two placed rods need not be a selected edge.

For **all** $k$, the binomial moment is at most $(2e^2)^k/k!$. There are at most $n^k/k!$ choices of position edges, and at most $2^b n^b$ value placements with orientation. Each exact assignment on the $k+b$ vertices has probability $1/(n)_{k+b}$, and $(n)_v\ge(n/e)^v$ for $v\le n$ by the geometric mean of the largest $v$ numbers and $n!\ge(n/e)^n$. Thus truncating the generating function at $K=\lceil\log n\rceil$ costs less than every fixed inverse power of $n$, uniformly on compact $u$-sets.

In (3) put $h=k-b$, $x=1/n$, and use (2). The ratio inside the sum becomes $x^h$ times

$$
B_{b,h}(x)\prod_{t\in\{r,s\}}^{\rm mult}
\left(\sum_{i=0}^b\frac{(1-t)_i e_i(\ell)x^i}
{\prod_{a=0}^{i-1}(1-(k+a)x)}\right),
\quad B_{b,h}=\frac{\prod_{a=0}^{b-1}(1-(k+a)x)}{\prod_{a=0}^{k-1}(1-ax)}. \tag{4}
$$

The product always has two factors, including when $r=s$. The expression (4) is bounded by a constant depending only on $r,s$ on $|x|\le 1/(A(k+1)^2)$ for a sufficiently large fixed $A$. Indeed the sum of the absolute linear corrections across all factors of $B$ is bounded, each denominator stays separated from zero, $e_i(\ell)\le k^i/i!$, and $|(1-t)_i|/i!\le(1+t)^i$. Consequently Cauchy's estimate bounds the remainder after degree $M-h$ by a constant times $((k+1)^2/n)^{M-h+1}$ for $h\le M,\ k\le K$. There are at most $2^k$ compositions, and summing with $|u|^k w^b/b!$ absorbs every fixed polynomial in $k$ at fixed $h$. For $h>M$, summing $2^{b+h}|u|^{b+h}w^b/(b!n^h)$ costs $O(n^{-M-1})$. This proves the error bound, and the factorial tails allow extension of each coefficient sum to all $b\ge0$.

For fixed $h$ sum (4) over all compositions, and call its degree-$j$ coefficient $P_{h,j}(b)$. This is polynomial in $b$ of degree at most $h+2j$. In fact,
$$
\sum_\ell e_i(\ell)e_l(\ell)=[z^h U^i V^l]
\left(\frac{1}{1-z}+\frac{U+V}{(1-z)^2}+\frac{UV(1+z)}{(1-z)^3}\right)^b
$$
has degree at most $h+i+l$ in $b$ by binomial expansion about 1. For fixed $i,l$, degree-$q$ coefficients of the reciprocal products in (4) have degree at most $q$ in $b$; for $B$ the bound is $2q$ by expanding its logarithm and summing powers of consecutive integers. Terms $i>b$ or $l>b$ vanish by the displayed coefficient extraction, so no artificial boundary occurs. Each factor $(1-t)_i$ also gives the claimed degree bound in the steps.

With $\Delta$ the forward difference in $b$, summation against $(wu)^b/b!$ now gives the explicit finite algorithm

$$
 C_a(r,s,w;u)=\sum_{h=0}^a u^h\sum_{d=0}^{2a-h}
\frac{(wu)^d}{d!}\Delta^d P_{h,a-h}(0). \tag{5}
$$

This proves (1), including symmetry and degrees. Substitution of $a=0,1,2$ at $u=-1$ gives the first three coefficients above.

## 3. Why no denominators survive in the directed case

Set $w=1$, $m=n-k$. In (2) take the terms with $e_i,e_j$, respectively, with overlap $c$ of their label sets, and put $L=i+j-c$. In (3) the basic placement ratio is $(m)_b/(n)_k$ after pulling out the two correction factors. Sum over $b$ and the lengths. An unmarked rod contributes $G=z/(1-z)$, a singly marked rod $z/(1-z)^2$, and a doubly marked rod $z(1+z)/(1-z)^3$. The $L$ marked labels give the factor $(m)_L/((i-c)!(j-c)!c!)$; the unmarked labels sum to $(1+G)^{m-L}$. The generating function for the lengths after removing that factorial factor is therefore
$$
 z^L(1+z)^c (1-z)^{-m-i-j}.
$$

Expanding $(1+z)^c$ with index $p=0,\ldots,c$ and then taking the coefficient of $z^k$, put $t=k-L-p\ge0$. The contribution to $\mathbb E(1+u)^X$ at this $k$ is exactly

$$
\frac{u^{L+p+t}}{t!}
\frac{(1-r)_i(1-s)_j\binom cp}{(i-c)!(j-c)!c!}
\frac{(m)_L}{(m)_i(m)_j}
\frac{(n+c-p-1)!}{n!}\frac{m!}{(m+i+j-1)!}. \tag{6}
$$

The prefactor after $u^{L+p+t}/t!$ involving $r,s$ is integral, by extracting $i!j!$ and noting $i!j!/((i-c)!(j-c)!c!)=\binom ic\binom jc c!$. The last three ratios together start at $n^{-i-j-p}$ and have integer polynomial coefficients in $t$ at every order thereafter: cancel finite factorial ratios and expand the resulting linear factors and reciprocals. This also covers $i=j=0$, giving $m/n$.

Only $i+j+p\le a$ can contribute to order $a$. This coefficient argument legitimately rearranges the expansion: at each fixed $k$ the sums are finite, and after coefficient extraction both (4) and (6) have absolutely summable factorial tails in $b$ or $t$. Summing $u^t/t!$ against an integer polynomial in $t$ yields $e^u$ times an integer polynomial in $u$ by the integer change from powers to falling factorials. This proves the asserted directed integrality for every order.

## Replay

Run `python3 check.py` for the coefficient tables through order twelve and `python3 audit.py` for direct rod placements, literal-permutation binomial moments, comparisons against both printed expansions, and a second implementation of the directed transform (6) through order ten. Both need only the standard library. The computations check the formulas; the proof above supplies the asymptotics independently of any fitted recurrence.

The [signed extension](signs.md) gives the joint distribution, exact mixed second moment and a total-variation consequence. The separate checks `independent_rods.py`, `first_coefficients.py` (requires SymPy), and `signs.py` audit the stable placement formula, the first two symbolic avoidance coefficients, and the exact signed moments, respectively.
