# Two bridges with separate attachment vertices

**Proposed counting lemmas for review.** The input from planar geometry is isolated in [the two-terminal lemma](coredomains.md). The walk estimates in this note do not use the number-theoretic part of Price's argument. All constants may depend on the fixed graphs. All records list the lengths of labeled edges, and every drawing counted in the support of a graph is injective.

## 1. The middle component

Let $C$ be a chain of 2-connected blocks with $w$ vertices and distinct terminals $a,b$ at its two ends. In a single block any two different vertices qualify. In a longer chain consecutive blocks meet at one cut vertex, the cut vertices along the chain are distinct, nonconsecutive blocks are disjoint, and each terminal belongs only to its end block. Adjoin a leaf to $a$ and a different leaf to $b$ to form $J$. For $P$ of size $n$ and $L=\log(2n)$ set

$$
 F=\#\{\text{records of }J\text{ on }P\},\qquad H_C=F/n^{w-1}.
$$

This normalization compares a two-bridge problem with an ordinary hinge. The normalized count need not be monotone under taking subsets, but $F$ itself is.

For each $S\subset P$ with $s=|S|\ge n/L^{D_1}$, $D_1$ fixed, take a family $\mathcal C_S$ of drawings of $C$ as in [the two-terminal lemma](coredomains.md), with error $\epsilon$. There are no branches at the terminals, so any such $S$ is allowed. Both terminals are in $S$, all other vertices in $P$. At least $(1-\epsilon)s^2 n^{w-2}$ drawings remain. At either terminal, fixing its image and the local record leaves at most $C_\epsilon n/s$ drawings. The matrix $K_S$ on $P^2$ counting pairs of these drawings with equal records, from their pair of $a$ images to their pair of $b$ images, satisfies

$$
 \|K_S\|_{2\to2}\le C_\epsilon n^{w-1} . \tag{1}
$$

Indeed each row and each column sums to at most $(s n^{w-2})(C_\epsilon n/s)$. Symmetry is unnecessary.

A preliminary consequence of $H_C\le A n^2/L$ is that for each fixed $\gamma>0$ all but $\gamma n$ pins see at most $A' n/\sqrt L$ positive radii for some $A'=A'(C,A,\gamma)$. Otherwise take $S$ of size at least $\gamma n$ of offending pins and $\epsilon=1/2$. There are $\gg_\gamma n^{w-1}$ different core records by the multiplicity bound summed over the first pin. Fix one drawing per record. Each leaf successively has at least $A'n/\sqrt L-w-1$ choices of length even after avoiding occupied points. This contradicts the assumed upper bound for large enough $A'$. The same argument applies to the shape of $C$ above even when it is flexible.

## 2. Selecting a rectangle

For a directed nonloop family $U$ suppose $|U|=\rho\omega n^2>0$ and, writing $z=|X||Y|/n^2$, suppose

$$
 |U\cap(X\times Y)|\le C_0\omega n^2 z^\zeta,\qquad 0.95\le\zeta\le1 . \tag{2}
$$

In general take $\omega=1,\zeta=1,C_0=1$. The more precise form is useful for subsets of a passing relation. Set $\theta=1/2000$, $\delta=1/1000$. Choose a nonempty rectangle maximizing $m_0/z^\theta$, where $m_0$ is its count. Comparing with the full square gives

$$
 m_0\ge\rho\omega n^2 z^\theta,\qquad
 z\ge(\rho/C_0)^{1/(\zeta-\theta)} .
$$

In fact (2) is needed only at this maximizer. Any $X'\subset X$ accounts for at most $(|X'|/|X|)^\theta m_0$ of its edges, and likewise for $Y$. Remove edges incident in either role to vertices of degree over $8^{1/\theta}$ times the corresponding average. Each removal costs at most $m_0/8$. For the remaining $E\subset U\cap(X\times Y)$, $m=|E|$, we have

$$
 m\gg_{C_0}\rho^{1+\delta}\omega n^2,\qquad
 \min(|X|,|Y|)\gg_{C_0} n\rho^{1.06},\qquad
 d_X\le Dm/|X|,\quad d_Y\le Dm/|Y|, \tag{3}
$$

where $D=2\cdot 8^{1/\theta}$, and $d_X,d_Y$ are the degrees in their respective roles. Here $\rho\le C_0$ and $\theta/(\zeta-\theta)<\delta$. Below we use (3) only when the side sizes are at least $n/L^{D_1}$ and $m/n\to\infty$ uniformly. Arbitrarily small fixed powers in the losses are possible by decreasing $\theta$.

## 3. Joining successive arms

Use edges alternately from $E$ and $E^t$, the latter denoting reversals. Join the head $x$ of one oriented edge to the tail $y$ of the next by a core drawing with $a=x,b=y$. For a step from $E$ to $E^t$ use $S=Y$ in (1), and for the other direction use $S=X$. The order of the terminals in a drawing is always $a,b$.

An ordered pair $(x,y)\in S^2$ is deficient if it has fewer than $n^{w-2}/2$ retained completions. At most $2\epsilon s^2$ pairs are deficient. Omit from the role $S$ each $x$ with more than $\sqrt{2\epsilon}s$ deficient outgoing partners, and drop edges incident to omitted vertices in their indicated roles, also dropping their reversals. By (3) at most $2D\sqrt{2\epsilon}m$ forward edges are lost. Take $\epsilon$ fixed so that $D\sqrt{2\epsilon}<1/16$.

After any kept edge, deficient partners exclude at most $D\sqrt{2\epsilon}m$ next edges. Requiring four distinct arm endpoints excludes at most $4n=o(m)$ more. Of the core completions for an eligible next edge, at most $2(w-2)n^{w-3}$ use either leaf at a nonterminal. Thus every kept edge has at least $c m n^{w-2}$ choices of next edge and drawing giving an injective copy of $J$, for an absolute $c>0$ and sufficiently large $n$. Each particular next edge accounts for at most $n^{w-2}$ choices. Nonadjacent steps need no compatibility beyond the shared arms. In particular we require injectivity on each copy of $J$ only.

## 4. A mixture of alternating walks

Let $i$ have a finite law $\nu$ on choices $E_i$ satisfying the conditions after (3), allowing empty choices. Use $m_i=|E_i|$ **before** the omissions of §3, $m_{ir}$ the corresponding counts at length $r$, $M=\mathbb E_\nu m_i>0$, $\bar m_r=\mathbb E_\nu m_{ir}$. Give each edge a color determining its length, at most $B$ colors per length within a choice. Reverse an edge with its color. Suppose the matrix

$$
 (A_i)_{(x,x'),(y,y')}={\bf1}_{xy,x'y'\in E_i\text{ of the same color}}
$$

has Euclidean operator norm at most $N$ for each choice. For the reverse family its comparison matrix is $A_i^t$. An upper bound on the norm for the original family before deletions suffices by entrywise domination for nonnegative matrices. Then

$$
 \boxed{\displaystyle H_C\gg\frac{M^4}{n^2BN\sum_r\bar m_r^2}.} \tag{4}
$$

**Proof.** Sample $i$ with probability $\nu_i m_i/M$. Start with a uniform kept edge and choose uniformly among the options of §3 at each step. Take $k\ge2$ arms. Conditional on $i$, at any position the mass of each edge is $O(1/m_i)$ by the last two bounds of §3. Thus the length $Y_j$ in position $j$ has unconditional mass at $r$ at most $O(\bar m_r/M)$. Its Shannon entropy satisfies

$$
 \mathsf H(Y_j)\ge\log\left(M^2/\sum_r\bar m_r^2\right)-O(1)
$$

by the collision bound for entropy. Write $W_j$ for the core record between arms $j$ and $j+1$, and $Z=(Y_1,W_1,Y_2,\ldots,W_{k-1},Y_k)$. Each triple $(Y_j,W_j,Y_{j+1})$ has at most $F$ possibilities. The chain rule, conditioning each extension on at least the preceding length, yields

$$
 \mathsf H(Z)\le(k-1)\log F-\sum_{j=2}^{k-1}\mathsf H(Y_j). \tag{5}
$$

For each fixed nonempty choice the full input $V$ of edges and drawings has entropy at least $k\log m_i+(k-1)(w-2)\log n-O(k)$. Replace each length in $Z$ by its color to obtain $Z'$. The number of ordered input pairs yielding the same $Z'$ is at most

$$
 {\bf1}^{t} A_i K_Y A_i^t K_X A_i \cdots {\bf1}
 \le n^2N^k(C_\epsilon n^{w-1})^{k-1},
$$

with the product truncated at the $k$th arm. This overcounts by relaxing local distinctness and the omissions. For a deterministic map from inputs to outputs with fiber sizes $d_z$ and output probabilities $p_z$, one has
$\mathsf H(V)-\mathsf H(Z')\le\sum_z p_z\log d_z$ and
$2\sum_z p_z\log d_z+\mathsf H(Z')\le\log\sum_z d_z^2$
by Jensen. Hence output entropy is at least twice input entropy minus the log of the displayed pair bound.

Forgetting the colors costs at most $k\log B$ conditional on $i$. Average over the sampled choices and use $\sum_i\nu_i m_i\log(m_i)/M\ge\log M$. Removing the conditioning can only increase entropy. We get

$$
 \mathsf H(Z)\ge 2k\log M+(k-1)(w-3)\log n
 -k\log(BN)-2\log n-O(k).
$$

Combine with (5), divide by $k$, and let $k$ tend to infinity for this fixed configuration. The implied constants per step are uniform. Subtract $(w-1)\log n$ to obtain (4). The estimate uses neither stationarity nor comparisons between different choices.

## 5. A second bound using paired centers

For one directed family $U$ with at most $B$ colors per length put $D(x,x')$ equal to the number of same-color pairs of edges of $U$ starting respectively at $x,x'$. Select $E\subseteq U$ as above. Then

$$
 \boxed{\displaystyle H_C\gg\frac{m^4}{n^2 B^2\sum_{x,x'}D(x,x')^2}.} \tag{6}
$$

Indeed start in reverse and then go forward so both arms, when viewed outwards from the core, are in $E$. Section 3 gives $\gg m^2 n^{w-2}$ injective drawings. The number of pairs agreeing on the core record and the two colors is at most $D^t K_X D\ll n^{w-1}\sum D^2$ by (1). Cauchy–Schwarz and at most $B^2$ color lifts prove (6).

## 6. Why a direct reduction to the hinge count is dangerous

Here is an abstract obstruction. Let $t$ grow, $n=t^4$, and index $n$ sets by $x=(a,b,c,d)\in(\mathbb Z/t)^4$. Put $A_x=R_{a,b}\cup C_{c,d}$ with all blocks pairwise disjoint of size $s=\lceil t^2/\sqrt{\log n}\rceil$. For every subset $X$ of indices the union of $A_x\times A_x$ over $X$ contains $|X|s^2$ distinct pairs with unequal labels, by taking just the $R\times C$ products.

Use the $n$ permutations $\pi_h(x)=(a,c,b,d)+h$ over all shifts. Every ordered index pair occurs exactly once as $(x,\pi_h(x))$. Yet for each $h$ the union of $A_x\times A_{\pi_h(x)}$ has size at most $4t^3s^2=o(n^2/\log n)$. Each of the four kinds of block pairs uses at most three independent coordinates. Thus a large hinge union on every dense subset and perfect coverage by matchings alone do not give the required mixed union. This is a label example only. It makes no claim about realizability by planar distances.

