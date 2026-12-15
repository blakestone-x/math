# A logarithmic pivot obstruction to deficient greedy pattern density (3153)

## 1. The actual rows and the test

Take a fixed nonempty permutation seed and successively insert new maxima to maximize the number of distinct standardized subsequences of all lengths. Either allow arbitrary cyclic shifts throughout or disallow them throughout, with arbitrary maximizing ties. Use the **actual chosen linear row** $p_m$ of length $m$ and include the empty pattern. A mask is a subset of its sites; its type is the induced standardized permutation. A mask is **unique** if it is the only witness of its type. Write
$$
 U=2^m,\quad d_m=U^{-1}\#\{\text{types present}\},\quad
 d_\infty=\lim_m d_m,\quad \epsilon_m=2(d_{m+1}-d_m)_+,\quad
 L=128\lceil\log_2(2m)\rceil,\qquad B=2L .
$$
The limit exists and belongs to $(0,1]$ by [1346 and 1350](sources.md). Write $b_m$ for linear breadth, the minimum position-plus-value distance over different sites. Let $B_g(X)$ count selected positions through gap $g$, i.e. in the first $g$ positions of mask $X$, and put
$$
 R_g(a)=\{B_g(X):X\text{ witnesses }a\},\qquad
 W_x=\sum_{a\ \mathrm{present}}\sum_{g=0}^m(|R_g(a)|-1).
$$
A **pivot** is an unweighted pair $(X,z)$: $X$ is a mask of a repeated type, $z\notin X$, and $X\cup\{z\}$ is unique. Let $P_m$ count all such pairs. We count edges, not types or masks having an edge, and not the reverse orientation.

Use the following row conditions:
$$
 G=\{m:\epsilon_m\le m^{-7/8},\ b_m\ge(\ln B)^2\}.
$$
[2573 §1 (3) and §6](sources.md) supplies a set $H\subseteq G$ with
$$
         \sum_{m\notin H}\frac{1}{mL\ln L}<\infty,\qquad
                W_x/U=o(1/(L\ln L))\qquad(m\in H).                       \tag{1}
$$
In particular $H$ is infinite by the integral test. No natural-density assertion for this particular $H$ is needed.

**Theorem.** Along **any** infinite sequence of indices in $G$ with $W_x/U\to0$,
$$
 \liminf \frac{P_m}{U\ln m}
            \ \ge\ \frac{d_\infty(1-d_\infty)}{8\ln3}.                    \tag{2}
$$
On $H$ the same bound holds with $P_m$ replaced by the number of **residual** pivots after removing all the regimes in §5 below, including the indicated growing-parameter union from 2623. In fact this latter assertion needs only the two row conditions $m\in G$ and $W_x/U=o(1/(L\ln L))$ along the sequence, not the complementary weight sum.

Consequently, a subsequence tending to infinity within $H$ with $o(U\ln m)$ residual pivots would force $d_\infty=1$. This would imply $b_m\to\infty$ along the **whole** path: a pair of total distance at most $K$ gives two interchangeable singleton endpoint choices when all sites strictly between the endpoints in either order are omitted. The support including the endpoints has size at most $K$, so $d_m\le1-2^{-K}$. By [Bevan, Homberger and Tenner, Theorem 2.25](https://arxiv.org/html/1608.06931v3#S2.Thmtheorem25), breadth tending to infinity is equivalent to eventual prolificity for each fixed deletion count. We have **not** established such a residual upper bound or that $d_\infty=1$. Not even eventual two-deletion success would imply success at every order after six in [A371823](sources.md).

**Another test.** Let $\bar k_m$ be the average number of selected letters among unique masks, with equal weight on each unique mask. Along the sequence of (2),
$$
            \liminf \frac{\bar k_m-m/2}{\ln m}
                         \ \ge\ \frac{1-d_\infty}{16\ln3}.               \tag{3}
$$
In particular $o(\ln m)$ excess along a subsequence satisfying the hypotheses of (2) would also suffice for limiting density one. This is not the mean over all distinct types, nor the mean over a fair mask without conditioning.

## 2. The unique-mask event and its two boundaries

Use the uniform measure on the $m$-cube of masks, with independent fair membership bits. Let $f(X)$ be the indicator of uniqueness. If $p=\mathbb E f$, then
$$
                         0\le d_m-p\le W_x/U .                            \tag{4}
$$
Indeed the difference is exactly the number of repeated types divided by $U$, and every repeated type has an ambiguous position gap. Thus on our sequences $p\to d_\infty$.

For a site $z$, define $I_z=\Pr(f(X)\ne f(X\triangle\{z\}))$ and $I=\sum_z I_z$. Each undirected boundary edge is counted from both masks in the numerator of $I$. Write $Q_m$ for the number of edges going from a unique mask to a repeated mask by **adding** a site. Then
$$
             I=2(P_m+Q_m)/U,\qquad Q_m\le4W_x.                            \tag{5}
$$
To see the second claim, take a repeated enlarged type $a$ and the site $z$ that was added, at position $i$. Some witness of $a$ differs in prefix count from this enlarged mask at gap $i-1$ or $i$. Otherwise all witnesses select $z$ with the same selected index, and deleting $z$ gives two different witnesses of the proposed unique lower mask's type. For fixed $a,z$ there are at most $|R_i(a)|$ edges: the selected index tells which entry of $a$ to erase, and the unique resulting type determines the lower mask. If $i$ is ambiguous this bound is at most $2(|R_i(a)|-1)$, otherwise it is one and the preceding gap is ambiguous. Sum using that each gap is incident to at most two sites.

Orient all cube edges upwards by inclusion. Summing the difference of the function values along these edges, the coefficient of $f(X)$ is $2|X|-m$. Hence
$$
                         P_m-Q_m=Up(2\bar k_m-m).                          \tag{6}
$$
Together with (4)–(5) this gives (3) from (2).

## 3. Influence estimates for ordinary and exceptional sites

We show that on all sufficiently late rows of $G$ there is a deterministic set $J$ of $O(B^4)$ sites such that
$$
             \max_{z\notin J} I_z\ll m^{-1/8}(\ln m)^3,\qquad
                       \sum_{z\in J} I_z=o(1).                           \tag{7}
$$
We do not assume that uniqueness is a monotone property.

### Inputs and the direction of the count

By [2361 §§2–3](sources.md) there are $O(B^3)$ unsafe gaps at this parameter. At every safe gap the fraction **relative to $U$** of types with more than one attainable count is $O(\epsilon_m+2^{-B})$. Also, if a family has at most $\alpha U$ types, then the fraction of types having a witness sent to this family by setting one specified site to one fixed bit is at most
$$
        O\big(B^{32}\alpha+2^{-B}
                      + B^{3/2}m^{3/4}(B+\log_2 m)^{3/2}\epsilon_m\big).
                                                                            \tag{8}
$$
These use the calculations for [3142 §2 (4)–(5)](sources.md) **before** the terminal-scale substitution and final simplification of the discarded term. Here $B=256\lceil\log_2(2m)\rceil$, not the smaller bandwidth in that application. The row proof in 2361 uses $4096\cdot2^{80}B^3\le m$ eventually, $t=\lfloor j^{4/5}\rfloor$ with $2^{80}B^3\le t\le m/4096$ for $B^{10}\le j\le m+1$, and $O((B+\log_2 j)^{3/2}j^{2/5})=o(j)$ excluded band gaps there. Further dyadic tests start at $\sqrt{P_0}/2\ge B^8/2$ and need only reach $O(B\sqrt m)=o(m)$. All of these checks hold for the displayed $B$. In particular the $B^{32}$ factor is $2P_0^2$ up to an absolute constant for $P_0=2^{\lceil16\log_2 B\rceil}$. No lower bound on breadth is needed for (8).

At the fixed site $z$, call the mask at the repeated end of a boundary edge $X$ and the one at the unique end $Y$. To discard cases with $X$ of a designated bad **type**, apply (8) from $Y$ to $X$ in each of the two possible bit directions. All such $Y$ have distinct types since they are unique and a fixed site determines the opposite end. In contrast, to discard cases with $X$ in a designated family of bad **masks**, count those masks directly: each has at most one opposite end at this site. Each discarded edge contributes $2/U$ to $I_z$. These two arguments do not require any uniform distribution of the types of the repeated endpoints.

### Ordinary sites

Let $S_0$ consist of all sites incident to unsafe gaps, and put in $J$ every site $z$ for which $z$ itself or one of the $B$ labels immediately below it in value (all available if fewer) belongs to $S_0$. Thus $|J|\le(B+1)|S_0|=O(B^4)$.

At $z\notin J$ discard repeated-end types ambiguous at either gap incident to $z$ or to any of these lower labels. They have $\alpha\ll B(\epsilon_m+2^{-B})$. Discard also repeated-end masks missing the full list of $B$ lower labels if it is full, a fraction at most $2^{-B}$.

Otherwise every witness of the repeated type agrees on membership of those sites and their selected position ranks when present. If $z$ is present, deleting it therefore cannot give a unique mask: the same selected index is erased in another witness. If $z$ is absent, the insertion slot in position is fixed. The number of selected values below $z$ is fixed too: use the largest selected lower proxy, whose selected value rank is known from its position rank and the type. When there is no selected proxy the list must be exhaustive and the lower count is zero. Adding $z$ to a different witness therefore gives the same enlarged type and a different mask, again impossible. This eliminates all remaining edges. Estimate (8) and $m\in G$ give the first part of (7).

### Exceptional sites

For a fixed $z\in J$ set $S=S_0\cup\{z\}$. For each site of $S$ list the first $B$ sites **outside** $S$ in each direction in value order, truncating at an end if necessary. Write $W$ for the union of these lists and $V=S\cup W$. Guard the gaps at the boundaries of each maximal consecutive position run of $S$ and both position gaps incident to every element of $W$. They are safe or end gaps. Discard repeated-end types ambiguous at any guard, now with $\alpha\ll B^4(\epsilon_m+2^{-B})$, and repeated-end masks missing any full list, at cost $O(B^3 2^{-B})$ in mask fraction. The resulting discarded influence per site is $O(m^{-1/8}(\ln m)^3)$ as before.

For a surviving edge, take another witness $X'$ of the type of $X$. The matching by selected position rank must move a selected point of $X\cap S$. Otherwise, the matching maps the selected points of $S$ identically, by agreement at each run boundary. Then $X,X'$ agree in membership at $z$ and in its position slot, and if $z$ is absent its value slot also agrees. Indeed the greatest selected exterior predecessor is on the list below $z$ if it exists; its membership and selected ranks agree by the guards. A full list is hit in $X$ and therefore also in $X'$; a shorter list is exhaustive. Count the selected $S$ sites between the predecessor and $z$, or all selected $S$ sites below $z$ if there is none. Consequently toggling $z$ in both witnesses would give distinct masks of the same type, contradicting uniqueness of $Y$.

For clarity, the match on $X\cap S$ extends to a nonidentity partial symmetry on $X$, fixing $X\setminus S$. Position comparisons hold by the boundary guards. For a moved pair no selected exterior point intervenes in value: if at least $B$ exterior points intervene, a full list from the source gives a selected point fixed by the guards, impossible. Otherwise all intervening exterior points are on the list and any selected one would still be fixed. Every site outside $V$ can now be added by the identity if not yet included. Extend maximally. Both omission sets lie in $V$ and their common cardinality $k$ is at least $b_m/2$, since each coordinate moves by at most $k$ under a rank-preserving match.

Use the known-region decoder of [2573 §5](sources.md). It bounds the fraction of masks contained in **any** such domain by $O(e^{-b_m/32})$: the fixed-$k$ cost there is $e^{-k/16}$, summed for $k\ge b_m/2$. Its size and breadth conditions hold since $|V|=O(B^4)$ gives $2|V|\le B^5$ eventually and $b_m\ge(\ln B)^2\ge2^{55}\ln B$ eventually. The known region depends only on the host and $z$, not on the witnesses. This is a direct bound on possible $X$ masks, so
$$
             \sum_{z\in J} I_z\ll
             B^4\big(m^{-1/8}(\ln m)^3+e^{-b_m/32}\big)=o(1).
$$
This proves (7).

## 4. From (7) to a logarithmic lower bound

Here is the short [Kahn–Kalai–Linial](sources.md) argument with the exceptionally influential coordinates kept separate. It is included to track the edge normalization and not to assume a weighted pivot inequality.

Use independent uniform signs and the orthonormal characters $\chi_S=\prod_{i\in S}x_i$. Write $\widehat f(S)$ for the Fourier coefficients. For $g$ on a sign cube let $T_\rho$ multiply degree-$k$ coefficients by $\rho^k$, with $\rho=1/\sqrt3$. The two estimates needed are
$$
                  \|T_\rho g\|_4\le\|g\|_2,\qquad
                  \|T_\rho g\|_2\le\|g\|_{4/3}.                             \tag{9}
$$
For completeness the first follows by induction from $g=a+x_n b$. The zero-dimensional case is equality. Writing $A=T_\rho a$, $C=T_\rho b$ on the smaller cube, the fourth moment is
$\mathbb E[A^4+2A^2C^2+C^4/9]\le(\|A\|_4^2+\|C\|_4^2)^2$
by Cauchy–Schwarz. Induction bounds this by $(\|a\|_2^2+\|b\|_2^2)^2=\|g\|_2^4$. The second estimate follows from the first by self-adjointness and Hölder duality.

Let $\partial_z f$ be half the difference at the two signs in coordinate $z$, a function of the other coordinates. It has magnitude $1/2$ on a fraction $I_z$ of those inputs and is zero elsewhere. Its Fourier coefficients are those of $f$ containing $z$ after stripping that index. Hence by Parseval and (9),
$$
 \sum_{S\ni z}\widehat f(S)^2=I_z/4,\qquad
 \sum_{S\ni z}3^{-(|S|-1)}\widehat f(S)^2
               \le \|\partial_z f\|_{4/3}^2=I_z^{3/2}/4 .                  \tag{10}
$$
For any integer $h\ge1$, count nonempty sets contained in $J$ by the first estimate of (10) summed on $J$. Count sets of size at most $h$ meeting an ordinary coordinate by the second estimate summed outside $J$. For larger sets use $\sum_S |S|\widehat f(S)^2=I/4$. With $\alpha=\max_{z\notin J} I_z$ (zero if empty) this gives
$$
               4p(1-p)
                   \le \sum_{z\in J}I_z+
                          \big(3^{h-1}\sqrt\alpha+1/(h+1)\big)I .           \tag{11}
$$
Take $h=\lfloor(\ln m/16-4\ln\ln m)/\ln3\rfloor$ for sufficiently large $m$. By (7), $3^{h-1}\sqrt\alpha=O((\ln m)^{-5/2})$, so the coefficient of $I$ in (11) is $(16\ln3+o(1))/\ln m$. Now $p\to d_\infty$ by (4); (7) bounds the first term by $o(1)$. Thus
$$
                  \liminf\frac{I}{\ln m}
                          \ge \frac{d_\infty(1-d_\infty)}{4\ln3}.
$$
Finally use (5). The reverse edge fraction $Q_m/U$ is $o(1)$ on the indicated sequences. This proves (2), with exactly one count per **unweighted** pivot.

## 5. A specific residual sufficient for the test

For this section impose $W_x/U=o(1/(L\ln L))$ on the sequence in $G$, as in (1). Use all pivots at each pair $(a,z)$ in the initial tests, where $a$ is the type of $X$, and write $N_z(a)$ for their count. In each order $o=x,y$ let $B_i^o$ be the selected through-count at gap $i$ in that order. Write $D(a)$ for the largest diameter of the sets of attainable through-counts across both orders and all gaps among all witnesses of $a$. This use of $D(a)$ as a diameter is local to this section. Put $K_h(z)$ for the host sites within $h$ in **each** coordinate of $z$, including $z$. Define the residual by **removing the union** of the following lists, evaluated before any removal.

1. **Diameter and occupancy, [2592 §1](sources.md).** Remove every pivot with $D(a)\le L^2$ or $N_z(a)\ge D(a)^2/\sqrt{\ln L}$. The finite cubic estimate, with $\alpha=1/\sqrt{\ln L}$ there, charges at most
$$
             O(L^2\ln L\,W_x)+O(m^{-100}U\ln L)=o(UL).
$$
Here and in the next tests $\sum_a\min(p_x(a),p_y(a))\le W_x$, where $p_o(a)$ sums through-count cardinality excesses in order $o$.
2. **Comparison neighborhoods, [2600 §1](sources.md).** Fix any one baseline witness $Y_a$ per repeated type for that row. Let $J_0=L\sqrt{\ln L}$, $B_0=\lceil4096\ln L\rceil$, $R_0=2^{30}L^2\ln L$. At each nonempty $(a,z)$ let $r_o$ be the number of distinct $B^o_{o(z)}(X)$ on its full pivot family. Remove:
   * the whole family if $\max(r_x,r_y)\le R_0$ or $\min(r_x,r_y)\le2J_0+1$;
   * each individual pivot with $X\cap K_{J_0}(z)\ne\varnothing$;
   * the whole family if some witness $C_z$ of $a$ and integer $0\le h_z\le m$ satisfy both: matching **every** member of the family to $C_z$ by selected rank moves each selected point by at most $h_z$ in each coordinate, and $K=K_{h_z}(z)$ has either $|K|\le B_0$ or $|K\cap Y_a|\le |K|/16$.

   The total count removed by this list is $O(L^2\ln L\,W_x+m^{-100}U)=o(UL)$. The baseline can vary by type and row but is **not** reselected for each site; no union over all baselines is intended.
3. **Directed transport, [2623 §1 (1)–(4)](sources.md).** Remove its entire counted regime (small diameters and all pivots on separated tiles in the precise two-test, strongly-connected-component sense there) for **all** positive integer parameters
$$
               K\le(\ln L)^{1/6},\qquad
                    b\le\tfrac16\log_4(\ln L).
$$
Here $b$ is the test size, not host breadth. In particular every fixed parameter pair is eventually included. The finite charge is $O(K^4 4^b L^2 W_x + m^{-100}U)$ per pair with absolute constants. Summing $K^4$ costs $O((\ln L)^{5/6})$ and summing $4^b$ costs $O((\ln L)^{1/6})$, giving $o(UL)$ overall. For every survivor and each parameter pair tested, every pair of witnesses and every allowed pair of tests on its tile give states in the same strongly connected component. This reachability is not an assertion that the enlarged type has a second witness.

These are alternatives to be removed jointly, with no independence assumption. For every permitted baseline choice the total removal is $o(U\ln m)$, proving the residual version of (2). All upper estimates are taken along the one fixed sequence meeting the row conditions, with the displayed parameters chosen as functions of that row. For $0<d_\infty<1$ this forces a positive logarithmic lower bound on the remaining edges, precisely the kind of unweighted obstruction for which [2507](sources.md) used a hypothetical lower bound. It does not establish the small-residual criterion, nor does limiting density one by itself appear as a premise for a reverse implication.

See [sources.md](sources.md) for exact dependencies and finite diagnostics. No priority, formal verification or external review is claimed.
