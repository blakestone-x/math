# Matching scalar centers and a conditional starting circle at 500,000 sites

Let $P$ consist of $n\ge N=500{,}000$ distinct planar points. Normalize its two greatest distinct distances to $D>1$ and one. Write $L$ for the number of distinct positive distances, $A$ for the diameter endpoints, $B$ for all other sites incident to a unit pair, $U=A\cup B$, $u=|U|$, $x=u/n$. Let $H$ be the largest population of $U$ on any positive-radius circle. Let $M_0$ be the largest size of a subset of $U$ lying on such a circle with all its pairwise angular differences rational in full turns.

Use the **original** tests of [2815][seed]. In each diameter fan of $d\ge5$ mates in their short-arc order, mark positions $3,\ldots,d-2$ (one-based). Mark every member of $B$ of unit degree one. Let $Cn$ be the number of unmarked sites of $U$. A physical twin consists of an unmarked $Z\in A$ and a $Y\in B$ with exactly two unit neighbors $T_1,T_2$, where $ZT_1=ZT_2=D$. Write $\tau$ for the number of such pairs divided by $Cn$, before any other trimming. The proof gives $Cn>0$ under the hypotheses.

**Theorem 2841.** Suppose $L\le n/2$, more than $n$ unordered pairs realize the unit distance, and $M_0^2\le48n$. Then $H/n$ is strictly greater than the threshold in the applicable row.

| $C$ | $\tau$ | threshold |
|---|---|---:|
| $[0,.47)$ | any | .0378 |
| $[.47,.50)$ | any | .0320 |
| $[.50,.52)$ | any | .0275 |
| $[.52,.54)$ | any | .0250 |
| $[.54,.55)$ | any | .0230 |
| $[.55,.56)$ | any | .0220 |
| $[.56,.565)$ | any | .0211 |
| $[.565,.570)$ | any | .0207 |
| $[.570,.575)$ | $<.15$ | .0185 |
| $[.570,.575)$ | $\ge.15$ | .0203 |
| $[.575,1]$ | $<.10$ | .0179 |
| $[.575,1]$ | $\ge.10$ | .0199 |

Terminating decimals are rational. The hypothesis on $M_0$ holds in a failure of the two-rare-distances assertion by [2744, (1)][torsion]. This is a **conditional concentration theorem**, not a size cutoff or a resolution of [Erdős–Pach #132](https://www.erdosproblems.com/132). The main change to the one-polygon method is that the two ends of a scalar comparison specify a **matching** of possible heavy centers. For the mixed test we retain a secant term from the two-frame projection and the actual twin density, when useful.

## 1. Populations and frames

Use the structural arguments of [2815, §1][seed], not its old numerical threshold. Each class is separately in strictly convex position by its witness disks. On any subset the unit count is at most $3/2$ times the size by the diameter bound and Vesztergombi's second-distance bound. Marked diameter mates have unit degree zero and deleting the $\ell$ marked members of $B$ loses at most $\ell$ unit pairs. Consequently
$$
 n<\ell+3Cn/2,\qquad x>\max(2/3,1-C/2).
$$
In particular $Cn>0$. For $C\le.579$ this also gives $\ell>.025n$, so [2758, §1, (2)][one] gives $|B|\ge (1-C)n-2$. That comparison uses the original marks, restoration of at most two unit leaves and the active/inactive unit ledger; $\ell>.025n\ge2$ suffices.

In each row suppose $H\le hn$ at its indicated threshold $h$. We use the following two frame estimates. For a direct congruence class of $t$ distinct ordered tuples with at least two distinct entries from $U$, take the direct frames to the same ordered representative. Normalize by an anchor count $t\le v\le n$, and set
$$
 a=t/v,\qquad q=hn/v,\qquad z=\sqrt{a/v},\qquad
 G(y)=y/2+\sqrt{y^2/4+12a^2/u}.
$$
We have $q\ge z$, since $hn>\sqrt n$. For frames $g_i$ the total ordered frame matches $\sum_{i,j}|g_iU\cap g_jU|$, divided by $uv^2$, are bounded by $a f(a)$ below. Every frame has two distinct template points in its image of $U$, and the translation bound is 12 by [2786][translation]. A fixed rotation angle specifies a nonzero vector between the first two distinct physical positions; its multiplicity is thus at most 12. For directed edges on one strictly convex polygon the multiplicity is one.

For one-polygon edges use [2815, (3)][seed] unchanged:
$$
 \begin{aligned}
 P_*&=(q^2+48n/v^2)/2,\\
 f_1(a)&=\min\left\{a,\sqrt{\frac a v+aG(z)+az+
    \min\left(q^2,\frac{a^2}u+\frac{P_*}2+
                  \sqrt{\frac{P_*^2}4+\frac{4u a^2}{v^2}}\right)}\right\}.
 \end{aligned}                                                     \tag{1}
$$
It uses [2811, (2)–(3)][frames] with the circle bound $hn$ and angular count $M_0$.

For mixed classes use
$$
 \begin{aligned}
 J(a)&=\frac{qz}2+\sqrt{\frac{q^2z^2}4+
       \frac{a^2}v\left(\frac z2+\sqrt{\frac{z^2}4+2az}\right)},\\
 f_{12}(a)&=\min\left\{a,\sqrt{\frac{12a}v+qG(q)+(a-q)_+G(z)+J(a)}\right\}.
 \end{aligned}                                                     \tag{2}
$$
Indeed multiply [2811, (2)][frames] by $a^2$. With $\gamma$ the secant slope of the normalized $G$ from $z$ to $q$, the result bounds the square of the needed function by
$$
         12a/v+aG(z)+\gamma q(q-z)+\gamma\,t\Lambda/v^2 .
$$
Here $t\Lambda/v^2\le J(a)$ as in [2815, §1][seed], and $0\le\gamma\le1$. The middle terms equal $qG(q)+(a-q)G(z)$, including the equal-endpoint case. Replacing a negative coefficient by zero proves (2). The trivial cap $a$ applies in both (1) and (2).

Both functions are nondecreasing in $a$. At $u=nx,\ v=nb$, fixed $x,h$, they increase weakly as $n$ or $b$ decreases. For (2), $qG(q)+(a-q)_+G(z)$ increases weakly in $z$ and in $q\ge z$ separately; to increase both, first raise $q$. Also (2) decreases weakly with $x$, and $f_1(a)/x$ decreases weakly with $x$ by [2815, §1][seed] (all terms inside the radical divided by $x^2$ are nonincreasing).

## 2. A center-matching bound for a single polygon

Take all original $B$ as the anchor polygon, $v=|B|=nb$, and all of $U$ as pins. Use the counterclockwise edges of the full polygon, not edges made adjacent by filtering. We describe the refinement of [2758, §4][one] for ordered equal-rank profiles on **unequal-length** directed edges. A transition is a pair of matches in forward order in one matching of the same two pin lists. A transition is popular if its population of ordered pin pairs exceeds $\alpha\sqrt u$. Discard every match that starts a popular transition. Here
$$
           \alpha=9/4,\qquad b_2=61/100,\qquad b_4=\alpha/(\alpha^2-4).
$$
The notation $b_2$ here is a sharpened bound, not the old formula.

**Center count.** Call a positive-radius circle heavy if its population on $U$ exceeds $\alpha\sqrt u$. At each center of a heavy circle take a circle of greatest population $h_i$ there. Write $N_2$ for the number of these centers and $J_2=\sum h_i$ (finite, since three noncollinear points fix a circle). We have
$$
            N_2\le b_2\sqrt u,\qquad J_2\le\alpha b_2 u.             \tag{3}
$$
Indeed the pairwise intersections have size at most two, so Cauchy–Schwarz gives $J_2^2/u\le J_2+2N_2^2$. If nonempty, $t=N_2/\sqrt u$ satisfies $t\le\alpha/(\alpha^2-2)<\alpha/2$ by $J_2>\alpha t u$. The two-term union lower bound gives $u\ge J_2-N_2(N_2-1)$, whence $\alpha t-t^2<1$. Since $b_2<\alpha/2$ and $b_2(\alpha-b_2)>1$, we have $t<b_2$. Now $J_2\le(1+b_2^2)u<\alpha b_2u$.

**Center matching.** Let $e,f$ be a fixed pair of directed initial edges of unequal lengths. For a scalar popular transition the pin similarity has linear part $sR$ with $s>0$, $s\ne1$, $R$ a direct rotation. The source and target pin circles are heavy, with respective centers $c,c'$ on the perpendicular bisectors of $e,f$. By the radius exchange of [2752, §3][lag], corresponding initial endpoints $a\mapsto b$ satisfy
$$
                b=c'+s^{-1}R(a-c).
$$
Thus the **unique direct similarity taking the two ordered endpoints of $e$ to those of $f$** sends $c$ to $c'$. It is fixed before choosing the centers. In particular all possible contributing center pairs constitute a partial matching. For each such pair the pin similarity $X\mapsto c'+sR(X-c)$ is fixed too. Its pin radii are fixed by the initial edges, so the union of starts from all these transitions at this center pair costs at most $\min(h_c,h_{c'})$.

For each edge $e$ list the populations of the heavy centers on its bisector in decreasing order $h_{e,1},h_{e,2},\ldots$, padding with zeros. Any partial matching between the lists at $e,f$ has total minimum-weight sum at most
$$
                         \sum_{i\ge1}\min(h_{e,i},h_{f,i}).
$$
At every positive level the number of matches whose weights both reach that level is at most the smaller of the two counts reaching it; the sorted matching attains that bound. Sum over levels.

Write $a_j$ for the masses of the different edge lengths (counts divided by $v$), and $W=\sum a_j^2$. The first sorted positions cost at most $H(1-W)v^2$ in total. Two distinct centers share at most two edge bisectors counted with multiplicity: the line they determine fixes an unoriented edge direction and one strictly convex polygon has at most two such edges. Thus at most $2\binom{N_2}2\le N_2^2$ edges $f$ have a second center. Also
$$
        \sum_{e,i\ge2}h_{e,i}
          \le2\sum_{c<c'}\min(h_c,h_{c'})\le N_2J_2 ,
$$
where $c<c'$ uses any indexing: pair each secondary center with the primary one of that edge. For each such $f$, its cost after the first position summed over $e$ is bounded by this last display. Consequently the **total scalar deletion cost** is at most
$$
                  H(1-W)v^2+N_2^3 J_2 .                            \tag{4}
$$
In particular it is unnecessary to charge a secondary center against every primary center if the opposite edge has no second center. This argument counts starts, not transitions, and requires no restriction on the number of later matches at a fixed start.

## 3. Single-polygon comparison

For $C\le.579$ use the same full $B$ polygon and $U$ pins. Choose one original witness per site (diameter mate for $A$, unit neighbor for $B$). Use the usability test of [2758, §2][one], so the two linear pieces at each pin are strictly monotone in distance and follow the full forward polygon order. For an edge read forward in such a list its profile is the ordered pair of original distance ranks. Let $\nu$ be the count of ordered equal-profile matches, including self-pairs, divided by $uv^2$. The structural formulas [2815, §3][seed] give, with the change (4),
$$
 \begin{aligned}
 \nu/x &\ge (6\phi-1/b)^2/55,\qquad
 \phi=1-76/v-\frac{2h}b(3-2/x),\\
 \nu &\le \sum_j a_j f_1(a_j)+c+\sqrt{c^2+\beta(1-W)}
                         +(1-W)h/x+R_0,\\
 c&=\frac{x}{b}\left(\frac1T+\frac1v\right),\qquad T=245,\\
 \beta&=\frac{1+T/v}{b}
               \left(\alpha\sqrt{x/n}+\frac{4T}{3n}\right),\\
 R_0&=\frac{\alpha b_2^4 x}{b^2}\sqrt{x/n}
                    +\frac{4\alpha^2 b_4^2 x}{nb^2}.              \tag{5}
 \end{aligned}
$$

Here are the input checks to distinguish the estimates from the earlier threshold.

* The number of edge occurrences is at least $uv-76u-2H(3u-2n)$ by the fan and contiguous-block charges of [2758, §2][one]. The absolute gaps $j$ sum to at most $2L$ per pin, and the distinct two-rank profiles have total squared weight at most $2L\sum_{j=1}^5(6-j)^2\le55n$ with weight $(6-j)_+$. This gives the lower bound by Cauchy–Schwarz, using $6\phi>1/b$ checked below. Equal lengths force direct pin correspondence by orientation, giving the frame term in (5).
* The conic-package deletion argument of [2752, §3][lag] applies unchanged: $\alpha>2,\ \alpha\sqrt u>8$, and a line contains at most four sites of $U$. The nonscalar cost before normalization is at most $4\alpha^2 b_4^2u^2$. The scalar cost is (4); (3) and division by $uv^2$ give exactly the two error terms in $R_0$ along with the main $(1-W)h/x$.
* For the remaining unequal matches the partial bijection of [2752, §2][lag] and the one-polygon interval count [2758, §4][one] hold for any $T>0$. In particular lags $(j,k)$ of population at least three form a partial bijection for fixed initial edges; the folding test uses true directed edges and forward orientation. All surviving transitions have population at most $\alpha\sqrt u$. Summing $(1-(j+k)/T)_+$ costs at most $(1-W)v^2(T^2/3+\alpha\sqrt u\,T/4)$. The interval second moment therefore gives $m^2\le2cm+\beta(1-W)$ for the remaining normalized count $m$, as used in (5). Neither the new bound for scalar starts nor the values of $\alpha,T$ change this step.

We prove the following closed implications $C\le c_0\Rightarrow H/n>h$. The last column is a tangent parameter.

| $c_0$ | $h$ | $R$ |
|---:|---:|---:|
| .470 | .0378 | .0800 |
| .500 | .0320 | .0800 |
| .520 | .0275 | .0820 |
| .540 | .0250 | .0830 |
| .550 | .0230 | .0840 |
| .560 | .0220 | .0855 |
| .565 | .0211 | .0855 |
| .570 | .0207 | .0840 |
| .571 | .0203 | .0830 |
| .575 | .0185 | .0810 |
| .579 | .0179 | .0810 |

In each row use $n=N,\ b=1-c_0-2/N$, which weakens the estimates in (5) since $x>2/3$ and by §1. Compare the two bounds **after division by $x$**. Partition $[1-c_0/2,1]$ into 64 closed equal parts. Use the right endpoint for the decreasing positive lower parenthesis. For the upper bound divided by $x$ use the left endpoint, **except** use the right endpoint in $\sqrt{x/N}$ in $R_0/x$. This exception matters: the new secondary cost divided by $x$ increases. The remaining terms are nonincreasing, by (1), constancy of $c/x$, and decrease of $\beta/x^2$.

Only after that endpoint choice, use $\sqrt y\le R/2+y/(2R)$ in the remaining radical and $\sum a_j=1$. The upper bound before division at the left endpoint, using the adjusted $R_0$, becomes
$$
 c+R_0+R/2+
 \max_{0\le a\le1}\left\{ f_1(a)+(1-a)h/x+
                  \frac{c^2+\beta(1-a)}{2R}\right\}.
$$
The checker bisects $a$, using the right endpoint for $f_1$ and the left for the two linear terms. All 7,231 terminal boxes give a positive lower parenthesis and a strict lower-minus-upper margin after division greater than $.0001$.

## 4. Mixed comparison

For $C\ge.571$ use the unmarked anchors, omitting any class smaller than three as in [2791, §§2–3][mixed]. Their count satisfies $Cn-4\le v\le n$. Use all $U$ as pins. The $A$ anchors use one diameter witness, the $B$ anchors the two extreme witnesses among **all original unit neighbors**. A pin uses one original witness. The usability, order and consecutive-triple tests of [2815, §2][seed] apply under these conditions, which we recall:

* The fan tests leave at most four diameter mates per original fan and every retained $B$ has at least two unit neighbors. Using [2776, (2)][triples] costs at most $27u$ incidences. There are two monotone lists at each pin in the cyclic order of singleton and twin blocks; the two full cycles expand each twin in opposite orders. This is the protected order of [2737, §2][order], not joint convexity. Its twin is exactly a physical pair as defined here when both sites survive. Indeed an unprotected $Z$ is at distance $D$ from both end witnesses of $Y$, and any third unit neighbor in between would be strictly farther than $D$ from $Z$.
* These physical pairs form a matching even before the small-class drops. The two diameter circles about the two witnesses have intersections at separation at least $\sqrt3D>D$, so $Y$ has at most one such $Z$. Conversely the two witnesses are the extreme mates of $Z$: the unit disk at $Y$ covers the diameter fan and its boundary cuts the diameter circle in those two points. The far unit intersection is farther than one from $Z$ by [2737, §2][order]. Thus $Z$ has at most one such $Y$. In rows requiring $\tau\ge.10$ both classes already have at least $.10 Cn>3$ members, so **there are no drops** and the proportion after drops equals $\tau$.
* Count triples consecutive in a full cycle that are read forward within the corresponding list. With $d_X$ discarded anchors at pin $X$, at least $v-5d_X-4$ starts remain. Thus there are at least $uv\phi$ occurrences for $\phi=1-160/v$. Absolute outer spans $j$ sum to at most $4L$ per pin. Using $(6-j)_+$, the sum of squared weights of the original rank-triple profiles is at most $2L\sum_{j=2}^5(j-1)(6-j)^2\le50n$. The count $\nu$ now denotes ordered equal-profile **triple** matches, including self-pairs, divided by $uv^2$. The profile is the ordered triple of original ranks, so its strict monotonicity also identifies the list sign.

Let $t$ denote the twin proportion among the $v$ anchors after drops, $S=1-2t$, $M=\min(1,2S)$. Put
$$
 \alpha=5/2,\quad b_4=\frac{\alpha}{\alpha^2-4},
 \quad r=h/x,\quad r_0=\alpha/\sqrt u.
$$
Here $8<\alpha\sqrt u<hn$, $r\ge r_0$ and $6\phi>2n/v$. With (2) as the frame function, [2815, (4)–(5)][seed] gives
$$
\begin{aligned}
 \nu&\ge x(6\phi-2n/v)^2/50,\\
 O&=M\left(rS+r_0(M-S)+\max_{0\le a\le S}(f_{12}(a)-ra)\right),\\
 V&=2t\left(2r_0t+\max_{0\le a\le t}(f_{12}(a)-2r_0a)\right),\\
 \nu&\le O+V+2r_0(1-S^2-2t^2)+16/v+16\alpha^2 b_4^2u/v^2 .       \tag{6}
\end{aligned}
$$
Specifically the first and last rays have positive determinant and fix the direct pin correspondence for congruent matches. The two signs use at most $Mv$ different ordinary triples (singleton middle) and at most $Sv$ per similarity shape by the strict twin length comparison in [2791, §2][mixed]. For same-slot twin comparisons equal-length physical chords in inner-to-outer order give one direct correspondence over both signs, with at most two matches per ordered chord pair and source pin. These are the two uses of (2). The other terms are unchanged: the cross-shape, scalar and nonscalar costs from [2791, §3][mixed] require only the stated fan bounds and the $\alpha\sqrt u$ tests; in particular at most two physical twin bisectors through one point yield the $16/v$ term.

The following rows give $H/n>h$ on their **closed** ranges, requiring $t\ge t_0$.

| $C$ | $X$ | $h$ | $t_0$ |
|---|---:|---:|---:|
| $[.571,.575]$ | .7125 | .0203 | .15 |
| $[.575,.580]$ | .7100 | .0199 | .10 |
| $[.579,.580]$ | .7100 | .0179 | 0 |
| $[.580,.585]$ | .7075 | .0179 | 0 |
| $[.580,.600]$ | .7000 | .0199 | .10 |
| $[.585,.600]$ | .7000 | .0199 | 0 |
| $[.600,.650]$ | .6750 | .0199 | 0 |
| $[.650,1]$ | $2/3$ | .0199 | 0 |

Use $X$ as a lower bound on $x$ by §1. With $b$ the lower $C$ endpoint minus $.00001$, put $u=NX,\ v=Nb,\ x=X$ in (6), except use $u/v^2\le1/(Nb^2)$ in the last term. This only weakens the comparison: for fixed $a$ the subtracted pieces combine with the positive terms as $r(S-a)+r_0(M-S)$ and $2r_0(t-a)$, respectively. Compute prefix maxima on a mesh of width $1/2048$, charging the right endpoint in $f_{12}$ and the left in the subtracted terms. For each $t$ interval starting with index $\lfloor2048t_0\rfloor$ use largest $S,M$ for $O$ (monotone since $r\ge r_0$), largest $t$ for $V$ and smallest $S,t$ for the cross term. The checker gives strict margin greater than $.0001$ in each of the 7,477 mixed boxes.

For $\tau\ge.15$ in $[.570,.575)$, §3 covers through $.571$ and the first mixed row covers the rest; at smaller $\tau$ use §3 through $.575$. For $C\ge.575$ the $.0199$ rows cover all $\tau\ge.10$, while for the lower requirement of $.0179$ use §3 through $.579$, then the unrestricted mixed rows. All earlier bands follow directly from §3. This proves the theorem. $\square$

**Reproduction.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). Each upper square root uses a strict upper bound by integer square root at precision $10^{-12}$. Every box must pass; no depth or iteration cap is treated as an exclusion. The numeric certificate concerns the stated inequalities only.

[seed]: https://github.com/blakestone-x/math/blob/e2b721c10338f9e31ab65d6bbf34ecf03cdb1cf4/Erdos-132-convex-lattice/phase-bounded-starting-circle-2815/theorem.md
[one]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/b-cycle-angle-energy-2758/theorem.md
[lag]: https://github.com/blakestone-x/math/blob/942dc8b7a88d8e7e6da3ccef5cfda04c6da6c70f/Erdos-132-convex-lattice/all-pairs-lag-seed-2752/theorem.md
[frames]: https://github.com/blakestone-x/math/blob/520337a5bbd78ee9fbe321bfc34c9e339965ef4e/Erdos-132-convex-lattice/two-frame-projections-2811/theorem.md
[translation]: https://github.com/blakestone-x/math/blob/8ade9cda80bb7bd18a7810a860e503650d94e6cd/Erdos-132-convex-lattice/top-rank-translation-multiplicity-2786/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/ee71ccd6b4c62df0a682991334749e8a3a0f8198/Erdos-132-convex-lattice/twin-bisectors-supported-seed-2791/theorem.md
[triples]: https://github.com/blakestone-x/math/blob/c22054df83ecc8c34a8bed2d4c341b8e38449a4a/Erdos-132-convex-lattice/mixed-triple-profiles-2776/theorem.md
[order]: https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
[torsion]: https://github.com/blakestone-x/math/blob/8ade9cda80bb7bd18a7810a860e503650d94e6cd/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
