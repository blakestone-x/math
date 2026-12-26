# A 45-leaf reduction and a Takagi correction

26 December 2026. This note treats the unrooted tree problem with $K$ leaves and no prescribed interior degrees. For $d\ge2$ let $A(d)=(d-2)(d-3)/(6d)$. Put

$$
 W(K)=\min_T \left\{\frac{2\,\mathrm{TW}(T)}{K^2}+\sum_{v\ \mathrm{internal}} A(d_v)\right\},
$$

where $\mathrm{TW}$ sums distances over unordered pairs of distinct leaves. Every edge cutting off leaf fraction $z$ contributes $f(z)=2z(1-z)$ to the normalized distance. Suppressing an internal degree-two vertex strictly decreases that term without changing the penalty.

**Results.** For $K\ge45$ there is an exact formula
$$
 W(K)=2\log_2 K+P(x)+2/K,\qquad
 x=K/2^{\lfloor\log_2(K/45)\rfloor}\in[45,90).
$$
The function $P$ is continuous and Lipschitz on $[45,90]$, with $P(45)=P(90)$. The phase has derivative jumps on a dense set. In particular, $W(2K)=W(K)+2-1/K$. There are exactly 25 possible profiles of noncubic internal degrees over all $K\ge45$. The degree multiset is unique for each such $K$, and its noncubic part is unchanged when $K$ is doubled. These claims concern the penalized tree problem. Any transfer to other graph models requires separate estimates.

## Why 45 leaves suffice

Fix the internal degree multiset. Goubko, [arXiv:1502.01216v2](https://arxiv.org/abs/1502.01216v2), Definition 4 and Theorem 1, permits minimization by generalized Huffman merging. Use weight one on leaves and zero on internal vertices. Equivalently, assign all internal vertices equal positive weights tending to zero. A subsequence of the minimizing shapes is constant, obeys the weak Huffman comparisons at zero by continuity, and is minimizing there. At each nonfinal merge of an internal vertex of degree $d$, replace the $d-1$ lightest active clusters by a cluster of their combined weight. Visit internal degrees in nondecreasing order, using all $d$ remaining clusters at the last center. Since the penalty is fixed by the degrees, for each optimal degree multiset one may use this construction.

Suppose the first merge of degree $d\ge4$ is reached with $m$ clusters. It uses two lightest clusters of total fraction $z\le2/m$. Detach those branches together, joining them through one new cubic vertex adjacent to the former center. All old cuts keep their two leaf sets. The new edge costs $f(z)$, while lowering the center's degree by one saves
$$
 A(d)-A(d-1)=\tfrac16-\tfrac1{d(d-1)}\ge\tfrac1{12}.
$$
For $m\ge46$ the new edge costs at most $f(2/46)=44/529<1/12$, a contradiction. An all-cubic tree has only binary merges until the final center. Thus in all cases the first $K-45$ merges are binary. This argument uses no numerical search.

## Exact sums below the frontier

At any stage with $m$ active clusters reached by binary merges only, put $p=2^h$ with $h=\lfloor\log_2(K/m)\rfloor$, and $K/p=s+r$ with $s$ integral and $0\le r<1$. The sorted active weights divided by $p$ are
$$
 (1^{2m-s-1},\ 1+r,\ 2^{s-m}),
$$
where exponents indicate repetition. This holds initially. If $s\le2m-3$ the next binary merge uses $p,p$ and leaves the scale unchanged. If $s=2m-2$ it uses $p,p(1+r)$, and if $s=2m-1$ it uses $p(1+r),2p$. In both latter cases the scale doubles. These three cases prove the claim by induction.

Write $C_1,C_2$ for the sum and sum of squares of all child weights consumed so far, and $q_i$ for the active weights before division by $p$. Then
$$
 C_1=hK+2(K-mp),\quad
 C_2=\sum_i q_i^2-K+\sum_{\ell=1}^{h}\mathrm{dist}(K,2^\ell\mathbb Z)^2 .
$$
For $C_1$ the formula starts at zero and increases by the merged weight in each of the three cases. When weights $a,b$ merge, the active square sum increases by $2ab$, and $a^2+b^2=2ab+(a-b)^2$. A scale doubling accounts for the mismatch $|a-b|=\mathrm{dist}(K,2p\mathbb Z)$, while all other merges are equal. This proves the two formulas, including zero mismatches.

## The continuous phase

Fix $m=45$ and let $w_i=q_i/p$ be the active vector above as a function of $x=s+r\in[45,90]$, using all twos at 90. Define
$$
 U(x)=\sum_{j\ge0}4^{-j}\mathrm{dist}(2^j x,\mathbb Z)^2 .
$$
For $x=K/p$, the mismatch sum divided by $p^2$ is exactly $U(x)$ because all terms with $j\ge h$ vanish. The consumed edges cost $2C_1/K-2C_2/K^2$.

Let $D$ range over degree plans, the sorted lists $(d_1,\dots,d_I)$ with $d_i\ge3$ and $\sum(d_i-2)=43$. Run the above Huffman rule on $(w_i)$ with plan $D$. Write $H_D(x)$ for the sum of the penalties and $f(u/x)$ for every consumed cluster weight $u$, including the 45 initial clusters. Put $H=\min_D H_D$. The first $K-45$ merges and these plans exactly capture the global minimum. Every plan is a valid extension, and some optimal extension occurs among them. The function in the result is
$$
 P(x)=4(1-45/x)-2\,\frac{\sum_i w_i^2+U(x)}{x^2}+H(x)-2\log_2 x.
$$
In particular $H$ includes the 45 edges above the frontier. Only the edges inside its clusters enter $C_1,C_2$.

All plans can be run with a first-in first-out queue. Initial weights lie in $[1,2]$, the first output weighs at least two, and each new output is at least as large as its predecessor because the merge sizes are nondecreasing and each later input is at least as large as the earlier inputs. Tied weights cannot affect the numerical cost. Thus on each closed unit interval $[s,s+1]$ the order of indices is fixed. Only one leaf weight varies with $x$. Every edge has a side of constant mass $u$, making $x^2 f(u/x)=2u(x-u)$ affine in $x$. Consequently $x^2 H_D(x)$ is quadratic with leading coefficient $\sum_i A(d_i)$. The endpoint vectors from adjacent cells agree, giving continuity. The minimum of these finitely many functions is Lipschitz, as is $U$ by the summable bounds $2^{-j}$ on the summands' Lipschitz constants. The endpoint vectors differ by an overall factor two at 45 and 90. The endpoint values of $P$ are equal.

## Why the oscillation survives optimization

At a noninteger dyadic $x=a/2^k$ with $a$ odd and $k\ge1$, the $j=k-1$ term of $U$ has jump $-2^{2-k}$ in its derivative (right minus left), and all other terms are differentiable there. The Lipschitz bounds justify taking the one-sided derivatives termwise. The finite minimum of piecewise rational functions $H$ is differentiable outside a finite set, since distinct quadratic pieces intersect only finitely often. Thus $P$ has upward derivative jumps of size $2^{3-k}/x^2$ at all these dyadics except possibly finitely many. No interval of phases is flat. Since $K/2^h$ with $45\cdot2^h\le K<90\cdot2^h$ becomes dense, the residual has the whole nondegenerate interval $P([45,90])$ as its limit set.

There is also a direct connection with the classical Takagi class. Write $\tau(x)=\mathrm{dist}(x,\mathbb Z)$ and $T_v(x)=\sum_{j\ge0}v^j\tau(2^j x)$ for $|v|<1$. See Allaart and Kawamura [§7.2, equation (7.1)](https://arxiv.org/abs/1110.1691v2) for the general class and Galkin and Galkina [equation (1)](https://arxiv.org/abs/2003.08540v1) for this parameterization. With $b(x)=\{x\}(1-\{x\})$, one has $b=\tau-\tau^2$ and $b(x)=\tau(x)/2+b(2x)/4$. Inserting the iterated series for $b$ into $U$ gives
$$
 U(x)=\tfrac12\left[T_v(x)-v\partial_v T_v(x)\right]_{v=1/4}.
$$
Both series and the differentiated parameter series converge absolutely. The application here is the exact squared mismatch cost from the Huffman queue.

## Finite certificate of all optimal degrees

Use the accompanying standard-library program `degree_envelope.py`. It checks all 63,261 partitions of 43. With $L=6\operatorname{lcm}(3,\dots,45)$, each scaled cost $Lx^2H_D(x)=ar^2+br+c$ on $[s,s+1]$ has integer coefficients. Compute $a=L\sum A(d_i)$ and use the two integral endpoint costs for $c$ and $a+b+c$. A candidate is discarded on a closed interval only if its difference from a comparison plan is strictly positive there. This is checked by both endpoints and, for a convex difference with an interior vertex, the sign of $4ac-b^2$ for the difference coefficients on the rescaled cell.

The comparison plan minimizes at the midpoint. Use this test first over a whole unit interval and again separately on each of 512 equal subintervals among the survivors. Retain the union over subintervals. Among these survivors, every pair of distinct plans has no equal cost at any dyadic $r\in[0,1]$ by an exact check of the linear or quadratic roots. The plan with noncubic degrees $(4^9,13)$ survives only on $[87,88]$. Its scaled cost is there the arithmetic mean of those for $(4^6,13)$ and $(4^{12},13)$, which can agree in that cell only at $r=-39+16\sqrt6$. It therefore never wins at a finite order. Every other surviving plan is strictly best at a tested dyadic, with witnesses printed in `degree_envelope.txt`. Each witness yields arbitrarily large $K$ by doubling. This proves the following table. All unlisted interior degrees are three, and exponents are multiplicities.

| Noncubic profile $(4^a,b)$ | Allowed $a$ |
|---|---|
| $b=8$ | 8 |
| $b=9$ | 7, 8, 9 |
| $b=10$ | 6, 7, 8, 9, 10 |
| $b=11$ | 6, 9, 10, 11 |
| $b=12$ | 5, 10, 11, 12 |
| $b=13$ | 6, 11, 12, 13 |
| $b=14$ | 12, 13, 14 |
| $b=15$ | 13 |

The plan is unique at all dyadic phases. This proves uniqueness of the degree multiset, without asserting uniqueness of the tree. As a numerical distinction with an exact certificate,
$$
 W(64\cdot2^h)=2h+64337/8448+2/K,\qquad
 W(88\cdot2^h)=2h+6289/726+2/K
$$
where $K$ is the indicated argument. The residual limits are distinct since $6289/726-64337/8448>1$ while $(88/64)^2<2$. The second program, `phase.py`, evaluates $W(K)$ by the 25 plans with $O(\log K)$ arithmetic operations and cross-checks selected orders by an independent dynamic program over all rooted tree splits.

The phase formula, recurrence, continuity and dense jumps use no finite search. The table, uniqueness and the two rational phase values use the exact finite certificate.

## Exact endpoints of the oscillation

**Claim.** The unique minimum of $P$ on $[45,90]$ is $P(64)=-37039/8448$. Its unique maximum occurs at
$$
 X=48+16\sqrt6,\qquad
 -4.25329358709949<P(X)<-4.25329358709948.
$$
The maximum lies at a transition between degree profiles and is never reached by a finite dyadic phase.

**Proof.** It suffices to use the 25 degree profiles in the table. The envelope agrees there at all dyadic phases by the preceding argument, hence everywhere by continuity. For one such plan $D$, replace $H$ in $P$ by $H_D$ and write $P_D$ for the result. On $[s,s+1]$ let $r=x-s$, $Q_D=x^2H_D=ar^2+br+c$ and $S=89-s+(1+r)^2+4(s-45)$. Write
$$
 G_{D,C}(x)=x^2(P_D(x)-C)+2U(x)
 =x^2(4-2\log_2 x-C)-180x+Q_D(x)-2S.
$$
Here $a=\sum A(d_i)<3$. For $C\ge-4.4$, this smooth function on each cell has
$$
 G''_{D,C}=2(a+2-C)-4\log_2 x-6/\ln 2<0.
$$
The function $U$ is 2-Lipschitz and vanishes at integers. In particular $0\le U(x)\le 2\,\mathrm{dist}(x,\mathbb Z)$. Its geometric series also gives $U\le1/3$.

The accompanying rational-arithmetic calculation `range_certificate.py` verifies the following finite sign tests.

1. For $C=P(64)$, every $G_{D,C}$ is nonnegative at each unit-cell endpoint and strictly positive there except possibly at 64. All its cell midpoint values exceed two. Concavity on both halves shows $G_{D,C}(x)>4\,\mathrm{dist}(x,\mathbb Z)\ge 2U(x)$ at interior points. This proves the minimum.
2. For $C_0=-4.2534$, on every unit cell except $[87,88]$, at least one plan satisfies $G_{D,C_0}(m)+|G'_{D,C_0}(m)|/2<0$ at the midpoint $m$. The tangent majorant gives $P(x)<C_0$ on the entire cell.
3. On $[87,88]$, at $X$ the plans $(a_4,b_*)=(6,13)$ and $(12,13)$ attain the minimum among the 25, where $a_4$ counts degree-four nodes and $b_*$ is the remaining noncubic degree. The equality comparison uses $(X-87)^2+78(X-87)-15=0$. Since $0\le U\le1/3$, the sign tests give $C_0<P(X)<-4.253$. At $C=P(X)$, the $G$ tangent at $X$ for $(12,13)$ has slope greater than 4, and that for $(6,13)$ has slope less than $-4$. For the first slope it suffices to test $C=-4.253$ and for the second $C=C_0$, since the slopes decrease with $C$. Using the first tangent to the left and the second to the right gives
$$
 \min_D G_{D,P(X)}(x)<2U(X)-4|x-X|\le 2U(x)
$$
at every other point of this cell. This proves the unique maximum.

For replication, bound $\log_2 x=6+\ln(x/64)/\ln2$ by interval arithmetic. For both natural logarithms of arguments $y$, let $z=(y-1)/(y+1)$, so $|z|\le1/3$. Sum the first 20 terms of $2\sum_{i\ge0} z^{2i+1}/(2i+1)$ with absolute error at most $2|z|^{41}/[41(1-z^2)]$. Bound $\sqrt6$ by integer square root after scaling by $10^{48}$. For the displayed enclosure of $P(X)$, evaluate the first 30 terms of $U$ at the lower rational endpoint and use its Lipschitz bound and a remaining tail at most $4^{-30}/3$. All decisions, including equality cases and the printed error interval, use integers or rational numbers.
