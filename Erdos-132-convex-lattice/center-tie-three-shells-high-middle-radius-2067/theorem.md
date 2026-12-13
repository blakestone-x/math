# High middle radius in a three-shell center tie

Let $O$ be one of $n\ge19$ distinct planar sites. Suppose the least positive length is $1$, the next is $d$, and the positive radii about $O$ are exactly $d<e<R$. Put
$$
                c=\sqrt3/2,\qquad d_0=\sqrt{2+\sqrt3}.
$$
Assume that
$$
       d<d_0,\qquad R-d\le c,\qquad e>\sqrt{d^2+1},
$$
and that at most four positive lengths at most $R$ occur. Necessarily these are $1,d,e,R$ because $O$ itself is present.

**Theorem.** At most $n$ unordered pairs have length one. In particular there are two different rare lengths, where rare means occurring on at most $n$ unordered pairs.

This is a local result toward [Erdős #132](https://www.erdosproblems.com/132). We assume the short-label hypothesis directly. We need neither a bound on the number of $d$-pairs nor any deduction of that four-label hypothesis. The restricted case $e\le\sqrt{d^2+1}$ is not treated.

## 1. The inner radius exceeds 1.30

Suppose there are more than $n$ unit pairs. The $N=n-1\ge18$ noncentral sites have distinct rays from $O$, since the radial width is less than one. Call the radius-$d$ sites low, the rest high. We first exclude $d\le1.30$ by angular packing alone.

In this range every angular gap is greater than $.298$ radians. Indeed, for radii $x,y$ the squared half-sine of their angle is at least
$$
                          \frac{1-(x-y)^2}{4xy}.                \tag{1}
$$
On an interval of allowed radii it suffices to test both endpoints for each variable: the corresponding cosine bound $(x^2+y^2-1)/(2xy)$ is convex in each when the other exceeds one. On $[d,d+c]$ the squared half-sine is thus at least the smaller of
$$
               \frac{1}{4(d+c)^2},\qquad \frac{1}{16d(d+c)}.
$$
Both decrease with $d$. For two high sites use instead $[\sqrt{d^2+1},d+c]$. The new mixed-corner lower bound is
$$
                \frac{1-(d+c-\sqrt{d^2+1})^2}
                     {4(d+c)\sqrt{d^2+1}},
$$
again decreasing. This gives angle greater than $.453$ for any two high sites. For exact verification, with $f(z)=z-z^3/6+z^5/120\ge\sin z$ at the positive small arguments used here,
$$
\begin{aligned}
 f(.149)^2 &<\frac1{16\cdot1.30\cdot2.167},\\
 f(.2265)^2 &<\min\left\{\frac1{4\cdot2.167^2},
            \frac{1-.527^2}{4\cdot2.167\cdot1.641}\right\},
\end{aligned}
$$
using $1.640<\sqrt{2.69}<1.641$. Two low sites have angle at least $1/d>.76$ by (1).

Partition the turn into arcs between consecutive low sites. A single low site gives the full turn as one arc. If there are $k$ high sites inside such an arc then it has $k+1$ gaps. For $k\le1$ its width exceeds $.76$; for $k\ge2$ the width exceeds
$$
                 2(.298)+(k-1)(.453)\ \ge\ .3495(k+1).
$$
In either case it exceeds $.3495$ per gap on average. This gives $2\pi>.3495\cdot18=6.291$, impossible. All gap lower bounds hold for directed gaps since they are at least the minor angular separation.

## 2. A unit triangle with an extra step

By [2039](../radial-band-shortest-triangles-2039/theorem.md), a unit chord uses one or two gaps of the noncentral cyclic order on its minor arc. A two-gap chord is called a skip. Every skip gives a unit equilateral triangle on the corresponding three consecutive sites by [2050 §3](../annular-nonresonant-2050/theorem.md): its angle inequality (3) uses only $1.06\le r\le3.25$ for the least positive radius, the width bound and $d>1.30$. Here $r=d$. Neither this local argument nor its base-coordinate bound requires the absence of a center tie. In particular the middle ray carries the higher, exterior apex; the two base endpoints have radii at most $\sqrt{d^2+1}$ and thus are both low.

Let $t$ count skips and $j$ count gaps that are not unit steps. A consecutive unit pair cannot use the long complementary list of $N-1$ gaps as its minor arc. No center edge is unit. Hence $N-j+t>n=N+1$, so $t>j$. The terminal site of each directed skip in counterclockwise order determines a distinct following gap. Thus some skip has a unit step immediately following it. Denote the four consecutive sites by $X,Y,Z,W$; $XZ$ is the base and $ZW=1$.

Take coordinates
$$
 X=(-1/2,0),\quad Z=(1/2,0),\quad Y=(0,-c),
 \quad O=(0,p),\quad p=\sqrt{d^2-1/4}.
$$
Here $a=|OY|=p+c>2$ since $d>1.30$. Put $\beta=\arcsin(1/(2d))$; then $15^\circ<\beta<30^\circ$ and $X,Z$ subtend $2\beta$ at $O$.

If $W$ were low, the next unit step would continue by $2\beta$ about $O$. Directly,
$$
             XW=2\cos\beta,\qquad YW=2\cos(30^\circ-\beta).
$$
These are two distinct lengths strictly between $d$ and $a$: the first exceeds $d$ because $d^4-4d^2+1<0$ in our range, and the second is larger than the first but at most two. This is impossible since at most one label lies between $d$ and the realized radius $a$.

## 3. The only possible attachment to a high site

Write $W=Z+(\cos\theta,\sin\theta)$. The counterclockwise minor step from $OZ$ to $OW$ implies $p\cos\theta+\frac12\sin\theta>0$. Choose $\beta-90^\circ<\theta<\beta+90^\circ$. As $W$ is high,
$$
       |OW|^2=d^2+1+\cos\theta-2p\sin\theta>d^2+1,
$$
so $\theta<\beta$. Consequently
$$
           XW=2\cos(\theta/2)>YW=2\cos(30^\circ-\theta/2).
$$
We cannot have $YW=1$: this would be a unit skip with $Y$ high, contrary to the base restriction. Since both lengths are at most two, and $a>2$, our label set forces
$$
               YW=d,\qquad XW=e,\qquad R=a.
$$

In particular $d<\sqrt3$ by $e^2>d^2+1$ and $e\le2$. Thus $\theta<0$ by the formula for $YW$. We claim $|OW|>e$. Indeed
$$
                   |OW|^2-e^2=d^2-1-\cos\theta-2p\sin\theta .
$$
For $d\ge\sqrt2$ this is positive immediately. For $d<\sqrt2$ the formula for $YW$ gives $\theta<-30^\circ$, so $-2p\sin\theta>p>1$, also sufficient. Hence $W$ must be on the circle of radius $a$.

The unit chords $YZ,ZW$ have identical radial data $a,d$ and occur on opposite angular sides of $OZ$. Their angular spans are therefore equal, each $\beta$. The $YW$ chord gives $d=2a\sin\beta=a/d$, and $XW$ subtends $3\beta$. This forces
$$
                   a=d^2,\qquad e^2=1+2p.                     \tag{2}
$$
For the second identity subtract the squared length of $ZW$ from that of $XW$: the difference is $4ad\sin(2\beta)\sin\beta=2p$.

## 4. Excluding the resonance by angular packing

Squaring $d^2-c=p$ in (2) gives $d^4-(1+\sqrt3)d^2+1=0$. Evaluating with $1.73205<\sqrt3<1.73206$ gives negative sign at $1.515$ and positive sign at $1.516$; the polynomial increases for $d>1.30$. Thus
$$
              1.515<d<1.516,\qquad a<2.30,\qquad e>1.95 .
$$
In particular $h=2\cos\beta$ satisfies $d<h<e$, since $h^2=4-1/d^2<3.57<1.95^2$. Suppose there are at least eight low sites. In the cyclic order on the low circle alone, a unit gap has width at least $2\beta>.670$ (use $f(.335)<1/(2\cdot1.516)$), and every nonunit gap has width at least $\pi/3$ since its chord is at least $d$. Two successive unit gaps cannot include a long one of width $2\pi-2\beta$, since even those two would exhaust the turn. Thus two successive unit gaps would each have width $2\beta$ and realize $h$ between their distinct outside endpoints. This is impossible. At most half the low gaps are therefore unit, forcing a total turn at least $4(.670+\pi/3)>2\pi$. Hence there are at most seven low sites.

Return to the full noncentral order. Each low site touches just two gaps, so at least $N-14\ge4$ gaps have two high endpoints. Each such gap is greater than $.40$ by (1): both radii are below $2.30$ and their difference is less than $.35$, so their minor angle is at least $\sqrt{1-.35^2}/2.30>.40$. Every other gap exceeds $.335$: for low to outermost the unit threshold is $\beta$, for low to low it is $2\beta$, and for low to middle the difference in radii is below $.5$ since $e\le2$, so (1) gives angle at least $\sqrt{1-.5^2}/\sqrt{1.516\cdot2}>.335$. We conclude
$$
                    2\pi>14(.335)+4(.40)=6.29>2\pi ,
$$
using $\pi<22/7$. This contradiction proves the unit bound.

Finally, the diameter exceeds two: open radius-$1/2$ disks about the sites fit disjointly in a square with side one more than the diameter, and $19\pi/4>9$. It has at most $n$ pairs, since each ordered diameter pair attains unique maximum and minimum projection in its direction on an open interval and the two extremal hull vertices have at most $2n$ changes in a turn. This gives a second rare length.

**Reproduction.** The theorem is analytic; `python3 -IB verify.py` checks the displayed strict rational margins. Compare its output with `replay.txt`.
