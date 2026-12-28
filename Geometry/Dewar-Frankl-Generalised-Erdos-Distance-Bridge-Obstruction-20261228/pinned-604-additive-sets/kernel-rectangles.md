# An entropy bound on rectangles for the split-prime kernel

**28 December 2026 · Proposed proof for independent review**

[Plane guide](README.md) · [Popular powers](popular-powers.md) · [Moving cosets](../pin-couplings/prime-square.md) · [All powers](../pin-couplings/all-powers.md) · [Checks](check_kernel_rectangles.py) · [Output](kernel-rectangles-results.txt)

## 1. More unrelated affine grids

Put $\ell_1=\log(2n)$ and $\ell_{i+1}=\log(2\ell_i)$ for $i=1,2$. We propose the following strengthening of [Popular powers](popular-powers.md) (PP). For each $0<\delta<1$ there is $c_\delta>0$ such that if $[M]=\{0,\ldots,M-1\}$,
$$
 P\subseteq\bigcup_{j=1}^m (a_j+A_j[M]^2),\qquad
 n=|P|\ge\max(2,\delta m M^2),\qquad
 \log m\le c_\delta\frac{\sqrt{\ell_1\ell_2}}{\ell_3^{1/4}},
                                                                         \tag{1}
$$
for arbitrary real vectors $a_j$ and invertible real matrices $A_j$, then
$$
              \sum_{x\in P}D_x(P)\gg_\delta n^2/\sqrt{\log(2n)} .         \tag{2}
$$
Here $D_x(P)$ counts distinct positive distances from $x$ to $P$. The improvement factor in the bound for $\log m$ is of order $(\ell_2/\ell_3)^{1/4}$.

PP removes pairs of tiles sharing a residual prime. Its pointwise kernel estimate pays the maximal weight of one pair. Each removed set for a given prime is a rectangle, even after restricting to a success rectangle. We bound its **average** kernel weight using the relative entropies of the two restrictions. The bound in §2 does not depend on label heights, the number of tests or the number of digits at any test. We then apply it in §3 using PP and its dependencies as proposed proofs.

## 2. A rectangle estimate

Use a finite probability space of tiles with law $\mu$ and any successive reveals on it, for instance the label histories of PP §3. Two tiles start independent. At a specified subset of levels, indexed by distinct primes $p$, multiply by nonnegative factors $K_p$ depending on the two histories through that level. All other levels use factor one. Write $\mathcal K$ for the product. Assume the following bounds with fixed constants.

* $K_p\le(1-1/p)^{-1}$. For every two preceding histories of positive probability let $f,g$ denote the respective next-symbol laws. Every row under $g$ and column under $f$ has mean at most one, and mean of $|K_p-1|$ at most $C/p$.
* The indexing primes satisfy $\prod_{p\le t}(1-1/p)^{-1}\le C\sqrt{\log(2t)}$ for $t\ge2$, taking only the levels in question.

These hypotheses hold for PP. Indeed [Moving cosets §3](../pin-couplings/prime-square.md) and [All powers §2](../pin-couplings/all-powers.md) give the row and column bounds for test 1 with clipping, including factor one where it is unused. The absolute estimate also follows directly since $K_p$ differs below one by $O(1/p)$ except on an exclusion of conditional probability $O(1/p)$ in every row and column. Both the original and the modified test 2 have normalized **label** factor one. The primes are split and above $Y\ge\max(H,\Delta^a)$, so the second bound follows from the [uniform split-prime estimate](rank-two.md#uniform-split-prime-estimate), with dependence on fixed $a$ allowed. The symbol laws are the original ones throughout.

**Lemma.** For any events $A,B$ of positive probability on the tile space put
$$
                       J=2+\log\frac1{\mu(A)\mu(B)}.
$$
Then
$$
          \int_{A\times B}\mathcal K\,d\mu^2
                      \ll_C\mu(A)\mu(B)\sqrt{\log J}.                     \tag{3}
$$
The events may distinguish tiles that have identical complete labels.

### Cost of changing the next-symbol laws

Use independent laws $\mu_A,\mu_B$ conditioned on $A,B$ respectively, and write $\mathbb E'$ for expectation in this product. Given the two preceding histories let $f',g'$ be the new next-symbol laws, and $u_p,v_p$ their total variation distances from $f,g$ respectively. Thus $u_p$ depends only on the first history and $v_p$ only on the second. We have
$$
 \mathbb E'[K_p-1\mid\text{preceding histories}]\le (C+2)(u_p+v_p)/p           \tag{4}
$$
Indeed the mean of $K_p-1$ under $f\otimes g$ is nonpositive. Restrict both product measures to the common submeasure $\min(f,f')\otimes\min(g,g')$, with minima taken entrywise. In passing to this submeasure from $f\otimes g$ we lose absolute integral at most $C(u_p+v_p)/p$ by the column and row bounds. The remaining part of $f'\otimes g'$ has mass at most $u_p+v_p$ and $K_p-1\le 2/p$ there.

By the chain rule for relative entropy and Pinsker's inequality, with natural logarithms,
$$
                 \sum_p\mathbb E'(u_p^2+v_p^2)\le (J-2)/2 .              \tag{5}
$$
Indeed the complete relative entropies of the two conditioned laws with respect to $\mu$ are $\log(1/\mu(A))$ and $\log(1/\mu(B))$. Reveal the tile itself last if necessary, and drop the nonnegative contributions of levels without factors.

### Controlling earlier products

We prove (3) by induction on the number of prime factors, with bound $B_0\sqrt{\log J}$ for the conditional average, where $B_0$ is a large constant depending only on $C$. The empty product satisfies this. The inductive statement uses all events in the same space, even events depending on symbols beyond the factors being counted.

Let $P_0=C_0 J^3$, with $C_0\ge2$ to be chosen. First use only the factors with $p>P_0$, in the original reveal order. Let $L_p$ denote the product of such factors preceding $p$. With $m_t=\mu_A(u_p>t)>0$, apply the induction hypothesis to $A\cap\{u_p>t\}$ and $B$. It gives
$$
 \mathbb E'[L_p\,1_{u_p>t}]
    \le B_0 m_t\sqrt{\log(J+\log(1/m_t))}
    \ll B_0\sqrt{\log J}\sqrt{m_t}.
$$
For the last inequality use $m\log(J+\log(1/m))\ll\log J$ for $0<m\le1$, $J\ge2$. The zero-mass case contributes nothing. Integrating over $0<t<1$ and using Cauchy–Schwarz gives
$$
          \mathbb E'[L_p u_p]\ll B_0\sqrt{\log J}\,(\mathbb E' u_p^2)^{1/4}.
$$
The same bound holds with $v_p$. Telescope the large-prime product, then use (4), Hölder with exponents $4,4/3$, and (5). This gives
$$
 \begin{aligned}
      \mathbb E'\prod_{p>P_0} K_p
       &= 1+\sum_{p>P_0}\mathbb E'[L_p(K_p-1)]\\
       &\le 1+O_C\left(B_0\sqrt{\log J}\,J^{1/4}
                               \left(\sum_{p>P_0}p^{-4/3}\right)^{3/4}\right)\\
       &\le 1+C' B_0\sqrt{\log J}\,(J/P_0)^{1/4}.
 \end{aligned}
$$
Pay $C\sqrt{\log(2P_0)}$ pointwise for the smaller primes. Take $C_0$ sufficiently large that
$$
                CC'\sqrt{\log(2C_0J^3)}\,C_0^{-1/4}J^{-1/2}\le1/2
$$
uniformly for $J\ge2$. Then take $B_0$ large enough that $C\sqrt{\log(2C_0J^3)}\le (B_0/2)\sqrt{\log J}$ throughout this range. This proves (3). We never recompute any factor after removing the other levels.

The square root in (3) is sharp under these hypotheses. Use independent uniform digits at $p\equiv1\pmod4$ through $T$ and $K_p=1_{x_p\ne y_p}/(1-1/p)$. Restrict the first input to all zeros and the second to all ones. Then $J\ll T$ by Chebyshev, while the conditional product is $\asymp\sqrt{\log T}$ by Mertens' theorem for arithmetic progressions.

## 3. Application to the affine grids

Assume a failing sequence as in PP §2 by sending both constants to zero. With $L=\log M$ and $h=\log(2m)$ this gives $\log n\sim 2L$ and
$$
                 h=o\left(\frac{\sqrt{L\log L}}{(\log\log L)^{1/4}}\right).
                                                                         \tag{6}
$$
In particular $m=M^{o(1)}$. Apply PP §2 through the choice of clearing integers $l_j$, with $\log l_j\ll h$. The step and shift reductions still apply since they only need $m=M^{o(1)}$ here. In particular $\log\Delta=O(h)$ and the individual shifts have log height $O_\delta(L^3)$.

### Clearing and residual supports

Take $\tau=1/32$ and $\alpha=C_1 h/L$ with $C_1$ sufficiently large. For $p\le\sqrt L$ the maximum power occurring in the $l_j$ has log cost $O(h)$, even when attained on only one piece. The total for these small primes is $O(h\sqrt L/\log L)=o(L)$ by (6). For the remaining primes take layers attained on at least a fraction $\alpha$ of the retained pieces as in PP. Their total cost is $O(h/\alpha)$. Thus the common integer $D$ has $\log D\le\tau L$. With $r_j=l_j/\gcd(D,l_j)$ and $E_j$ the prime support of $r_j$, we obtain
$$
     d_*:=\max_j |E_j|\ll h/\log L,\qquad
     \max_j\sum_{p\in E_j}1/p\ll h/(\sqrt L\log L)=o(1).
                                                                         \tag{7}
$$
Each prime of a residual support is larger than $\sqrt L$, and the first layer beyond $D$ occurs on fewer than a fraction $\alpha$ of original retained pieces.

Tile with $N=\lfloor M^{1-2\tau}\rfloor$ as in PP. The pullback index bound is $O(\exp(O(h))DN)=o(M)$, so the number of retained tiles per retained piece stays comparable to $M^2/N^2$. The new piece count is $O(mM^{4\tau})\le N^{1/2}$ eventually. The steps $r_j D A_0$ in field coordinates and their inverses have polynomial height in $N$, and the tile origins still have log height $O_\delta(L^3)$. Use $\mu$ uniform on tiles. For the sets $F_p$ of tiles whose parent has $p\in E_j$ we have
$$
     \mu(F_p)\ll_\delta\alpha,\qquad
     \sum_p1_{F_p}\le d_*,\qquad
     \alpha d_*\ll h^2/(L\log L)=o((\log\log L)^{-1/2}).                  \tag{8}
$$
Use the label kernel $\mathcal K$ of PP §3. The first part of that section through PP (5) still works by (7), since the extra exclusions at step primes cost $o(1)$ per allowed pair. All tests, including the choices of exceptional scales, use the unrestricted label law.

### Removing disallowed pairs

Let $S,T$ be tile sets with $s=\mu(S)\le t=\mu(T)$ and $s\ge L^{-1}$. We claim
$$
 \int_{S\times T}1_{\{\text{disallowed}\}}\mathcal K\,d\mu^2=o(s).         \tag{9}
$$
The bound is uniform for each fixed choice of the proof parameters and also holds with the two sets interchanged. Indeed disallowed pairs lie in the union of $F_p\times F_p$. Put $a_p=\mu(S\cap F_p)$, $b_p=\mu(T\cap F_p)$. If both masses are at least $L^{-10}$, use (3) on their rectangle. The sum of these bounds is
$$
        \ll \sqrt{\log\log L}\sum_p a_p b_p
        \ll_\delta \sqrt{\log\log L}\,\alpha d_* s=o(s).
$$
If the smaller mass $u$ is below $L^{-10}$, (3) bounds the contribution by $O(\sqrt{u}\max(a_p,b_p))$, since $u\sqrt{\log(2+2\log(1/u))}\ll\sqrt u$. Thus these terms total $O(L^{-5}d_*)=o(s)$. This proves (9) with no pointwise assertion for an individual row.

Use (9) in place of PP (6). To verify its scope, keep the same eligible balls of mass at least the small fixed $b_0$ from PP. At any witnessing interval $R$, the bound on the individual heights still yields $R^{0.66}\log R\ll_\delta L^3$ by [Translated squares §4](translated-squares.md). Thus $R^{-0.04}\ge L^{-1}$ eventually.

* In the interval case, at each chosen exceptional prime the cut rectangle or the rectangle of far pins and arbitrary endpoints in the ball has smaller mass $s\ge R^{-0.04}$ and larger mass $t\ge b_0/2$. Its unrestricted kernel mass is at least $3st/4$ as in PP. By (9) at least $st/2$ remains. The far event uses either history and is symmetric, so orienting by multiplicity still retains at least half its mass. At later scales the balls used for the prefix argument contain the original witnessing ball and hence remain eligible.
* In the fixed case apply (9) to the whole space on both sides after making the six-cycle selection with the original kernel. The selected mass drops by $o(1)$. For the selected center, all ineligible balls are nested with union of mass at most $b_0$. Removing pairs with both labels in such a ball costs at most $b_0$ by the unrestricted kernel row bound. The subsequent list and rare-agreement prunings only use eligible scales, as in PP. In particular whenever both labels of a surviving arm lie in the prescribed ball it must be eligible.

These are the only uses of the old disallowed-pair bound. This leaves the same reserves as PP §3. The denominator argument of PP §4 uses the polynomial step heights, the individual origin height bound, $m'\le N^{1/2}$ for the tile count and one primitive input block per split prime on allowed pairs. All still hold. In particular $\log\Delta=o(\log N)$ and $R^{0.19}=o(\log N)$, so its threshold $Y=N^{o(1)}$ and the low-rotation count $N^{o(1)}$ persist. The joint lifts and summation in PP §5 apply unchanged, proving (2) for the retained set of size $\gg_\delta n$. This contradicts failure for the original set since the pin sum is monotone under inclusion.

## 4. A limit of the disjoint-support argument

The exponent $1/4$ on $\ell_3$ has a second explanation. Even the **union** in (9) can have kernel mass one at this order of $h$ under just the kernel and support hypotheses. This example concerns the abstract deletion estimate. It does not give a set with few distances.

Fix a large lower threshold $H$ and let
$$
       U=\prod_{H<p\le T,\ p\equiv1\pmod4}p,\qquad
       d=\prod_{H<p\le T,\ p\equiv1\pmod4}(p-1),\qquad F=U/d.
$$
Take uniform words in the product of the digit sets of sizes $p$ and use the distinct-digit kernel at each prime as at the end of §2. Each word has exactly $d$ neighbors for which all digits differ. The kernel is $F$ on those pairs and zero elsewhere. Here $F\asymp_H\sqrt{\log T}$ and $\log U\sim T/2$ by Mertens' theorem and the prime number theorem for the progression $1\bmod4$.

Give each of the $Ud/2$ unordered neighboring pairs its own prime in $(U^2,U^3)$, possible by the prime number theorem. For each word use as clearing integer the product of its $d$ incident primes. Repeating each word equally, take
$$
               m=U^{4d},\qquad M=U^{Ud},\qquad h=\log(2m),\quad L=\log M.
$$
The log heights of the clearing integers are at most $3d\log U<h$, and all their primes exceed $\sqrt L$. Each such prime is present on exactly $2/U$ of the words, below $C_1h/L$ for $C_1\ge1$. Hence the popular-power rule leaves every prime. The reciprocal sum per support is at most $d/U^2$, and the proportion of disallowed partners per word is $(d+1)/U\to0$. Yet **every positive kernel entry** is disallowed. Even clearing a further integer of log cost $\tau L$ can cover at most a fraction $\tau$ of the edges with the kernel held fixed, since each edge requires its own prime of log cost at least $2\log U$.

Finally $\log L\asymp\log U$ and $\log\log L\asymp\log T$, so
$$
          \frac{h^2}{L\log L}\asymp\frac dU=\frac1F
                              \asymp_H (\log\log L)^{-1/2}.
$$
This is the order at the boundary of (6). In particular, the weaker assumption $h=o(\sqrt{L\log L})$ would not by itself imply (9).

## 5. Checks and next question

Run [the finite diagnostic](check_kernel_rectangles.py) and compare it with [the saved output](kernel-rectangles-results.txt). It exercises the local change of law, conditional entropy, products on rectangles with repeated labels and the support obstruction. These finite examples do not prove the asymptotic estimates or certify the underlying proof candidates.

Can one exploit the actual shifts and steps at a shared prime, or allow pairs with a common factor while charging the resulting index loss in the comparison count? There is also no known reduction of unrestricted [Erdős 604](https://www.erdosproblems.com/604) to the affine covers in (1).
