# When the bipartite energy bound is nearly tight: collinear and equilateral pins

Use the [energy convention and first correction of 2148](../bipartite-distance-energy-first-correction-2148/theorem.md). Thus $P,Q$ are planar sets of $m,n$ sites respectively, overlap allowed; $r_d$ counts ordered pairs from $P$ to $Q$ at positive length $d$, $E=\sum_{d>0}r_d^2$, and
$$
 M=m(m-1),\qquad U_m(n)=n^2+2mM n-M^2,\qquad \Delta=U_m(n)-E.
$$
Here $m\ge3$ is fixed and $n$ is sufficiently large depending on $m$.

**A. Shape-dependent order.** Among collinear pin sets the minimum possible $\Delta$ is $\Theta_m(n/\log n)$. The lower bound is uniform in the positions of the collinear pins, even if they vary with $n$; the upper bound is attained in order by fixed equally spaced pins. In contrast, for three fixed equilateral pins the minimum defect is $O(1)$ for all $n$.

**B. Three-pin extremal equality.** For $m=3$ and all sufficiently large $n$, unrestricted pins satisfy
$$
           E\le U_3(n)-54=n^2+36n-90.
$$
Equality is possible **if and only if** $n\equiv 6$ or $12\pmod{18}$, and requires equilateral pins. We give the target configurations for equality below. We do not determine the exact optimum in the other residue classes.

## 1. Small defects force occupied common circles

Only $\Delta<n$ needs analysis: larger defects already suffice for both lower bounds. Then $E\ge n^2$ and the proof of 2148 §1 applies. It gives a radius $T>0$ such that $y$ targets outside the union of the radius-$T$ circles about all pins cost at least $ny$ in defect. Thus $y=0$. Moreover $r_T=n+M$: decreasing the excess $q$ in (3) of that proof from $M$ to $M-1$ would cost $2n-1$ already. Consequently every two of the circles meet in two points, **all** these intersections are selected, and no three circles have a point in common. Indeed $q=M$ requires equality both in the pairwise intersection cap and in $b-1\le\binom b2$ for a target on $b$ circles.

Every non-$T$ positive bin satisfies $r_d\le2M$. The $M$ ordered profiles are indexed by different pins $i,j$: targets on the $T$-circle of $i$ seen at distance $d$ from pin $j$. Each profile has at most two slots, by circle intersection. If $r_d=2M$ (a **full** bin), every profile supplies both slots and no incidence is counted in more than one profile. Let $z=|P\cap Q|$ count zero incidences. Since $\sum_{d>0,\ d\ne T}r_d=(m-1)n-M-z$, we have the exact identity
$$
         \Delta=2Mz+\sum_{d>0,\ d\ne T}r_d(2M-r_d).                 \tag{1}
$$
In particular the number of non-$T$ incidences in positive nonfull bins is at most $\Delta$.

## 2. An affine boundary for collinear pins

We may suppose $\Delta<n/2$. By (1) and $z\le m$, the full bins number $N\gg_m n$, and $N=O_m(n)$. Put
$$
                  F=\{(d^2-T^2)/2 : d>0,\ d\ne T,\ r_d=2M\}.
$$
Use horizontal pin coordinates $x_i$. At a target on the circle of $i$ with horizontal displacement $u$ from $i$, its squared distance from $j$ is $T^2+2F_a(u)$ with
$$
                  F_a(u)=a u+a^2/2,\quad a=x_i-x_j\ne0 .
$$
For two other pins giving differences $a,b$ from the **same** $i$, the invertible affine map $G=F_b F_a^{-1}$ (composition) satisfies
$$
                 |\{w\in F:G(w)\notin F\}|\le\Delta+1.              \tag{2}
$$
Indeed each full value has both profile slots, two targets at the same horizontal displacement and opposite nonzero heights. Their distances to the new pin are positive and give exactly the index $G(w)$. At most one input maps to index zero (length $T$); all remaining lost values correspond to distinct positive nonfull bins, counted by (1). This includes the inverse map by interchanging the two other pins. The estimate holds at every permitted $T$; one need not bound the shell radius.

Choose three pins and orient and translate their line so they lie at $0,s,L$, $0<s\le L/2$. Put $\lambda=L/s\ge2$ and $\gamma=L(L-s)/2>0$. The two changes of profile
$$
       A=F_{-L} F_{-s}^{-1},\qquad B=F_{s-L} F_s^{-1}
$$
use respectively the first and the middle circle. They are $A(w)=\lambda w+\gamma$ and $B(w)=(1-\lambda)w+\gamma$. Hence $H=ABA^{-1}B^{-1}$ is translation by $(2\lambda-1)\gamma\ne0$. For each binary string of length $k$, compose $k$ successive maps $H^{\epsilon}A$ according to its bits $\epsilon$. These $2^k$ words all have the same slope and distinct translations: the offsets from $A^k$ are the nonzero translation step times sums of distinct powers $\lambda^j$, $0\le j<k$, with the empty sum allowed. The highest differing power strictly exceeds the sum of all lower powers, also at $\lambda=2$.

Each word has at most $5k$ letters in $A,B$ and their inverses. At most $5k(\Delta+1)$ inputs of $F$ can leave $F$ under it: charge the first exit, using (2) and injectivity of each preceding composition. On the other hand for any fixed input at most $N$ words can land in $F$, by the distinct offsets. Thus
$$
            2^k\big(N-5k(\Delta+1)\big)\le N^2 .
$$
Take $k=\lceil\log_2(2N)\rceil$ to obtain $\Delta+1\ge N/(10k)$, as required. The reverse order estimate for equally spaced pins follows from the explicit construction in 2148 §§3–4: there $k=\lfloor\log n/(60m)\rfloor$ and the lower energy bound loses at most $O_m(n/k+\sqrt n+1)$ from $U_m(n)$. This proves A for collinear pins.

## 3. The six forced incidences at three noncollinear pins

Now $m=3$, so $M=6$. By §2 collinear pins cost more than 54 eventually. For the remaining proof of the extremal bound and equality assume $\Delta\le54$, so §1 holds. Each of the six forced circle intersections lies on two $T$-circles and is not at distance $T$ from the third pin. Its distance to the third pin may be zero. Write $z_0$ for the number of these zero contacts, $z_0\le z$, and let $h_d$ count the positive ones in each non-$T$ bin. Thus $\sum h_d=6-z_0$.

For each pair of pin circles their two intersections have different distances to the third pin: their perpendicular bisector is the line of the first two pins. Thus $h_d\le3$. Each such positive incidence consumes two of the twelve profile slots, giving
$$
                 h_d\le r_d\le12-h_d,\qquad
                 r_d(12-r_d)\ge h_d(12-h_d)\ge9h_d .
$$
Consequently (1) gives $\Delta\ge12z+9(6-z_0)\ge54+3z$. In equality there are no zero contacts, and precisely two special non-$T$ bins, each with $h_d=3$ and $r_d\in\{3,9\}$. All other nonempty positive bins apart from $T$ are full.

Each of the three pin pairs must give the same two opposite-pin distances. In a pin triangle with sides $a,b,c$, the sum of the squared distances to the opposite pin from the two intersections over side $a$ is
$$
                       2T^2+b^2+c^2-a^2 .
$$
This follows by averaging about the midpoint of side $a$, using the intersection height $\sqrt{T^2-a^2/4}$. The equalities of the three sums force $a=b=c$.

## 4. All equality configurations and the residue condition

Scale the equilateral triangle to side one. Necessarily $T>1/2$ by double intersections, $T\ne1/\sqrt3$ by exclusion of a triple intersection, and $T\ne1$ since all pins themselves would then be selected intersections, giving zero contacts. Use degrees. At each pin choose the two directions toward the other pins as $0^\circ$ and $60^\circ$ in that order, reflecting the local coordinate frame if needed. A point on its circle at angle $\phi$ gives the two squared distances to the other pins
$$
            f(\phi),\ f(\phi-60^\circ),\qquad
            f(\phi)=T^2+1-2T\cos\phi .
$$
All are positive. Label angles up to sign modulo $360^\circ$, since precisely these identifications give equal values of $f$. Group targets by their angle orbits $\pm\theta+60^\circ j$, $0\le\theta\le30^\circ$. The two labels of a target are in the same orbit; different orbits have disjoint $f$-labels. The common distance to its own pin is always $T$, separately counted.

For $0<\theta<30^\circ$ the orbit has twelve angular choices per pin and six label values $f(\theta+60^\circ j)$ indexed by $j$ modulo six. Each consecutive pair of indices occurs twice per pin as a target's two labels: $\theta+60^\circ j$ gives $j,j-1$, and $-\theta-60^\circ j$ gives $j,j+1$. Thus the label graph is a six-cycle with six target slots per edge across the three pins. Apart from the orbit containing $T^2$, all slots are distinct actual sites: an overlap would itself yield another $T$ contact. In an ordinary orbit either no slot is selected or every slot is, because any used label must be full, forcing all slots on both incident edges and propagating around the cycle. This contributes zero or 36 targets per orbit.

The label $T^2$ corresponds to $\alpha=\arccos(1/(2T))$ in $(0^\circ,90^\circ)$ excluding $30^\circ,60^\circ$, so lies in one of the twelve-angle orbits. Its twelve incident slots at the $T^2$ vertex are exactly the six required intersections counted from both circles, contributing six actual targets. The remaining opposite-pin labels from these targets are the two neighboring vertices of the cycle. Each occurs three times as an actual incidence: the six slots on each side are counted twice because an intersection gives the same opposite-pin label from both circles. Remove the $T^2$ vertex and these slots. The remaining four-edge path has six distinct target slots per edge. The three internal vertices are ordinary, requiring degree zero or twelve. Thus either the whole path is absent or every edge is full: any used edge touches an internal vertex, and fullness propagates. This adds zero or 24 targets; the two endpoint counts are respectively both three or both nine.

For $\theta=0^\circ$ the labels are indexed by $0^\circ,60^\circ,120^\circ,180^\circ$ in a path. Each consecutive pair has six slots in total, so the end labels cannot be full. No slot is possible, as fullness at any interior label would force a slot at an end label. For $\theta=30^\circ$ there are three labels, indexed by $30^\circ,90^\circ,150^\circ$. The two adjacent pairs again have six slots each and each end label has three loop slots (two equal distances from one target, both counted). All labels have capacity twelve, so connectedness forces either no slots or all 18.

Consequently equality requires and allows precisely the selections described, with
$$
                      n=6+36j+24e+18f,\qquad
         j\ge0\ \text{integer},\quad e,f\in\{0,1\}.                  \tag{3}
$$
For sufficiency one can fix $T=2$, take the six intersections, make the optional complete selections of the special path and the $30^\circ$ orbit, and choose $j$ distinct ordinary twelve-angle orbits. The preceding label count gives $r_T=n+6$, two special counts three or nine, all other positive bins full, and no zeros. Hence $\Delta=54$ exactly. Formula (3) gives residues $6,30,24,12$ modulo 36, equivalent for sufficiently large $n$ to $6,12$ modulo 18. This proves B.

Finally for arbitrary large $n$, start with $6+36\lfloor(n-6)/36\rfloor$ sites from that construction and add at most 35 arbitrary distinct target points on the first $T$-circle avoiding the existing targets and pins. The $T$ count is still $n+6$; other counts can only increase, while their contribution to the upper bound $U_3(n)-(n+6)^2$ increases by just 24 per added target. This proves the remaining assertion in A. $\square$