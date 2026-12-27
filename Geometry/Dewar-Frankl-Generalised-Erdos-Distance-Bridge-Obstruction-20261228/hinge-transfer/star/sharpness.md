# Two tests of the three-arm star inequality

**Scope.** These examples are Euclidean in growing dimension. They test which estimates can be improved using only the abstract comparison bounds below. Neither example settles sharpness for point sets in the plane.

For $n$ points, put $L=\log(2n)$. Let $U$ consist of directed nonzero segments, with density $\alpha=|U|/n^2$. Write $m_r$ for the number of its segments of length $r$ and $a_r(x)$ for the number from $x$ of that length in $U\cup U^t$. As in [the orientation estimate](orientation.md), put
$$
 q=n^{-3}\sum_r m_r^2,\qquad R=\frac{1}{n}\max_x\sum_r a_r(x)^2.
$$
Let $N_\star$ count ordered length triples of injective three-arm stars on the **whole** set. Consider the scale
$$
 \frac{n^3\alpha^6}{L^{4/3}q^{5/3}+Rq}. \tag{1}
$$
The examples below attain (1) up to constant factors, with $\alpha=1-o(1)$. In the first, $q\asymp1$ and the $Rq$ term can dominate by an arbitrarily large power of $L$. In the second, $1\lesssim q\lesssim L$ is adjustable and the first term dominates.

In each case any two distinct centers at prescribed radii have at most two common targets. The full comparison matrix $A$ has entries $A_{(x,x'),(y,y')}=1$ for nonloops of equal length $xy,x'y'$ and zero otherwise. For $1\le s=|S|\le u=|T|$ in the ordered pair space both examples satisfy
$$
 \langle 1_S,A1_T\rangle\ll L(su)^{3/4}
  +n\sqrt{su}\big((s/u)^{1/6}+(u/n^2)^{1/6}\big). \tag{2}
$$
Every subset of $m\ge1$ points has ordered distance energy $O(m^3\log(2m))$.

## 1. The term involving pin multiplicity

Use the [random palettes construction](obstruction.md) with initial size $N$. Its proof works for every integer
$$
 C\log(2N)\le t\le N^{1/7}
$$
with a sufficiently large absolute $C$. The smallest expected palette intersection is $N/t^4\ge N^{3/7}$, and all concentration bounds of the form $\exp(-ct)$ still suffice for the polynomially many tests. The comparison fluctuation $O(t\sqrt{N\log N})$ is still $o(N^{2/3})$, and the small-subset estimate uses just $2t^2/N\le 2N^{-5/7}$. The repair deletes $O(N/t)=o(N)$ vertices and adds at most $2t^5=o(N/t)$ colors. The remaining $n$ points satisfy even the stronger bounds there, including $\|A\|\ll n$.

Take all nonloops as $U$. We have $q\asymp1$ since each length has $O(n)$ occurrences and there are $O(n)$ lengths. The degree cap gives $R\ll t$. Since each pin has $O(n/t)$ radii and $n-1$ neighbors, Cauchy–Schwarz gives $R\gg t$. The palette bound gives $N_\star\ll n^3/t$. Conversely the $\gg n^2$ ordered hinge records each extend at their chosen center in $\gg n/t$ ways by adding a fresh radius. Consequently
$$
 N_\star\asymp n^3/t .
$$
This attains (1) whenever $t\gtrsim L^{4/3}$, including $t\asymp L^{3/2}$. The same extension argument gives $\asymp_k n^k/t^{k-2}$ records for every fixed $k$-arm star with $k\ge2$.

## 2. The term involving distance energy

Start with $N$ vertices and $\ell=\log(2N)$. Choose any real $1\le Q\le\ell$. Use parameters
$$
 h=\left\lfloor (\ell/Q)^{2/3}\right\rfloor,\qquad
 c=\left\lfloor N/(Q h^2)\right\rfloor .
$$
Split the vertices as evenly as possible into $h$ groups. For each unordered pair of groups, allowing equal groups, use a separate pool of $c$ colors. Color every unordered edge independently and uniformly from the pool of its endpoint groups.

We will obtain a set of $n=(1-o(1))N$ vertices and a reversal-stable $U$ on it with
$$
 \alpha=1-o(1),\qquad q\asymp Q,\qquad
 R\asymp Qh\asymp L^{2/3}Q^{1/3}.
$$
For **every** fixed tree with $k\ge1$ labeled edges the number of records on the whole set will be
$$
 \asymp_k \frac{n^k}{Q^k h^{k-1}}. \tag{3}
$$
In particular the hinge and the three-arm star have respectively
$$
 \asymp \frac{n^2}{L^{2/3}Q^{4/3}}
 \qquad\text{and}\qquad
 \asymp \frac{n^3}{L^{4/3}Q^{5/3}}
$$
records. Since $Rq/(L^{4/3}q^{5/3})\asymp L^{-2/3}Q^{-1/3}$, this tests the first term of (1) separately.

At $Q=\ell^{1/10}$ the star has $\asymp n^3/L^{3/2}$ records and every pin sees $\asymp n/L^{7/10}$ radii. Thus the geometric problem of obtaining many pins with $\gg n/L^r$ radii at $r<\log 2$ is invisible to these abstract estimates even at the conjectured star scale.

### 2.1. Color counts

Here $1/c\ll \ell^{4/3}/N$. Each color occurs on at most $O(NQ)$ edges with high probability simultaneously. Indeed it has at most $(2N/h)^2$ possible edges, each of probability $1/c$, so a Chernoff bound with a sufficiently large multiple of $NQ$ applies. At each pin a given color has expected degree at most $(2N/h)/c\le 4Qh\le4\ell$. With high probability every such degree is $O(\ell)$ by Chernoff and a union bound.

In fact each pin sees at least $3c/4$ colors from each incident pool with high probability simultaneously. Missing a specified quarter of the colors at that pin has probability at most $(3/4)^{N/(2h)}$ since there are at least $N/(2h)$ neighbors in any particular group for large $N$. Taking a union bound over at most $2^c$ choices of the missing colors and all pins and groups suffices because $N/(hc)\ge Qh\to\infty$.

Flag edges where the degree of their own color at either endpoint exceeds $20Qh$. Given the color of a particular edge, the additional degree at either endpoint is a sum of independent indicators of mean at most $4Qh$. Thus the expected fraction flagged is $O(\exp(-c_0Qh))=o(1)$ for an absolute $c_0>0$, since $Qh\gg\ell^{2/3}$. With high probability the fraction flagged is $o(1)$ by Markov's inequality. Flagging only determines the later choice of $U$.

### 2.2. Restricted comparisons

First work before any repairs. Identical unordered edges in the comparison matrix cost $O(Ns)$ on $S\times T$ and have matrix norm $O(N)$. Distinct edges agree with probability $1/c$ in the same pool and zero otherwise. Thus the rest of $\mathbb E A$ is bounded entrywise by $1/c$ times the sum of two matrices.

* The aligned matrix asks that $x,x'$ be in the same group and $y,y'$ be in the same group. It has at most $M=2N^2/h$ eligible row and column indices, so its restricted sum is at most
  $$
  \min(s,M)\min(u,M)\le M^{1/2}(su)^{3/4}.
  $$
* The crossed matrix asks that $x,y'$ be in the same group and $x',y$ be in the same group. Its row and column sums are at most $D=4N^2/h^2$. The restricted sum is bounded by $\min(su,sD)\le D^{1/2}(su)^{3/4}$ using $s\le u$.

Since $M^{1/2}/c\ll Qh^{3/2}\le\ell$ and $D^{1/2}/c\ll Qh\le\ell$, this proves the mean version of (2). The same row and column bounds give $\|\mathbb E A\|\ll NQh$.

Use the stopped matrix argument in [the companion construction, §2](obstruction.md) with degree threshold a large constant times $\ell$. The conditional degrees on the unexposed edges are still at most $4\ell$ in expectation. Thus the deterministic bounds for the squares of the stopped differences sum to $O(N\ell^2)I$, and
$$
 \|A-\mathbb E A\|\ll \ell\sqrt{N\log N}=o(N^{2/3})
$$
with high probability. This error is absorbed in (2) since $s/u\ge N^{-2}$. In particular $\|A\|\ll NQh$.

For a subset of $m\ge N^{2/3}$ points the mean argument with $s=u=m^2$ contributes $O(\ell m^3)$ plus $O(m^2)$ for identical edges, and the fluctuation costs $o(N^{2/3})m^2$. This is $O(m^3\log(2m))$. For smaller subsets apply [the small-subset union bound, §3](obstruction.md), which uses only independence and a per-edge probability bound $p$ with $e m p\le N^{-1/22}$. Here $p=1/c$ satisfies that condition. The energy on all these smaller subsets is simultaneously $O(m^3)$.

### 2.3. Repair and record counts

For each prescription of two distinct centers and three distinct common targets disjoint from the centers, the six edges are independent. Constancy of the color at each center costs at most $c^{-2}$ in probability, even if some pools differ. Hence the expected number of bad patterns is at most $N^5/c^4\ll N\ell^{16/3}$. By Markov's inequality choose an outcome with $O(N\ell^{16/3})$ such patterns and all preceding high probability properties. Mark every edge in a bad pattern, delete vertices with more than $b=\lceil\ell^{20}\rceil$ marked incident edges and recolor the surviving marked edges properly in $2b$ fresh colors by greedy coloring. There are $O(N\ell^{16/3}/b)=o(c)$ vertex deletions, and only $b=o(c)$ recolorings at each surviving pin. Each pin therefore still sees at least $c/2$ colors from each incident pool, giving $\asymp hc\asymp n/(Qh)$ radii after including the new colors. The common-target condition now holds, since a new color cannot repeat at a pin and the old patterns were broken.

Old-color comparisons can only decrease entrywise. The new colors contribute at most $2b$ to each comparison row and column, costing $O(ns)$ in (2) and $O(n)$ in norm. On an $m$-point subset they contribute at most $m^3$ to the energy by properness. Realize all colors by distinct distances in $(1,1+1/(20n))$ as in [the Gram matrix argument, §5](obstruction.md).

Let $U$ contain both orientations of edges on the surviving vertices that were neither flagged nor marked. Its density is $1-o(1)$. There are $O(N/Q)$ colors in total, each with $O(NQ)$ occurrences. This gives $q\asymp Q$ by Cauchy–Schwarz and the maximum multiplicity. The flag cutoff gives $R\le20Qh$, and each pin sees at most $hc+2b=O(n/(Qh))$ radii. At a pin of degree $\gg n$ in $U$, Cauchy–Schwarz therefore gives $\sum_r a_r(x)^2\gg nQh$ and $R\gg Qh$.

To prove (3), assign the $k+1$ tree vertices to groups. Each edge can use only its own pool or a new color. Hence the number of records is at most
$$
 h^{k+1}(c+2b)^k\ll_k n^k/(Q^k h^{k-1}).
$$
Conversely $(1-o(1))n^{k+1}$ injective copies use edges in $U$, by a union bound over the fixed edges and possible vertex repetitions. For a given record there are $O(nQ)$ choices of its first directed edge. Order the remaining edges so that each introduces one new vertex. At every step the known pin and prescribed radius allow at most $20Qh$ choices. Dividing the number of copies by this multiplicity gives the matching lower bound in (3).
