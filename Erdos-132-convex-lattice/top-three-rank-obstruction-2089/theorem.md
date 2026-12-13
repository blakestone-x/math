# The second and third distances can both be rich, at every order from 15 on

Write $\mu(x)$ for the number of unordered pairs of distinct planar
sites at distance $x$. Call an occurring length rare if $\mu(x)\le n$,
where $n$ is the number of sites.

**Theorem.** For every odd $h\ge7$ and each $1\le t<h$ there are
$n=2h+t$ sites whose three largest distinct lengths $D>L>B$
satisfy
$$
           \mu(D)=h,\qquad \mu(L)=3h,\qquad \mu(B)=2h+2t.       \tag{1}
$$
The diameter graph consists of a simple $h$-cycle and isolates.
Both $L$ and $B$ occur more than $n$ times. The **smallest**
length is rare, with multiplicity at most $2t$.

In particular for every $n\ge15$ one can have both the second
and the third length rich, with the smaller of their two
multiplicities at least $6n/5-3$. For example at $n=19$ take
$h=9,t=1$: the counts are $9,27,20$, and the minimum occurs
just once. This rules out an unrestricted strategy requiring two
rare distances among the three largest. It is **not** a
counterexample to [Erdős–Pach #132](https://www.erdosproblems.com/132).

## Construction and source

The first two layers use the regular-polygon construction of
K. Vesztergombi, [*On large distances in planar sets*](https://doi.org/10.1016/0012-365X%2887%2990027-6),
Discrete Mathematics 67 (1987), 191–198, construction on pp. 197–198.
We use the odd-order version. We give the distance comparisons
here and add an incomplete third layer. No priority claim about
the extension is made.

Take three concentric regular $h$-gons with the **same vertex
directions**. Put
$$
      \alpha=\pi/h,\qquad c=\cos\alpha,\qquad C=\cos(3\alpha),
      \qquad m=(h-1)/2 .
$$
The radii are $1,r,q$, where
$$
 \begin{aligned}
  L^2&=2+2C,             &1+r^2+2cr&=L^2,\\
  B^2&=1+r^2+2Cr,        &1+q^2+2cq&=B^2 .
 \end{aligned}                                                   \tag{2}
$$
Use the positive solutions and keep all outer and middle vertices,
but only **any** $t$ inner vertices. The function
$f(x)=1+x^2+2cx$ increases for $x\ge0$. As $0<C<c$ we have
$1<L^2<f(1)$, giving $0<r<1$, and then
$1<B^2<f(r)$, giving $0<q<r$.

## Exact ranks

For two positive radii $x,y$ the squared length
$x^2+y^2-2xy\cos(2k\alpha)$ increases with the circular offset
$0\le k\le m$. The outer-outer lengths at offsets $m,m-1$ are
$D=\sqrt{2+2c}$ and $L$. Each gives $h$ pairs and the former
gives a single cycle as $\gcd(m,h)=1$.

The outer-middle lengths at offsets $m,m-1$ are $L,B$,
respectively, giving $2h$ pairs each. The outer-inner pairs
at offset $m$ give $2t$ pairs at $B$. All shorter offsets in
the respective cross lists are strictly below $B$.

There are just two remaining upper comparisons. Among sites
on the two smaller rings the squared distance is at most
$2r^2(1+c)$ by the offset bound and monotonicity of
$x^2+y^2+2cxy$ in both radii. By (2),
$$
              B^2-2r^2(1+c)=(1-r)^2(1+r)>0 .
$$
The outer-outer offset $m-2$ gives
$$
 B^2-(2+2\cos(5\alpha))
   =4\sin\alpha\,\sin(2\alpha)\,[2\cos(2\alpha)-r]>0,
$$
since $2\alpha<\pi/3$ and $r<1$. This proves (1). In fact
$(L^2-B^2)/(D^2-L^2)=r<1$ exactly. The same comparisons with
$t=0$ give $\mu(L)=3h$ and $\mu(B)=2h=n$ on the classical
two-layer example.

## An actual second rare witness

The radial gap $r-q$ is smaller than $1-r$. For $r\le1/2$
this is immediate; otherwise use
$$
 B^2-f(2r-1)=(1-r)^2[2c-(1-r)]>0 .
$$
It is also smaller than the adjacent chord of the middle ring.
Indeed $c>.9$: the value $\cos(\pi/7)$ is a root of
$8x^3-4x^2-4x+1$ by the multiple-angle identity; it exceeds
$\sqrt3/2$, and the polynomial is increasing there and negative
at $.9$. Hence $C=4c^3-3c>.2$, $\sin\alpha<.44$, and $r>.54$
since $f(.54)\le(1+.54)^2<2.4<L^2$. Thus
$$
 1-r=\frac{2(c-C)}{1+r+2c}
     =\frac{8c\sin^2\alpha}{1+r+2c}<2r\sin\alpha ,
$$
using $4c\sin\alpha<1.76<.54(1+.54+1.8)$.

Consequently the minimum is the smaller of $r-q$ and the least
chord among the selected inner sites, omitting the latter option
for $t=1$. The first occurs on exactly $t$ aligned middle-inner
pairs among the cross pairs. Any one chord length on the inner
ring has degree at most two, giving at most $t$ additional pairs
even in a tie. This proves the minimum claim.

Finally for $n\ge15$ choose a nearest odd integer $h$ to $2n/5$,
breaking ties upward, and put $t=n-2h$. At $n=15$ this gives
$h=7,t=1$. Otherwise $h\ge7$, $t\ge n/5-2>0$ and
$h-t\ge n/5-3>0$. Formula (1) gives
$\mu(L)=3h\ge6n/5-3$ and $\mu(B)=2n-2h\ge6n/5-2$.
This proves the all-orders assertion. $\square$

The accompanying [exact diagnostic](verify.py) checks rational
guards, all nonempty proper inner subsets at $h=9$, and integer
counts and order selection over finite ranges. The argument for
arbitrary $h,t,n$ is analytic.
