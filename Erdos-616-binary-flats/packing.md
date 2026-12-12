# A subspace packing that preserves the full transversal number

December 12, 2026 · Probabilistic proof with exact checks of the numerical inequalities

Write $[j]_q=(q^j-1)/(q-1)$, the number of projective points in a $j$-dimensional vector space over $\mathbb F_q$. All dimensions below are vector-space dimensions. For a subspace $H$ of the dual $V^*$, let $H^\perp$ be the set of vectors in $V$ annihilated by every functional in $H$. We use the projective points of $H^\perp$ as a hyperedge.

**Theorem.** For every prime power $q$, every $s\ge3$ and every $n\ge3s+1$, let $V=\mathbb F_q^n$. There is a family $\mathcal P$ of $s$-dimensional subspaces of $V^*$ such that

1. $\dim(H\cap K)\le s-2$ for distinct $H,K\in\mathcal P$.
2. For each set of at most $[s+1]_q-1$ projective points of $V$, some $H\in\mathcal P$ has $H^\perp$ disjoint from that set.

Thus the annihilator hypergraph has transversal number exactly $[s+1]_q$. Indeed, the points of any fixed $(s+1)$-space meet every $(n-s)$-space by the dimension formula. Condition 2 shows that no smaller set suffices.

For $(q,s,n)=(2,3,10)$ the projective points are precisely the 1,023 nonzero vectors. The selected three-spaces meet pairwise in dimension at most one, and their seven-dimensional annihilators avoid every prescribed set of fourteen nonzero vectors in the sense of condition 2. Each hyperedge contains 127 points and the transversal number is 15. At $(2,4,13)$ the corresponding figures are 511 and 31.

The construction is a random greedy packing. The proof shows strictly positive probability of success. It does not enumerate a particular successful family.

## 1. A greedy avoidance estimate

In a finite graph mark a set of $g$ vertices as good and call all others bad. Suppose each good vertex has at most $a>0$ bad neighbors, and each bad vertex has at most $b>0$ good neighbors. Choose a uniformly random remaining vertex, record it, and delete its closed neighborhood. Repeat until no vertices remain. The probability of recording no good vertex is at most

$$
\left(1+\frac ba\right)^{-g/b}. \tag{1}
$$

**Proof.** Put $z=1+b/a$. Induct on the number of remaining vertices, starting with the empty graph, for which both sides equal one. The bounds on the two kinds of degrees persist in every induced subgraph. If the current graph has $m>0$ vertices and the first choice is good, failure is impossible. A bad choice $x$ deletes $e_x$ good vertices, where $0\le e_x\le b$ and $\sum_{x\text{ bad}}e_x\le ag$ by counting edges across the partition. The induction hypothesis bounds the failure probability by

$$
\frac{z^{-g/b}}{m}\sum_{x\text{ bad}}z^{e_x/b}
\le \frac{z^{-g/b}}{m}\sum_{x\text{ bad}}\left(1+\frac{e_x}{a}\right)
\le z^{-g/b}.
$$

The middle inequality is convexity on the segment from $0$ to $1$, since $z^u\le 1+(z-1)u$ there. This proves (1).

## 2. Good subspaces

For brevity write $[j]=[j]_q$ and $t=[s+1]-1$. Use the graph on all $s$-spaces in $V^*$ that joins two when they meet in dimension $s-1$. The recorded vertices form an independent set, so they satisfy condition 1. The graph has

$$
N=\prod_{i=0}^{s-1}\frac{[n-i]}{[s-i]},\qquad
D=[s]([n-s+1]-1)
$$

vertices and degree $D$, respectively. The count of vertices follows by counting ordered independent $s$-tuples and dividing by the number of bases of an $s$-space. To count neighbors of $H$, first choose one of the $[s]$ hyperplanes $L$ in $H$, then another extension of $L$ by a projective point of $V^*/L$. The intersection with $H$ recovers $L$ uniquely.

Fix a set $S$ of $t$ primal points. Mark $H$ good if $H^\perp$ contains none of $S$. The initial number $g$ of good vertices satisfies

$$
g\ \ge\ G(q,s,n):=N\prod_{j=s+1}^{n}\left(1-\frac{t}{[j]}\right). \tag{2}
$$

To see this, build a random flag in $V$, starting at zero and increasing the dimension by one at each step until it reaches $n-s$. Choose the next extension uniformly among the projective points of the current quotient. If the current subspace has avoided $S$, every point of $S$ has nonzero projection to this quotient. Thus at most $t$ of the $[j]$ choices are forbidden when the quotient dimension is $j$. Multiply the conditional lower bounds. The final space is uniform by linear symmetry, and annihilators give a bijection to the dual $s$-spaces.

The marking is used only in the analysis. The same random run is tested against all $\binom{[n]}t$ sets $S$. By (1) and a union bound it is enough that

$$
\binom{[n]}t(1+b/a)^{-G(q,s,n)/b}<1. \tag{3}
$$

Every smaller set can be enlarged to size $t$.

## 3. The binary case in dimension ten

Here $q=2$, $s=3$, $n=10$ and $t=14$. The degree $D=1778$ alone gives a weak estimate in (3). We instead count neighbors of the opposite kind.

**Good to bad.** For good $H$ and each two-space $L<H$, let $t_L$ count the points of $S$ annihilated by $L$. Since $H^\perp$ avoids $S$, evaluation on each point of $S$ restricts to a nonzero linear functional on $H$. Its kernel is exactly one of the seven two-spaces. Hence $\sum_{L<H} t_L=14$, summing over these two-spaces.

An extension of $L$ to a three-space is specified by a nonzero vector of $V^*/L$, of dimension eight. An extension is bad only through an element counted in $t_L$. If $t_L=0$, there are no bad extensions. If $t_L=1$, there are $2^7-1=127$. If $t_L=2$, the two evaluations give distinct nonzero linear functionals on $V^*/L$, hence are independent over $\mathbb F_2$. Their kernels together contain $2(2^7-1)-(2^6-1)=191$ nonzero vectors. For $t_L\ge3$ the trivial bound is 255. In all cases the number of bad extensions is at most $64(1+t_L)$. Thus each good vertex has at most

$$
a=64(7+14)=1344
$$

bad neighbors.

**Bad to good.** For bad $K$ fix a point $x\in S$ annihilated by $K$. For each two-space $L<K$, a good extension of $L$ must take value one on $x$ in the quotient description. Exactly 128 vectors of $V^*/L$ do so. Consequently we may take

$$
b=7\cdot128=896.
$$

Equation (2) gives exactly

$$
N=6\,347\,715,\qquad
G(2,3,10)=\frac{232162441553}{1594485}>896\cdot162.
$$

Now $1+b/a=5/3$. An integer comparison yields

$$
\binom{1023}{14}\,3^{162}<5^{162}.
$$

This proves (3) and settles the ten-dimensional case. In fact, the upper bound on the failure probability is less than $1/60{,}000$.

## 4. All other parameters

Take $a=b=D$ in (1), so failure for a fixed $S$ has probability at most $2^{-g/D}$. For $(q,s,n)=(2,3,11)$, equation (2) gives

$$
G(2,3,11)=\frac{27763896686897}{23917275}
>325\cdot3570=325D.
$$

There are fewer than $2^{11\cdot14}$ sets to test. This proves (3) here as well.

For the remaining parameters use $N\ge q^{s(n-s)}$, since the graphs of linear maps from a fixed $s$-space to its complement are distinct $s$-spaces. The first factor of the product in (2) is $1/[s+1]$. For $i\ge1$, the next factors satisfy $1-t/[s+1+i]>1-q^{-i}$. Their product is at least $1/4$, since

$$
\prod_{i=1}^{m}(1-2^{-i})
\ge\frac12\left(1-\sum_{i=2}^{m}2^{-i}\right)\ge\frac14
\quad(m\ge1).
$$

Together with $D<q^{n+1}/(q-1)^2$ and $[s+1]<q^{s+1}/(q-1)$ this yields

$$
\frac{G(q,s,n)}{D}>
\frac{(q-1)^3}{4}\,q^{s(n-s)-s-n-2}.
$$

On the other hand, $\log_2\binom{[n]}t\le nt\log_2 q<nq^{s+1}$, using $2^{q-1}\ge q$. Thus (3) follows if

$$
(q-1)^3q^{(s-1)n-s^2-2s-3}>4n. \tag{4}
$$

Increasing $n$ by one multiplies the left side by at least four and the right by less than two. At $n=3s+1$ the exponent of $q$ is $2s^2-4s-4$.

- For $s=3$, $q\ge3$ and $n=10$, inequality (4) holds already at $q=3$, since $72>40$.
- For $s=3$, $q=2$ and $n=12$, it reads $64>48$. The two smaller dimensions were handled separately.
- For $s\ge4$, it suffices to take $q=2$ at $n=3s+1$. At $s=4$ the comparison is $4096>52$. Increasing $s$ by one raises the exponent by $4s-2$, while the right side grows by a factor less than two.

This proves the theorem for all parameters.

## Verification and scope

Run `python3 -B check_packing.py`. The [verifier](check_packing.py) uses exact integer and rational arithmetic for the exceptional cases, the directional degree bounds and the starting values in (4). [Recorded output](packing-checks.txt). The dimension and field-size arguments in Section 4 are mathematical inductions. No random sampling or numerical logarithms are needed.

This packing lemma was developed for [Erdős problem 616](https://www.erdosproblems.com/616), which imposes a further local covering condition on uniform hypergraphs. That condition is separate from the two properties proved here. The theorem is a finite-geometric existence statement. It does not by itself determine the extremal function in that problem. A natural next question is whether one can give short explicit deterministic families with the same two properties.
