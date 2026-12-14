# Which summands force the Pollard inequality on every aperiodic cut?

**2893.** In a finite abelian group, the exact hereditary condition is that **every three distinct elements affinely generate the group**. The usual truncated-sum inequality need not hold under this hypothesis: we identify and pay for its exceptions using aperiodicity of the cut. We apply the resulting test to a quotient by the actual stabilizer of a popular sumset. This proves the numerical bounds in [Grynkiewicz–Wang, Conjecture 2.2 and (2.43)][GW] under six sufficient conditions, including noncyclic quotients and inputs with incomplete fibers. No unrestricted numerical bound or general stabilizer assertion is claimed.

## 1. The fixed-cut criterion

Write $C_m$ for the cyclic group of order $m$. Let $Q$ be finite abelian of order $n\ge2$. Call $P\subseteq Q$ **thin** here if every coset of every proper subgroup meets $P$ in at most two points. Equivalently, for three distinct $x,y,z\in P$ the differences $y-x,z-x$ generate $Q$. A cut $\Gamma\subseteq Q$ is **aperiodic** if $\operatorname{Stab}_Q(\Gamma)=\{q:q+\Gamma=\Gamma\}=\{0\}$. In particular, it is neither empty nor full, and its complement is also aperiodic.

For $U,V\subseteq Q$ write $a=|U|,\ b=|V|,\ R(z)=r_{U,V}(z)=|\{(x,y)\in U\times V:x+y=z\}|$. Put
$$
 F_j=\sum_z\min(j,R(z)),\qquad D_j=j(a+b-j)-F_j,
$$
$$
 J_j(U,V;\Gamma)=\sum_{z\in\Gamma}(R(z)-j)-(a-j)(b-j).
$$
Then $J_j\le D_j$ for any cut: sum all the positive parts instead. Always $J_0\le0$. Call the integer test **legal** if
$$
 1\le j\le\min(a,b),\qquad a+b\le n+j.
$$

**Theorem 1.** A set $P$ is thin if and only if $J_j(U,V;\Gamma)\le0$ for **every** $U\subseteq P$, every $V\subseteq Q$, every legal $j$ and every aperiodic cut $\Gamma$.

For necessity, take a triple $U\subseteq P$ contained in $g+K$ with $K$ proper, $V=K,\ j=2$. This is legal. The cut formed by deleting one point of $g+K$ is aperiodic: a period must preserve the ambient coset and fix the deleted point. Its test value is $(|K|-1)-(|K|-2)=1$. This is a counterexample to a hereditary fixed-cut test, not to a popular-sumset conjecture.

We prove sufficiency next. For this proof call a thin $U$ **regular** if it does not contain two distinct full cosets of the same subgroup of order two. Regularity passes to subsets and to negatives.

### 1.1. Ordinary expansion and induction

For every regular $U$ of size $a\ge3$ and nonempty $V$,
$$
                      |U+V|\ge\min(n,a+b-1).                    \tag{1}
$$
If $U+V\ne Q$, let $K$ be its stabilizer, $k=|K|$, and $r$ the number of $K$-cosets meeting $U$. By [Kneser's theorem][K],
$$
                 |U+V|\ge |V+K|+|U+K|-k\ge b+k(r-1).
$$
For $k=1$ this suffices. Otherwise $r\ge2$ by thinness. For $k\ge3$ we have $a\le2r$ and $k(r-1)\ge2r-1$. For $k=2$, regularity gives $a\le r+1$, so $2(r-1)\ge a-1$. This proves (1).

For such $U$ we in fact have $D_j\le0$ at every legal level. Induct on $a\ge3$. The case $j=1$ is (1), and $j=a$ is immediate. If $j=a-1$, put $T=\{z:R(z)=a\}$. Then $T-U\subseteq V$, and $b\le n-1$ by legality. Applying (1) to $-U,T$ if $T\ne\varnothing$ gives $|T|\le b-a+1=b-j$; this also holds for empty $T$. Thus
$$
                   F_j=ab-|T|\ge j(a+b-j).
$$
These cases cover the base $a=3$.

Now $2\le j\le a-2$. Since $U-U$ generates $Q$ and $V$ is nonempty and proper, some translate $V'$ of $V$ satisfies $0<k=|W|<a$ for $W=U\cap V'$. Otherwise every translate contains all or none of $U$, making membership in $V$ invariant under every difference of points of $U$. The Dyson decomposition is
$$
 r_{U,V'}=r_{W,U\cup V'}+r_{U\setminus W,V'\setminus W}.
$$
Indeed split both inputs into $W$ and their respective remainders and use commutativity. Translation leaves $F_j$ unchanged.

If $k\ge j$, retain just the first convolution. Its sizes sum to $a+b$, and induction on $W$ applies (if $k=2$, then $j=k$ and the conclusion is immediate). If $k<j$, the first convolution is at most $k$ pointwise. Count it in full and the second one truncated at $j-k$. The latter test is legal: its sizes are $a-k,b-k$ and their sum is at most $n+j-k$. Also $a-k\ge3$, so induction gives
$$
 F_j\ge k(a+b-k)+(j-k)(a+b-j-k)=j(a+b-j).
$$
In particular no induction step relies on an unqualified expansion theorem for a pair.

### 1.2. Exceptions and their exact payment

If $a=1$ the test is immediate. For $a=2$ only $j=1$ needs discussion. The union of the two translates of $V$ has size at least $b+1$ unless the difference of the two elements preserves $V$. In that exception $D_1=1$, $R$ takes only the values $0,2$, and the maximizing cut $\{R>1\}$ has a nonzero period. Any aperiodic cut differs from it, losing at least one in $J_1$. In particular a pair whose difference generates $Q$ never gives a positive legal $D_1$, as $b<n$.

It remains to treat a thin $U$ containing two full cosets of a subgroup $K$ of order two. Here $Q$ has an index-two subgroup: doubling has nontrivial kernel, so $Q/2Q$ is a nonzero finite vector space over $\mathbb F_2$ and admits a nonzero linear functional. Its two fibers bound $a$ by four. Thus $U$ consists of exactly the two cosets. Their difference generates $Q/K$, since otherwise a proper subgroup coset would contain all four points. After translation and identification, $Q/K$ is cyclic of order $n/2$ and the coset indices are $0,1$.

Write $v_i\in\{0,1,2\}$ for the number of elements of $V$ above index $i$, with indices cyclic. Both output counts above $i$ equal $v_{i-1}+v_i$. Let $r_1,r_2$ count the singleton and full input cells of $V$. Level four is immediate.

* At $j=2$ we need $F_2\ge2(b+2)$. In fact
$$
                F_2=2b+2\sum_i\min(v_{i-1},2-v_i).
$$
If a two and a zero both occur, the sum along a forward path from a two to a zero is at least two by $\min(v_{i-1},2-v_i)\ge v_{i-1}-v_i$. Otherwise all entries are at most one or all are at least one; the sum is $b$ or $n-b$, respectively, each at least two by legality.
* At $j=1$ a full support of indices gives $F_1=n\ge b+3$. Otherwise the union of occupied indices and their shift gains at least one index, giving $F_1\ge2(r_1+r_2+1)=b+2+r_1$.
* At $j=3$, $b\le n-1$. If $r_2=0$ then $F_3=4b\ge3(b+1)$. Otherwise at most $r_2-1$ adjacent pairs of indices are both full, so $F_3\ge4b-2(r_2-1)=3b+2+r_1$.

Any positive deficit is therefore exactly one and occurs at level one or three with $r_1=0$. The counts are even, so there are no ties at that level. The unique maximizing cut is a union of $K$-cosets and every aperiodic cut loses at least one. This proves Theorem 1.

## 2. Six ways to pass the test

For a legal test and an aperiodic $\Gamma$, $J_j\le0$ if **any one** of the following holds:

* one of $U,V,U^c,V^c$ is thin;
* one of $\Gamma,\Gamma^c$ is thin and is not a two-point set whose difference fails to generate $Q$.

Here complements are in $Q$. For the input complements use
$$
 J_j(U,V;\Gamma)=J_{b-j}(U^c,V;\Gamma^c)
$$
from $r_{U^c,V}=b-R$, and symmetry. The new level is legal or zero since $b-j\le n-a$ and $n-a+b\le n+b-j$.

For the cut condition first take $\Gamma$ itself, $c=|\Gamma|$. Counting $x+y=z$ also as $x-z=-y$ gives
$$
                 J_j(U,V;\Gamma)=J_{a-j}(U,-\Gamma;-V).
$$
If $a-j>c$, at most $bc$ triples are counted, hence $J_j\le(b-j)(c-a+j)\le0$. If $n-c<j$, sum $R\ge a+b-n$ outside $\Gamma$ to get $J_j\le(j-(n-c))(a+b-n-j)\le0$. Otherwise the new level is legal or zero. A thin aperiodic $\Gamma$ cannot contain two full cosets of an order-two subgroup, since the index-two argument would then make it exactly their union. By §1 and the pair exclusion, $-\Gamma$ has the ordinary bound $D_{a-j}\le0$ for the transformed test at positive level; the new cut need not be aperiodic. The case of $\Gamma^c$ follows by the input-complement identity first.

The pair exclusion matters for arbitrary cuts. In $C_6$, take $U=V=\{0,2,4\}$, $j=2$, $\Gamma=\{0,2\}$. This cut is thin and aperiodic but $J_2=1$.

## 3. Numerical Kneser–Pollard theorem for a thin projection

Let $A,B$ be finite nonempty subsets of a **finite abelian** group $G$. Let $1\le t\le\min(|A|,|B|)$ be an integer, write $r=r_{A,B}$ and
$$
 S_j=A+_jB=\{z:r(z)\ge j\},\qquad
 D_t=t(|A|+|B|-t)-\sum_{j=1}^t|S_j|.
$$
The last sum equals $\sum_z\min(t,r(z))$. Assume $S_t$ nonempty and proper. Define
$$
 H=\operatorname{Stab}_G(S_t),\quad h=|H|,\quad t=sh+u,\quad s\ge0,\quad 1\le u\le h,
$$
$$
 \pi:G\to Q=G/H,\qquad n=|Q|\ge2,\qquad \Gamma=\pi S_t .
$$
Thus $S_t=\pi^{-1}(\Gamma)$, and $\Gamma$ is aperiodic: any period lifts to a period of $S_t$, necessarily in $H$.

**Theorem 2.** Suppose either

1. at least one of $\pi A,\ \pi B,\ \pi(G\setminus A),\ \pi(G\setminus B)$ is thin in $Q$, or
2. at least one of $\Gamma,\ Q\setminus\Gamma$ is thin and not a pair with nongenerating difference.

The projections of physical complements in the first condition include **all nonfull fibers**, not just empty fibers. Then
$$
                            D_t\le u(h-u).                         \tag{2}
$$
If $D_t>0$, necessarily $u<h$ and no input fiber has size exactly $u$. In each input discard all points in fibers of size less than $u$, obtaining $A',B'$ with projections $X,Y$, respectively. Put
$$
 \ell=|A\setminus A'|+|B\setminus B'|,\quad
 \rho=|(A'+H)\setminus A'|+|(B'+H)\setminus B'|.
$$
Then
$$
 \ell<u,\qquad \rho<h-u,\qquad D_t\le(u-\ell)(h-u-\rho),           \tag{3}
$$
$$
 A'+B'=A'+_uB'=S_u=\pi^{-1}(X+Y),\qquad
 S_t=\pi^{-1}(X+_{s+1}Y).                                        \tag{4}
$$
There is no $z$ with $r(z)=t$. Positive equality in (2) requires both inputs to be unions of full $H$-cosets. For full cosets with $u<h$, equality holds precisely when both quotient tests $J_s(\pi A,\pi B;\Gamma),J_{s+1}(\pi A,\pi B;\Gamma)$ vanish.

In (4) the top quotient cut remains exactly $\Gamma$, hence aperiodic. The lower cut $X+Y$ need **not** be aperiodic: $\operatorname{Stab}_G(S_u)=H$ holds exactly when it is. This distinction is material to the [stabilizer issue][counter].

### 3.1. Keeping the cut and the initial face fixed

Write $\theta=t/h=s+v$ with $v=u/h\in(0,1]$. Start with
$$
 f_i=|A\cap\pi^{-1}(i)|/h,\qquad g_i=|B\cap\pi^{-1}(i)|/h.
$$
Allow arbitrary real entries in $[0,1]$ **with all initial zero and one entries fixed**. Write $a=\sum f_i,\ b=\sum g_i$, and impose
$$
                 a,b\ge\theta,\qquad a+b\le n+\theta .
$$
These hold initially: any target outside $S_t$ has fewer than $t$ representations but at least $|A|+|B|-|G|$. Define
$$
 J_\theta(f,g)=\sum_{i+j\in\Gamma}f_i g_j
                      -(a-\theta)(b-\theta)-\theta|\Gamma| .       \tag{5}
$$
Keep $\Gamma$ fixed. Initially $J_\theta=D_t/h^2$, since the excess over truncation is $\sum_{z\in S_t}(r(z)-t)$ and every pair contributing to that excess count lies over $\Gamma$.

On $a=\theta$ or $b=\theta$, (5) is nonpositive since every convolution entry is at most $\min(a,b)$. On $a+b=n+\theta$, every entry is at least $\theta$ by $(1-f)*(1-g)\ge0$; again (5) is nonpositive by
$$
 J_\theta=\theta(a+b-\theta-|\Gamma|)-\sum_{z\notin\Gamma}(f*g)(z).
$$

At binary inputs $1_U,1_V$ on this face, $U\subseteq\pi A$ and $U^c\subseteq\pi(G\setminus A)$, and similarly for $V$. Thus the same sufficient test from §2 holds, since thinness is hereditary for the four input conditions and the cut is unchanged for the other two. If $J_\theta>0$, the size constraints are strict, so $a,b\ge s+1$ and $a+b\le n+s$. The levels $s,s+1$ are legal or zero. Quadratic interpolation gives
$$
             J_\theta=v(1-v)+(1-v)J_s+vJ_{s+1}.                  \tag{6}
$$
Both integer tests are nonpositive. Hence positivity forces $v<1$, and also $J_s=J_{s+1}=0$ since even one negative integer would consume the margin. Every positive binary value is exactly $v(1-v)$. This proves the stated full-coset criterion.

### 3.2. Purification

At **any** positive real input on this constrained face, move a fractional entry toward zero or one in a direction not decreasing (5). It is affine in that entry and the size boundaries cannot be reached at positive values. Repeat to reach a binary pair along a continuous positive path. Thus $v<1$ and $J_\theta\le v(1-v)$ at all positive inputs. This proves (2).

First purify $g$ to $1_Y$, then $f$ to $1_X$. At the binary endpoint the coefficient of a movable $f_i$ in (5) equals
$$
                     \theta-|\{j\in Y:i+j\notin\Gamma\}|.
$$
It is at least $v$ for $i\in X$, at most $-(1-v)$ otherwise: its fractional part is $v$, and a wrong sign would allow a small feasible move above the maximum, since the size constraints are strict. The analogous statement holds for movable $g_j$. The initially fixed entries contribute no errors. Comparing $J_\theta(f,1_Y)>0$ with the maximum gives
$$
 vR_A+(1-v)L_A<v(1-v),\quad
 R_A=\sum_{i\in X}(1-f_i),\quad L_A=\sum_{i\notin X} f_i .       \tag{7}
$$
Thus $R_A<1-v,\ L_A<v$: all entries of $f$ on $X$ exceed $v$, and all others are less. Reversing the order shows no $g_j$ can equal $v$ either.

This applies to **every** positive real input on the same face. No entry can cross $v$ along either positive path, so both orders lead to the same $X=\{i:f_i>v\},\,Y=\{j:g_j>v\}$. We have (7) and its counterpart for $R_B,L_B$ simultaneously.

Write $R_*=R_A+R_B,\ L_*=L_A+L_B$. On expanding (5) from that binary endpoint, the mixed term is
$$
 -\sum_{i+j\notin\Gamma}(f_i-1_X(i))(g_j-1_Y(j))\le R_A L_B+L_A R_B.
$$
Using the linear coefficients above gives
$$
 0<J_\theta\le v(1-v)-vR_*-(1-v)L_*+R_A L_B+L_A R_B .
$$
The last two terms together are at most $(1-v)L_*$ and also at most $vR_*$ by (7) and its counterpart. These two bounds give $R_*<1-v,\ L_*<v$, respectively. Bounding instead by $R_*L_*$ yields $J_\theta\le(v-L_*)(1-v-R_*)$. For the initial inputs $hR_*=\rho,\ hL_*=\ell$, proving (3) and the necessity of full fibers for positive equality in (2).

For a target over $z\in Q$, filling the retained fibers gives precisely $h\,r_{X,Y}(z)$ representations. Each hole destroys at most one pair for this target, and each discarded point can account for at most one additional pair. Thus the retained count is at least $h\,r_{X,Y}(z)-\rho$, and the original count is at most $h\,r_{X,Y}(z)+\ell$. These bounds are strictly above and below $t$, respectively, on $r_{X,Y}(z)\ge s+1$ and $r_{X,Y}(z)\le s$. At the lower level, the retained count exceeds $u$ on $X+Y$ and the original count is below $u$ off it. This proves (4) and the strict gap, without requiring any intermediate rounded pair to have the original high cut as its own level set.

## 4. Noncyclic sharp example

Take $Q=C_2^2,\ G=Q\times C_4$, $q_*\ne0$ in $Q$, $X=Q\setminus\{q_*\}$ and $C=X\times C_4$. Let
$$
           A=C\setminus\{(0,0)\},\qquad B=C\cup\{(q_*,0)\},\qquad t=10.
$$
All subsets of $Q$ are thin, but neither projected summand has the generating-difference property. Counts for $C,C$ are twelve above zero and eight elsewhere. For $A,B$ they are eleven above zero and between seven and nine elsewhere. Thus $S_{10}=\{0\}\times C_4=H$, $h=4$, $u=2$, $S_2=G$. We obtain
$$
      D_{10}=4(11-10)-(11-10)(13-10)=1=(2-1)(4-2-1),
$$
attaining (3) with both a hole and a discarded point. Here $\pi A+\pi B$ and $\pi B-\Gamma$ equal $Q$, while $\pi A-\Gamma$ contains a full two-point coset.

## 5. Context and reproduction

Pollard's [1975 extension][Pol], stated in [Grynkiewicz, Theorem C][Gr], uses pairwise generating differences in a cyclic group. That assumption implies thinness; even adding one arbitrary point preserves thinness. Our hereditary criterion concerns **aperiodic fixed cuts**, not an unqualified strengthening of Pollard's truncation inequality. The [Dyson transform][Dy] and [Kneser's theorem][K] are classical. The fixed-cut purification is included in full to make clear why the binary exceptions do not propagate to the numerical assertion. Sources checked 2026-12-14; no priority claim.

Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). These diagnostics are not used in the proof. For all abelian groups of orders two through nine, they enumerate legal binary input and level tests, checking all aperiodic cuts when $D_j>0$ and using $J_j\le D_j$ otherwise. The additional integer-fiber diagnostics enumerate density vectors in the stated small examples up to independent translations and swapping. There the cut consists of all quotient entries whose averaged count reaches the threshold, and only aperiodic cuts passing one of the six conditions are tested. The final noncyclic example is checked on actual points.

[GW]: https://arxiv.org/pdf/2601.17922v1#page=23
[K]: https://arxiv.org/pdf/2601.17922v1#page=2
[Gr]: https://arxiv.org/pdf/0803.2601#page=2
[Dy]: https://arxiv.org/pdf/0803.2601#page=9
[Pol]: https://doi.org/10.1112/jlms/s2-11.2.147
[counter]: https://github.com/blakestone-x/math/blob/3856b08d2c32d80afc6410f1dc3a5649f9f39d1c/Kneser-Pollard/stabilizer-counterexample-2828/theorem.md
