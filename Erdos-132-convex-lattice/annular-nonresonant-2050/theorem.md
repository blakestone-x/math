# Two rare lengths in an annulus outside two resonances and a center tie

Take $n\ge19$ distinct planar sites with shortest distance normalized to $1$, and let $d$ be the next distinct distance. About a fixed origin $O$, let the minimum and maximum **positive** radii be $r,R$. The origin may be included. A realized length is rare when at most $n$ unordered pairs have that length.

**Theorem.** Suppose
$$
                   R-r\le\sqrt3/2.
$$
There are two distinct rare lengths unless at least one of the following holds:
$$
 \boxed{\,O\text{ is a site and }r=d,\qquad
          d=(1+\sqrt5)/2,\qquad d=\sqrt{2+\sqrt3}\,}.
$$
The exceptions are necessary conditions for a possible failure, not examples of failures. The argument outside the exceptions gives the diameter and one of the two shortest lengths. There is no prior exclusion of center pairs at the minimum. It follows from angular packing that $r>1.06$ under the stated hypotheses.

The unrestricted number of positive radii distinguishes this from a fixed-shell theorem. This is a partial result toward [Erdős #132](https://www.erdosproblems.com/132). It does not settle the listed exceptions.

## 1. Cyclic order and the opening types

Use [the wider-band result](../wider-annular-band-two-rare-2042/theorem.md) for $r\ge13/4$ (in particular it covers $n\ge47$). Suppose $r\le13/4$ and we are outside all exceptions. The diameter exceeds two by the packing of disjoint radius-$1/2$ disks in a square of side one more than the diameter. It is rare by the rotating-extrema argument: there are at most $2n$ changes of maximizing or minimizing hull vertex in a turn and every ordered diameter pair is uniquely extremal on an open interval.

Suppose both shortest lengths are nonrare. Use [the one-sided classification](../annular-two-rank-local-configurations-2045/theorem.md) with the same $O$, normalization and width. It gives $r>1.06$ and $d\le d_0=\sqrt{2+\sqrt3}<1.932$. The $N$ noncentral sites have distinct rays about $O$. If $O$ is present, its nearest positive radius is a represented length $r>1$, so $r\ge d$; outside the center exception $r>d$. Thus neither of the two shortest lengths uses the center. Neither uses opposite rays, since $2r>d$. Orient every pair at these lengths in the positive direction of its minor angular arc around $O$.

Call the targets of the resulting directed edges the forward contacts of the initial site. These lie on the open counterclockwise side of the outward radial line. Each site has at most three forward contacts by the classification. Their total is greater than $2n$, so some site has three and $d>1.30$.

For any site $X$ with three, label them $Y,Z,W$ in increasing angle **at $X$ from its outward ray**, not necessarily angular order about $O$. Since $d\notin\{d_0,\varphi\}$ with $\varphi=(1+\sqrt5)/2$, the classification leaves:
$$
\begin{array}{c|ccc|ccc|l}
  &XY&XZ&XW&YZ&YW&ZW&\text{additional condition}\\\hline
 1&1&1&d&1&>d&1&\angle YXW=60^\circ+\gamma\\
 2&1&d&d&1&>d&1&d<\varphi,\ \angle YXW=\gamma+\beta>72^\circ\\
 3&1&d&d&\ge d&>d&1&\angle YXW\ge90^\circ+\beta/2\ge105^\circ
\end{array}
$$
Here $\gamma=\arccos(d/2)$, $\beta=2\arcsin(1/(2d))$, and the angles follow from the separation rules there ($\beta\ge30^\circ$). Row 4 of that classification requires $d=d_0$.

We will show that row 3 is impossible and in either other row $Y$ is the immediate successor of $X$ about $O$ and has only one forward contact. This gives an injective payment for the surplus.

## 2. Global restrictions from two consecutive gaps

Write $c=\sqrt3/2$, $S=r+.867$. A pair at length at least $p\in[1,2]$ has minor angle at least
$$
 B_p=2\arcsin\sqrt{\min\{p^2/(4S^2),\ (p^2-3/4)/(4rS)\}} .
$$
Indeed the squared sine of the half-angle is at least $(p^2-\Delta^2)/(4(r+c)(r+c-\Delta))$, with $\Delta$ the radii difference. Its minimum lower bound is obtained at one of $0,c$ by concavity after clearing the denominator as in 2042. Rounding $r+c$ up to $S$ weakens both endpoint bounds. Put $a=B_1=2\arcsin(1/(4\sqrt{rS}))$. Every cyclic gap is at least $a$; every unit chord has angle at most $A_1=2\arcsin(1/(2r))$.

By [the skipped-apex theorem](../radial-band-shortest-triangles-2039/theorem.md), each unit pair spans at most two gaps on its minor arc, and two unit pairs spanning two gaps each cannot share a gap. A directed interval of two consecutive gaps whose endpoints are a unit pair must itself be their minor arc, since the complement has $N-2>2$ gaps. At most $\lfloor N/2\rfloor$ such intervals therefore have unit endpoints. Their widths are at least $2a$. All others have width at least $B_d$ (the directed width is at least the minor angle). The sum of the $N$ widths is $4\pi$.

We obtain
$$
      d\ge1.5\ \Longrightarrow\ r>1.28,\qquad
      d\ge1.68\ \Longrightarrow\ r>1.41.                  \tag{1}
$$
With center this follows from $r>d$. Otherwise $N\ge19$; choose nine disjoint pairs of adjacent two-gap **starts** and another start giving a nonunit pair, as justified next. There are at least ten nonunit two-gap intervals, so reserve one. In the remaining linear order of starts choose nine adjacent pairs. Each such pair includes a nonunit start because two successive starts cannot both be unit. Under either contrary assumption the following lower bounds hold for $(\sin(a/2),\sin(B_d/2))$, by monotonicity in $r,d$:
$$
\begin{array}{c|cc}
  r\le1.28,\ d\ge1.5 & .15080 & .34932\\
  r\le1.41,\ d\ge1.68 & .13952 & .36890
\end{array}
$$
For each adjacent pair of starts charge $B_d$ and at least $2a$ (two gaps), and charge another $B_d$ at the reserved start. For either listed pair $(p,q)$ the result is
$$
 4\pi\ge 18a+10B_d\ge36(p+p^3/6)+20(q+q^3/6)>88/7 ,
$$
a contradiction. The inequality uses $\arcsin z\ge z+z^3/6$, obtained by integrating $(1-z^2)^{-1/2}\ge1+z^2/2$.

The following opening bounds on $\cos\angle YXW$ apply to forward contacts at $X$ when $XY=1$, $XW=d$, and the directed angle at $X$ from $XY$ to $XW$ belongs to $(0,\pi)$. Their exact verification is given in §6.
$$
\begin{array}{c|c|c|c}
 r\ge & d\text{ in}&\text{assumption on }|OY|&\cos\angle YXW\text{ greater than}\\\hline
 1.06 &[1,1.5] & - & -.18\\
 1.28 &[1.5,1.68] & - & -.04\\
 1.41 &[1.68,1.733] & - & 0\\
 1.28 &[1.5,1.932] & - & -1/4\\
 1.06 &[1.3,1.619] & \le r+.6 & .31
\end{array}                                                  \tag{2}
$$
Thus row 3 is excluded by (1) and the first and fourth bounds, since $\cos105^\circ<-1/4$. Row 1 requires $d>\sqrt3$: otherwise
$$
 \cos(60^\circ+\gamma)=d/4-\tfrac{\sqrt3}{2}\sqrt{1-d^2/4}
$$
is at most its value at $1.5,1.68,\sqrt3$ on the three respective intervals cut at $1.5,1.68$, contradicting the first three bounds. In row 2 we have $|OY|>r+.6$, since $\cos72^\circ<.31$.

## 3. What every skipped unit chord must look like

First,
$$
                            A_1<a+B_{1.30} .                  \tag{3}
$$
An exact interval check for this inequality on $1.06\le r\le3.25$ is given below. If a unit chord skips one site, then neither subarc can have endpoints at distance at least $d$, by (3). Thus both are unit pairs: every skip here gives an actual equilateral triangle.

The middle site is higher than both endpoints, and its radius is at least $\sqrt{r^2-1/4}+c>r+.6$ by 2039. Both base sites have radius **below** $r+.5$. To see this, put $O$ at the origin, choose the first axis in the direction from the base midpoint to the equilateral apex, and choose the other sign so the base sites and apex are
$$
                       (p,v\pm1/2),\quad(p+c,v),\qquad v\ge0 .
$$
As the apex exceeds both radii, $2cp>v-1/2$. If $v\ge1/2$, then $p>0$ and $(v-1/2)/p<\sqrt3$. The lower endpoint vector $(p,v-1/2)$ consequently makes angle at most $30^\circ$ with the unit vector $(c,1/2)$ leading to the apex. If the lower endpoint radius is $z$, the apex squared radius is at least $z^2+1+2cz>(z+c)^2$, impossible. Hence $0\le v<1/2$. From the lower endpoint radius and $2cp>v-1/2$ it follows that
$$
                       \sqrt{r^2-1/4}\le p\le r.
$$
Indeed $|p|\ge\sqrt{r^2-1/4}$ and the negative choice violates the strict inequality; $p+c\le r+c$ follows from the apex. The two base radii are at most $\sqrt{r^2+1}<r+.5$.

Another consequence is that the exterior apex lies opposite $O$ across the base line, since $p>0$.

## 4. The three outgoing edges identify a unique receiver

In row 1, $X,Y,Z$ form an equilateral triangle of unit edges, and $Y,Z$ lie forward from $X$. In their half-turn starting at $X$ the later site spans two gaps from $X$ (it must skip the earlier). By 2039 the earlier has greater radius. The ordering at $X$ gives $|OY|>|OZ|$ by the cosine rule at the two equal outgoing lengths. Thus $X,Y,Z$ are consecutive about $O$ in that order, with $Y$ the apex of the skipped chord $XZ$.

In row 2 the high site $Y$ cannot be the endpoint of a skipped unit chord by §3. Therefore $XY$ and $YZ$ are consecutive pairs about $O$. As $Y$ is forward of $X$, this gives the same consecutive order $X,Y,Z$.

In both rows $W$ is forward of $X$ and necessarily comes after $Z$ on the open half-turn. We claim $ZW$ is a consecutive pair too. Otherwise there is an equilateral apex $V$ over $ZW$ by §3.

* In row 2, use the coordinates of §3 with base $ZW$. The equal distances $XZ=XW=d$ require $X=(p\pm h,v)$, $h=\sqrt{d^2-1/4}$. The positive sign has radius $>r+c$, since $r-p\le r-\sqrt{r^2-1/4}<.13$ and $h>1.2$. With the negative sign, $0<h<2\sqrt{r^2-1/4}$ since $d<\varphi$ and $r>1.06$. Hence $|p-h|<\sqrt{r^2-1/4}$: indeed $h-p<\sqrt{r^2-1/4}$ and $p-h\le r-h<\sqrt{r^2-1/4}$. With $v<1/2$ this gives radius below $r$.
* In row 1, use translated oriented coordinates (not centered at $O$) with $X=(0,0), Z=(1,0), Y=(1/2,-c)$. As the positive turn at $X$ from $XZ$ to $XW$ is $\gamma$, $W=(1+\cos(2\gamma),\sin(2\gamma))$. The pin $X$ and the origin $O$ are both to the left of directed $ZW$, since $Z,W$ occur in correct positive angular order about each. Thus $V$ is to the right, so $ZV$ has direction $2\gamma-60^\circ$ while $ZY$ has direction $-120^\circ$. This gives
$$
                       |YV|=2\sin(30^\circ+\gamma)\in(1,d),
$$
  since $0<\gamma<30^\circ$ and $d=2\cos\gamma$. This is impossible.

Thus in both cases the four sites occur consecutively about $O$ in the order $X,Y,Z,W$; $|OY|>r+.6$, $YZ=1$ and $YW>d$.

## 5. A high site has no later rescue

For $y,z\in[r,r+.867]$ define
$$
         F(y,z)=\arccos\frac{y^2+z^2-d^2}{2yz}.
$$
It is well-defined with strict triangle inequalities since $1.3<d<1.932$ and $r>1.06$. In the parameter range of rows 1 and 2 the following oscillation bound holds for $y\in[r+.6,r+.867]$:
$$
                       \max_z F(y,z)-\min_z F(y,z)<a.          \tag{4}
$$
We certify it in §6.

The oriented arc from $Y$ to $W$ is minor because both lie in the same half-turn from $X$ in that order. Since $YW>d$, its angular width exceeds $F(|OY|,|OW|)$. Any further site in the open forward half-turn from $Y$ would increase that angle by at least $a$, placing it at distance greater than $d$ by (4). Thus $Y$ has only one forward contact, namely $Z$. Assign each three-contact $X$ to this $Y$. The assignment is injective because $Y$ is the immediate cyclic successor of $X$. The sum of forward counts is therefore at most $2N$, contrary to the two nonrare lengths. This proves the theorem subject to the rational bounds.

## 6. Exact interval checks

The accompanying integer and rational checker uses closed boxes (the terminal box in each range is truncated as needed), with lengths given in thousandths for integer computations. No sampled trigonometric evaluations are used.

**Packing and (3).** For $u=\sin^2(a/2)$ and $v=\sin^2(B_{1.30}/2)$ take lower bounds by using the upper $r$ endpoint of each width-$.01$ box. Upper-bound $\sin^2(A_1/2)$ using its lower endpoint. The checker verifies that $u+v<1$ for the bounds, and
$$
                 \sin^2(A_1/2)<u+v-2uv+2\sqrt{uv(1-u)(1-v)}
$$
with these substitutions, by moving rational terms to the left and squaring only if nonnegative. This proves (3) by sine addition for the bounding angles. The same routine checks (1) at the displayed rational lower values. It also checks the auxiliary packing fact $d\ge1.7\Rightarrow r>1.3$ even for $N=18$: in the same two-gap argument take nine pairs of adjacent starts and no reserved start, giving $4\pi\ge18a+9B_d$ and contradiction at $r=1.3,d=1.7$.

**Openings (2).** As in 2045 §2, bound the first cosine from above and the last from below on $r$ boxes of width $.01$ and $|OX|-r$ boxes of width $.01$. The edge lengths here are $1$ and $d$ in the full stated row. The first target radius cap in the last row is $r+.6$, so at fixed $r$ the first cosine still decreases with $|OX|$ since $r+.6>1$. At fixed $|OX|-r$ the endpoint cosine increases with $r$ as in 2045. Use the two-radius corner minimum for the last cosine as in that proof. For upper and lower cosines $A/B,C/D$ the common comparison routine checks that either the ordered case is impossible, or
$$
                  AC+\sqrt{(B^2-A^2)(D^2-C^2)}> (k/l)BD
$$
for the required cosine threshold $k/l$, by integer arithmetic and sign-aware squaring. This gives (2).

**Oscillation (4).** For fixed $r,d$ and $z_1<z_2$ in the band, $F(y,z_1)-F(y,z_2)$ decreases in $y$. In the triangle with sides $y,d,z$ write $\omega$ for the angle opposite $z$. By differentiation,
$$
                       F_y(y,z)=-\cot(\omega)/y .
$$
As $\omega$ increases in $z$, the derivative difference is negative. Both signs of the difference are thus bounded by checking just $y=r+.6,r+.867$.

Use boxes of width $.02$ in both variables for $(r,d)$ on
$$
         [1.06,3.25]\times[1.30,1.619],\qquad
         [1.28,3.25]\times[1.30,1.932],
$$
which cover the stated rows by (1) and §2. For fixed $y-r,z-r$, the cosine in $F$ increases with $r$ by the identity $1-(d^2-(y-z)^2)/(2yz)$, and decreases with $d$. Thus take the upper $r$ and lower $d$ endpoints for the upper cosine, and vice versa for the lower cosine. The dependence on $z$ is $(z+(y^2-d^2)/z)/(2y)$; maximum at an endpoint, minimum at an endpoint or at $z=\sqrt{y^2-d^2}$ if in range. In that last case the minimum cosine is $z/y$ and the checker rounds the radical downward with integer square root. The common comparison routine now uses the upper bound on $\cos a=1-1/(8rS)$ at the box's upper $r$ endpoint. This proves (4) over all the boxes.

**Replay.** Run `python3 -IB verify.py` with assertions enabled and compare stdout with `replay.txt`. The code checks the numerical guards only; cyclic coverage and the injective assignment are analytic.
