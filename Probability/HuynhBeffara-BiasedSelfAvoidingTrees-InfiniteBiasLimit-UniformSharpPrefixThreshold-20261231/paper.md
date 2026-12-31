# Infinite bias on self-avoiding-walk trees: a uniform sharp prefix threshold

Blake Stone — 31 December 2026

## Abstract

We resolve the infinite-bias convergence question of Huynh and Beffara for the limit walk on the tree of self-avoiding walks, including its half-plane version. In fact the result holds uniformly over every infinite locally finite rooted tree: the eventual ray of the $\lambda$-biased walk, for $\lambda>1$, approaches the ray obtained by choosing uniformly among children with infinite descendants. Its first $k$ edges converge in total variation uniformly over the tree whenever $k=o(\lambda^2)$. The order $\lambda^2$ is optimal over this class of trees, with an explicit periodic-type tree giving a Gaussian crossover. We also derive a uniform convergent high-bias expansion of the escape probabilities and first-order correction to every ray transition. The critical-bias limit $\lambda\downarrow\lambda_c$ is a separate question and is not addressed.

## 1. Problem and theorem

Let $T$ be an infinite, locally finite rooted tree with root $o$. For a vertex $v$, call a child $u$ live if the subtree of descendants of $u$ is infinite. By König's infinity lemma a subtree is infinite exactly when it contains an infinite descending ray. Write $T^\circ$ for the tree of vertices with infinite descendant subtree. The root is in $T^\circ$, and every vertex of $T^\circ$ has a finite positive number $m_v$ of live children.

For $\lambda>0$, the $\lambda$-biased walk, consistently with the convention of Huynh and Beffara, moves from a nonroot vertex having $d$ children to its parent with probability $1/(1+\lambda d)$ and to each child with probability $\lambda/(1+\lambda d)$. At the root it chooses among children uniformly. When this walk converges to a ray, let $\mathbb P_\lambda$ denote the ray law. Let $\mathbb P_\infty$ denote the ray law obtained by starting at $o$ and successively choosing uniformly among the live children of the current vertex. Thus $\mathbb P_\infty$ is the infinite-bias walk on the tree with every finite branch removed, not a uniform law on depth-$k$ vertices.

**Theorem 1.** For every such tree and every $\lambda>1$, the walk is transient and converges to a ray in $T^\circ$. For each live nonroot vertex $u$, write
\[
 \beta_u(\lambda)=\Pr_u(\text{never visit the parent of }u).
\]
Then
\[
 1-\lambda^{-1}\le \beta_u(\lambda)\le1
 \quad\text{and}\quad
 \mathbb P_\lambda(\text{next ray child}=u\mid \text{ray prefix ends at }v)
   =\frac{\beta_u(\lambda)}{\sum_{w\text{ live child of }v}\beta_w(\lambda)}. \tag{1}
\]
Children with finite descendant subtree have zero escape probability and zero ray probability. If $\mathbb P_\lambda^{[k]}$ and $\mathbb P_\infty^{[k]}$ stand for the first $k$ edges of the respective rays, then
\[
 \left\|\mathbb P_\lambda^{[k]}-\mathbb P_\infty^{[k]}\right\|_{\rm TV}
 \le \min\left\{1,\frac{\sqrt{k}}{\sqrt8(\lambda-1)}\right\}. \tag{2}
\]
In particular $\mathbb P_\lambda$ converges weakly to $\mathbb P_\infty$ as $\lambda\to\infty$, uniformly in the tree on prefixes of length $k=o(\lambda^2)$.

**Theorem 2.** Set $z=\lambda^{-1}$. Uniformly over all infinite locally finite rooted trees, the functions $r_v(z)=1-\beta_v(z^{-1})$ for live nonroot vertices extend holomorphically to $|z|<1/8$ and satisfy
\[
 r_v(z)=\frac z{m_v}+O(|z|^2).
\]
The normalized ray transition probability, for $u$ a live child of $v$, has the expansion
\[
 p_\lambda(v,u)
 =\frac1{m_v}\left[1+\frac1\lambda\left(
 \frac1{m_v}\sum_{w\text{ live child of }v}\frac1{m_w}
 -\frac1{m_u}\right)+O(\lambda^{-2})\right]. \tag{3}
\]
The relative remainder inside brackets is absolute and uniform over vertices and trees. The Taylor coefficients of the escape functions at zero are given by a convergent fixed-point recursion, and a coefficient of order $j$ depends only on the live-child degrees within $j-1$ generations below its vertex.

**Theorem 3 (sharp universal prefix scale).** There exists an infinite rooted tree of maximum number of children two such that, if the first $2h$ edges of its ray are observed, then for every sequence $\lambda\to\infty$ and $h/\lambda^2\to t\in[0,\infty]$,
\[
 \left\|\mathbb P_\lambda^{[2h]}-\mathbb P_\infty^{[2h]}\right\|_{\rm TV}
 \longrightarrow
 \begin{cases}
 2\Phi(\sqrt t/8)-1,&0\le t<\infty,\\
 1,&t=\infty,
 \end{cases} \tag{4}
\]
where $\Phi$ is the standard normal distribution function. Hence the uniform growing-prefix scale in Theorem 1 cannot be improved in order. This sharpness concerns the class of all locally finite trees; it is not a claim that the same sharp scale holds on a specific lattice's self-avoiding-walk tree.

The exact motivating source is Cong Bang Huynh and Vincent Beffara, *Biased Random Walk on the Tree of Self-Avoiding Walks: Phase Transition*, ALEA 23 (2026), 985–1000, DOI [10.30757/ALEA.v23-36](https://doi.org/10.30757/ALEA.v23-36), [published PDF](https://alea.impa.br/articles/v23/23-36.pdf). Section 2.3 (p.989) defines the walk with the same bias convention, and §4.1 (p.997) defines its eventual ray, including the tree with finite branches removed. Their §4.2 identifies the infinite-bias walk on the pruned half-plane hexagonal self-avoiding tree with the critical percolation exploration path. Section 4.3 (p.999) expressly asks whether the limit-walk law converges to that infinite-bias law as $\lambda\to\infty$. Theorem 1 gives an affirmative answer, in the generality of all locally finite rooted trees. A preliminary substantially longer version by V. Beffara and C. B. Huynh, [arXiv:1711.05527](https://arxiv.org/abs/1711.05527), includes a classical last-exit cylinder factorization (Lemma 64) and continuity in the open supercritical interval (Theorem 63); these are antecedents, not new here. The ordinary tree-walk, last-exit, and electrical representations are classical.

## 2. Removing finite excursions and escape estimates

A child whose descendant subtree is finite returns to its parent almost surely, since within that finite subtree the finite-state walk has a positive path to its parent from every vertex. One direct proof is that a path of bounded length and a uniformly positive probability (depending on that finite subtree) exists from every vertex, giving a geometric-block bound on the hitting time. Consequently the trajectory obtained by erasing all excursions into finite branches is well defined, and on $T^\circ$ has the same transition rule as the original walk with $d$ replaced by the live count $m_v$. To verify this at a live vertex, make successive independent trials of the next departure. Any finite-child departure returns almost surely, and after return the strong Markov property starts a fresh trial. The probability of a parent or live-child departure is positive, so a usable trial occurs after finitely many finite excursions almost surely. Summing the geometric series for these trials gives the original departure probabilities renormalized to the parent and live children alone. The analogous statement holds at the root without a parent. This procedure is performed at each successive visit; all the relevant almost-sure statements hold simultaneously by countability of the times.

Fix a live vertex $u$ with parent $v$, and consider the pruned walk in its descendant subtree until the first hit of $v$. Write $D_n$ for the distance from $v$ while the walk remains in that subtree. At $D_n\ge1$ the depth decreases by one with probability
\[
 p_n=\frac{1}{1+\lambda m_w}\le\frac{1}{1+\lambda},
\]
where $w$ is the current vertex, and otherwise increases by one. The function $\lambda^{-D_n}$, stopped at the first hit $\tau$ of $v$, is a bounded nonnegative supermartingale: for $D_n\ge1$ its conditional multiplicative factor is $p_n\lambda+(1-p_n)/\lambda\le1$. Consequently for start $u$ at distance one,
\[
 \Pr_u(\tau\le n)\le\mathbb E_u[\lambda^{-D_{n\wedge\tau}}]\le\lambda^{-1}.
\]
Let $n\to\infty$ to obtain $\beta_u\ge1-\lambda^{-1}$. Erasing the finite excursions does not change whether the walk ever hits $v$, so the bound also holds in the original tree.

At each visit to a live vertex, there is a fixed positive probability of stepping to a live child and never returning; the preceding bound proves this for every such child. By the strong Markov property, the number of visits to any fixed live vertex is therefore almost surely finite. Every finite subtree is attached to a live vertex or lies below one of its finite children, so every other vertex is also visited only finitely often. At each fixed depth there are finitely many vertices by local finiteness, hence the walk eventually stays above that depth. On a tree this implies that its eventual descendant components at all depths are nested and define a unique infinite ray; it cannot enter a finite subtree permanently. This proves the asserted transience and ray convergence without requiring a uniform bound on the tree's degrees.

## 3. Last exit and total variation on growing prefixes

For a live vertex $v$, consider its successive visits, starting at its first hit. After each visit the next step is followed either by a return to $v$ or a final escape into one of its neighbor subtrees. This is a renewal trial by the strong Markov property. The unconditional probability at a trial of final escape into a live child $u$ is $a(v,u)\beta_u$, where $a(v,u)$ is the original one-step transition probability from $v$ to $u$. The escape probability into a finite child is zero, and there may also be escape into the parent side at a nonroot vertex. Since some live-child escape has positive probability, the trial has total success probability $s_v>0$. The final trial's neighbor distribution is its vector of escape probabilities divided by $s_v$. Conditional on the eventual ray going through $v$, the final escape must be into a descendant child, and conversely a final escape to a child places the ray prefix through $v$. Conditioning the final-trial distribution on a child escape therefore gives (1), since all child transition weights $a(v,u)$ are equal. At the root the same calculation applies without the parent side. When considering a ray prefix ending at $v$, the earlier part of the prefix is uniquely determined by the path from the root to $v$, so this is exactly the conditional distribution at every finite prefix. These observations give the standard last-exit cylinder formula and establish both ray laws as products of their conditional live-child distributions.

Set $z=1/\lambda$. At a live vertex let its $m$ live children have return probabilities $r_1,\ldots,r_m\in[0,z]$, and write $\bar r=m^{-1}\sum_i r_i$. The two one-step distributions are
\[
 p_i=\frac{1-r_i}{m(1-\bar r)},\qquad q_i=\frac1m.
\]
They have identical support. Their chi-square divergence is exactly
\[
 \chi^2(p\Vert q)=\sum_i q_i\left(\frac{p_i}{q_i}-1\right)^2
 =\frac{m^{-1}\sum_i(r_i-\bar r)^2}{(1-\bar r)^2}
 \le \frac{z^2}{4(1-z)^2}. \tag{5}
\]
For the inequality, the empirical variance of numbers in $[0,z]$ is at most $z^2/4$, by centering instead at $z/2$ and using minimization by the mean. The relative entropy $D(p\Vert q)=\sum_i p_i\log(p_i/q_i)$ is at most $\chi^2(p\Vert q)$ by $\log x\le x-1$. Every finite depth has finitely many live prefixes and all have positive probability. The entropy chain rule, obtained by writing the log likelihood ratio of a path as the sum of its successive conditional log ratios, now gives
\[
 D(\mathbb P_\lambda^{[k]}\Vert\mathbb P_\infty^{[k]})
 \le \frac{k}{4(\lambda-1)^2}.
\]
Pinsker's inequality with natural logarithms, $\|P-Q\|_{\rm TV}^2\le D(P\Vert Q)/2$, proves (2). The bound is uniform without degree restrictions. The ray space is compact in the prefix topology: every level is finite and the compatible rays form a closed subset of the countable product of these finite discrete levels. Finite-coordinate cylinders generate its topology; locally constant cylinder functions approximate continuous functions uniformly by compactness. Fixed-prefix convergence therefore proves weak convergence of the ray measures. The stronger growing-prefix assertion follows directly from (2).

For any locally finite lattice graph with infinitely many rooted self-avoiding walks, its rooted tree of finite walks is locally finite and has an infinite descending ray (for the lattices of the source this is explicit). Its infinite-branch pruning is precisely the tree of finite walks extendible to an infinite self-avoiding walk. Thus Theorem 1 applies to the source's whole-plane and half-plane trees, and also to the pruned hexagonal tree associated there with critical percolation. No conclusion about exchanging this bias limit with a continuum mesh limit is needed.

## 4. Analytic uniform high-bias expansion

For a live nonroot vertex $v$, write $r_v=1-\beta_v$. First-step conditioning on the pruned tree gives
\[
 r_v=\frac{1}{1+\lambda m_v}
      +\frac{\lambda}{1+\lambda m_v}
         \sum_{u\text{ live child of }v} r_u r_v.
\]
Indeed a step to the parent is an immediate hit, while a step to a live child first has to return to $v$ (probability $r_u$) and then hit the parent of $v$ (probability $r_v$ by the strong Markov property). Rearranging gives the exact recursion
\[
 r_v=\frac{z}{z+m_v-\sum_{u\text{ live child of }v}r_u}. \tag{6}
\]
All these variables are indexed by the countable set $S=T^\circ\setminus\{o\}$, closed under descent. Consider the complex Banach space of bounded families indexed by $S$, with the supremum norm, and the closed ball $\|r\|_\infty\le1/4$. For every complex $|z|\le1/8$, the right side of (6) defines a self-map $F_z$ of that ball. Its denominators have absolute value at least
\[
 m_v-|z|-m_v/4\ge 5m_v/8
\]
and hence its image norm is at most $1/5$. For two input families $r,s$ in the ball, the elementary difference of reciprocal denominators yields
\[
 |(F_z(r))_v-(F_z(s))_v|
 \le \frac{|z|m_v}{(5m_v/8)^2}\|r-s\|_\infty
 \le \frac8{25}\|r-s\|_\infty .
\]
Therefore iteration from the zero family converges uniformly over vertices and $|z|\le1/8$ to a unique fixed family in the ball. Each coordinate at every finite iteration is a holomorphic function of $z$ in the open disk, by induction using the nonvanishing denominators and the finite child list. Uniform convergence on compact subdisks makes each limiting coordinate holomorphic. For real $z\in(0,1/8]$, the actual return family lies in the ball by Section 2 and satisfies (6), so uniqueness identifies it with this holomorphic extension.

At $z=0$ the family is zero, and differentiating (6) at zero gives $r_v'(0)=1/m_v$. Cauchy estimates on the common disk, with common absolute bound $1/4$, give the expansion
\[
 r_v(z)=z/m_v+O(|z|^2)
\]
uniformly in vertices and trees, for example on $|z|\le1/16$. The exact analytic recursion can be written
\[
 r_v(z)=\frac{z}{m_v}
 \sum_{\ell\ge0}\left(\frac{\sum_{u}r_u(z)-z}{m_v}\right)^\ell .
\]
The modulus of the inner fraction is at most $1/4+1/8<1$ for the entire closed disk. Coefficient comparison consequently gives all Taylor coefficients recursively from lower-order coefficients of the children. The coefficient of order one is $1/m_v$; the coefficient of order $j$ uses only child coefficients through order $j-1$, so by induction it depends only on the degrees at descendants within distance $j-1$. This supplies a convergent local computation, with no global tree regularity assumption.

For a live child of any vertex, including the root, the denominator in (1) equals $m_v(1-\bar r_v)$ with $\bar r_v=m_v^{-1}\sum_u r_u(z)$. Its normalized reciprocal is analytic on the same disk because $|\bar r_v|\le1/4$. Substituting the uniform linear expansions into
\[
 m_v p_\lambda(v,u)=\frac{1-r_u(z)}{1-\bar r_v(z)}
\]
proves (3). Averaging the uniform errors rather than summing them keeps the displayed relative remainder independent of $m_v$.

## 5. Sharpness and the Gaussian crossover

Construct a deterministic infinite tree with three types of vertices. The root is of type $A$. Each type $A$ vertex has two distinct children of types $B_1$ and $B_2$. Each $B_1$ vertex has one child of type $A$, and each $B_2$ vertex has two distinct children of type $A$. All vertices are live; the maximum number of children is two. All subtrees rooted at the same type are isomorphic. By (1) the two children of a $B_2$ vertex are chosen uniformly for both ray laws, and $B_1$ has a deterministic outgoing ray child. At a type $A$ vertex, its two children have live-child counts one and two, so (3) gives
\[
 p_\lambda:=\Pr_\lambda(B_1\mid A)=\frac12-\frac1{8\lambda}+O(\lambda^{-2}). \tag{7}
\]
The infinite-bias probability is exactly $1/2$.

Observing $2h$ edges of the ray records $h$ choices of the $B$ type, separated by return to an $A$ type. These $h$ choices are independent Bernoulli variables with success probability $p_\lambda$ under $\mathbb P_\lambda$ and $1/2$ under $\mathbb P_\infty$. This follows by multiplication of the conditional transition probabilities, since every $A$ subtree has the same law. Conditional on this Bernoulli word, the remaining choices of one of the two indistinguishable child-subtree labels at each $B_2$ vertex are independent fair choices under both measures. Thus projecting the two full prefix laws to their Bernoulli words preserves their total variation distance: the common conditional kernel gives equality directly by summing absolute differences over the finite fibers.

For clarity we derive this Bernoulli distance uniformly across the crossover. Let $\delta_\lambda=p_\lambda-1/2<0$ for all sufficiently large $\lambda$. If $h/\lambda^2\to0$, the same information inequality as Section 3 gives a vanishing distance. If $h/\lambda^2\to\infty$, then $\sqrt h|\delta_\lambda|\to\infty$. The two laws of the number of successes have means $h/2$ and $h/2+h\delta_\lambda$ and variances at most $h/4$. Comparing each to the midpoint of these means and using Chebyshev proves distance tending to one.

Let now $h/\lambda^2\to t$ with $0<t<\infty$. Then $h\to\infty$. Under the fair law the likelihood ratio of the biased Bernoulli word depends only on its success count $K$ and is strictly decreasing in $K$:
\[
 \log \frac{dP}{dQ}(K)
 =K\log(1+2\delta_\lambda)+(h-K)\log(1-2\delta_\lambda).
\]
The total variation is the difference of the two probabilities of the event where this logarithm is positive (a threshold on $K$; ties carry zero difference). Define
\[
 a_\lambda=\frac{-\log(1-2\delta_\lambda)}
 {\log(1+2\delta_\lambda)-\log(1-2\delta_\lambda)}.
\]
The threshold is $K<h a_\lambda$, because the denominator is negative. Taylor expansion of the numerator and denominator gives
\[
 a_\lambda=\frac12+\frac{\delta_\lambda}{2}+O(\delta_\lambda^2).
\]
The error times $\sqrt h$ tends to zero. Under the fair product law the standardized threshold, centered at $h/2$ and divided by $\sqrt h/2$, tends to $\sqrt h\,\delta_\lambda\to-\sqrt t/8$. Under the biased product law, centering at $hp_\lambda$ and dividing by $\sqrt{hp_\lambda(1-p_\lambda)}$, the threshold tends to $+\sqrt t/8$. The binomial central limit theorem for this triangular array (its success probabilities tend to $1/2$, and the uniformly bounded summands meet the Lindeberg condition) gives the two limiting probabilities $\Phi(-\sqrt t/8)$ and $\Phi(+\sqrt t/8)$. Integer rounding of the threshold changes its standardized coordinate by at most $2/\sqrt{h p_\lambda(1-p_\lambda)}\to0$, and continuity of the normal law makes it harmless. Subtracting gives (4). This proves that a tree-independent total variation conclusion on prefixes much longer than $\lambda^2$ is impossible, even with at most two children per vertex.

## 6. Scope and references

The source's open infinite-bias question has a direct solution on all locally finite trees through a uniform lower bound on the child's escape probability and standard last-exit decomposition. The uniform analytic correction and sharp growing-prefix information threshold are additional conclusions. The proof uses no special enumeration of self-avoiding paths and does not address either the critical-bias recurrence/limit conjectures or joint $\lambda$--mesh continuum scaling.

1. C. B. Huynh and V. Beffara, *Biased Random Walk on the Tree of Self-Avoiding Walks: Phase Transition*, ALEA 23 (2026), 985–1000, especially §2.3 and §4, [published article](https://alea.impa.br/articles/v23/23-36.pdf), DOI 10.30757/ALEA.v23-36.
2. V. Beffara and C. B. Huynh, *Trees of self-avoiding walks*, [arXiv:1711.05527](https://arxiv.org/abs/1711.05527), Theorem 63 and Lemma 64 (continuity and classical last-exit formula).
3. C. B. Huynh, *Random walk on the self-avoiding tree*, ALEA 18 (2021), 1507–1515, DOI 10.30757/ALEA.v18-54, [published article](https://alea.impa.br/articles/v18/18-54.pdf). The percolation interpretation on the pruned hexagonal tree and reinforced model are antecedents, explicitly recognized in the 2026 source.
4. R. Lyons and Y. Peres, *Probability on Trees and Networks*, Cambridge University Press, 2016, tree random walks, conductance and escape probabilities. The information and analytic tools used here are standard.
