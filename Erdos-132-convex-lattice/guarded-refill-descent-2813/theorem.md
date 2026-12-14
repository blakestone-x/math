# Guarded shell refill and prefix descent at 750,000 sites

**Conditional theorem 2813.** Let $P$ be a set of $n\ge N=750{,}000$ distinct planar points. Normalize the second-largest distance to one and call the diameter $D>1$. Let $A$ be the diameter endpoints, $U$ all endpoints of pairs at distance $D$ or one, and $B=U\setminus A$. Let $H$ be the largest population of $U$ on a positive-radius circle.

In every full diameter fan of size $d\ge5$ mark the mates in positions $3,\ldots,d-2$ in order on its short arc, counting from one. Also mark every site of $B$ having exactly one neighbor at distance one. Write $c$ for the number of unmarked sites of $U$ divided by $n$. If $H/n$ is **at least** the applicable threshold below, then two distinct positive distances in $P$ each occur on at most $n$ unordered pairs.

| $c$ | $H/n$ threshold |
|---|---:|
| $[0,.50)$ | .0330 |
| $[.50,.52)$ | .0305 |
| $[.52,.53)$ | .0280 |
| $[.53,.54)$ | .0270 |
| $[.54,.55)$ | .0255 |
| $[.55,.56)$ | .0240 |
| $[.56,1]$ | .0230 |

All decimals are rational. All incidences and multiplicities use the original set. In particular $H$ uses $U$ **before** marking. This is a conditional result for [Erdős–Pach #132](https://www.erdosproblems.com/132). It neither asserts the existence of such a circle nor uses a seed theorem.

**Method.** We adapt the proof of [2792][refill], not its one-million-site conclusion. We guard the low-density refilled pool by deleting a second radius. This permits weighting the first pin shell without an incidence-loss term of quadratic size. We then force a prefix on ten or twelve shells, descend to seven, and use a new two-way bound on the exceptional losses in the five-shell test. We include the needed overlap and lag arguments to specify how the weights, number of shells and guards interact. All size-dependent estimates are recalculated.

## 1. Basic inputs and pool sizes

Assume failure. By [2777 §1][prior], the diameter occurs at most $n$ times, every other positive length occurs more than $n$ times, and there are $L\le n/2$ distinct positive lengths. Let $g=|U|/n$, with $i,j$ the fractions of all sites marked in $A,B$ respectively. The diameter-fan facts and the unit-edge count there yield
$$
                         g>1-c/2+i .                             \tag{1}
$$
Indeed marked $A$ sites have no unit neighbors. Removing them and the marked $B$ sites loses at most $jn$ unit edges. The remaining supported sites span at most $3cn/2$ unit edges by the diameter or second-distance bound, so $1<3c/2+j$.

Choose a center $O$ attaining $H$ and let $x_1=H/n\ge x_2\ge\cdots$ be the fractions of $U$ on the distinct positive radii about $O$, with denominator $n$. Break ties arbitrarily and append zeros. Every circle with another center contains at most $\rho n$ supported sites for $\rho=.0379$. This is automatic if $x_1\le\rho$; otherwise apply [2483][center] since
$$
               2+(162L^2)^{1/3}\le2+(40.5 n^2)^{1/3}<\rho n .
$$
For a prefix of $s$ pin shells write $v=\sum_{i\le s}x_i$, $y=x_{s+1}$. Zero shells contain no pins.

We use the geometric setup and orders of [2777 §§1–2][prior], with the following exact restrictions. Give each pin $X$ a fixed witness $P_X$: a diameter mate for a site of $A$, a unit neighbor for one of $B$. The standard pool of anchors starts with $U$, with one such witness per anchor. The mixed pool starts with the unmarked sites of $U$; an $A$ anchor uses one witness and a $B$ anchor uses both end witnesses as in [2759 §3][mixed]. Remove the center if present, and omit any class of fewer than three anchors when necessary (at most five sites total, since each class so removed disappears). Witnesses need not be retained.

For a pin $X$ and anchor $Y$ discard the incidence if, for any chosen witness $w$ of $Y$, one of these holds:
$$
\begin{array}{ll}
 X=Y\ \text{or}\ XY\ge1,\\
 P_X w=D & (X\in B\ \text{or}\ Y\in B),\\
 P_X Y=D & (X\in B),\\
 Xw=D    & (Y\in B).
\end{array}                                                     \tag{2}
$$
Juxtaposition denotes distance. All other incidences are usable. The pool size $u=\xi n$ is taken after all anchor restrictions, **before** the per-pin discards (2).

### Standard pool preliminaries

In the standard pool, if $O$ is a site, first remove anchors assigned to extreme diameter mates of $O$ (the ends of its full diameter fan, including a sole mate). Let $a,b$ denote the fractions so removed from $A,B$ respectively, $d$ the fraction of all diameter mates of $O$, and $f$ the fraction of $B$ anchors assigned to $O$ before removals. Take all four numbers zero if $O$ is not a site. In particular $b\le2\rho$. From [2777 §1, (3)][prior] before its numerical rounding,
$$
 \xi_{\rm full}\ge 2/3-2b/3+d+f/3-30/n
                 \ge C_*+d+f/3,\qquad C_*=.616.                \tag{3}
$$
This bound for the pool before shell restrictions allows the five small losses. It counts all but at most eight and four of the $a,d$ groups as unit isolates, with overlap at most two, and all but at most four and two of the disjoint $b,f$ groups as unit leaves. Deleting such isolates and leaves gives $g>2/3$ plus the isolate fraction and one third the leaf fraction. We also use $a+d\le i+14/n$ there: at most four unmarked per diameter fan, two fans contributing to $a$ and one to $d$, with overlap at most two.

### Four prefix choices

In every choice at most $yn$ anchors remain on any positive radius. Apply any final small-class omissions after the restrictions. The bounds below include the entire allowance of five losses for the center and the small classes. Put $z$ as follows.

* **Standard, empty prefix.** Remove all anchor sites on the selected shells and all diameter mates of $O$. If $O$ is a site and radius $D$ is selected but radius one is not, also remove all anchors on radius one. The total cost beyond the prefix is at most $dn$: in this last case the diameter mates already lie in the prefix and the unit shell population is at most $dn$ by sorting, even at a tie. By (3) we have $\xi\ge z=C_*-v$.
* **Mixed, refilled.** Restrict the anchor population on each selected shell to at most $yn$, keeping as many as possible. Here $yn$ is an integer, so there is no rounding cost. The loss on shell $j$ is at most $(x_j-y)n$, regardless of the proportion marked there. For $c\ge c_0$ we get
$$
          \xi\ge z=C-v+sy,\qquad C=c_0-.00001 .                  \tag{4}
$$
* **Standard, unguarded refill.** Use the same caps, and also remove all diameter mates of $O$. In (3) the extra removal beyond the caps costs at most $\min(d,y)$ in fractions: if radius $D$ is not in the prefix, then $d\le y$ anyway. Thus
$$
  \xi\ge z+Z,\qquad z=C_*-v+sy,\qquad
  Z=(d-y)_++f/3,\qquad d\min(f,y)\le 3yZ.                       \tag{5}
$$
The last inequality follows from $d\min(f,y)\le y f+(d-y)_+y$.

* **Standard, guarded refill.** Use the caps as above, and if $O$ is a site remove **both** the diameter mates of $O$ and every anchor at radius one. Use this choice for $c<.50$. The cap losses are at most $(v-sy)n$. Beyond this, the diameter mates cost at most $dn$, and the unit shell costs at most $yn$: either it was capped or it lies outside the prefix. Now (1) and $a+d\le i+14/n$ give
$$
       g-a-b-d-5/n>1-c/2-2\rho-30/n>.674.
$$
Thus $\xi\ge z=.674-v+(s-1)y$. The same bound holds with no extra removals if $O$ is not a site.

For mixed anchors (2) loses at most $6n$ incidences in the first row and $21$ per pin otherwise, as in [2777 §1][prior]. For standard anchors the loss is at most $(18s+8)n$ **plus** $d\min(f,y)n^2$ only in the unguarded refilled case. To check this, use [2737 §2][order]. The first row costs at most $6n$; any noncentral witness serves at most $4s$ pins by circle intersections. In the second row $P_X=O$ is impossible because the only mates of $O$ that can witness $Y\ne O$ are the removed extreme-mate assignments. For fixed $w$ there are at most $8s+1$ other possible pins since $P_X$ must be an extreme mate of $w$ unless $X=w$. The third row costs at most $8s+1$ per anchor in the same way, since $P_X=O$ is ruled out by removing all diameter mates. The fourth row costs at most $2s$ per anchor when $w\ne O$. For $w=O$ it requires a pin on radius $D$ and a $B$ anchor assigned to $O$ on radius one. The empty-prefix and guarded choices forbid this combination. With unguarded standard refill the corresponding loss is at most $d\min(f,y)n^2$ because at most $yn$ unit-shell anchors remain.

## 2. The refilled lag test

Independently sample two pins, each site on shell $i\le s$ having probability $a_i/(mn)$, where $a_1=1+(w-1)h/x_1$, $a_i=1$ for $i>1$, $w\ge1$, $0\le h\le x_1$. Put
$$
 m=v+(w-1)h,\qquad q=v+(w^2-1)h,\qquad
 E=\begin{cases}6w+21m&\text{mixed},\\w(18s+8)&\text{standard}.\end{cases}
$$
Thus $\sum a_i x_i=m$ and $\sum a_i^2 x_i\le q$. All tests have $v>0$. For unguarded standard refill use $w=1$ only; guarded standard refill permits any $w\ge1$. Let $\lambda n$ be the expected number of usable anchors and $\mathcal E$ the expected number of equal-length matches between the two pins' usable anchors. Set $F=d\min(f,y)$ for unguarded standard refill, and zero otherwise. By (2) and the counts above,
$$
       \lambda\ge \xi-(E/n+F)/m,\qquad
       \lambda^2\le\mathcal E/(2n).                              \tag{6}
$$
The second bound is Cauchy–Schwarz on the at most $n/2$ length masses.

We use two numerical modes:
* Mode 0: $w=1$, $X=B_0=v/s$.
* Mode 1: $s\ge2$, $v\le sh$, $X=h$, $B_0=(v-h)/(s-1)$.

In either case $x_1\ge X$.

### Repeated radius tags

A match is ordinary if the two unordered pairs of pin and anchor radii about $O$ are different, keeping repetitions. The **nonordinary** contribution to $\mathcal E/(2n)$ is at most
$$
 \frac{\xi yq+W}{m^2},\qquad
 W=\begin{cases}
          (2w+s-2)(v-X)y^2 &\text{refilled},\\
          0 &\text{empty prefix}.
    \end{cases}                                                  \tag{7}
$$
For equal pin shells the two anchor radii must agree. Given the first incidence, there are at most $yn$ second anchors and then two second pins, using circle intersections since the anchors are noncentral. This gives the $\xi y q$ term.

For distinct pin shells $i,j$, a nonordinary pair must exchange the radii, possible only with refill. There are at most $yn$ choices for each of the two anchors. Choose the pin on the smaller pin shell first, then the other in at most two ways. Thus the unweighted count for these ordered shells is at most $2n^3 y^2\min(x_i,x_j)$. Now
$$
 \sum_{i\ne j}a_i a_j\min(x_i,x_j)
     \le (2w+s-2)(v-x_1)\le(2w+s-2)(v-X).
$$
Indeed the two orientations involving shell 1 cost at most $2w(v-x_1)$, and on all remaining pairs use $\min(x_i,x_j)\le x_i$. For $s=1$ the sum is empty and $X=v$. Dividing by $2n^3m^2$ after weighting proves (7).

### Ordinary transitions, including overlapping radii

Choose integer lags $t\ge u_0\ge r\ge2$ for $(1,1)$, exactly one index 1, and neither. Let
$$
 D_T=(T-1)(T-2)/6+
 \begin{cases}(T-1)/T &\text{mixed},\\0&\text{standard},\end{cases}
 \qquad
 R=\frac4N\big(w^2D_t+2w(s-1)D_{u_0}+(s-1)^2D_r\big).
$$
In mode 0 require $t=u_0=r$ and put $J=v^2/t$. In mode 1 put
$$
               J=(wh)^2/t+2wh(v-h)/u_0+(v-h)^2/r .
$$
For the standard pool set $G=0$. For mixed, for arbitrary $s\ge2$, take positive $l_1,l_2$ and define
$$
\begin{aligned}
 U_j(P)&=(2l_jP+144y/(Nl_j^2))/3,\\
 G&=\tfrac12(s-1)\big(2wU_1(XB_0)+(s-2)U_2(B_0^2)\big)
                   +10y(s-1)(2w+s-2)/N.
\end{aligned}
$$
Let $(\eta,e)$ equal $(1,410)$ for mixed and $(2,40)$ for standard. The ordinary contribution to $\mathcal E/(2n)$ is at most
$$
                e/N+(2\eta\xi J+\xi^2 R+\xi G/2)/m^2.             \tag{8}
$$

Here are the inputs to (8), following [2792 §2][refill] with the number of shells left variable. Neither the local transition argument nor the cap on each twin group depends on the number of shells; all shell-pair sums are explicit. For the standard pool this is the separate-list estimate [2737 §3][order], which allows arbitrary common anchor restrictions. For mixed we use the two mixed lists on **both** sides as in [2777 §§2–3][prior]. It is important to form the matching using only ordinary matches, not to delete pin shells from the anchors.

* The two monotone mixed lists, fixed twin blocks, and the at most 102 collinear nonpartner transitions per side of a list pair require (2), full fan caps and the protected order, not disjoint shell sets. The count there applies to any ordered matching: project to the runs of blocks, retain transitions sharing no blocks at cost factor three, then select mutually protecting endpoints at factor 17. Consecutive matched endpoints now give actual sides of a restricted convex polygon, at most two with lines through $O$. Including final matches costs at most $4(1+2\cdot102)=820$ per pin pair.
* In either pool the gap loss per pin pair is at most $4\eta u/T$ by telescoping. At fixed pin radii the discrete transition count is at most $8u^2D_T$ by the tent and contracted-rank summation of [2737 §3][order]. Two coincident ellipse images would force identical first radius tags by the extrema of the first squared coordinate. This is ruled out by **ordinariness**, even for exchanged radii. The remaining coincidence issue is two collinear internal twins in the mixed pool.
* As in [2777 §2, (4)–(5)][prior], on the two sides write their respective vectors as $a,\alpha a$ and $a',\alpha'a'$ from $O$. Coincidence of the supporting lines forces $\alpha'=\alpha$ and
$$
 R_i^2-R_j^2=\alpha(|a|^2-|a'|^2)
$$
for the two pin radii $R_i,R_j$. For equal pin radii this contradicts ordinariness. For distinct pin radii it pairs groups $(\alpha,|a|)$ injectively with groups $(\alpha,|a'|)$. **Drop from this charge every group pair having equal first tags.** That status is constant throughout a group pair, and no such first match belongs to the ordinary matching. These omitted nonordinary matches are already covered by (7). Consequently the unrounded distinct-tag estimate [2759 §4, (8)][mixed] applies to every remaining group pair. For group sizes $bn,d'n$ it bounds their first matches, divided by $n^3$, by
$$
             20bd'/n+(144/n)^{1/3}(x_i x_j b d')^{2/3}.
$$
A start specifies its twin; every group has size at most $yn$ by the shell cap. Since there are at most $u/2$ twins, $\sum bd'\le y\xi/2$ and $\sum(bd')^{2/3}\le y^{1/3}\sum\sqrt{bd'}\le y^{1/3}\xi/2$.
* Weighting and summing as in [2777 §3][prior] gives (8). In detail, the discrete counts cancel the two pin population factors; use $a_1\le w$. For $J$ moving mass from the other shells into the first cannot increase the gap form since $1/t\le1/u_0\le1/r$ and the first mass is at least $wh$. For $G$ bound the sum of $a_i a_j(x_ix_j)^{2/3}$ over $i\ne j$ by $(s-1)(2w(XB_0)^{2/3}+(s-2)(B_0^2)^{2/3})$. At fixed $x_1$ equalize the others by concavity of the sum of $2/3$ powers and convexity of the sum of $4/3$ powers. The unweighted part then decreases weakly as $x_1$ increases above $v/s$, as does the extra term proportional to $x_1^{-1/3}(v-x_1)^{2/3}$. Use $x_1\ge X$ and $(144y/N)^{1/3}P^{2/3}\le U_j(P)$. All zero-shell terms have zero sampling mass and any added upper charges for them are nonnegative.

### Polynomial implication

Require $z>0$, $m^2>R$, and for unguarded standard refill also $v^2-R>6vy$. Then a necessary inequality is
$$
 \boxed{\big((m^2-R)z-2mE/N-qy-2\eta J-G/2\big)z-em^2/N-W\le0.}       \tag{9}
$$
Indeed $\lambda^2\ge\xi^2-2\xi(E/n+F)/m$ also when the lower bound for $\lambda$ is negative. Combine (6)–(8) and divide by $\xi>0$ to obtain
$$
 (m^2-R)\xi-2mF
 \le 2mE/N+qy+2\eta J+G/2+(em^2/N+W)/\xi .
$$
For unguarded standard refill $m=v$, and by (5) we have $2mF\le6vyZ<(v^2-R)Z$ if $Z>0$, with both sides zero for $Z=0$. Thus the left side is always at least $(m^2-R)z$. Bounding $1/\xi$ by $1/z$ gives (9).

## 3. Descent from a wider prefix

Write $v_s=\sum_{i\le s}x_i$. We prove
$$
                            v_7>.36 .                            \tag{10}
$$

First take $h$ equal to the threshold in the applicable theorem row. If $c\ge.50$, use **mixed refill** with $s=12$ and $c_0$ the lower endpoint of that row. If $c<.50$, use **guarded standard refill** with $s=10$. In either case, if $v_s\le.30$ then $v=v_s$ lies in
$$
             h\le v\le.30,\qquad
             0\le y\le Y(v)=\min\{(v-h)/(s-1),v/s\}.
$$
This follows by sorting and $x_1\ge h$. The exact checks in §5 disprove (9) over these entire domains, splitting at $v=sh$ whenever interior. Thus $v_s>.30$. In particular $v_7\ge7v_s/s>.175$ by the decreasing order. No pin or anchor sets need be fixed between tests; the populations are those of the original $U$.

Next take $s=7$, $h=0$ and mode 0. Use mixed refill with $c_0=.50$ for all $c\ge.50$, and guarded standard refill otherwise. The checks disprove (9) on $.175\le v\le.36$ and $0\le y\le Y(v)=v/7$, proving (10). In both stages the actual $y$, not the cap $Y$, enters the lower bound for the retained pool.

## 4. At most four large shells

Set $\tau=.040$. Suppose $x_5\ge\tau$. Sample equally from the first five shells, uniformly within each, using the full standard pool of (3) with **no** shell restrictions or extra removal of diameter mates. As in [2777 §5][prior], the loss except at radii $1,D$ is at most $26/(N\tau)<.0009$ in $\lambda$ by the one-shell count for (2). Pins at radius one can lose an extra $dn$ anchors and pins at $D$ an extra $fn$, each shell sampled with probability at most $1/5$. By (3), $d+f\le3(\xi-C_*)$. We also have $d+f\le x_1+x_2$: when $O$ is a site the two groups lie in distinct original shells at radii $D,1$, and otherwise $d=f=0$. Blending these bounds with weights $.8,.2$ yields
$$
   \lambda\ge\xi-.0009-(d+f)/5
                \ge .52\xi+.48C_*-.04(x_1+x_2)-.0009=:b .
$$
The same unrounded real-lag and exchanged-radius bounds of [2777 §5][prior] give
$$
 \lambda^2\le40/N+(72/N)^{1/3}\xi^{4/3}
          \left(\sum_{j=1}^5x_j^{-1/3}/5\right)^2
          +\xi/5+(2/25)\sum_{j=1}^5(j-1)x_j .
$$
These use the separate-class tent integral with real $T^3=3nx_i x_j/\xi$, plus at most $\xi$ conditionally for equal-shell nonordinary matches in $\mathcal E/(2n)$ and $\min(x_i,x_j)$ for unequal-shell nonordinary matches.

Use $\lambda^2\ge1.28\lambda-.4096\ge1.28b-.4096$, $(72/N)^{1/3}<.0458$, and $\xi^{4/3}\le1.239\xi-.239$ by convexity on $[C_*,1]$ and the endpoints. The difference of the lower and upper estimates is now affine in $\xi$. With $\xi$ fixed it is concave in the populations by convexity of the square of a sum of positive convex functions. On the ordered simplex $x_1\ge\cdots\ge x_5\ge\tau$, $\sum_{i\le5}x_i\le1$, test the all-$\tau$ vertex and those with the first $r$ entries raised to $\tau+(1-5\tau)/r$, $1\le r\le5$; these vertices follow by successive differences. At both endpoints of $\xi$ and all six vertices the difference is greater than $.003$, even rounding the inverse cube roots upward to thousandths by exact cubes. This contradiction gives $x_5<\tau$.

Let $k$ count the shells with $x_i\ge\tau$. By (10) we have $1\le k\le4$ and
$$
            v=\sum_{i\le k}x_i>.08+k\tau,\qquad y=x_{k+1}<\tau.
$$
Indeed the remaining $7-k$ shells in (10) have total less than $(7-k)\tau$. Now take $s=k$ in two more tests with $C=C_*$ and $h=0$, mode 0:

1. Standard empty prefix, $.08+s\tau\le v\le.35$ with $y$ replaced by $\tau$ (its only occurrence in (9) here is $-qyz$).
2. Standard unguarded refill, $.35\le v\le.54$, $0\le y\le\tau$.

The exact checks disprove (9) throughout both ranges for every $s=1,\ldots,4$. Thus $v>.54$.

## 5. Exact numerical verification

The [checker](verify.py) supplies integer witnesses for (9) using only rational arithmetic. The initial domains are:

* Nine first-stage pieces in §3, by decreasing lower endpoint of $c$ and increasing $v$. Only the $.56$ and $.55$ rows need an interior split at $sh$.
* Two seven-shell pieces in §3, mixed then guarded.
* The eight tail tests of §4, in increasing $s$ with the empty prefix first.

The flag **refill** uses 0 for empty prefix, 1 for mixed or unguarded standard refill, and 2 for guarded standard refill. In a refilled domain write $y=q'Y(v)$ with $0\le q'\le1$, using $Y=\tau$ in the tail. In an empty-prefix domain take $q'=1$ identically. On each resulting rectangle the left side of (9) has degrees at most four in $v$ and two in $q'$, including the exchange term $W$.

Each tree is stored in preorder. A 0 bisects $v$ and a 1 bisects $q'$, lower child first. Each leaf gives
$$
             (10w,t,u_0,r,\text{mode},10^4l_1,10^4l_2),
$$
using zeroes for the two unused Young parameters in a standard test. All ordering and side conditions hold throughout by endpoint tests: $z$ is separately affine, $m$ increasing, and the unguarded standard refill check $v^2-6vy>R$ is increasing in $v\ge.35$ for fixed $y\le.04$.

Rescale the leaf coordinates to $[0,1]$. At each of $0,1/2,1$ in the second variable the script recovers the degree-four Bernstein coefficients from the first variable's values at $0,1/4,1/2,3/4,1$, checking those identities exactly. For any resulting triple $a,b,c$ the degree-two coefficients in the second variable are $a,2b-(a+c)/2,c$. This also handles a constant second variable. The tensor Bernstein basis is nonnegative and sums to one, so positivity of all 15 coefficients proves strict positivity on the leaf, endpoints included. All 67 leaves have coefficients greater than $10^{-10}$. This is a certificate of the finite inequalities, not a sample of possible populations.

## 6. Radial distribution mixture

Now set $p=.008$. The [torsion cap of 2744][R] gives fewer than $pn$ points at a common positive radius with pairwise angle differences rational in turns: $p^2N\ge48$, and more than $n/75$ rare distances would contradict failure. As in [2759 §7][mixed], the quotient of the finitely generated angle group by torsion admits a translation-invariant order. Taking differences from one site in a least class and their negatives gives at least $2x_1n-pn$ differences on shell 1, since the overlap is only in torsion. Chords give at most $2L+1\le n+1$, so $x_1\le(1+p+1/N)/2<.54$, ruling out $k=1$.

For completeness, on a tag $i\le j\le k$ use the length distribution $P_{ij}$ of two independent uniform samples from the two original shells, including length zero. With $\langle P,Q\rangle_n=n\sum_\ell P(\ell)Q(\ell)$, use the unrounded distinct-tag and diagonal inequalities [2759, (8) and (12)][mixed]:
$$
\begin{aligned}
 \langle P_{ij},P_{ab}\rangle_n
    &\le 20/(n x_i x_a)+(144/(n x_i x_j x_a x_b))^{1/3}
                                    &&((i,j)\ne(a,b)),\\
 \langle P_{ij},P_{ij}\rangle_n
    &\le 2(1-x_j/(3x_i)+p/x_i)/x_i .
\end{aligned}
$$
They apply to the same original sites and remain upper bounds when the numerical populations are decreased preserving order, by monotonicity. Replace them numerically by $X_i=\tau+\alpha(x_i-\tau)$, choosing $\alpha\in[0,1]$ so their sum is $M=.54$. Keep the distributions unchanged.

Write $J_*=\binom{k+1}2$, $S=\sum_{i\le j}X_i$, and take the mixture with weights $X_i/S$ per tag $i\le j$. By summing as in [2759 §7][mixed], its squared norm is at most
$$
 \frac{(8/3)S-A+c_* T_*^2}{S^2},\quad
 T_*=\sum_{i\le j} X_i^{2/3}X_j^{-1/3},
$$
where $A=\tfrac23(k+1)M-2pJ_*-20J_*(J_*-1)/N>0$ and $c_*=.0577(1-1/J_*)$. Indeed $\sum_{i\le j}X_j=(k+1)M-S$, and the discarded diagonal in $T_*^2$ is at least $T_*^2/J_*$ by Cauchy–Schwarz, with $(144/N)^{1/3}<.0577$.

For positive $t,l_{ij}$ let $V=\sum_{i\le j}(2l_{ij}X_i+1/(l_{ij}^2 X_j))/3$. By AM–GM and $-1/S^2\le t^2-2t/S$, an upper bound is
$$
                      (8/3-2At)/S+At^2+c_*(V/S)^2.             \tag{11}
$$
To prove (11) less than $1.99$, subtract $1.99$ and multiply by $S$. The result is convex since $V$ is positive convex and $V^2/S$ is convex by the perspective of the square. Thus vertex tests suffice on each simplex with fixed parameters. Initial vertices have first $r$ entries $\tau+(M-k\tau)/r$ and remaining entries $\tau$, for $r=1,\dots,k$. The rational list in **verify_angles** uses zero-based pairs of vertex indices to split at the edge midpoint, replacing the first and then the second indexed vertex to give the two covering children. Each leaf specifies $100t$ and then $10l_{ij}$ in lexicographic tag order.

| $k$ | cells | maximum vertex bound, rounded up |
|---:|---:|---:|
| 2 | 3 | 1.953428 |
| 3 | 2 | 1.988126 |
| 4 | 10 | 1.985015 |

But the mixture has at most $L+1$ labels, so its squared norm is at least $n/(L+1)\ge2N/(N+2)>1.99$. This contradiction proves the conditional theorem. $\square$

[mixed]: https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md
[order]: https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
[center]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[R]: https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/36e34fe1b504f738dfa0fadf10bc50247672688c/Erdos-132-convex-lattice/symmetric-two-list-terminal-2777/theorem.md

[refill]: https://github.com/blakestone-x/math/blob/f616b7193137ad5c47ffe1858df8cc49b26efaa3/Erdos-132-convex-lattice/refilled-pin-shells-terminal-2792/theorem.md
