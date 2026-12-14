# A conditional starting circle at 750,000 sites

Let $P$ be a set of $n\ge N=750{,}000$ distinct planar points. Normalize its two greatest distinct distances to $D>1$ and one. Let $L$ count all distinct positive distances. Write $A$ for the diameter endpoints, $B$ for the endpoints of unit pairs not in $A$, and
$$
 U=A\cup B,\qquad u=|U|,\qquad x=u/n.
$$
Write $H$ for the greatest population of **all of $U$** on a positive-radius circle. Write $M_0$ for the greatest population in $U$ on any one such circle with all pairwise angular differences rational in full turns.

Use the following tests on the **original** set. In every full diameter fan with $d\ge5$ mates in their short-arc order, mark mates $3,\ldots,d-2$ (one-based). In $B$ mark every site of unit degree one. Let $C$ be the number of unmarked sites of $U$ divided by $n$, before any further removals.

**Theorem 2815.** Suppose $L\le n/2$, the unit distance occurs on more than $n$ unordered pairs, and $M_0^2\le48n$. Then $H/n$ is **strictly greater** than the threshold in the applicable row.

| $C$ | threshold |
|---|---:|
| $[0,.50)$ | .0330 |
| $[.50,.52)$ | .0305 |
| $[.52,.53)$ | .0280 |
| $[.53,.54)$ | .0270 |
| $[.54,.55)$ | .0255 |
| $[.55,.56)$ | .0240 |
| $[.56,1]$ | .0230 |

All decimals denote rationals. The extra angular hypothesis is automatic in a failure of the two-rare-distances assertion by [2744, (1)][p2744]. This is a conditional concentration estimate, not a size cutoff for [Erdős–Pach #132](https://www.erdosproblems.com/132). We use the structural inequalities of [2791][p2791] with **new** frame bounds from [2811][p2811], not the old one-million-site implication at a lower order.

## 1. Populations and frame normalization

The witness-disk and deletion arguments of [2791, §1][p2791] and [2758, §1][p2758] give
$$
       x>\max(2/3,1-C/2),\qquad
       C\le.568\ \Longrightarrow\ |B|\ge(1-C)n-2.               \tag{1}
$$
In fact the marked diameter mates have unit degree zero; deleting them together with $\ell$ marked unit leaves loses at most $\ell$ unit pairs, so $n<\ell+3Cn/2$. For the second bound, $\ell>.025n$ suffices in [2758, (2)][p2758], amply met here. The two classes are separately strictly convex and every line meets $U$ in at most four sites.

In each comparison suppose toward a contradiction $H\le hn$ for the appropriate threshold $h$. In [2811][p2811] use circle bound $\overline H=hn$, phase bound $M_0$, and translation bound $K=12$ by [2786][p2786]. Consider a direct congruence class of $t\ge1$ distinct ordered tuples in $U$, each having distinct entries and arity at least two. The direct frames to a common ordered representative satisfy the two-template-point hypothesis. Use a normalizing count $v$ with $t\le v\le n$. Write
$$
     a=t/v,\qquad q=hn/v,\qquad z=\sqrt{a/v},\qquad
     B_d(a)=\frac{d a}{v}+a\sqrt{\frac{a}{4v}+\frac{12a^2}u}.
$$
Here $d$ bounds the number of frames at any fixed rotation angle. Then $q\ge z$ since $hn>\sqrt n$. The total ordered frame matches on $U$, divided by $uv^2$, are at most $a f(a)$, where $f$ may be either of the applicable bounds below. Indeed the normalized count is $a^2\eta$ with $\eta$ as in [2811][p2811]. Set $f(0)=0$ as well.

**Mixed frames** ($d=12$). Put
$$
 \begin{aligned}
 J(a)&=\frac{qz}2+
       \sqrt{\frac{q^2z^2}4+\frac{a^2}{v}
                    \left(\frac z2+\sqrt{\frac{z^2}4+2az}\right)},\\
 f_{\rm mix}(a)&=\min\left\{a,\,
       \sqrt{B_{12}(a)+q^2+(a/2-q)_+ z+J(a)}\right\}.             \tag{2}
 \end{aligned}
$$
To see this, multiply [2811, (2)][p2811] by $a^2$. With $s=\sqrt t$, the first term becomes $B_{12}(a)+az/2$. The secant slope $\gamma$ is at most one because $G$ has derivative at most one. The normalized contribution $t\Lambda/v^2$ is bounded by $J(a)$, substituting $\overline H$ for $(\overline H-s)_+$ in that term: $s/v=z$ and $I/(tv)=z/2+\sqrt{z^2/4+2az}$. The remaining $\overline H(\overline H-s)/v^2=q^2-qz$ gives (2) after dropping any negative part of $(a/2-q)z$.

**One-polygon frames** ($d=1$). Put
$$
 \begin{aligned}
 P_* &=\frac{q^2+48n/v^2}2,\\
 f_{\rm one}(a)&=\min\left\{a,\sqrt{ B_1(a)+\frac32 a z+
   \min\left(q^2,\frac{a^2}u+\frac{P_*}2+
                \sqrt{\frac{P_*^2}4+\frac{4u a^2}{v^2}}\right)}\right\}.
                                                                  \tag{3}
 \end{aligned}
$$
In [2811, (3)][p2811] multiply again by $a^2$ and bound $\Psi/v^2\le P_*$. The alternative $q^2$ in (3) comes from [2811, (2)][p2811] with $\gamma\le1$, $\Lambda\le s$ and $\overline H(\overline H-s)\le\overline H^2$.

Both functions are nondecreasing in $a$. At fixed $x$, writing $v=nb$ and $u=nx$, they can only increase when $n$ or $b$ is decreased in the ranges used here. For (2), $q^2+(a/2-q)_+z$ increases weakly in each of $z,q$ on $q\ge z$ (for the $q$ comparison take the larger $q$ first). For (3) note $n/v^2=1/(nb^2)$ and $u/v^2=x/(nb^2)$. Also (2) is nonincreasing in $x$, and (3) **divided by $x$** is nonincreasing in $x$: every term under its outer square root, divided by $x^2$, is nonincreasing, including $\sqrt{P_*^2/4+4nxa^2/v^2}/x^2$.

## 2. Mixed anchors for $C\ge.568$

Take $h=.023$ and the unmarked anchors, omitting a remaining class of size below three if needed, so their count $v$ satisfies $Cn-4\le v\le n$. All of $U$ are pins. We spell out the use of [2791, §§2–3][p2791] to distinguish these structural inputs from its old numerical comparison.

* The original fan tests leave at most four retained mates per diameter fan; each retained $B$ has two extreme unit witnesses. The mixed usability test, the two monotone lists and the two cyclic expansions of the disjoint inner/outer twin pairs are exactly those used there. They lose at most $27u$ pin-anchor occurrences. Among full-cycle triples in the corresponding lists at least $uv\phi$ occurrences survive, $\phi=1-160/v$. The weighted equal-profile count $\nu$, normalized by $uv^2$, has the lower bound [2791, (3)][p2791]
$$
            \nu\ge x(6\phi-2n/v)^2/50.                          \tag{4}
$$
Here $6\phi>2n/v$, $L\le n/2$ and $v>4$.
* A congruent triple match has the direct pin correspondence by the outer-slot orientation. For ordinary triples (singleton middle) the two sign lists together use at most one triple of a prescribed similarity shape through a fixed middle, by the strict twin length comparison. For same-slot twin comparisons, physical inner-to-outer chords of equal length determine the same direct correspondence over both signs, with at most two matches for fixed source pin and chord pair. Consecutive triples and these directed chords use (2) since a first vector and starting site determine the tuple of a given direct class. In particular the angle multiplicity bound $d=12$ applies to their **geometric** classes, not to all sign occurrences counted as distinct frames.
* Keep $\alpha=5/2$, $b_4=\alpha/(\alpha^2-4)$, $r=h/x$ and $r_0=\alpha/\sqrt u$. Then $8<\alpha\sqrt u\le hn$ and $r\ge r_0$. Outside direct classes the nonscalar conic charge and noncongruent scalar charge of [2791, §3][p2791] are unchanged. In particular the scalar excess for triples containing twins uses at most two physical twin bisectors through a point and costs at most $16/v$ after normalization. Other scalar comparisons within an ordinary shape cost at most $r$ per normalized pair, with baseline $r_0$ across shapes. These geometric bounds require the witness conditions and threshold tests just stated, not $C\ge.57$ or $n\ge10^6$.

In detail, write $\tau$ for the number of twin blocks divided by $v$, $S=1-2\tau$ and $M=\min(1,2S)$. This $M$ is unrelated to the phase count $M_0$. The ordinary union has mass at most $M$ and each ordinary shape mass at most $S$. Applying the summation in [2791, (4)–(6)][p2791] with $f=f_{\rm mix}$ gives
$$
 \begin{aligned}
 O&=M\left(rS+r_0(M-S)+\max_{0\le a\le S}(f(a)-ra)\right),\\
 V&=2\tau\left(2r_0\tau+\max_{0\le a\le\tau}(f(a)-2r_0a)\right),\\
 \nu&\le O+V+2r_0(1-S^2-2\tau^2)+16/v+16\alpha^2 b_4^2u/v^2 .   \tag{5}
 \end{aligned}
$$
Only the within-class estimate $a f(a)$ has changed here. The counts use the full cycles, so there is no new supporting-edge assertion for filtered chords.

For each row below let $b$ be the lower $C$ endpoint minus $.00001$, giving $v\ge nb$. The lower $x$ bound $X$ follows from (1).

| $C$ | $X$ |
|---|---:|
| $[.568,.57]$ | .715 |
| $[.57,.58]$ | .71 |
| $[.58,.60]$ | .70 |
| $[.60,.65]$ | .675 |
| $[.65,1]$ | $2/3$ |

Use $n=N$, $v=Nb$, $u=NX$, $x=X$ throughout (4)–(5), except $u/v^2\le1/(Nb^2)$ in the last cost. This weakens the comparison: for fixed $a$ the ordinary expression in parentheses is $f(a)+r(S-a)+r_0(M-S)$, and the twin expression uses $2r_0(\tau-a)$, so no subtraction of an overestimated coefficient is used in isolation.

As in [2791, §3][p2791] bound both running maxima by prefix maxima on a grid of width $1/2048$, using the right endpoint in $f$ and left endpoint in its linear subtraction. In each $\tau$ box use largest $S,M$ for $O$, largest $\tau$ for $V$ and smallest $S,\tau$ for the third term in (5). The ordinary bound is nondecreasing in $S$ for fixed $M$ since $r\ge r_0$, and nondecreasing in $M$ as well. In every one of the 5,120 boxes the lower bound (4) exceeds the upper bound (5) by more than $.0001$.

## 3. All original $B$ anchors for $C\le.568$

Prove each closed implication $C\le c_0\Rightarrow H/n>h$:

| $c_0$ | $h$ |
|---:|---:|
| .500 | .0330 |
| .520 | .0305 |
| .530 | .0280 |
| .540 | .0270 |
| .550 | .0255 |
| .560 | .0240 |
| .568 | .0230 |

Here $v=|B|$, $b=v/n\ge1-c_0-2/n$, $x\ge1-c_0/2$ by (1). Take all $U$ pins and the **original** $B$ polygon including its marked sites. As in [2791, §4][p2791] use full-cycle oriented edges on the two monotone lists. Write $\nu$ now for their ordered equal-profile count divided by $uv^2$. The witness loss is at most $76u+2H(3u-2n)$ by [2758, §2][p2758]. Thus [2791, (7)][p2791] gives
$$
 \frac{\nu}x\ge \frac{(6\phi-1/b)^2}{55},
 \qquad\phi=1-\frac{76}{v}-\frac{2h}b(3-2/x),                   \tag{6}
$$
when the parenthesis is positive. The polygon is strictly convex, so oriented edges of one length have distinct directions, and congruent matches force direct pin correspondence. For edge-length masses $a_i$ (fractions of $v$), with $W=\sum_i a_i^2$, the congruent part therefore costs at most $\sum_i a_i f_{\rm one}(a_i)$.

Change the unequal-edge parameters to
$$
 \begin{aligned}
 \alpha&=7/3,\quad T=260,\quad b_p=\alpha/(\alpha^2-p)\quad(p=2,4),\\
 c&=\frac{x}{b}\left(\frac1T+\frac1v\right),\qquad
 \beta=\frac{1+T/v}{b}\left(\alpha\sqrt{x/n}+\frac{4T}{3n}\right),\\
 R_0&=\alpha b_2^2\sqrt{x/n}\left(\frac2b+\frac{b_2^2 x}{b^2}\right)
                 +\frac{4\alpha^2 b_4^2 x}{nb^2}.
 \end{aligned}
$$
The argument of [2758, §4][p2758], not its fixed numerical choice, yields
$$
 \nu\le\sum_i a_i f_{\rm one}(a_i)+c+\sqrt{c^2+\beta(1-W)}
                              +(1-W)h/x+R_0 .                  \tag{7}
$$
To check the parameter change: $\alpha>2$ and $\alpha\sqrt u>8$, so the bounds on conic packages use the same positive denominators $\alpha^2-p$. The charge for discarded starts of popular transitions remains at most $(1-W)H/u+R_0$. For the remainder the partial bijection for transitions with at least three realizing pin pairs is geometric, independent of $T$. The triangular weights on positive gaps have total at most $T^2/6$ in two gap variables and $T/4$ for the one-coordinate tent of slope $-2/T$; these bounds hold for any $T>0$. Hence the forward-transition sum is at most $(1-W)v^2(T^2/3+\alpha\sqrt u\,T/4)$. The same interval calculation on each paired monotone list gives $m^2\le 2cm+\beta(1-W)$ for the normalized surviving count $m$. These are the only uses of $\alpha,T$.

In (6)–(7) use $n=N$ and $b=1-c_0-2/N$, $v=Nb$, $u=Nx$. These replacements decrease the positive lower parenthesis and increase the upper bound weakly. Compare **after dividing by $x$**, still at fixed mass vector. The lower parenthesis decreases in $x$. The upper side divided by $x$ is nonincreasing by §1, since also $c/x$ is constant, $\beta/x^2$ decreases, and the nonconstant factor in $R_0/x$ is proportional to $2/(b\sqrt x)+b_2^2\sqrt x/b^2$, decreasing as $b_2^2 x<2b$.

Divide $[1-c_0/2,1]$ into 64 equal closed subintervals. Use the right endpoint for (6) and the left for (7) divided by $x$. **After** that reduction apply $\sqrt y\le R/2+y/(2R)$ with $R=.078$ to the radical in (7). Since $\sum a_i=1$, the upper estimate before division is bounded by
$$
 c+R_0+\frac R2+
 \max_{0\le a\le1}\left\{ f_{\rm one}(a)
                 +\frac{(1-a)h}{x}+\frac{c^2+\beta(1-a)}{2R}\right\}.
$$
The checker bisects the $a$ interval, using right endpoints for $f_{\rm one}$ and left endpoints in $1-a$. Across all 4,805 terminal boxes the lower parenthesis is positive and the comparison after division has margin greater than $.0001$.

This contradicts $H\le hn$ in each row. Together with §2 these closed comparisons cover the stated half-open tiers, including the change of method at $.568$. $\square$

**Reproduction.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The verifier uses fractions, rounding each square root used in an upper estimate strictly upward to the next multiple of $10^{-12}$ by integer square root. No unresolved interval is accepted. The margins printed are lower bounds rounded down in units of $10^{-9}$.

[p2744]: https://github.com/blakestone-x/math/blob/8ade9cda80bb7bd18a7810a860e503650d94e6cd/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
[p2758]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/b-cycle-angle-energy-2758/theorem.md
[p2786]: https://github.com/blakestone-x/math/blob/8ade9cda80bb7bd18a7810a860e503650d94e6cd/Erdos-132-convex-lattice/top-rank-translation-multiplicity-2786/theorem.md
[p2791]: https://github.com/blakestone-x/math/blob/ee71ccd6b4c62df0a682991334749e8a3a0f8198/Erdos-132-convex-lattice/twin-bisectors-supported-seed-2791/theorem.md
[p2811]: https://github.com/blakestone-x/math/blob/520337a5bbd78ee9fbe321bfc34c9e339965ef4e/Erdos-132-convex-lattice/two-frame-projections-2811/theorem.md
