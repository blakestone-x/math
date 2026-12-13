# One unsupported pin

In case 3 of [the reduction](theorem.md), label the long path $P,U,Q,V,R$ in place of $0,1,2,3,4$ of [the shared estimates](paths.md). The extra junction $J$ is supported at unit distance by $U,V$, the central pivot $Q$ is selected, and $I=\{O\}$. There are $7$ active sites and $3-q$ junctions (including $J$), so $n=c+11-q$.

## 1. At least one occupied jump

We claim that $J$ is isolated at distance $d$. Its only polygon candidates by the flank rule are the two positions immediately outside $U,V$ in that row, namely the last preceding cut or $A$, and the first following cut or $B$. Both positions are within one of $U,V$. The other junction (if present) and $O$ are also within one of $U,V$. Every such target $L$ satisfies
\[
                            LJ<LQ\le d .
\]
Indeed $Q$ has no unit partner by the complete lists, and its only diameter mates are $U,V$, not among these targets. The junction lies on the altitude from $Q$ to $UV$ between $Q$ and the chord. A point within one of both endpoints is no higher in that direction than $J$, proving the strict inequality.

It remains to bound the degree of $O$ at $d$. We give the argument in detail since $O$ has no unit witness. By [paths (1)](paths.md), any two $d$-neighbors of $O$ make an angle at most $\pi/2$ there, since their separation is at most $D\le\sqrt2d$. Thus they lie in a single angular interval of width at most $\pi/2$ (unwrap around one direction). We use this observation:

> On any such arc of the $d$-circle about $O$, if an interior member among a finite ordered list maximizes the distance to a site $W\ne O$ among the list, then **all** listed distances to $W$ exceed $d$.

Indeed the direction opposite $OW$ lies between the extreme rays: otherwise the cosine formula has no interior maximum there beating or tying both ends. More explicitly a maximum over the continuous interval cannot occur only at endpoints if an intermediate point attains at least both endpoint values, and the only interior maximum is the opposite direction. Therefore all the listed rays make angles at least $\pi/2$ with $OW$; the positive term $OW^2$ gives strictness.

At most two $d$-neighbors of $O$ are inactive. Otherwise take three, and apply the observation to a unit partner $W$ of their middle member. It is not $O$, and all three sites being inactive, the other two distances to $W$ are at most one. Thus all three distances are one, impossible by intersection of two circles with distinct centers.

If $O$ had six or more $d$-neighbors, some active site would be interior in the whole list, since there are at most two inactive neighbors and two extreme positions. Take its diameter mate $W$. It sees this interior site at maximum possible distance, so it would see at least six of **$O$'s $d$-neighbors** at distance $\ge1$. Those neighbors exclude $J$, by the strict estimate $OJ<OQ\le d$ above. Count only among the remaining sites using [paths §1](paths.md). Each of $U,V$ has just two diameter mates, one turn unit ($UR$ or $VP$), one terminal contact and at most one ordinary junction, hence at most five possible such neighbors after $J$ is excluded. $Q$ has only two mates. Each of $P,R$ has a mate, a turn, one terminal contact and at most one ordinary junction. Each of $A,B$ has one mate, two terminal contacts and at most one ordinary junction. Thus the degree of $O$ at $d$ is at most five. Adding this to [paths (2)](paths.md) gives
\[
                            \mu(d)\le c-q+6+5=n .
\]

## 2. No cuts: a six-length certificate at eleven sites

Here $n=11$ and there are exactly five diameter edges. If the diameter were the sole rare length, six distinct lengths would require at least $5+5\cdot12=65$ pairs, but only $55$ exist. We explicitly produce six.

Put
\[
 \begin{gathered}
 U=(u,0),\quad V=(-u,0),\quad
 P=(-w,s),\quad R=(w,s),\quad Q=(0,H),\quad J=(0,F),\\
 0<u,w<1/2,\quad p=4uw,\quad
 s=\sqrt{1-(u-w)^2},\quad H=\sqrt{1+p-u^2},\quad F=\sqrt{1-u^2}.
 \end{gathered}
\]
Indeed $PU=RV=D$, $PV=RU=1$ and the path order puts $P,Q,R$ on the same side of $UV$. The lengths $UV,PR$ are subunit by the full lists. The other possible unit apex at height $-F$ is too far from $Q$. These coordinates use no location of the unsupported point.

Set $z=PQ$, $z'=PJ$, $b=QJ=H-F=p/(H+F)$. Then
\[
                          w\le z'<z<2w=PR<1.
\]
In fact $H+F>\sqrt3$, so $0<b<4uw/\sqrt3<2w$, and
\[
              ((H+F)/2)^2=s^2+w^2-b^2/4>s^2 .
\]
This gives $|F-s|<H-s$, hence $z'<z$. Also
\[
               0<H-s=\frac{w(w+2u)}{H+s}<w,
\]
giving $z<2w$.

* If $u\le\sqrt3/4$, we have $0<b<w$, so $QJ,PJ,PQ,PR$ are four distinct subunit lengths in that order.
* Otherwise $4u^2>3/4$, hence $p\le1-d^2\le1-4u^2<1/4$. Thus $w=p/(4u)<u$, and $PJ,PQ,PR,UV$ are four distinct subunit lengths in that order.

Adding $1,D$ proves the certificate, and completes the remaining case. $\square$
