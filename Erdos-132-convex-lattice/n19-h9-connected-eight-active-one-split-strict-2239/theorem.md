# Strict-gap nonagons: one extra diameter leaf on a seven-letter spine

Let nineteen distinct planar sites determine exactly nine positive distances and have exactly nine strict hull vertices. Write $D>1$ for the diameter after normalizing the second largest length to one, and put
$$
 m=\text{minimum length},\qquad p=D^2-1,\qquad
 \sigma=D-1,\qquad w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** Suppose $m<w$ and the diameter graph is one tree on eight active sites plus eleven isolates. Suppose deleting a leaf $Q$ from that tree leaves a path $P_1,\ldots,P_7$ in path order, with $Q$ a strictly intermediate diameter mate in the fan at some $P_\ell$, $2\le\ell\le6$. Then at least two distinct distances each occur on at most nineteen unordered pairs.

Only the specified one-split case is treated here. No global multiplicities are transferred to the pruned configuration. The two decisive terminal patterns have different algebraic equations; we keep their signs and the respective minimum-distance comparisons separate.

## 1. The incidence ledger

Suppose the conclusion fails. Call lengths below one **low**. Call a site active if it belongs to a diameter pair. We use [2226](../n19-h9-connected-high-occupancy-strict-2226/theorem.md), including its geometric inputs in §§1–2, and the [local note of 2230](../n19-h9-connected-nine-active-strict-2230/mixed.md), not the nine-active application. We record the inputs to fix the accounting.

* There are seven low levels; the ratios of successive levels from $m$ through one are at most two. We have $D<1.174$, $m<.1962$, $\sigma<m<w<2\sigma/\sqrt3$, and $p>m^2+\sqrt3m$. All active sites are strict hull vertices. Each inactive site is within one of every site and has at most two unit contacts, called supports, all active. The pruned letter $Q$ cannot support an inactive site, by the strict redundancy of the intermediate disk in [2218 §1](../strict-gap-connected-nonagon-single-level-2218/theorem.md). The seven retained letters have cyclic order $1,3,5,7,2,4,6$ up to reversal.
* Let $e$ count marks (unit pairs of strict hull vertices), $5\le e\le7$, and let $h$ be the unit degree of the unique inactive strict hull vertex $T$. Write $e_A=e-h$ for the active marks. Let $j_0,t_0$ count the doubly supported and unsupported sites among the ten **nonvertices**. By unit richness and 2226,
$$
           20\le e+10-t_0+j_0,\qquad j_0\le5 .
$$
Thus $t_0\le2$. Also $j_0\ge4$: for $e=7$ use [1773](../n19-h9-seven-marks-full-support-forces-weak-gap-1773/theorem.md), since $t_0=0$ would force $p\le m^2+\sqrt3m$.
* On **all eleven** inactives, let $B$ be those with unit support, $I$ the others, $i=|I|=t_0+[h=0]$ and $b_0=|B|=11-i$. Each double occupies a distinct transition on the unit disk intersection of the retained letters, at the two supports. The ordinary transitions are $(6,1),(7,2)$ and the seams are $(l-1,l+1)$ with pivot $l\in\{2,3,4,5,6\}$. If $h=2$, $T$ occupies an ordinary transition: by [1867, Where marks can occur](../second-distance-occupancy-defect-1867/theorem.md) in the original active order, an inactive hull vertex in a single fan step can mark only its common pivot, and in an ordinary gap can mark only the opposite ordinary endpoints. The two steps created by the split are single fan steps.
* Let $o$ count occupied ordinary transitions and $S$ be the set of occupied seam pivots, called selected, with $s=|S|$. We therefore have
$$
 s+o=j_0+[h=2],\qquad
 20\le e_A+b_0+s+o,\qquad s\ge9-e_A+i-o .                         \tag{1}
$$

Call a site in $B$ attached if it has an active minimum neighbor. Write $8-\alpha$ for the number of active-to-$B$ minimum edges, $k$ for the component count of the minimum graph on $B$, $\varepsilon$ for the number of active-active minimum edges, and $L$ for the number of incidences of a selected seam site with an attached minimum neighbor in $B$. Since $i\le2$ or $i=3$ with $T\in I$, the local note of 2230 gives
$$
 \alpha\ge0,\quad k\ge1,\quad
 \alpha+k\le2i+\varepsilon-1,\qquad
 2s\le2k+2(b_0-8+\alpha)+L .                                   \tag{2}
$$
Here $\varepsilon\le1$ and can be positive only for a terminal split ($\ell=2,6$), on the pair of leaves at that pivot. In particular $i\ge1$. Equality in the last bound forces **each unattached** site of $B$ to have two distinct selected seam sites as minimum neighbors.

## 2. The angular dictionary

Write pair names also for lengths. Put
$$
 \theta_l=\angle P_{l-1}P_lP_{l+1},\quad z_x=2D\sin(x/2),\quad
 \tau=\arccos((1+1/D)/2).
$$
All five turns are in $(0,\pi/3)$, with sum less than $\pi$. All selected turns equal the same $\lambda$; put $z=z_\lambda<1$. The occupied seam site $X_l$ lies on the ray from $P_l$ to the midpoint of its two supports at distance $m$ from $P_l$. Thus
$$
              p/m=m+2\sqrt{1-z^2/4}=2D\cos(\lambda/2)-m.        \tag{3}
$$

### Candidates and local tests

By 2226 §1 the only possible active marks are the two ordinary **legs** $P_1P_7,P_2P_6$ and four actual hinges. Number the hinges by $l=2,3,4,5$; the retained hinge is $P_{l-1}P_{l+2}$ using turns $\theta_l,\theta_{l+1}$. At the split pivot $\ell$ write $\theta_\ell=u+v$, with $u$ adjacent to the ray to $P_{\ell-1}$ and $v$ to $P_{\ell+1}$. The actual hinge $\ell-1$, if present, uses $u$ instead of the full turn and ends at $Q$; the actual hinge $\ell$, if present, uses $v$ instead and starts at $Q$. All others are unchanged. For turns $x,y$ in either reading the squared hinge length is $D^2-H(x,y)$ with
$$
 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p .
$$
Equality gives a mark. Since $H$ strictly increases in either angle, a **retained** equality cannot touch the split. We have $H(\tau,\tau)=p$ and $z_\tau^2=D\sigma<.25$.

Use these tests from 2226 §§2–3:

1. Four consecutive selected turns are impossible. Three consecutive selected turns make both intervening retained hinges low. A single split in the middle of a selected triple cannot mark both actual hinges of that triple.
2. When both ordinary transitions are occupied and at least one of $2,3,5,6$ is selected, both ordinary legs are low. If $2,3$ and $(6,1)$ are occupied, the first retained hinge is low. If $5,6$ and $(7,2)$ are occupied, the last retained hinge is low.

All selected seam sites are nonvertices. In test 2 an ordinary double can be $T$: the [local claim of 1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md) used in those readings only needs ten further mutually low sites at distance at most one from each of the six letters, including the three actual doubles with their stated exact supports. Choose ten of the eleven inactives containing those three.

### Terminal and interior incidences

We call an incidence counted by $L$ a slot. By 2230 §§5–6 of the local note, for a slot at $X_j$ the attached neighbor must be attached to a leaf $R$ sharing a diameter mate $U$ with $P_j$. There is at most one slot per $(X_j,U)$ and
$$
                         P_jR/m\le D+z .                       \tag{4}
$$
The possible $U$ are $P_2,P_6$ (respectively $j=3,5$) and, for an interior split, $P_\ell$ ($j=\ell-1,\ell+1$). In particular a terminal split gives $L\le2$.

A slot is impossible when $\lambda\le\tau$. Indeed let $\xi=\angle P_jUR$, so $P_jR=z_\xi$. Using the other retained mate of $P_j$ on the three-edge path ending at $R$ yields $H(\lambda,\xi)\ge p$ and $\xi\ge\tau$. But then
$$
 z_\xi/m>(\sqrt3/2)\sqrt{D/\sigma}>2.24>D+z .
$$

### A chord comparison

Each pair of successive path steps forms a chord of length $z_x$ at turn $x$. Across three turns $x,y,w'$ the two successive such chord vectors have angle $(x+w')/2+y$ between them. Indeed the forward diameter vectors rotate by $\pi$ plus the intervening turn, up to reflection. In particular, for $d>c$ the length over turns $(d,d,c)$ or their reverse is strictly less than the length over $(d,c,d)$. The former vectors have lengths $z_d,z_c$ with angle $(3d+c)/2>d+c$, the latter lengths $z_d,z_d$ with angle $d+c$. Increasing the shorter length after decreasing the angle increases the squared norm by
$$
           (z_d-z_c)(z_d+z_c+2z_d\cos(d+c))>0
$$
since $d+c<2\pi/3$.

## 3. Disjoint reduction

By the four-run test $s\le4$, so $e_A+o\ge6$ by (1). We have $s\ge2$ from $j_0\ge4$.

* If $o=2$, both ordinary legs are low, hence $e_A=4$ and $s=4$ by (1). All four actual hinges are marked. The omitted pivot can only be $3,4,5$. Omitting $3$ or $5$ gives a selected triple whose two low retained hinges can both be changed only by splitting its middle, forbidden by test 1. Omitting $4$ loses both terminal retained hinges by test 2, and one split cannot change both.
* Thus $o\le1$ and $s=3$ or $4$. When $s=4$, $e_A\ge5$. When $s=3$ we have $o=1$, $i=1$, $e_A=6$: all actual hinges and both ordinary legs are marked.

For later use, we collect the trigonometry for two terminal words. This calculation is conditional on the stated marks, not an assumption in the other cases.

### Terminal balance

Suppose the turns are $(b,b,a,b,d)$ with $0<a<b$, $d=b$ or $a$, $H(a,b)=p$ and both ordinary legs one. Define
$$
 A=a/2,\quad B'=b/2,\quad \beta=2B'+A,\quad \delta=B'+A,\quad
 C=(3b+a+d)/2 .
$$
The leg $P_2P_6$ has length $2z_b\cos\delta=1$ by the chord formula. Thus
$$
       z_a=p,\qquad 2D(\sin\beta-\sin A)=1,\qquad
       \sin A=p/(2D),\qquad \sin\beta=D/2.                    \tag{5}
$$
Both $A,\beta$ are in $(0,\pi/2)$.

To use the other leg put $t_0'=0$, $t_j'=\theta_2+\cdots+\theta_{j+1}$ for $1\le j\le5$. In complex coordinates the forward vectors normalized by $D$ are $(-1)^j\exp(\mathrm i(t_j'-C))$, $j=0,\ldots,5$. The first and last sum to $-2\mathrm i\sin C$. The interior four sum to a vector of length $1/D$ with direction $\pi/2+(b-d)/2$: the two chord directions are $\pi/2+3b/2-C$ and this plus $a+b$. Equality of the two leg lengths forces the imaginary part of the interior sum to be $\sin C$, since $0<C<\pi/2$. Thus
$$
                        D\sin C=\cos((b-d)/2).                 \tag{6}
$$

## 4. Four selected pivots

At least three actual hinges are marked since $e_A\ge5$. If the omitted pivot is $3$ or $5$, reflect to omit $3$. The turns are $(d,c,d,d,d)$ with $d=\lambda$. By the triple test $H(d,d)>p$. Then $H(d,c)=p$, since otherwise at most two low retained hinges could be changed. In particular $c<d$. Marking both last hinges would require splitting the middle of the selected triple, excluded by test 1. Thus both ordinary legs must be marked. But $P_2P_6<P_1P_5\le1$ by the chord comparison of §2, a contradiction.

Omitting $4$ gives $(b,b,a,b,b)$ with $b=\lambda$. Among $H(b,b)$ and $H(b,a)$ exactly one equals $p$: if neither does, at most two actual hinges can be marked; if both do, every split is forbidden.

**Case $H(b,b)=p$.** Then $b=\tau$ and the split must be at $4$. The ordinary leg $P_2P_6\le2z_\tau<1$, so $e_A=5$ and (1) forces $o=1$, $i=1$. Here $\varepsilon=0$, so (2) forces $\alpha=0$, $k=1$, $L\ge2$, impossible at $\lambda=\tau$.

**Case $H(b,a)=p$.** Then $b>\tau>a$. Only a terminal split is allowed, say at $2$ after reflection. Just one terminal hinge can be restored. Hence $e_A=5$, both ordinary legs are marked, and the restored first hinge uses subturn $a$ by strict monotonicity. We have $o=i=1$ by (1). If $\varepsilon=0$, again $L\ge2$, requiring the slot at the unsplit terminal fan $P_6$. But there $P_5P_7=z_b>1/2$ by (5), while (4) gives at most $m(D+z)<.1962(2.174)<1/2$. Therefore $\varepsilon=1$ and
$$
                         P_1Q=2D\sin((b-a)/2)=m .             \tag{7}
$$

Here $d=b$ in the terminal balance. Now $C=2\beta-A$, $\sin C=1/D$ by (6), and $\cos C=\sqrt p/D$. Substituting in $\sin A=\sin(2\beta-C)$ using (5) gives
$$
 p=D\sqrt{(4-D^2)p}-2+D^2,\qquad
                         D^2(4-D^2)p=1 .
$$
The product increases for $1<D<1.174$ (both $D^2(4-D^2)$ and $p$ increase), so comparison at $1.13,1.14$ gives $1.13<D<1.14$. By (5), $\beta>.600$ and $A<.133$, using that $p/(2D)$ increases. Then $b-a=\beta-3A>.201$ and $P_1Q>2\sin(.1005)>.20>m$, contradicting (7).

## 5. Three selected pivots

We have $o=i=1$ and all six active marks. Reflect to take $\ell=2,3,4$. Every unshortened or shortened turn in a marked hinge uniquely determines its partner by strict monotonicity.

### Central split, $\ell=4$

The five turns must be $(a,b,a+c,d,c)$, with $H(a,b)=H(c,d)=p$: the two subturns at $4$ equal the respective outside angles $a,c$. If $4$ is selected then $2,6$ cannot be, so $3,4,5$ are selected, forbidden by the middle-split test. Otherwise three of $a,b,d,c$ are equal. One entire marked pair is equal, hence has both turns $\tau$, and the other pair then also equals $\tau$. This gives $P_2P_6\le 2z_\tau<1$.

### Next-to-terminal split, $\ell=3$

Now the turns are $(a,b+c,d,c,d)$ with $H(a,b)=H(c,d)=p$. The three selected angles must equal $d$, since $b+c$ and $c$ cannot both be selected. If $b+c=d$, we have $P_2P_6<P_3P_7\le1$ by §2, impossible. Hence $a=d$: otherwise only $4,5,6$ can be selected, contradicting the triple test on two unchanged marked hinges. This gives $b=c$, and the word is
$$
                         (d,2c,d,c,d).
$$

We claim there are no slots. At $P_2$ the necessary pivot $3$ is not selected. At $P_6$ selection of $5$ requires $c=d=\tau$, already precluding a slot. At $P_3$ the leaf is $Q$ and $P_2Q=P_4Q=z_c$, so either incidence would need $z_c/m\le D+z$ with $z=z_d$. But
$$
                 W=P_3P_7=2z\cos((d+c)/2)\le1,\qquad W z_c=p.
$$
Thus $D+z\ge p/m$, and (3) with $D<1+m$ gives $z>(\sqrt7-1)/2>.82$. Since $W>z$, we get $z_c<.38/.82<.464$, $c<.48$, and $\cos((d+c)/2)>.72$. This makes $W>1$.

So $L=0$. Also $\varepsilon=0$, and (2) gives $\alpha=0$, $k=1$. As $b_0=10$ and $s=3$, equality holds in the last bound of (2). Consider the unique ordinary double $Y$. It is unattached: by 2230 §2 both its supports would have to be diameter mates of its attachment, but neither ordinary pair has a common mate. Thus $Y$ has two distinct selected seam sites as minimum neighbors.

The one-step cap in 2230 §2 forbids a diameter between respective supports of minimum neighbors in $B$. If $Y$ uses $(6,1)$ its neighbors cannot use $5,7,2$ as supports, leaving just $X_2,X_5$. If $Y$ uses $(7,2)$ they cannot use $6,1,3$, leaving just $X_3,X_6$. The corresponding pivots are then at distance at most $4m$ via the two seam sites and $Y$. Yet $P_3P_6=1$ and
$$
  (P_2P_5)^2=D^2-H(2c,d)>D^2-2H(c,d)
           =1-p>.62>16(.1962)^2 ,
$$
where doubling $c$ less than doubles the sine factor and decreases the cosine factor. This excludes the next-to-terminal split.

### Terminal split, $\ell=2$

The turns are $(u+a,b,a,b,a)$, with $H(a,b)=p$ and $u>0$ the angle from $P_1$ to $Q$ at $P_2$. We have $P_2P_6=2z_b\cos((a+b)/2)=1$, hence $z_a=p<.38<1/2<z_b$. Three equal selected turns force $u+a=b$. Thus we can apply (5)–(6) to the word $(b,b,a,b,a)$ with $d=a$. Here $C=\beta+\delta$, and
$$
  \cos(B'-A)=2\sin\beta\sin(\beta+\delta)
              =\cos\delta-\cos(3\beta-B').
$$
It follows that $\cos(3\beta-B')=-2\sin A\sin B'$. With $t=\cot B'$ and $\sin\beta=D/2$, we obtain
$$
 t=\frac{2+3p-p^2}{pD\sqrt{3-p}} .
$$
Indeed $\cos3\beta=-p\sqrt{3-p}/2$ and $\sin3\beta=D(2-p)/2$. Also $\sin A=\sin(\beta-2B')=p/(2D)$ gives
$$
                     t^2-2D\sqrt{3-p}\,t-1-2p=0 .
$$
Substitution and multiplication by $p^2D^2(3-p)$ give
$$
                    4(2p^4-4p^3-6p^2+1)=0.
$$
The quartic in parentheses decreases strictly on $(0,.38)$ and changes sign between $.372$ and $.373$. Hence $D<1.172$, $\beta<.6262$ and $A>.159$ by (5). But then
$$
               P_1Q=2D\sin((b-a)/2)<D(\beta-3A)
                          <1.172(.1492)<.175 .
$$
On the other hand $z=z_b>1/2$ in (3) implies $m>.175$: otherwise $p<.175(.175+1.938)<.372$ since $\sqrt{1-z^2/4}<.969$. This contradicts minimum separation.

All branches are excluded. $\square$

## Reproduction

Run `python3 -B verify.py` with assertions enabled and compare with [replay.txt](replay.txt). The [checker](verify.py) records the disjoint routes for the coarse necessary masks, the polynomial substitution and rational margins. It uses alternating Taylor bounds on $[0,1]$ and $\pi<3.14160$. The two terminal balances and the geometry are proved above, not inferred from sampling.

A mask specifies the selected subset of five pivots, occupied subset of two ordinary transitions, the state of $T$ (none, single, or which occupied ordinary transition it uses), $t_0$, the marked subset of the six actual candidates and the split index. The masks are counted before reflection, not distinguishing the partner of a single $T$ or labeling individual nonvertices. Before the geometric tests we require $4\le j_0\le5,\ t_0\le2,\ i\ge1,\ 5\le e\le7$, unit richness, and $t_0\ge1$ if $e=7$. The resulting 4,550 masks divide as follows; this deliberately overcounts possible realizations.

| First proof route | Masks |
|:--|--:|
| Four consecutive | 1,350 |
| Both ordinary transitions, an ordinary mark | 2,280 |
| Both ordinary transitions, terminal tests | 10 |
| Both ordinary transitions, selected triple | 20 |
| Four selected, missing 3 or 5 | 460 |
| Four selected, missing 4 | 230 |
| Three selected, split at 4 | 40 |
| Three selected, split at 3 or 5 | 80 |
| Three selected, split at 2 or 6 | 80 |

All cited inputs are available in [this common repository snapshot](https://github.com/blakestone-x/math/tree/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice).
