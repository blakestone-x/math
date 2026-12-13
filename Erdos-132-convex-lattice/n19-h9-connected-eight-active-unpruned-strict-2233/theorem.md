# Strict-gap nonagons: the connected eight-vertex path

Consider nineteen distinct planar sites determining exactly nine positive distances and having exactly nine strict hull vertices. Normalize the second largest distance to one, let $D$ be the diameter and $m$ the minimum, and write
$$
 \sigma=D-1,\qquad p=D^2-1,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$

**Theorem.** If the diameter graph is a path on eight vertices plus eleven isolates, and $m<w$, then at least two distinct distances each occur on at most nineteen unordered pairs.

This is the unpruned eight-active case only. In particular it does not cover a seven-vertex path with an extra diameter leaf. The key restrictions are a bound on the number of occupied seams and a signed-vector identity when just one hinge misses its mark.

## 1. Supports, marks and minimum edges

Suppose otherwise. Call the diameter endpoints active and denote them by $P_1,\ldots,P_8$ in path order. Write pair names also for lengths. Call a length **low** if it is below one. We use [2226](../n19-h9-connected-high-occupancy-strict-2226/theorem.md), including its §§1–2 and cited inputs, and the [local note of 2230](../n19-h9-connected-nine-active-strict-2230/mixed.md), which applies to eight as well as nine active sites. We recall the facts we need.

* The seven low lengths and one are a palette
$$
 m=\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
 \lambda_{j+1}\le2\lambda_j .
$$
We have $D<1.174$, $\sigma<m<w<2\sigma/\sqrt3$, and $p=m^2+\sqrt3m$ would be the excluded boundary $m=w$. In particular $p>m^2+\sqrt3m$.
* All active vertices are strict hull vertices, in cyclic order $1,3,5,7,2,4,6,8$ up to reversal. Each inactive site is within one of every site and has at most two unit supports, all active. There are exactly seven active vertices supporting some **nonvertex**, called centers.
* A mark is a unit pair of strict hull vertices. Write $e$ for their number, $5\le e\le7$, and $h$ for the unit degree of the sole inactive hull vertex $T$. Thus the number of **active** marks is $e_A=e-h$. Let $t_0,j_0$ count the unsupported and doubly supported sites among the ten nonvertices. Unit richness gives
$$
 20\le e+10-t_0+j_0,\qquad j_0\le5
$$
by 2226. In particular $t_0\le2$. If $e=7$, [1773](../n19-h9-seven-marks-full-support-forces-weak-gap-1773/theorem.md) gives $t_0\ge1$, since full support would give $p\le m^2+\sqrt3m$. Therefore **$j_0\ge4$** in every case.
* Among **all eleven** inactives let $B$ denote those with unit support and $I$ the others. Put $i=|I|=t_0+[h=0]$, $b=|B|=11-i$, and $j=j_0+[h=2]$, the number of doubles. Thus $i\le2$ or $i=3$ with $T\in I$. Each double occupies a distinct transition of the unit disk intersection of the active letters, either an ordinary gap $(8,1),(7,2)$ or a seam $(l-1,l+1)$ with pivot $l\in\{2,\ldots,7\}$. The listed pairs are the supports. If $h=2$ then $T$ must occupy an ordinary transition: by [1867, Where marks can occur](../second-distance-occupancy-defect-1867/theorem.md), a vertex outside an active seam can mark only the common pivot, and outside an ordinary gap only the endpoints of the opposite ordinary gap. Count $o$ occupied ordinary gaps, including $T$ when applicable, and $s=j-o$ occupied seams. Unit richness now says
$$
          20\le e_A+b+s+o,\qquad s\ge9-e_A+i-o.                  \tag{1}
$$

A pivot of an occupied seam is called selected. Put
$$
 \theta_l=\angle P_{l-1}P_lP_{l+1},\quad z_\nu=2D\sin(\nu/2),\quad
 \tau=\arccos((1+1/D)/2).
$$
All six angles are in $(0,\pi/3)$ and sum to less than $\pi$. All selected angles equal the same $\lambda$; put $z=z_\lambda$. The double $X_l$ of a selected seam lies at distance $m$ from $P_l$ on the ray toward the midpoint of its two supports. In particular
$$
     p/m=2D\cos(\lambda/2)-m=m+2\sqrt{1-z^2/4}.                 \tag{2}
$$

The two ordinary **legs** $P_1P_7,P_2P_8$ and the five hinges $P_{l-1}P_{l+2}$ for $2\le l\le6$ are the only possible active marks. For successive angles $x,y$ the corresponding hinge has squared length $D^2-H(x,y)$, with
$$
 H(x,y)=8D^2\sin(x/2)\sin(y/2)\cos((x+y)/2)\ge p .
$$
It is $H=p$ that makes the mark. Here $H$ is strictly increasing in either variable, $H(\tau,\tau)=p$, and $z_\tau^2=D\sigma$. Every chord of path difference two or four is low, in particular $z<1$.

We use the following tests from 2226 §2. Three consecutive selected pivots make both intervening hinges low. If both ordinary gaps are occupied and any of $2,3,6,7$ is selected, both ordinary legs are low. In this last test an occupied ordinary gap may use $T$: the [local claim of 1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md) needs only ten further mutually low sites at distance at most one from each of the six active letters in that reading, including the three indicated actual doubles with their exact unit supports. Choose any ten of the eleven inactive sites containing those three. No assumption about global counts after deletion is needed.

## 2. Spending both terminal incidences is too costly

Use (1)–(2) of the local note of 2230. There is no pruned leaf here. Let $F$ be the number of active-to-$B$ minimum edges, $\alpha=8-F$, $k\ge1$ the number of components of the minimum graph on $B$, and $L$ the number of minimum incidences from a seam site to another site in $B$ having an active minimum neighbor. Then
$$
    \alpha+k\le2i-1,\qquad 2s\le2k+2(b-F)+L,\qquad L\le2.
$$
Thus $i\ge1$ and $s\le i+2+L/2$. The only available incidences are at selected pivots $3,6$, one at each. The one at $3$ requires
$$
                   z_{\theta_2}/m\le D+z                        \tag{3}
$$
by (4) of that note, and the other uses $\theta_7$ instead.

We claim $s\le i+2$. Otherwise $s=i+3\ge4$, both incidences are used and $e_A+o\ge6$ by (1). We must have $\lambda>\tau$: if not, $\theta_2\ge\tau$ by the first hinge, and
$$
    z_{\theta_2}/m>(\sqrt3/2)\sqrt{D/\sigma}>2.24>D+z,
$$
contrary to (3). Hence any two consecutive selected pivots lose their hinge.

Two selected pivots two steps apart also lose **both** intervening hinges. Indeed if either is marked then the intermediate angle $\rho$ satisfies $H(\lambda,\rho)=p$. The chord over these three turns has length
$$
          W=2z\cos((\lambda+\rho)/2)\le1,\qquad W z_\rho=p.
$$
This follows by summing two length-$z$ chords whose directions differ by $\lambda+\rho$. We have $\theta_2\ge\rho$ by monotonicity, so (3) gives $D+z\ge p/m$. By (2) and $D<1+m$ this implies $z>(\sqrt7-1)/2>.82$. But then $W>z>.82$, so $z_\rho<.38/.82<.464$, $\rho<.48$ and $\cos((\lambda+\rho)/2)>.72$. This makes $W>1$, impossible.

Now $3,6$ are selected. If $4$ or $5$ is selected, the three hinges between $3$ and $6$ are low. Otherwise the selected set is $\{2,3,6,7\}$, losing both terminal hinges and at least one in the middle: if the middle three were marked, the four angles there would alternate by strict monotonicity and the equal first and last would force $\lambda=\tau$. Thus at most two hinges are marked. But $e_A+o\ge6$ requires at least three if $o\le1$, and at least four if $o=2$ by the ordinary test. This proves the claim, and (1) now gives
$$
                         e_A+o\ge7.                            \tag{4}
$$

Also $s\ge3$. This follows from $j_0\ge4$ unless $o=2$, $s=2$. Then (1) gives $e_A\ge6$ and $h\le1$. Both ordinary legs cannot be low, so the two selected pivots must be $4,5$. All four doubles are nonvertices, and their supports $(8,1),(7,2),(3,5),(4,6)$ would use eight centers.

If $o=2$, now some selected pivot is in $\{2,3,6,7\}$, so (4) requires all five hinges marked. Otherwise $e_A\ge6$. We are left with just two cases: **all five hinges marked**, or **exactly one hinge low and both ordinary legs marked**.

## 3. All hinges marked

The turns alternate, by strict monotonicity. We first treat two distinct alternating turns. All three positions of one parity must be selected; after reflecting they are $2,4,6$. The turns are
$$
          \lambda,\rho,\lambda,\rho,\lambda,\rho .
$$
Put $\delta=(\lambda+\rho)/2$, $q=z_\rho$. We spell out the part of [2226 §4](../n19-h9-connected-high-occupancy-strict-2226/theorem.md) used here, since neither parity of the larger angle need be presumed.

The even letters lie on a circle of radius $A=q/(2\sin\delta)$ and the odd letters on a concentric circle of radius $z/(2\sin\delta)$, both with step $2\delta$. Indeed, the successive forward diameter vectors rotate by $\pi$ plus the corresponding turn up to reflection. The rotation carrying the first edge to the third advances two indices. The two mates of a selected pivot are symmetric about its radius, with midpoint on the opposite side of the center: writing $C_0=z/(2\sin\delta)$, we have $D^2=A^2+C_0^2+2AC_0\cos\delta$ by addition of sines. Thus the selected junctions are radial projections with scale $t=1-m/A$. For a chord of length $Q$ on the even circle, projecting both ends yields $tQ$, and projecting one yields
$$
                       B(Q)=\sqrt{m^2+tQ^2}.
$$
The same description works on a shorter alternating subpath whenever the two mates of each projected pivot are present.

Here $6\delta<\pi$. Both ordinary legs are at most one, so for $Z=\max(z,q)$,
$$
 1\ge Z(1+2\cos2\delta)\ge D\sin(3\delta)/\cos(\delta/2).
$$
Consequently $\delta<\pi/7$ and $Z<.446$. Since $p=2qz\cos\delta$, we have
$$
 m/q<2z\cos\delta/\sqrt3<.516,\qquad
 m/A<2z\sin(2\delta)/\sqrt3<.41,\qquad t>.59 .
$$
Also $B(q)<q$: this says $m/q<2\sin\delta$, which after using $m/q=2z\cos\delta/(2D\cos(\lambda/2)-m)$ is $q>m\sin\delta$.

Positions $2,4,6$ and their projections give all seven low lengths
$$
 m<tq<B(q)<q<tW_A<B(W_A)<W_A,\qquad W_A=2q\cos\delta,           \tag{5}
$$
where $2t\cos\delta>1$. The active chord $W_C=P_1P_5=2z\cos\delta$ is low too, so $z>q$ is impossible. If $z<q$, then $m<z$ by $p=2qz\cos\delta$ and $p>\sqrt3m$. Hence $z=tq$ or $z=B(q)$. The former is impossible since
$$
               z/m=\frac{m+2\sqrt{1-z^2/4}}{2q\cos\delta}>2
$$
by $.446$ and (2), whereas $tq$ is the second length in (5). In the latter case $W_C=(B(q)/q)W_A$ lies strictly between $B(W_A)$ and $W_A$, since $B(Q)/Q$ strictly decreases. This is also impossible.

### Equal alternating angles

Now all angles are $\lambda=\tau$. The letters are on one circle of radius $R=D/(2\cos(\lambda/2))$. Use $t=1-m/R$ and $B(Q)=\sqrt{m^2+tQ^2}$ in this case. By the same chord formulas, $1=2R\cos(3\lambda/2)$ and $P_1P_7=2R\sin3\lambda\le1$. Since $6\lambda<\pi$, this gives $\lambda\le\pi/9$ and
$$
       D=\frac{\cos(\lambda/2)}{\cos(3\lambda/2)}
             \le\frac{\cos(\pi/18)}{\cos(\pi/6)}<1.14
$$
by the increasing ratio (equivalently $D=1/(2\cos\lambda-1)$). Thus $z^2=D\sigma<.16$ and
$$
 m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}\le
        \sigma/\sqrt{1-z^2/4}<1.021\sigma .
$$
The inequality follows by bounding the derivative at fixed $z$. In particular $t>.74$ and
$$
 tz/m>\sqrt{D/\sigma}/1.021-2\sqrt{\sigma/D}>2 .
$$

Write $W=2R\sin2\lambda$ and $V=2R\cos(5\lambda/2)$ for differences four and five. They are low and $V\ge W$, with equality only at $\lambda=\pi/9$. Each selected pivot has active partners at differences two, three and four, giving $B(z), B(1), B(W)$. We have $mR<z^2$ and $W/z=2\cos\lambda$, so
$$
            m<\lambda_2\le2m<tz<B(z)<z<B(W)<W .
$$
We need not yet count $tz$ as realized. Further $tD^2+m^2=1$ by projecting one end of a diameter, so
$$
  1-B(1)^2=tp<p=4R^2\sin2\lambda\sin\lambda
            <4R^2\sin4\lambda\sin\lambda=1-V^2 .
$$
Thus $V<B(1)<1$. If $V>W$ we already have eight low levels. At equality some two of the at least three selected positions among six differ by one or two. Difference two realizes $tz$, while difference one realizes $tD$ strictly between $V$ and $B(1)$: indeed
$$
 1-(tD)^2=1-(1-m^2)^2/D^2<p
$$
since $p^2>3m^2$, and $(tD)^2=t(1-m^2)<t+m^2$. Either gives an eighth level.

## 4. Just one low hinge: a signed balance

Both ordinary legs are now one. The low hinge splits the six turns into two alternating runs of lengths $k,6-k$; reflect to take $k\le3$. A run of length one has no internal constraint. Set
$$
 t_0'=0,\qquad t_j'=\theta_2+\cdots+\theta_{j+1}\quad(1\le j\le6),
       \qquad C=t_6'/2 .
$$
Use complex coordinates with forward vectors $D(-1)^j\exp(\mathrm i(t_j'-C))$, $0\le j\le6$. They represent the path up to an isometry by the fan order. In comparing $P_1P_7$ and $P_2P_8$ we add alternatively the first and last vectors to the same sum of five. Since $0<C<\pi/2$, equality of lengths forces the imaginary part of that sum to vanish:
$$
                \Phi=\sum_{j=1}^5(-1)^j\sin(t_j'-C)=0.         \tag{6}
$$

### Selections confined to one run

If this run has two different angles, at least three copies of the same angle require length five. This gives
$$
                 a,\lambda,\rho,\lambda,\rho,\lambda,
        \qquad H(\lambda,\rho)=p,\quad a>\rho .
$$
This also covers a constant run of length five with $\lambda=\rho$. If $\lambda>\rho$, apply the first alternative of 2226 §4 on $P_2,\ldots,P_8$ with extra angle $a>\rho$. Otherwise replace $a$ by $\rho$, moving $P_1$ alone about $P_2$ to a fictitious $P'_1$. This decreases $P_1P_7$ strictly: in the original strict cyclic order the angle at $P_2$ between $P_1$ and $P_7$ is $a+\angle P_3P_2P_7<\pi$, and the first summand decreases. Yet the alternating chord formula with $3(\lambda+\rho)<\pi$ gives
$$
 P'_1P_7=z_\rho(1+2\cos(\lambda+\rho))
             \ge z_\lambda(1+2\cos(\lambda+\rho))=P_2P_8=1.
$$
This contradicts $P_1P_7=1$.

A uniform selected run of length three is excluded by the triple test since its hinges are marked. For a uniform run of length four the word is
$$
       x,y,\tau,\tau,\tau,\tau,\qquad H(x,y)=p,\quad y>\tau>x .
$$
Put $a=(x+y)/2-\tau$, $b_*=(y-x)/2$. We have $b_*>a>0$, the strict mean inequality following from $H(x,y)<H((x+y)/2,(x+y)/2)$ for distinct arguments. But
$$
       \Phi=\sin(2\tau+b_*)-\sin(2\tau+a)+(2\cos\tau-1)\sin a>0
$$
since $\tau<.388$, $b_*<\pi/6$. This contradicts (6).

### Selections in both runs

Every angle is now either the common selected value or its unique complementary value under $H=p$, since both runs contain a selected pivot and at least one run has length at least two. Equal values would mark the missing hinge as well. Call the larger $x$ and smaller $y$. The only way to have $H>p$ at the missing hinge is to repeat $x$ there. For $k=1,2$ substitution into (6) gives
$$
\begin{array}{c|c}
\text{word}&\Phi\\ \hline
 (x,x,y,x,y,x)&\sin x-\sin y\\
 (y,x,x,y,x,y)&-\sin((x-y)/2)
\end{array}
$$
and neither vanishes.

## 5. The central word

It remains to consider
$$
              (x,y,x,x,y,x),\qquad x>y,\qquad H(x,y)=p .
$$
At least three selected pivots force $\lambda=x$ and at least three of $2,4,5,7$ selected. Thus, after reflection, both $2$ and $4$ are selected.

Here $C=2x+y$. Put $g=2\sin(C/2)$, $h_*=2\sin(y/2)$ and
$$
 b_*=1-2\cos x+2\cos(x+y)=1-gh_* .
$$
The middle five normalized vectors sum to $-b_*$, as their signed phase list is $-(x+y),-x,0,x,x+y$ with coefficients $-,+,-,+,-$. The ordinary leg and the marked hinge therefore give two formulas:
$$
 \begin{aligned}
 D^{-2}&=|\exp(\mathrm i C)-b_*|^2
      =(1-b_*)^2+g^2 b_*=g^2(1-gh_*+h_*^2),\\
 1-D^{-2}&=H(x,y)/D^2=h_*(g-h_*).
 \end{aligned}
$$
For the last equality use $g-h_*=4\sin(x/2)\cos((x+y)/2)$. Subtraction gives
$$
                  (1-g^2)(1-gh_*+h_*^2)=0 .
$$
The second factor is $D^{-2}>0$, hence $C=\pi/3$. Consequently $\pi/9<x<\pi/6$ and $\delta=(x+y)/2<\pi/9$.

Let $q=z_y=D h_*$. We have
$$
 z=z_x,\qquad W=P_1P_5=2z\cos\delta=D-q,\qquad qW=p.
$$
Use the alternating turns $x,y,x$ on the first five letters as in §3: positions $2,4$ have radius $A=q/(2\sin\delta)$ and realized projections with $t=1-m/A$. Now $m/q<W/\sqrt3<.578$, so $t>1-2(.578)(.343)>.60$. Again $m/q<2\sin\delta$ by (2) and $q>m\sin\delta$. Thus $m<tq<B(q)<q$ with $B(Q)=\sqrt{m^2+tQ^2}$.

The low chord $W'=P_2P_6$ sums two successive vectors of lengths $q,z$ with angle $(3x+y)/2$ between them, by the diameter vector list. This angle exceeds $x+y$ but is below $\pi/3$. As $q<z$, comparison to the two vectors of length $z$ with angle $x+y$ gives $z<W'<W$. We have exhausted the palette:
$$
                    m<tq<B(q)<q<z<W'<W .
$$
Hence $z\le2q$. So $q\ge z/2>\sin(\pi/18)>.17$. Also $q>p>2\sigma$, giving
$$
        q-p=q(1-W)=q(q-\sigma)>.17\sigma,\qquad q>\sigma+m
$$
since $m<2\sigma/\sqrt3$. Thus $W<1-m$. The first hinge $P_1P_4$ and the next $P_2P_5$ are marked. Yet $X_2$ has exact unit supports $P_1,P_3$, so
$$
                  W<1-m=P_2P_5-P_2X_2\le X_2P_5<1 .
$$
This eighth low length is the final contradiction. $\square$

## Reproduction and scope

Run `python3 -B verify.py` with assertions enabled and compare to [replay.txt](replay.txt). The [checker](verify.py) confirms the three two-angle signed sums, the polynomial factorization and numerical margins using rational arithmetic, alternating Taylor estimates on $[0,1]$, and $3.14159<\pi<3.14160$. The argument is analytic; the checker is not a search for realizations.

The linked inputs can be read at [the common repository snapshot](https://github.com/blakestone-x/math/tree/55271d8237c0a56b1c6ed6faf211f98de07e0cc9/Erdos-132-convex-lattice). Only the local note of 2230 is used, not its nine-active conclusion.
