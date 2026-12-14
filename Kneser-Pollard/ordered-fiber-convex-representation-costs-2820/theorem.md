# Convex representation costs under a fiber cap: powers, entropy and equality

**2820.** Fix a homomorphism $\pi:G\to L$ from an abelian group into a translation-invariant totally ordered abelian group. Let $A,B\subseteq G$ be finite nonempty sets with $r=|A|\le s=|B|$. Assume that each fiber contains at most $M$ elements of each set separately, $M$ a positive integer. Put
$$
 v_z=|\{(a,b)\in A\times B:a+b=z\}|,\qquad
 E_\varphi=\sum_z\varphi(v_z)
$$
for a real function on $\{0,\ldots,r\}$ with $\varphi(0)=0$. All conclusions hold for differences by negating $B$. When $r=1$ we just have $E_\varphi=s\varphi(1)$; assume $r\ge2$ below.

## 1. Main result

Define the discrete curvature $w_j=\varphi(j+1)-2\varphi(j)+\varphi(j-1)$ and its symmetrization $c_j=(w_j+w_{r-j})/2$ for $1\le j<r$. Assume
$$
 w_j\ge0,\qquad
 \eta:=\tfrac12\left(c_1+c_{r-1}
               -\sum_{j=1}^{r-2}|c_{j+1}-c_j|\right)\ge0.        \tag{1}
$$
For example, any nonnegative monotone curvature suffices: taking the average with its reversal cannot increase total variation and preserves the sum of the endpoints. This includes every power $\varphi(v)=v^p$ with real $p>1$, and $\varphi(v)=v\log v$ with $0\log0=0$. Indeed the second derivatives $p(p-1)v^{p-2}$ and $1/v$ on the positive axis are monotone. The second differences are triangularly weighted integrals of these derivatives over $[j-1,j+1]$, with weight $1-|v-j|$; at zero this follows by integration by parts since $v\varphi'(v)\to0$. The weights make these integrals finite.

**Theorem.** If $M\mid r$, then
$$
 E_\varphi\ \le\ (s-r+M)\varphi(r)
                   +2M\sum_{j=1}^{r/M-1}\varphi(jM).             \tag{2}
$$
In fact, writing $m_i$ for the sizes of the nonempty fibers of $A$, the right side minus the left side is at least
$$
                 \frac{\eta}{6}\sum_i (M-m_i)(M m_i+1).          \tag{3}
$$
If all $w_j>0$, equality in (2) has precisely the following description. There is a subgroup $H\le\ker\pi$ of order $M$ such that $A$ and $B$ are unions of $r/M$ and $s/M$ cosets of $H$, with distinct images within each union. When $r>M$ the cosets must be progressions with a common step: for some $a,b,d\in G$ with $\pi(d)>0$,
$$
 A=\bigcup_{i=0}^{r/M-1}(a+i d+H),\qquad
 B=\bigcup_{j=0}^{s/M-1}(b+j d+H).
$$
When $r=M$ there is no progression requirement. In particular the bound is sharp at the matching divisibilities in groups admitting the stated examples.

For independent uniform random elements of $A$ and $B$, the law of the sum has masses $v_z/(rs)$. Thus these examples simultaneously minimize Shannon entropy and every Rényi entropy of order $p>1$ among the inputs with the same sizes and cap, whenever the examples exist. These consequences follow from the costs $v\log v$ and $v^p$, respectively. There is **no** assertion of full majorization; §5 gives a counterexample to that stronger conclusion.

## 2. An envelope without divisibility

For a composition $\mathcal C$ of $r$ with parts at most $M$, concatenate the blocks
$$
     d_m(k)=k(m-k)/m,\qquad 1\le k\le m ,
$$
one per part $m$ in order. Write $d_{\mathcal C}(j)$ for the resulting entries at $1\le j<r$, omitting only the terminal zero. Reversal of the composition reverses this shorter vector, because $d_m(k)=d_m(m-k)$ and all the joins are zero.

Put $R=(h,M,\ldots,M)$ with $\lfloor r/M\rfloor$ full parts and the remainder $h=r\bmod M$ omitted when zero. Put $L_0=\operatorname{rev} R$. Write $c=\alpha+\beta$ where
$$
 \alpha_j=\sum_{i<j}(c_{i+1}-c_i)_+,\qquad \beta_j=c_j-\alpha_j .
$$
Here $\alpha$ is nonnegative nondecreasing, $\beta$ nonincreasing and $\beta_{r-1}=\eta\ge0$. We will prove the following bound, also for $M\nmid r$:
$$
 E_\varphi\le
 rs(\varphi(r)-\varphi(r-1))-\sum_{j=1}^{r-1} w_j j(r+s-j)
       +M(\alpha\cdot d_R+\beta\cdot d_{L_0}).                    \tag{4}
$$
We do not claim optimality for every nondivisible input. Under strictly positive curvature equality in (4) is possible only in the divisible cases described above.

For $1\le j<r$ put $D_j=j(r+s-j)-\sum_z\min(j,v_z)$. With $\mathcal C$ the actual ordered row-fiber sizes, [2790, §2, (3)–(4)][two] gives
$$
                    D_j\le M d_{\mathcal C}(j).                  \tag{5}
$$
More precisely, retain the first $j$ rows and last $j$ columns in the sum matrix ordered by $\pi$. A label repeated more than $j$ times in that union occurs on both the northwest and southeast sides of the cuts, forcing equal images in the two rows and likewise in the columns. So if either cut falls between fibers there is no excess. Otherwise, let the split row and column sizes be $m,n$, with $k,l$ entries before the respective cuts. Removing the smaller of the two corner products controls the excess simultaneously for all labels, giving
$$
 D_j\le\min\{kl,(m-k)(n-l)\}\le n\,k(m-k)/m.
$$
The last inequality compares the two affine functions at their intersection as $l$ varies. Reversing both orders gives (5) with $d_{\mathcal C}(r-j)$, hence
$$
 D_j\le M e_j,\qquad e_j=\min\{d_{\mathcal C}(j),d_{\mathcal C}(r-j)\}.
$$
Since $e$ is symmetric and $w,c$ nonnegative,
$$
 \sum_j w_j D_j\ \le\ M w\cdot e= M c\cdot e
       \ \le\ M(\alpha\cdot d_{\mathcal C}+\beta\cdot d_{\mathcal C}).
                                                                    \tag{6}
$$
The scalar identity
$$
 \varphi(v)=v(\varphi(r)-\varphi(r-1))-
                   \sum_{j=1}^{r-1}w_j\min(j,v)\qquad(0\le v\le r)
$$
follows by taking successive differences and using $\varphi(0)=0$. Thus (4) will follow from the block inequalities below.

## 3. Packing the cuts

For nonnegative nondecreasing weights the maximum of the weighted sum of the block vector occurs at $R$. For nonnegative nonincreasing weights it occurs at $L_0$ by reversal. Here are the details for increasing weights, allowing equality.

**Sort.** Exchange neighboring parts $m,n$ with $m\ge n$ to $n,m$. No prefix sum increases, and the total stays the same. For a prefix length $j\le n$ within this pair this follows from $d_m(k)\ge d_n(k)$ for $1\le k\le n$. At $n\le j\le m$ the old minus new prefix is
$$
            \sum_{k=j-n+1}^j d_m(k)-\sum_{k=1}^n d_n(k).
$$
The first sum is a concave quadratic in the window position, so it is at least the lesser endpoint value. The first window suffices by the termwise comparison; the last window corresponds by reflection to indices $0,\ldots,n-1$ with $d_m(0)=0$, and suffices by the same comparison. For $j\ge m$ compare the tails instead, of length at most $n$, likewise reflected to indices starting at zero: the old tail in the $n$ block is no larger than the new tail in the $m$ block. This proves the prefix claim. Summation by parts now shows the weighted sum cannot decrease.

**Pack.** After sorting, if two neighboring parts have $1\le m\le n<M$, change them to $m-1,n+1$ and drop a zero part. At the first $m-1$ positions, when $m>1$, the losses are $k^2/[m(m-1)]$ for $1\le k<m$, of sum $(2m-1)/6$; when $m=1$ there is no loss. At the remaining positions, measured from the right with last position zero, the gains are $j^2/[n(n+1)]$ for $0\le j\le n$, of sum $(2n+1)/6$. This includes the old join, now in the second block. All gains occur later and have larger total, so the weighted sum cannot decrease. The omitted final zero changes none of these comparisons. Sort again and repeat. Every transfer strictly increases the sum of squared part sizes, so the process stops with at most one nonfull part, first in order. This proves the claimed maxima and (4).

## 4. The divisible formula, deficit and equality

For $M\mid r$, the two packed block vectors coincide and are symmetric. In (4) their weighted contribution is $M w\cdot d_R$. To evaluate it, first take $s=r$ and use as a model two identical progressions of $r/M$ full cosets of size $M$ in $\mathbb Z\times C_M$, projecting to the first coordinate. For each $j=kM+l$, $0\le l<M$, the model has $D_j=l(M-l)=M d_R(j)$. Indeed each of the $M$ elements at an index sum of multiplicity $v$ has multiplicity $Mv$. Thus its truncation total is linear between consecutive multiples of $M$, and at a multiple $kM$ equals $M^2 k(2r/M-k)$ by the increasing and decreasing progression counts. The gap from $j(2r-j)$ is exactly $l(M-l)$. Hence the model realizes (4), giving (2) at $s=r$ by its triangular multiplicities. The slope of (4) in $s$ is $\varphi(r)$ by the scalar identity at $v=r$, giving (2) for every $s$. For general $s$ divisible by $M$, the stated examples attain (2) by the same count with a plateau of $s/M-r/M+1$ index sums of top multiplicity $r/M$; this includes $r=M$ with arbitrary distinct column images.

For (3), note that $w_j\ge\eta$ need not hold. Subtract the constant directly from the **symmetrized** $c$ in (6): $c-\eta$ has a decomposition into the nonnegative monotone weights $\alpha,\beta-\eta$. The difference between the packed upper bound and the actual weighted correction is therefore at least
$$
 M\eta\sum_j(d_R(j)-d_{\mathcal C}(j))
   =\frac{\eta}{6}\left(r(M^2-1)-M\sum_i(m_i^2-1)\right).
$$
Here $\sum_{k=1}^m d_m(k)=(m^2-1)/6$. Expanding gives (3).

Now let $w_j>0$ throughout, without assuming $\eta>0$, and suppose (4) is attained. Equality in (6) and $c_j>0$ force $e_j=d_{\mathcal C}(j)$, so the vector is symmetric and all $D_j=M d_{\mathcal C}(j)$. If $M=1$, (5) is tight with zero excess at every cut. If $M>1$, some row block must have size at least two: otherwise the correction would be zero, whereas $\beta_1=c_1>0$ and $d_{L_0}(1)>0$. An interior cut of such a block has positive excess and requires a full column block of size $M$ by the sharper form of (5).

Let the first and last row sizes be $m_1,m_k$. Symmetry gives $m_1=m_k$ because $(m-1)/m$ is strictly increasing in $m$. At cut one, the column split has only one entry after the cut, so $D_1\le m_1-1$ (also true for an unsplit cut). Thus $D_1=M(m_1-1)/m_1$ forces $m_1=1$ or $M$.

In the array of fiber sums take the path across the first row to a full column block, down that column through all $k$ row blocks and across the last row to the end. The projected sums on this path strictly increase. Each cell contains at least as many actual sums as the larger of its row and column sizes, by translation. Consequently
$$
                r+s-1-D_1=|A+B|\ge s-M+kM .
$$
If $m_1=m_k=1$, then $k\ge2$ since $r\ge2$, and $kM-r\ge2(M-1)\ge M$, a contradiction. Thus $m_1=M$, $D_1=M-1$ and $r\ge kM$, forcing all row sizes to be $M$.

In both cases ($M=1$ and $M>1$), every row is full and every cut tight in (5). Hence the same input attains the uniform quadratic bound of [2790, (1)][two] by the scalar identity for $\varphi(v)=v^2$. The equality classification of [2790, §3][two] gives exactly the stated cosets and step, including $M\mid s$. This proves necessity, also ruling out equality in (4) in nondivisible cases. For non-strict curvature the inequalities still hold; the classification just proved need not hold (for example for linear costs).

## 5. Why not all convex costs?

In $G=\mathbb Z\times C_6$ project to $\mathbb Z$, take $r=s=6$, $M=3$, and
$$
                     \varphi(v)=v^2+20(v-3)_+ .
$$
Its curvature $(2,2,22,2,2)$ is positive but violates (1). Taking $A=B$ to be two consecutive full cosets of the subgroup of order three gives cost $342$, the proposed right side of (2). Taking three consecutive full cosets of the subgroup of order two instead obeys the same cap and gives $352$. Thus even strict convexity alone cannot justify (2).

For context, full majorization is classical for indicator convolutions on the integers; see [Madiman, Wang and Woo, Corollary 1.5][mww]. Here the quotient is ordered but its kernel need not be trivial; (5) comes from the summand-fiber truncation argument of [2790][two]. The quadratic cost was handled there, and [2811][cube] uses a cubic estimate in a separate frame problem. This note treats the above range of curvatures, including all real powers above one. A literature search on 2026-12-14 is not a priority claim.

**Reproduction.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The checks use integer-scaled block vectors and direct finite convolutions, not floating point or an assumption that the small cases prove the theorem.

[two]: https://github.com/blakestone-x/math/blob/26b762606e5462cfc5bf2e42218831f236ac7585/Erdos-132-convex-lattice/ordered-fiber-angular-energy-2790/theorem.md
[cube]: https://github.com/blakestone-x/math/blob/520337a5bbd78ee9fbe321bfc34c9e339965ef4e/Erdos-132-convex-lattice/two-frame-projections-2811/theorem.md
[mww]: https://arxiv.org/pdf/1712.00913#page=3
