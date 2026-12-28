# A two-edge path at a prescribed endpoint and the remaining rooted graphs

**28 December 2026 · Proposed proof for independent review**

[Project](../README.md) · [Prescribed roots](prescribed-root.md) · [Typical pairs](typical-pairs.md) · [Exact checks](check_rooted_path.py) · [Output](rooted-path-results.txt)

## 1. Result

Use the lattice model of [Prescribed roots](prescribed-root.md) (PR). The set $P$ has $n$ sites in a square of the integer lattice of side
$$
        m=\lceil\sqrt{n e^T}\rceil,\qquad
        1\le T\le\log n,\qquad H=\log\log n,\qquad B=T/\log(2+T).
$$
The root $a\in P$ is prescribed. For a fixed connected simple graph $G$ on $v\ge2$ labeled vertices with specified root, let $R_G(n,T)$ be the minimum, over $P,a$, of the number of labeled length vectors of injective drawings at that root.

**Claim.** If the root has no neighbor of degree one, then
$$
                 R_G(n,T)\ge n^{v-1}\exp(-O_G(H+B)).                       \tag{1}
$$
The key instance has just two edges, with the root at an endpoint. Uniformly in the root there are at least $n^2\exp(-O(H+B))$ pairs
$$
                      (|y-a|,\ |z-y|),\qquad a,y,z\text{ distinct in }P.     \tag{2}
$$

Together with PR §§2–5 and [Typical pairs](typical-pairs.md) (TP) §5 this would give the following exhaustive orders for $\log(n^{v-1}/R_G(n,T))$.

| Rooted graph | Order |
| --- | --- |
| No bridges | $\Theta_G(B)$ |
| Some bridge, no leaf adjacent to the root | $\Theta_G(H+B)$ |
| A leaf adjacent to the root | $\Theta_G(H+T/\log(2+T/H))$ |

Only the middle row with a bridge incident to the root needs a new argument. A leaf here means a degree-one neighbor, including the other end of a single edge. The estimates concern the order of the logarithmic loss, with no leading constant. They do not establish unrestricted [Erdős 604](https://www.erdosproblems.com/604).

**Idea.** Many choices of $y$ may have exactly the same norm relative to the root. Count first with the full displacement $z-y$ as the second label. A repeated record now forces the translation $y'-y$ to take $z$ back into the target set. On the part where many large split primes divide the norms, we majorize membership in this target by a high moment of congruence counts. We prove Fourier cancellation for the translations by writing an equal-radius chord in a primitive direction. At the end TP lets us forget the direction of $z-y$.

## 2. Reduction to many large split prime divisors

By PR §2 it suffices to prove (1) for $T\le H^2/2$, since above this range $\log(2+T/H)\gg\log(2+T)$. Translate $a$ to zero and write $N(y)=|y|^2$. Put
$$
                X=\exp(\exp(\sqrt H)),\qquad S_0=H+B.
$$
Use $r_2(d)$ for the number of ordered signed integer representations of $d$ as a sum of two squares. For each split rational prime $p\equiv1\bmod4$ fix one Gaussian prime ideal on each side. For $y\ne0$ write $L(y)$ for the number of distinct split primes $p>X$ dividing $N(y)$.

There is a set of at least $3n/4$ nonzero points of $P$ on which
$$
                     r_2(N(y))\le \exp(C_0 S_0)2^{L(y)}.                    \tag{3}
$$
Indeed at the prescribed pin the average contribution to TP (4) from $p^j\le X$ is $O(S_0)$ by TP §3. Discard at most $n/8$ points by Markov. For $p\le X$ discard points divisible by a power of either prime ideal of norm $p^j>X$. For $p>X$ discard points with $p^2\mid N(y)$, which imposes divisibility by one of the two ideal squares or by $(p)$. An ideal of norm $d$ has $O(m^2/d)$ nonzero multiples in the translated box, by the spacing $\sqrt d$ and the bound $d\le2m^2$ whenever a multiple occurs. For $p\le\sqrt X$ take only the first power exceeding $X$, and for larger primes bound by $1/p^2$. These deletions cost $O(m^2/\sqrt X)=o(n)$. Each remaining split prime above $X$ contributes exactly two to the product for $r_2$, giving (3).

We may also remove any $o(n)$ forbidden sites. Choose a set $A$ of remaining points with $|A|\gg n/(1+H)$ on which either $L(y)<C_* S_0$ throughout, or
$$
              s\le L(y)<2s\qquad(y\in A),\qquad s\ge C_* S_0.                \tag{4}
$$
Here $C_*$ is a sufficiently large absolute constant. This follows by doubling from $C_*S_0$, since $L(y)\le 2\log n/\log X$ for large $n$. In the small case (3) already bounds the multiplicity of $(N(y),z-y)$ by $\exp(O(S_0))$. Work in case (4) until §5.

## 3. A majorant for the third point

Put $Y=n^{10/s}$, $r=\lfloor s/10000\rfloor$. We have $Y>X$ and $Y^r\le n^{1/1000}$. At most $s/5$ of the primes counted in (4) exceed $Y$, by the bound on the norm. For each of the two sides separately use the list of its chosen ideals $\mathfrak p$ over split primes $X<p\le Y$. Define
$$
              Z(t)=\sum_{\mathfrak p}1_{\mathfrak p\mid t},
                   \qquad F(t)=\binom{Z(t)}{r}.
$$
Every $t\in A$ has at least $2s/5$ hits on one of the two lists. Thus the **sum** of the two functions $F$ majorizes $1_A$ everywhere. We always estimate them separately.

Expand the periodic function $F(t)=\sum_\xi c_\xi e^{2\pi i\xi\cdot t}$ in lattice coordinates. Its frequencies are on the two-dimensional torus, of denominator at most $Y^r$. Indeed each term is the indicator of divisibility by $r$ distinct ideals on the list, and the annihilator of their product has order the product of their rational primes. Each character there has coefficient the reciprocal of that product in this indicator. The Chinese remainder theorem decomposes each frequency into its unique nonzero components at the primes dividing its reduced denominator. With $\mu=\sum_{\mathfrak p}1/p\ll H$ we have
$$
  0\le c_0\le\mu^r/r!\le e^{-4s},\qquad
  0\le c_\xi\le e^\mu/X\quad(\xi\ne0),\qquad
  \sum_\xi c_\xi^2\le e^{3\mu}.                                            \tag{5}
$$
For the first estimate use $r\ge s/20000$ at large $n$, $r!\ge(r/e)^r$, and choose $C_*$ large enough that $e\mu/r\le e^{-80000}$. For the second, every contributing subset contains a given denominator prime $p>X$. Sum over the other factors by the full product $\prod(1+1/p)$. For the last estimate use Parseval on the full finite quotient. Under its uniform law the hits are independent with probabilities $1/p$, so $F^2\le 4^Z$ has mean at most $\prod(1+3/p)$. There is no assertion of independence on the original square.

## 4. A Fourier bound for the translations

For a single list as in §3 use just its nonzero frequencies $\Xi$. Write $e(t)=\exp(2\pi i t)$ in character expressions and define
$$
   P_A(\xi)=\sum_{z\in A}e(\xi\cdot z),\qquad
   M_A(\xi)=\sum_{\substack{y,y'\in A,\ y'\ne y\\ N(y')=N(y)}}
                                    e(\xi\cdot(y'-y)).
$$
We claim there is a decomposition $M_A=G+E$ on $\Xi$ with
$$
  \|P_A\|_{\ell^2(\Xi)}\ll m^2,\qquad
  \|G\|_{\ell^2(\Xi)}\ll m^2\log m,\qquad
  \|E\|_{\ell^\infty(\Xi)}\ll m^2(\log m)r/X.                               \tag{6}
$$
The set $A$ in (6) can be any subset of the translated square.

Here is the elementary orthogonality estimate used below. In one or two dimensions take distinct torus frequencies of denominator at most $D=n^{1/1000}$. There are at most $O(D^3)$, with separation at least $D^{-2}$ modulo one in some coordinate for each pair. On a box of side $O(J)$, $J\gg\sqrt m$, a sum with coefficients bounded by one has $\ell^2$ norm over the frequencies $O(J^d)$ in dimension $d$. Indeed the Gram matrix of the characters has diagonal $O(J^d)$ and off-diagonal entries $O(J^{d-1}D^2)$ by geometric summation. The absolute row sums are $O(J^d)$ since $D^5\ll\sqrt m$. Apply the operator bound to the coefficient vector of norm $O(J^{d/2})$. This gives the first estimate of (6).

Let $a$ now denote a primitive integer vector with first nonzero coordinate positive and write $i a$ for its quarter-turn. Each ordered nontrivial equal-radius pair has a unique expression
$$
       y'-y=k a,\qquad y'+y=l i a,\qquad
       k\in\mathbb Z\setminus\{0\},\quad l\in\mathbb Z .
$$
Indeed the difference and sum are perpendicular. The case $l=0$ is included. The coefficient of the corresponding phase is zero or one, imposing parity, location and membership in $A$. Take dyadic $D_0\le |a|<2D_0$, so $|k|,|l|\ll J=m/D_0$ and $J\gg1$. Write $d_\xi$ for the reduced denominator of $\xi$.

**Short directions, $D_0\le\sqrt m$.** Fix $a,l$ and vary $k$. For this $a$ exclude a frequency if some $p\mid d_\xi$ has $a\in\mathfrak p$ for the chosen ideal on the list. On the remaining frequencies the map $\xi\mapsto \xi\cdot a\bmod1$ is injective. At each prime the allowed local character group is the dual of the additive group of $\mathbb F_p$. Evaluation at a nonzero element is injective on that dual. No nonzero component disappears, and components of distinct prime orders separate. This is the reason to use only one side per list.

The one-dimensional estimate costs $O(J)$ in $\ell^2$ for each fixed $a,l$, extending by zero on the excluded frequencies. Summing the norms over $O(D_0^2 J)$ choices costs $O(m^2)$ per shell. At a fixed frequency each denominator prime excludes $O(D_0^2/p)$ nonzero directions by ideal spacing, with none when $2D_0<\sqrt p$. Even with all $O(J^2)$ choices of $k,l$ the excluded contribution is $O(m^2 r/X)$ per frequency in this shell.

**Long directions, $D_0>\sqrt m$.** Fix $k,l$ and vary $a$. Exclude the frequencies with $\gcd(k,d_\xi)>1$. The remaining frequencies $k\xi$ are distinct, since multiplication by $k$ is invertible on the components present. The two-dimensional estimate costs $O(D_0^2)$ per $k,l$, again $O(m^2)$ per shell. For each $p\mid d_\xi$ only $O(J/p)$ nonzero $k$ are multiples of $p$, even if $J$ is small. The excluded contribution is again $O(m^2r/X)$ at this frequency. Adding all shells proves (6) by taking $G$ to be the retained sums and $E$ the excluded sums. The exclusions may depend on $\xi$.

## 5. Two successive labels

Count pairs of records with the same $(N(y),z-y)$ for $y,z\in A$, initially even allowing $y=z$. The diagonal $y'=y$ costs $|A|^2$. Otherwise the other terminal point must be $z'=z+y'-y$. By §3 the off-diagonal count is bounded by the sum over the two lists of
$$
 \sum_{\substack{y,y'\in A,\ y\ne y'\\N(y)=N(y')}}\sum_{z\in A} F(z+y'-y)
             =\sum_\xi c_\xi P_A(\xi) M_A(\xi).                            \tag{7}
$$
By (3)–(5) the zero frequency contributes at most
$$
             |A|^2 \exp(C_0 S_0+2s\log 2-4s)\le |A|^2
$$
on choosing $C_*$ sufficiently large. For the other frequencies apply Cauchy–Schwarz in two different ways, using (5)–(6). The absolute contribution is at most
$$
 \begin{aligned}
 \|c\|_{\ell^\infty(\Xi)}\|P_A\|_2\|G\|_2+
               \|c\|_{\ell^2(\Xi)}\|P_A\|_2\|E\|_\infty
       &\ll m^4(\log m)(1+r)e^{O(H)}/X .
 \end{aligned}
$$
This is $o(|A|^2)$, since $m^4\ll n^2 e^{2T}$, $T\le H^2/2$, $r\ll\log n$ and $\log X=e^{\sqrt H}$. Thus in case (4) the pair count for the vector record is $O(|A|^2)$. In the small case of §2 the multiplicity estimate there gives $|A|^2\exp(O(S_0))$ instead.

Write $n'=|A|$ and $T'=T+\log(n/n')$. Then $\lceil\sqrt{n'e^{T'}}\rceil=m$, $T'\le(\log\log n')^2$ for large $n$ and $\log\log n'+T'/\log(2+T')=O(S_0)$. Apply TP (1) with both sets equal to $A$, using this adjusted budget. At least a fixed fraction of ordered pairs in $A^2$ have $y\ne z$ and
$$
                       r_2(N(z-y))\le\exp(O(S_0)).
$$
On this fraction Cauchy–Schwarz with the preceding pair count gives $|A|^2\exp(-O(S_0))$ distinct vector records. Replacing the vector by its norm merges at most $\exp(O(S_0))$ records at a time. This proves (2), absorbing $(1+H)^2$ into the loss. Both new vertices can avoid any specified $o(n)$ sites by §2.

## 6. Graphs

Still in the smaller budget range, let $P_0$ be the good pins of TP (2), excluding the prescribed root. Its complement has size at most $1+n X^{-1/2}$. Every member of $P_0$ sees at least $n\exp(-O(S_0))$ distances into $P_0$ even after any fixed number of further exclusions, since $X^{-1/2}=o(\exp(-C S_0))$ for every fixed $C$.

Remove the root from $G$. Each remaining component has at least two vertices under the hypothesis in (1). In one component choose a vertex adjacent to the root and a neighbor of that vertex in the component. By (2) choose a record on these first two edges in $n^2\exp(-O(S_0))$ ways, using only new sites of $P_0$. Fix one placement per record. Grow a spanning tree of the component containing the chosen internal edge, choosing one available site per length at each new step. Each such step has at least $n\exp(-O(S_0))$ choices. Do this successively in every component, avoiding earlier sites. Different choices at the first differing step have distinct labels on actual edges of $G$. Multiplication proves (1).

The upper examples for the middle row of the table are the full-square length count for a bridge and PR §3 for common rotations, as used in TP §5. They give losses $\gg_G H$ and $\gg_G B$ separately. The other rows use the linked results as stated. [Exceptional pins §9](exceptional-pins.md) treats the finer question of the leading constants at fixed density. It remains to identify them at intermediate budgets, for example $T=H\log H$.

## 7. Verification and scope

The [diagnostic](check_rooted_path.py) reconstructs the signed chord parameters, tests the two frequency exclusions and the counting identity (7), and compares vector and length records. The [recorded output](rooted-path-results.txt) is finite evidence for those steps. The proof depends on the cited moment bounds and the earlier examples. It has no formal verification. The exceptional loss for a prescribed pin is compatible with much better bounds for a typical pin.
