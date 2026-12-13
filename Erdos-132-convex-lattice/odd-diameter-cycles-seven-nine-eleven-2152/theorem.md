# Four ranks suffice for whole diameter cycles of lengths seven, nine and eleven

Let $S$ consist of $n$ distinct planar sites. Assume the **whole** diameter graph is one simple cycle of length $h\in\{7,9,11\}$ and isolated vertices, with no edges attached to the cycle. There is no bound on $n$ or on the number of compatible isolates. Scale the three largest distinct distances of $S$ to $D>1>d$, and write $\mu$ for unordered multiplicity.

**Theorem.** If $\mu(1)>n$ and $\mu(d)>n$, then the active polygon is regular and all its near-diameter legs have length one. In particular:

* For a nonregular active polygon the diameter and at least one of the next **two** distances are rare (multiplicity at most $n$).
* For any active polygon the diameter and at least one of the next **three** distances are rare, using the available ranks if there are fewer than four.

The second assertion invokes the regular-polygon result of [2099](../regular-odd-diameter-cycle-fourth-rank-2099/theorem.md). The new case is four or more missing joins. The proof uses the computer-assisted strict-level obstruction [2151](../irregular-odd-cycle-strict-level-obstruction-2151/theorem.md). It makes no claim for longer irregular cycles or for a diameter graph with attached edges.

## 1. Reduction to a constant block

Assume both displayed strict richness inequalities. Use the diameter traversal $T_i$ and the notation of [2107](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md). In particular,
$$
 \begin{gathered}
 \theta_i=\angle T_{i-1}T_iT_{i+1}\in(0,\pi/3),\qquad
 \sum_i\theta_i=\pi,\qquad p=D^2-1,\qquad \delta=1-d^2,\\
 \ell_i=|T_{i-1}T_{i+2}|,\qquad D^2-\ell_i^2=F(\theta_i,\theta_{i+1}),\\
 F(v,w)=8D^2\sin(v/2)\sin(w/2)\cos((v+w)/2).
 \end{gathered}
$$
A join is unit if $\ell_i=1$, missing if $\ell_i<1$, and short if $\ell_i<d$. Thus every missing join is at $d$ or short. Write $k$ for the number missing and $e$ for the number short. The function $F$ increases strictly in both arguments on the given angle domain.

If $k=0$ the angles alternate by the unit equations and so are constant on the odd cycle. The equal diameter steps turn by the same signed angle $\pi-\pi/h$ up to reversal, giving a regular polygon: the successive step vectors are successive powers of a primitive $h$th root times the initial vector, and their partial sums give its regular orbit. Cases $k=1,2$ are impossible by [2112](../odd-diameter-cycle-missing-join-parity-2112/theorem.md): the active polygon is strictly convex and its own second length is one as a unit leg is present. The case $k=3$ contradicts [2117](../three-subunit-legs-odd-diameter-cycle-rarity-2117/theorem.md). We may therefore suppose $k\ge4$.

Let $v_i$ count the mixed $d$-contacts on the two flanks of the closed unit-disk arc centered at $T_i$, minus the number of sites on its open arc (singles). By 2107, each flank pays at most once, and
$$
                      \sum_i(v_i-1)\ \ge\ e+2.                   \tag{1}
$$
In fact the ledger includes extra nonnegative debits for unsupported sites and the excess of $\mu(1)$ over $n$ beyond one; discarding them makes (1) valid for arbitrary compatible isolates.

Cut the word at all $k$ missing joins to get $k$ nonempty paths, called blocks. By 2151 any block with a $v_i=2$ is constant at the same angle $\theta$, where $2\cos\theta-1=1/D$. It has at least three angles since a value-two arc needs both incident joins unit. At each end of such a block the exterior neighbor exceeds $\theta$ by strict increase of $F$. The opposite endpoint distance on the unit flank is then greater than $\Phi(\theta,\theta)=d$, by 2107 §3. It is below one, and all open-arc positions on that flank give distances strictly between it and one. Thus no single and no such opposite endpoint is allowed. The other flank has opposite endpoint distance below $d$ since its join is missing. Consequently $v=0$ at both ends. This does **not** forbid a junction one step inside the block: at a left end indexed 0 with the unit join to 1, the forbidden opposite junction is $X_{-1}$, not $X_1$.

A block of length $l$ containing a value two contributes at most $l-4$ to (1): two ends at $-1$ each and at most $l-2$ interior terms at $+1$ each. A block containing no value two contributes at most zero termwise. In particular a positive block has at least five angles. Two such blocks would require at least $5+5+(k-2)\ge12$ angles, impossible. Hence there is just one positive block; write $l$ for its length. Now
$$
                       6\le l\le h-k+1\le8 .
$$
In particular $h\ge9$. The two exterior neighbors lie in the complementary string of length $h-l\ge k-1\ge3$.

## 2. An exterior debit on each side

At either end of the positive block a short exterior join already costs one on the right side of (1). Suppose instead that the exterior join is at $d$. The exterior angle $\gamma$ then satisfies
$$
       F(\theta,\gamma)=p+\delta,\qquad \gamma>\theta .
$$
We prove that its arc has $v\le0$, regardless of the next join.

By [2095 §1](../simple-odd-diameter-cycle-structure-2095/theorem.md) and $2\cos\theta-1=1/D$ we have $\theta\le\pi/h\le\pi/9<.35$ and $D<1.14$ (also 2117 §3). Write
$$
 x=\theta/2,\qquad \epsilon=\arcsin(D\sin x)-x,\qquad f=\theta-\epsilon,\qquad
 \rho=\delta/p .
$$
The same contact identity as 2151 (1), now with both half-angles $x$, gives
$$
  J_x(f)=\delta,\qquad
  J_s(t)=4D\sin s\, [\sin(s+t)-D\sin s],\qquad
  \rho D=\frac{\sin(x-\epsilon)}{\sin x}.
$$
It uses an actual value-two arc in the positive block. The derivative bound for arcsine yields
$$
   0<\epsilon\le\frac{(D-1)\sin x}{\sqrt{1-D^2\sin^2x}}<.15x .
$$
Indeed $x<.175$ gives the square root greater than $.97$. Consequently $f>.925\theta$ and $\rho D>.85$ by concavity of sine.

### The angle window

We claim
$$
                            2f<\gamma<2\theta.                    \tag{2}
$$
Both trial angles are below $\pi/3$. The sine subtraction used in 2151 (3) shows $F(\theta,2f)-p<\delta$ precisely when
$$
                   \cos(2\theta-\epsilon)<\cos\theta/D .
$$
Indeed $\cos\theta/D=\cos(2\theta)+1-\cos\theta$. The increment on the left from $\cos(2\theta)$ is at most $2\theta\epsilon<.15\theta^2$, whereas $1-\cos\theta\ge\theta^2/2-\theta^4/24>.49\theta^2$. This proves the first inequality.

For the second, put $c=\cos\theta$. Rationalizing gives
$$
 \frac{\sin\epsilon}{\sin x}
 =D\cos x-\sqrt{1-D^2\sin^2 x}
 =\frac{p}{D\cos x+\sqrt{1-D^2\sin^2x}}>D-1 .
$$
Expanding $\rho D$ by sine subtraction therefore gives
$$
 \rho<1/D-\cos x\,(D-1)/D
       =2c-1-2\cos x(1-c)
       <2c-1/c=\frac{\cos(2\theta)}{\cos\theta}.
$$
The last strict difference is $(1-c)(2\cos x-1/c)>0$ since $c>.93$ and $\cos x>.98$. But $(F(\theta,2\theta)-p)/p=\cos(2\theta)/\cos\theta$. This proves (2).

### The exterior contacts

Let $\eta$ be the other neighbor of $\gamma$. No opposite endpoint pays on its arc: a missing flank gives distance below $d$, and if the other join is unit then $F(\gamma,\eta)=p$ implies $\eta<\theta$, so its opposite distance $\Phi(\theta,\eta)$ is also below $d$. A positive net contribution requires one single paying both. The flank with neighbor $\theta$ fixes its displacement as $f$ by strict increase of $J_x$. The other would require
$$
                          J_{\eta/2}(\gamma-f)=\delta .           \tag{3}
$$

If that join is missing, $F(\gamma,\eta)\ge p+\delta=F(\gamma,\theta)$, so $\eta\ge\theta$. For $s=\eta/2>x$ the identity
$$
 J_s(f)-J_x(f)=4D\sin(s-x)
             [\sin(s+x+f)-D\sin(s+x)]
$$
is positive. In fact $s+x<\pi/6+.175<\pi/4$ and
$$
 \frac{\sin(s+x+f)}{\sin(s+x)}
    >\cos f+\sin f
    >1-\theta^2/2+.90\theta
    >1+1.14\theta^2\ge D .
$$
Here $\sin f\ge f(1-f^2/6)>.90\theta$, and $D-1=2D(1-\cos\theta)\le D\theta^2$. For $s=x$ the two $J$ values are equal. In both cases (2) gives $\gamma-f>f$, so the strict increase of $J_s$ implies the left side of (3) exceeds $\delta$.

If that join is unit, $s=\eta/2<x$ and
$$
 J_s(\gamma-f)\le4D\sin s\,(\gamma-f),\qquad
 \delta=8\rho D^2\sin s\sin(\gamma/2)\cos(s+\gamma/2).
$$
Now $\gamma-f<.54\gamma$ from (2) and $f>.925\theta$. But $2\sin(\gamma/2)>.97\gamma$ by $\gamma/2<.35$, and $\cos(s+\gamma/2)>.85$ by $s+\gamma/2<.525$. Thus
$$
 2\rho D\sin(\gamma/2)\cos(s+\gamma/2)
         >.85\cdot.97\cdot.85\,\gamma>.54\gamma .
$$
So (3) fails in the opposite direction. This proves $v\le0$ on the exterior arc in all cases.

## 3. The only remaining word

For each of the two ends, debit either its short exterior join or its exterior angle with $v\le0$ as just proved. The joins are distinct and so are the exterior angles, even across the cyclic seam: the complement has at least three entries. Each such exterior angle exceeds $\theta$, so its block has no value two and is already bounded termwise by zero. Its negative contribution is therefore additional to the $l-4$ bound, not part of another block's net allowance. Counting the two debits in (1) gives
$$
                        2\le \sum_i(v_i-1)-e\le l-6 .
$$
Thus $l=8$, $h=11$, $k=4$, and the remaining three angles $a,b,c$ are singleton blocks in this order around the complementary string. In particular $a,c>\theta$. No relation to $\theta$ is assumed yet for $b$.

Choose the orientation for which the unit diameter step vectors $E_j$ satisfy $E_j=-e^{-\mathrm i\theta_j}E_{j-1}$ as in 2112 §1. Polygon closure implies
$$
                 \sum_j(e^{-\mathrm i\theta_j}-e^{-\mathrm i\theta})E_{j-1}=0 .
$$
Only the three consecutive entries $a,b,c$ can remain. Write $s(t)=\sin((t-\theta)/2)$. Using the consecutive step recurrence and dividing by the common nonzero phase and scale gives
$$
                s(a)e^{\mathrm i(a+b)/2}
                +s(c)e^{-\mathrm i(b+c)/2}=s(b).
$$
For clarity, before rotating by $e^{\mathrm i(a+b/2)}$ the three terms on the left of the zero sum are $s(a)e^{-\mathrm i a/2}$, $-s(b)e^{-\mathrm i(a+b/2)}$, and $s(c)e^{-\mathrm i(a+b+c/2)}$. The imaginary part gives $a=c$ since $s(t)\sin((t+b)/2)$ is strictly increasing for $\theta<t<\pi/3$ (both factors positive and increasing). The real part now gives
$$
                    s(b)=2s(a)\cos((a+b)/2)>s(a),
$$
since $a,b<\pi/3$. Thus $b>a=c>\theta$.

Both inner joins of the complementary string are therefore short: $F(a,b)>F(a,\theta)\ge p+\delta$ and similarly on the other side. These are two further, distinct joins, neither one of the two exterior joins previously charged. This contradicts the tight bound $l-6=2$.

Hence $k\ge4$ is impossible under double richness in the stated sizes. The diameter has multiplicity $h\le n$, and in the remaining regular case 2099 provides a fourth length of multiplicity strictly less than $n$ whenever both intermediate ranks are rich. $\square$

The [auxiliary diagnostic](verify.py) checks rational margins and enumerates the cyclic cut masks, retaining all labeled rotations. The present argument is analytic apart from the inherited interval proof in 2151.
