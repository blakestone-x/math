# Effective fixed-period finiteness for the Gerbicz gcd dynamics

For positive integer states use the ordered-pair map
$$
T(x,y)=(y,g+(x+y)/g),\qquad g=\gcd(x,y).
$$

**Results.** For every prescribed positive integer $p$, the entire set of positive states fixed by $T^p$ is finite and effectively computable. There is no assumed cap on the entries, the gcds, or the number of large gcds. An explicit (very large) bound and a symbolic alternative follow. The only orbits of period at most three are the two orientations of $(27,32,60)$.

This is a fixed-period result, **not** a bound on the possible periods, an answer to whether infinitely many periods occur, or a proof of the parity dichotomy.

## 1. A uniform height theorem

In fact, at step $i$ allow
$$
(x,y)\longmapsto (y,c_i g+(r_i x+s_i y)/g)
$$
with any prescribed list of $p$ triples of positive integers, all at most $W$. We bound the states returning after that list. The original map has $W=1$.

Put
$$
L=(2W)^p,\quad K=4L,\quad Q_*=(2K)^{2^p-1},\quad
B=4(1+L)LQ_*,\qquad H_0=B,\quad H_{j+1}=4W H_j^5.
$$
Every entry on a returning orbit is at most $B H_p$.

### A. Bounding the state relative to the largest gcd

Write $g_i$ for the actual gcds and $M=\max_i g_i$. Once these integers are frozen, each step is affine, with matrix and translation
$$
P_i=\begin{pmatrix}0&1\\ r_i/g_i&s_i/g_i\end{pmatrix},
\qquad b_i=(0,c_i g_i)^t .
$$
Starting at any phase, the product $P$ and accumulated translation $b$ satisfy $v=Pv+b$ for the positive returning state $v$. In the maximum row-sum norm $\|P\|\le L$ and $\|b\|_\infty\le WM\sum_{j=0}^{p-1}(2W)^j\le LM$. For $p\ge2$ the last two translations give $b>0$ coordinatewise. Thus conjugating by the diagonal matrix of $v$ makes all row sums of $P$ strictly less than one. For $p=1$ use $v=P^2v+Pb+b$ instead. In either case $\rho(P)<1$.

We need a uniform gap, not just a strict inequality. Sort the gcds in increasing order for this test only. Start $Q=1$; while the next gcd is at most $2KQ$, multiply it into $Q$. Stop at the first failure or at the end. Since each multiplication gives at most $2KQ^2$, we have $Q\le Q_*$. In the original ordered product replace $1/g_i$ by zero for each omitted index, giving $P_0$. Then $0\le P_0\le P$ entrywise, so $\rho(P_0)<1$ as well (the same weighted row-sum argument works, squaring if needed). Hence $\det(I-P_0)>0$.

In $\det(I-P)=1-\operatorname{tr}P+\det P$, each monomial uses each reciprocal at most once: expand the trace along matrix paths and the determinant as a product of determinants. Consequently $Q\det(I-P_0)$ is integral. The sum of absolute coefficients of the nonconstant terms before collecting terms is at most $2L+W^p\le K$, by setting every reciprocal to one in the trace and using the absolute determinant product separately. Every discarded term contains a reciprocal smaller than $1/(2KQ)$. Thus
$$
\det(I-P)\ge 1/(2Q)\ge1/(2Q_*).
$$
The adjugate of $I-P$ has row sums in absolute value at most $2(1+L)$. Cramer's rule gives $\|v\|_\infty\le BM$ at every phase.

### B. Removing the largest gcd itself

Rotate the list to start at a pair $(uM,vM)$ of gcd $M$, where now $u,v$ denote coprime positive integers at most $B$. Carry the pair symbolically in the form
$$
((aX+b)/d,(eX+f)/d),\qquad X=M.
$$
Initially $(a,b,e,f,d)=(u,0,v,0,1)$. All coefficients are nonnegative integers, with $a,e,d>0$. Suppose each is at most $H$. Write $c,r,s$ for the current weights.

* If $D=af-eb\ne0$, the current gcd $g$ divides $D/d$ since $a y-e x=D/d$. In particular $g\le H^2$. The new tuple is
$$
(ge,gf,ra+se,rb+sf+cdg^2,dg).
$$
Every entry is at most $4WH^5$, since $dg^2\le H^5$.
* If $D=0$, let $m=\gcd(a,e)$, $a=mi$, $e=mj$ with $\gcd(i,j)=1$. Then $(b,f)=k(i,j)$ for a nonnegative integer $k$. The exact gcd is $(mM+k)/d$, an integer by Bézout. The new tuple is
$$
(e,f,cm,ck+d(ri+sj),d).
$$
Here $i,j,k,m\le H$, so this tuple also satisfies the $4WH^5$ bound. This step does not require guessing the size of a proportional gcd.

After either operation the new second numerator has strictly positive constant term. Thus the second coordinate after $p$ steps must satisfy $(dv-e)M=f>0$ using the final tuple, giving $M\le f\le H_p$. This proves the height claim.

A symbolic enumeration can branch over primitive $u,v\le B$, then over the positive divisors of $|D|/d$ at every nonproportional step (reject nonintegrality). At the end solve the displayed linear equation and replay the exact map, checking all gcds, initial and final pairs and the maximal-gcd convention. Include all rotations consistent with the weights. The height bound alone also gives a terminating box enumeration. Neither prescription promises practical speed for large $p$.

## 2. An all-height classification through period three

Return to $r=s=c_i=1$. Period one is impossible since $T(x,x)=(x,x+2)$. A period-two state would give both $x$ and $y$ equal to the same symmetric next value, also impossible.

For period three the equations are symmetric under all permutations of the three entries. Write them as $a\le b\le c$. If $a=b$, then $c=a+2$, and the next value from $(a,c)$ exceeds $a$ whether the gcd is one or two. If $a<b$ and $g=\gcd(a,b)\ge2$, write $a=gu,b=gv$ with $1\le u<v$. Then
$$
g+u+v\le g+2v-1
$$
need not be less than $gv$ when $g=2$. For $g\ge3$, $gv-(g+2v-1)=(g-2)(v-1)-1\ge0$; equality would force $b=c$, and then the value from $(b,c)$ exceeds $a$. As $b=c$ is impossible in all cases, for $g=2$, achieving $c>b$ requires $u=v-1$, whence $c=b+1$ and $(b,c)$ is coprime, impossible. Thus $g=1$ and $c=a+b+1$.

Put $h=\gcd(b,c)$ and $k=\gcd(a,c)$; they are coprime, both at least two, and $hk\mid c$. Interchanging $a,b$ if necessary, order $h\ge k$. The two remaining equations read
$$
(h-1)a-2b=h^2+1,\qquad (k-1)b-2a=k^2+1.
$$
Reducing the first modulo $k$ and the second modulo $h$ gives $k\mid h^2-1$ and $h\mid k^2-1$ since $c=a+b+1$. Hence $t=(h^2+k^2-1)/(hk)$ is integral. Solving the two equations gives
$$
d=hk-h-k-3>0,\qquad
da=(k-1)(h^2+1)+2(k^2+1),\qquad
c/(hk)=(h+k+t+1)/d .
$$
Positivity of $d$ follows from the identity for $da$. If $k=2$, $h\mid3$ contradicts $d>0$. Otherwise $t\le(h+k)/2$ and $c/(hk)\ge1$ yield
$$
(k-5/2)h\le (5/2)k+4,
$$
so $h\le23$ for $k\ge3$. The finite tests $3\le k\le h\le23$, $d>0$, $hk\mid h^2+k^2-1$, $d\mid h+k+t+1$ leave just $(4,3)$. These give $a=27,b=32,c=60$; direct substitution verifies both orientations.

## Scope and sources

* [OEIS A351871](https://oeis.org/A351871), Robert Gerbicz's September 2022 comment, asks about odd-start divergence and eventual cycling otherwise; the entry also raises finiteness of the **set of periods**. The [Left to Solve statement](https://lefttosolve.com/p/oeis-a351871) formalizes the parity dichotomy. Its [public research notes](https://lefttosolve.com/p/oeis-a351871/agent.txt) describe fixed-gcd matrices, one-exception searches, determinant methods for affine rays, and prior short odd-period exclusions. Here the gap estimate and symbolic argument control all gcds for each fixed period. No priority claim is intended.
* [A355898](https://oeis.org/A355898) is the specific seed $(1,1)$. The disproof listed in [Adamczewski, Appendix A, p.16](https://arxiv.org/pdf/2608.11941v2#page=16) concerns Kalogeropoulos's proposed identities for every $n\ge3775$, not the Gerbicz dichotomy or the fixed-period result.
* This is a classical proof with supplementary exact Python checks, not a Lean formalization. The large height bound does not establish return or escape for an arbitrary seed.
