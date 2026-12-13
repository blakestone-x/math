# Three subunit legs on a simple odd diameter cycle

Let the whole diameter graph of $n$ distinct planar sites consist of
a simple cycle of odd length $h=2m+1\ge7$ and isolated vertices.
There are no attached edges. Scale the three largest distinct
distances to $D>1>d$ and write $\mu$ for unordered multiplicity.
Of the $h$ active chords at polygon offset $m-1$, suppose **exactly
three** have length less than one. Call these chords the subunit
legs.

**Theorem.** Under these hypotheses, $\mu(1)>n$ implies
$\mu(d)\le n$. Thus the diameter and at least one of the next
two lengths are rare. There is no gap hypothesis or restriction
on the number or positions of the isolated sites.

The condition counts legs with respect to the second distance of
the **whole set**. Since $h-3>0$ legs are unit, this is also the
second distance of the active polygon. Unlike the one- and two-leg
deficits excluded by
[1549](../odd-diameter-cycle-sharp-chord-rigidity-1549/theorem.md),
a three-leg deficit is realizable for the active polygon.
The case of no missing leg behaves differently:
[2089](../top-three-rank-obstruction-2089/theorem.md) gives
examples with both ranks rich.

## 1. A counting alternative

Assume for contradiction that both $\mu(1)$ and $\mu(d)$ exceed
$n$. Index the active vertices $T_i$ in diameter traversal.
Use the notation and conclusions of
[2107 §§1–4](../irregular-odd-diameter-cycle-contact-ledger-2107/theorem.md)
and [2095 §§1–2](../simple-odd-diameter-cycle-structure-2095/theorem.md).
In particular, with
$$
 \sigma=D-1,\qquad p=D^2-1,\qquad\delta=1-d^2,
 \qquad\theta_i=\angle T_{i-1}T_iT_{i+1},
$$
we have
$$
 \begin{gathered}
  D\le(2\cos(\pi/h)-1)^{-1}<5/4,\qquad \delta<p/D,\\
 0<\theta_i<\pi/3,\quad \sum\theta_i=\pi,\qquad
 z_i=2D\sin(\theta_i/2)<1,\\
 \ell_i=|T_{i-1}T_{i+2}|,\qquad
 D^2-\ell_i^2=F(\theta_i,\theta_{i+1})\ge p,\\
 F(v,w)=8D^2\sin(v/2)\sin(w/2)\cos((v+w)/2).
 \end{gathered}                                                 \tag{1}
$$
The function $F$ is strictly increasing in each angle on this
domain. A missing join is a subunit leg.

By [2112](../odd-diameter-cycle-missing-join-parity-2112/theorem.md),
cutting the angle word at the three missing joins gives three
blocks of odd lengths $2m_b+1$ with words
$$
                 a_b,g(a_b),\ldots,g(a_b),a_b,\qquad
                 a_b>g(a_b),\qquad F(a_b,g(a_b))=p .           \tag{2}
$$
This is unchanged by reversing the traversal used in 2112.
A singleton has $m_b=0$ and just $a_b$, with the partner
$g(a_b)$ defined virtually as in 2112 §1. In each block
call the occurrences of $a_b$ the high angles and those of
$g(a_b)$ the low angles. There is a common dividing value
$2\eta$ with $F(2\eta,2\eta)=p$: by (2) and monotonicity
this lies strictly between the two values of each block.

The unit arc $C_i$ of the common unit-disk intersection centered
at $T_i$ has endpoints $X_{i-1},X_{i+1}$, where $X_j$ is supported
by $T_{j-1},T_{j+1}$. Let $s_i$ count actual sites on its open arc,
and $c_i$ count pairs at $d$ from actual sites on its closed arc to
$T_{i-2},T_{i+2}$. Each flank contributes at most one pair; these
charges are disjoint even at the shared junctions
([2096 §2](../simple-odd-diameter-cycle-joint-bound-2096/theorem.md)).
Write
$$
 v_i=c_i-s_i,\quad \mathcal R=\{i:v_i=2\},\quad
 r=|\mathcal R|,\quad L=\sum_i(1-v_i)_+,
$$
and let $k_d$ count the missing legs of length $d$. The exact
debit identity 2107 (2) gives
$$
                        r\ge L+(3-k_d)+2.                     \tag{3}
$$
Indeed the additional discarded debits are nonnegative, including
those for unsupported sites with fewer than two $d$-partners.

For each $i\in\mathcal R$, by 2107 §4 both incident joins
are unit and there are fixed angles $\lambda\ge\tau$ with
$$
 (\theta_{i-1},\theta_i,\theta_{i+1})=(\lambda,\tau,\lambda),
 \qquad F(\lambda,\tau)=p,\qquad d=\Phi(\lambda,\lambda),      \tag{4}
$$
where $\Phi$ is the strictly increasing endpoint function of
2107 (4). In particular the triple is internal to one block;
(2) gives $\lambda>2\eta>\tau$. Call a block **critical**
if it contains at least one such triple, counting by its center
$i$. Every critical block alternates $\lambda,\tau$, starting
and ending with $\lambda$, and has $m_b\ge1$.

Let $a$ be the number of critical blocks, $M=\sum m_b$ over them.
Then $1\le a\le3$ and $M\ge r\ge2$. Among the $M+a$ high angles
of these blocks let $N$ count the arcs with $v_i=1$.
None has $v_i=2$, so $L\ge M+a-N$. By (3),
$$
                           N\ge a+2+(3-k_d).                  \tag{5}
$$
The two boundary high angles per critical block are distinct.
Call the others interior high angles.

At an interior high angle the two opposite endpoint distances
are $\Phi(\tau,\tau)<d$ by 2107 §3. At a boundary high angle
orient the traversal so that the neighbor on the first side has
angle $\tau$ and the other has angle $\gamma$, the high end of
the next block. Then $\gamma>2\eta>\tau$, including a singleton
next block. The distance on the missing-leg flank to its
opposite endpoint is strictly below $d$, and that on the
unit-leg flank is $\Phi(\gamma,\tau)$, again by 2107 §3.
The same-side endpoint distances are one. In particular:

* With no endpoint distance at $d$, a counted arc in $N$ must
  have exactly one open-arc site paying both flanks: the two
  slots give $c_i\le2$.
* On a counted boundary arc the unit-leg flank must be paid,
  either by its opposite endpoint or by a single paying both.
  Indeed without that flank any payment is from a single
  on the other flank and gives net at most zero.

We now rule out first an interior contribution to $N$, then a
contribution solely from boundaries.

## 2. The local tests

Put
$$
 x=\lambda/2,\quad y=\tau/2,\quad
 z=2D\sin x,\quad b=2D\sin y,\qquad p=2bz\cos(x+y).
$$
Use $P=T_{i-2},T=T_i,Q=T_{i+2},U=T_{i-1},V=T_{i+1}$ at
a high $\lambda$ center, with $\theta_{i-1}=\tau$. For any
point $B$ on the closed arc write $\varphi=\angle UTB$.
The arc lies strictly inside the mate wedge, so
$0<\varphi<\lambda$ and $\angle BTV=\lambda-\varphi$.
Since $PT=b$ and $TP$ lies on the $TV$ side of $TU$ at
angle $\pi/2-y$ to $TU$ (2095 §1), we have
$$
    1-PB^2=J_y(\varphi),\qquad
    J_s(t)=2z_s\sin(s+t)-z_s^2,\quad z_s=2D\sin s.            \tag{6}
$$
For $Q$ use $J_s(\lambda-\varphi)$ with
$s=\theta_{i+1}/2$. These functions are strictly increasing in
the tested angle $t\in[0,\lambda]$ since $s<\pi/6$ and
$\lambda<\pi/3$. The same rule applies with central angle
$\tau$ in place of $\lambda$.

The displacement of the opposite endpoint $X_{i+1}$ from the
ray $TV$, measured at $T$, is
$$
            \epsilon_{2s}=\arcsin(D\sin s)-s .               \tag{7}
$$
Indeed $T,V,Q$ form an isosceles triangle of base $z_s$,
and $X_{i+1}$ lies on the same perpendicular bisector between
$V$ and the base, unit from $T,Q$. Thus
$\varphi=\lambda-\epsilon_{2s}$ there.

Finally put
$$
 H=D\cos x,\quad A=\sqrt{1-D^2\sin^2 x},\quad
 w=H-A=\frac p{H+A},\quad
 \psi=\arccos\frac{D^2+1-z^2}{2D}.
$$
The endpoint equality (4) and formula 2107 (4) give
$$
      \frac{\delta}{p}=\frac{2\cos(x+\psi)-w}{H+A},\qquad
      w\le\sigma/A,\qquad
      \psi-\lambda\le2(\sqrt D-1)\sin x/A .                  \tag{8}
$$
The bound on $w$ follows from $\cos x>A$; for $\psi$ use
$\sin(\psi/2)=\sqrt{z^2-\sigma^2}/(2\sqrt D)\le\sqrt D\sin x$
and the derivative bound $1/A$ for arcsine from $\sin x$
to $\sqrt D\sin x$.

## 3. If an interior high arc is counted

At this arc the single pays both flanks with equal spacings.
Equation (6) gives $\varphi=x$ and hence
$$
              \delta=J_y(x)=2b\sin(x+y)-b^2,\qquad
              \frac{\delta}{p}<\frac1{2D\cos(x+y)} .         \tag{9}
$$
For the strict bound expand
$2\sin(x+y)=(z\cos y+b\cos x)/D$.

**Every boundary high arc of a critical block now contributes
zero to $N$.** To see this, orient as above with opposite
neighbor half-angle $s=\gamma/2>\eta>y$.
A payment on the unit-leg flank requires $\varphi=x$ by (6),
(9). An endpoint cannot pay, since by (7)
$$
    \epsilon_\gamma\le \frac{\sigma\sin s}
                                   {\sqrt{1-D^2\sin^2s}}
                        <\sigma/\sqrt3 < x .
$$
Here $z_s<1$ and $s<\pi/6$ give the first strict bound.
For $x\ge.15$ use $\sigma<1/4$; otherwise
$\sigma=p/(D+1)<4D^2x^2\le6.25x^2$.

A single cannot pay both flanks, either. In fact
$$
 J_s(x)-J_y(x)=4D\sin(s-y)\big[\sin(s+y+x)-D\sin(s+y)\big]>0. \tag{10}
$$
Here are details of the strict sign. Put
$s_*=\arcsin(1/(2D))$, so $s<s_*<\pi/6$.
For fixed $s+y$ the ratio $\sin(s+y+x)/\sin(s+y)$
increases in $x$, and for fixed $x$ it decreases in $s+y$
by the cotangent expansion, throughout the comparisons since
$x,s,y,\eta,s_*<\pi/6$. Thus it suffices that
$\sin(s_*+2\eta)>D\sin(s_*+\eta)$.
Write $u=\cos\eta$, $t=\sin\eta$. The fixed-angle equation
$F(2\eta,2\eta)=p$ gives $2\cos(2\eta)-1=1/D$ (the
positive root), so $t^2=(D-1)/(4D)<1/20$ and $u>.974$.
Expanding the desired inequality and dividing by $\sin s_*$
reduces it to
$$
  t(2u-D)\sqrt{4D^2-1}>Du-2u^2+1
            = t^2\left(4Du+\frac{2u+1}{1+u}\right).
$$
The bracket is at most $6.5$. For $D\le7/6$,
$t\le1/\sqrt{28}$ and
$(2\cdot.974-7/6)\sqrt3>6.5/\sqrt{28}$.
For $D\ge7/6$,
$(2\cdot.974-5/4)\sqrt{40/9}>6.5/\sqrt{20}$.
This proves (10) and the boundary exclusion.

Thus $L\ge2a$ from these distinct boundaries and (3) gives
$M\ge r\ge2a+2\ge4$. Counting only the angles of critical blocks
in the total $\pi$ yields
$$
                5\lambda+4\tau\le (M+a)\lambda+M\tau\le\pi.
$$
In particular $h\ge9$, $\lambda<\pi/5<.63$,
$\tau<\pi/9<.35$ and $x+y<\pi/9$, the last two strict since
$\lambda>\tau$. Whenever $h\ge9$ we have $D<1.14$
by (1): $\cos(\pi/9)>.939$ by the cubic $8v^3-6v-1$,
strictly increasing above $\sqrt3/2$ and negative at $.939$.
Thus $D^2<1.3$.

We reach a contradiction to (9) even with the non-strict
angle-sum bound. Since $p=2bz\cos(x+y)$,
$\sigma<D^2\lambda\tau<.82\tau$. Hence $A>.93$ by $x<.315$,
$w<.9\tau$ by (8), and
$$
  \psi-\lambda\le 2(\sqrt D-1)\sin x/A <.4\tau,\qquad
  x+\psi <3\pi/10-.8\tau .
$$
The last upper bound exceeds $\pi/6$ since $\tau<\pi/9$.
Integrating sine from that bound to $3\pi/10$ gives
$\cos(x+\psi)>\cos(3\pi/10)+.4\tau>.58+.4\tau$, using
$\cos(3\pi/10)=\sqrt{10-2\sqrt5}/4$.
Consequently $2\cos(x+\psi)-w>1.16-.1\tau>1.125$.
As $\cos(x+y)>.93$ and $H+A\le2D$, (8) contradicts (9).

## 4. If only boundaries are counted

Now $N\le2a$ and (5) force $a\ge2$.
For $a=2$ they force $k_d=3$. For $a=3$ they give $k_d\ge2$
and every block has both ends $\lambda$; thus all missing lengths
are equal by (1), again giving $k_d=3$. In either case the three
missing lengths coincide. By 2112 §3 all three high angles are
then the same $\lambda$, and the residual coefficients of the
three joins are identical positive reals. This equality of angles
and coefficients precedes any conclusion about block sizes.
That result gives equal blocks of angle sum $\pi/3$.
Since at least one is critical, every block now has length at
least three, so $h\ge9$ and
$$
                  2\lambda+\tau\le\pi/3,\qquad x+y<\pi/9 .
$$
Every boundary high arc of a critical block now has its
unit-leg endpoint value $\Phi(\lambda,\tau)<d$, and no
other endpoint can pay. We show it cannot have one single
paying both flanks.

In the notation of §2 such a single would have
$J_y(\varphi)=\delta=J_x(\lambda-\varphi)$.
By (6) and $\sin(y+\varphi)-\sin y\le\varphi$,
$$
          2b\varphi\ \ge\
          2b[\sin(y+\varphi)-\sin y]=\delta+\sigma b^2/D
          \ \ge\ \delta .                                    \tag{11}
$$
On the other side,
$$
                    \lambda-\varphi=\tau-\epsilon_\lambda.    \tag{12}
$$
Indeed an actual low $\tau$ arc of $\mathcal R$ has both
neighbor angles $\lambda$, so (4), (6), (7) give
$J_x(\tau-\epsilon_\lambda)=\delta$. Strict increase up to
$\lambda$ proves (12).

We give strict numerical margins. From $F(\lambda,\lambda)
=p+\delta<2p$ and (1),
$$
           \frac{\tau}{\lambda}>
                 \frac{\sin x}{x}\frac{\cos\lambda}{2}.
$$
Initially $\lambda<\pi/6$ gives $\tau/\lambda>.42$ by
$\sin x/x\ge1-x^2/6$ and $\cos\lambda>\sqrt3/2$.
Hence $\lambda<\pi/(3\cdot2.42)<.434$. Now
$\cos\lambda>.90$, $\sin x/x>.99$, so
$\tau/\lambda>.445$ and $\lambda<\pi/(3\cdot2.445)<.429$.
As $D<1.14$, we get $A>.96$, $w<.15$, and
$\epsilon_\lambda\le\sigma\sin x/A<.075\lambda$.
From (8), $\psi<1.074\lambda$; thus
$x+\psi<1.574\cdot.429<.676$, so $\cos(x+\psi)>.77$
by $\cos v\ge1-v^2/2$. Equation (8) therefore gives
$$
 \frac{\delta}{2b}
  =\frac{(2\cos(x+\psi)-w)z\cos(x+y)}{H+A}
  >\frac{(1.54-.15)\cdot.99\cdot.93}{2}\lambda
  >.639\lambda .
$$
Equations (11) and (12) now require
$\lambda>(.639+.445-.075)\lambda>\lambda$.
This rules out every counted boundary, contrary to (5).
The two alternatives exhaust the cases and prove the theorem.
$\square$

The [exact diagnostic](verify.py) checks the rational guards,
the shifted-sine identity and finite instances of both counts.
The argument at unbounded size is analytic.
