# How to pass from a finite symmetric set to every large degree

**LEAN-VERIFIED** · [Statements and scope](README.md) · [Build log](../verification.txt)

The finite inequality is the key. If a nearly complete symmetric set in an even cyclic group has a little room in its size budget, it can pay for the missing sums, and the remaining slack lets us prescribe the degree. The cost of repairing the exceptional layers grows with the square root of their number. The proof below follows [AllDegrees.lean](lean/AllDegrees.lean). Related convergence arguments and their priority are discussed [separately](../decisions.md).

## 1. Turn missing sums into exceptional residues

Take $n,d,r,S,E$ as in [the certificate](lean/Criterion.lean). Keep the elements of $S$ other than 0 and the half-turn $n/2$. Put

$$B=E\cup\{0\}\cup\{2x:x\in S\}\cup S\cup(n/2+S).$$

Then $|B|\le |E|+3d+1\le r^2$. Any residue outside $B$ is the sum of two kept elements in **distinct negation orbits**. Indeed the sum of opposites would be zero, equal summands would give a double, and a removed summand would land in one of the last two sets. This is [Lines.lean](lean/Lines.lean).

## 2. Cover the ordinary residues by lines

Set $L=n!$, $q=tL+1$, $p=q+L$ for a large integer $t$. The three moduli $n,q,p$ are pairwise coprime, since $n$ divides $L$ and both $q,p$ are 1 modulo $L$. Hence the product of the three cyclic groups is cyclic of even order $N=nqp$.

Give $x$ the smaller of the least nonnegative representatives of $x,-x$ as slope $i$. Include

$$(x,u,iu),\qquad |u|\le\lfloor q/2\rfloor+(n+1)L.$$

The resulting set is symmetric. For two slopes $i\ne j$, $i-j$ divides $L$ and is invertible modulo $p$. Given target coordinates $s,z$, choose a centered representative $m$ of $s$ modulo $q$ and a centered solution $u$ of $(i-j)u=z-jm\bmod p$. The pair $u,m-u$ has the desired two coordinates. The second parameter might be too large.

Choose $k\in\{-1,0,1\}$ with $|m-u-qk|\le p/2$. This works since $|m-u|\le(p+q)/2$ and $q\le p$. Set $w=-jLk/(i-j)$. Replace the pair by

$$u+w,\qquad m-u-qk-w.$$

Their sum changes by $-qk$ and their weighted sum by $-jpk$. Both now fit because $|w|\le nL$. [Increments.lean](lean/Increments.lean) checks these integer bounds. The lines cost at most $d(q+2(n+1)L+1)$ points.

## 3. Pay for every exceptional residue together

For $b_0\in B$, the entire layer over $b_0$ is covered using the following sets and their negatives.

| Point | Range |
| --- | --- |
| $(0,u,e+1)$ | $u\in\mathbb Z/q$, $0\le e<r$ |
| $(b_0,1,rj-1)$ | $0\le j\le\lfloor p/r\rfloor$ |

To obtain $(b_0,s,y)$, divide the standard representative of $y$ by $r$ to get $rj+e$, and take $u=s-1$. Every layer shares the first set. The cost is at most $2(qr+rp+r^2)$ since $|B|\le r^2$. For $q>2$ and $p>2r$, neither set contains a point fixed by negation. The lines already avoid those points by their first coordinate. See [Repair.lean](lean/Repair.lean).

## 4. Obtain the exact degree

Write $F=d+4r$ and $C'=d(2(n+1)L+1)+2(rL+r^2)$. The symmetric set built in [Bundle.lean](lean/Bundle.lean) has at most $Fq+C'$ elements. For large prescribed $D$, [Scale.lean](lean/Scale.lean) takes

$$t=\left\lfloor\frac{D-(F+C'+2)}{FL}\right\rfloor.$$

Then $Fq+C'+2\le D<Fq+C'+2+FL$. All constants are fixed before $D$ varies. Since $aF^2<bn$ and $N=nq(q+L)$, eventually $aD^2<bN$ and $D+1<N$. Lean proves these estimates with integers.

In [Fill.lean](lean/Fill.lean) insert the unique involution and pad with opposite pairs to odd size $D+1-(D\bmod 2)$. For even $D$ remove the involution again. The original cover survives either choice. The inequality $D+1<N$ ensures some vertex needs two steps.

## 5. Why the coefficient is 65/162

The [order-130 construction](../../2026-12-23-frontiers/circulants/construction.md) starts from [Erskine and Lewis’s graph](https://arxiv.org/pdf/1506.02844#page=14) of degree 17 and adjoins zero. Its 18 labels cover each nonzero residue by sums from different negation orbits. The lifted pair at $\pm1$ supplies the remaining zero layer. The delayed prime coordinates come from [Jia and Shen, §4.2](https://arxiv.org/abs/2612.35261), following work by Cinna Davis with OpenAI Codex. We reuse the checked coverage lemmas, with a variable scale.

For $324a<130b$, take $C=10^{12}+1$ and a constant $u$ satisfying $(K+C)^{38}\le K^{38}+uK^{37}$ for all positive $K$. Take $K=2\cdot10^{20}+324au$. Then $324a(K+C)^{38}<130bK^{38}$, using the integer gap of at least one. [SharpEstimate.lean](lean/SharpEstimate.lean) proves this directly.

Divergence of the sum of reciprocal primes gives a cluster of 19 distinct primes $Kx<p_j\le(K+1)x$ with $x\ge\max(10^{25},K+b)$. The [cluster lemma](../../2026-12-23-frontiers/circulants/lean/Cluster.lean) is included in the replay. Put $M=(K+10^{12})x$. [SharpBound.lean](lean/SharpBound.lean) gives a symmetric two-term cover of size at most $d=18M^{19}$ using height $\lfloor Kx/2\rfloor+10^{11}x$. [SharpSeed.lean](lean/SharpSeed.lean) places it in an even cyclic group of order

$$n=130\prod_{j=0}^{18}p_j(p_j-1)\ \ge\ 130(Kx)^{38}.$$

Take $E=\varnothing$, $r=M^{10}$. Then $3d+1\le r^2$ and

$$a(d+4r)^2\le324a(M+1)^{38}\le324a((K+C)x)^{38}<130b(Kx)^{38}\le bn.$$

This is the required certificate. The coefficient comes from $130/18^2=65/162$.

## 6. The converse with a fixed gap

[Criterion.lean](lean/Criterion.lean) takes a certificate to a uniform improvement by applying step 4 to the intermediate rational $(a+n)/(b+F^2)$. A uniform improvement gives one along odd degrees. Conversely assume a fixed $u/v>a/b$ succeeds at arbitrarily large odd degrees. In a symmetric set of odd size with zero excluded there must be a nonzero fixed point under negation, so the order $N$ is even. Adjoin zero, take $d=D+1$ and $E=\varnothing$.

Put $A=av$, $B'=bu>A$, $K=35A+1$, and choose such a $D\ge(10K+10)K$. With $r=\lfloor D/K\rfloor$ we have $r^2\ge3(D+1)+1$ and

$$A(D+1+4r)^2\le A(D^2+35rD)<B'D^2.$$

Indeed $1+4r\le5r$, $r\le D$ and $35Ar<D$. Since $uD^2<vN$, cancellation of $v$ gives the certificate. This argument requires a fixed positive gap, however small.
