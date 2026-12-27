# Simultaneous control of valuation allocations

This lemma concerns finite collections of candidate displacements with a common squared norm. It uses only linear algebra and discrete valuations. The constants are independent of the coefficients, the number of primes and the size of the norm.

## Statement

Write $T\ge 2$. Each candidate $w$ carries an integer vector $y(w)\in[-T,T]^r$, called its short coordinates. Use $u(w)=(1,y(w))$ so affine functions become linear. Let $K$ be a number field of degree at most $d$ with an involution and let $\mathcal P$ consist of distinct unordered pairs of unequal prime ideals $\{P,\bar P\}$ exchanged by it. Write $p$ for the rational prime below the pair. Use integral valuations with $v_P(p)=e_P$, the ramification index.

For each pair attach two finite integer valuations $a_P(w),a_{\bar P}(w)$ whose sum is constant over the candidates. Subtracting fixed integer offsets from ordinary valuations is allowed. For every pair whose allocation varies assume, on both sides $J=P,\bar P$, that there is a linear form $f_J$ over the local field such that

$$
 \min(0,a_J(w))=\min(0,v_J(f_J(u(w)))) ,
 \qquad v_J(0)=+\infty .
$$

For example, this holds when the normalized displacement equals the indicated linear form plus a term integral at $J$.

**Sifted case.** Suppose both valuations are nonpositive for every pair whose allocation varies. There is a partition into at most $2^r$ classes $S$ such that, writing $s_P(S)=\max_S a_P-\min_S a_P$ (the same range on either side),

$$
\sum_{\{P,\bar P\}\in\mathcal P} s_P(S)\log p \ \ll_{r,d}\ \log T .
\tag{1}
$$

Consequently the number of possible simultaneous allocations on all pairs over $p>T^c$ is $O_{r,d,c}(1)$ for every fixed $c>0$. Within a class the total logarithmic ideal norm of the valuation differences between two candidates, counting both sides with absolute values, is also $O_{r,d}(\log T)$.

**Unsifted case.** There is no sign restriction. If each candidate, or just each member of the witness sets constructed below, satisfies

$$
 \sum_{\{P,\bar P\}\in\mathcal P}
       \big(a_P(w)^++a_{\bar P}(w)^+\big)\log p\le L,
 \qquad t^+=\max(t,0),
$$

then the same partition satisfies (1) with right side $O_{r,d}(\log T+L)$. The witness sum may be restricted to pairs whose allocation varies within its class.

## Proof

Split a class whenever its vectors $u$ are covered by two proper rational linear subspaces of their span, assigning overlaps arbitrarily. The rank drops in each child and never goes below one. Thus the depth is at most $r$. In a terminal class $S$ of rank $k$ choose a witness set $W\subseteq S$ whose tensors $u\otimes u$ form a basis for the span of all such tensors from the class. Then $|W|\le k(k+1)/2$.

In any two-coloring of $W$, one color spans the entire rank-$k$ space. Otherwise choose for each color a rational linear functional vanishing on that color but nonzero on the space. Their product vanishes on $W$ and hence on every vector of $S$, since it is a linear functional of the tensor. This would give the forbidden cover.

Fix a pair with spread $s=s_P(S)>0$. Put $m_J=\min_S a_J$ on each side. For every candidate the two nonnegative differences $a_J-m_J$ sum to $s$. Color each witness by a side where the difference is at least $t=\lceil s/2\rceil$. On one side $J$ there are $k$ independent witnesses of that color. Put $h=m_J+t$. On their vectors $v_J(f_J(u))\ge\min(0,h)$.

Take a nonzero $k$-row minor $\Delta$ of the matrix with these witnesses as columns. If $m_J<0$, a minimizing candidate has $v_J(f_J(u))=m_J$. Cramer's rule expresses $\Delta$ times the minimizing vector as an integral combination of these columns. Apply $f_J$ and the ultrametric inequality to obtain

$$
 e_J v_p(\Delta)\ge \min(0,h)-m_J=t-h^+.
$$

When $m_J\ge 0$ the same inequality is automatic since $t-h^+\le 0$. If $h>0$, any of the chosen witnesses has $a_J(w)^+\ge h$. Thus, even in the unsifted case,

$$
 s\le 2e_J v_p(\Delta)+2\sum_{w\in W}a_J(w)^+ .
$$

In the sifted case the last term vanishes. The product $M$ of the absolute values of all nonzero $k$-row, $k$-column minors of the full witness matrix is a positive integer with $\log M\ll_r \log T$, by the bounded witness count and $|\Delta|\le k!\,T^k$. Above each rational prime the selected sides are distinct prime ideals and the sum of their ramification indices is at most $d$. Replace $v_p(\Delta)$ by $v_p(M)$ and sum to bound the left side of (1) by $2d\log M+2|W|L$.

In the sifted case for $p>T^c$ this gives $\sum s_P(S)\ll_{r,d}1/c$. There are at most $\prod(1+s_P(S))\le 2^{\sum s_P(S)}$ simultaneous allocations per class on these primes. Sum over the bounded number of classes. For the ideal-norm claim use $\log N(J)\le d\log p$ on both sides of each pair. This proves all assertions.

## How to meet the sign hypothesis

For each side $J$ let $b_J$ be the minimum valuation of a nonzero long-coordinate coefficient and normalize by subtracting $b_J$. A side is active when the short part has valuation at least $b_J$. An inactive side already has strictly negative normalized valuation determined by the short part. When exactly one side is active, test that side for normalized valuation zero. When both are active, test a predetermined side for zero. When neither is active, impose no test.

For a fixed normalized sum $h\ge0$, a surviving candidate necessarily had both sides active, so the predetermined zero fixes the allocation. For $h<0$ both sides are nonpositive on all survivors. After division locally by a uniformizer to the power $b_J$, the long part is integral, giving the truncated formula. This argument applies when the set of long indices, offsets and predetermined side are fixed over the candidates for each prime pair.
