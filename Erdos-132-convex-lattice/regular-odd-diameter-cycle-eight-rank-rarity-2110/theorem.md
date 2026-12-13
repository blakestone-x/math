# Five consecutive rare ranks and a rare minimum on a regular odd diameter cycle

Take $n$ distinct planar sites. Let the set of **all diameter endpoints**
be the vertices of a regular polygon of odd order $h=2m+1\ge7$,
so the diameter graph is one cycle and isolates. Distances are ranked
among distinct realized lengths in decreasing order. Write $\mu$ for
multiplicity on unordered pairs and call a distance rare when it
occurs at least once but at most $n$ times.

**Theorem.** Suppose the second and third ranks are both rich
(multiplicity $>n$). Then at least eight distinct lengths occur,
and **each of ranks 4 through 8** occurs strictly fewer than $n$
times. The minimum is another distinct distance occurring strictly
fewer than $n$ times. Including the diameter this gives at least
**seven distinct rare lengths**.

More precisely, with the normalization below all occurring lengths
$s\in[K,B)$ have $\mu(s)\le h+2i<n$. There are at least five
distinct realized lengths in this interval. We do not require these
five distinguished lengths to be consecutive. The result does not
assert such a run without both richness hypotheses or for irregular
cycles.

## 1. Forced layers and a chain of lengths

Use the [regular odd cycle theorem, 2099](https://github.com/blakestone-x/math/blob/4b93e10f0ab6994426fd862d763bc417204efe18/Erdos-132-convex-lattice/regular-odd-diameter-cycle-fourth-rank-2099/theorem.md)
and the length comparisons of [2098](../third-ring-fourth-and-fifth-ranks-2098/theorem.md).
Here **all capital letters for distances are unsquared lengths**.
Normalize the circumradius of the outer polygon $A$ to one. Put
$$
 \alpha=\pi/h,\quad c=\cos\alpha,\quad C=\cos3\alpha,\quad
 x=\cos2\alpha,\quad f(y)=1+y^2+2cy .
$$
The first three lengths are $D,L,B$, where
$$
 D^2=2+2c,\quad L^2=2+2C,\quad f(r)=L^2,\qquad
 B^2=1+r^2+2Cr,\quad f(q)=B^2
$$
using the positive inverse. There are $j$ middle sites among the
vertices of the aligned regular $h$-gon of radius $r$ and $i$ inner
sites in $K_B$, where
$$
 K_s=\bigcap_{P\in A}\overline B(P,s),\qquad
 n=h+j+i,\quad i<j\le h,\quad j+i>h .
$$
In particular $j>h/2$ and $i\ge1$. This description follows from
2099 §§1–2, including its exclusion of nonjunction boundary sites
of $K_L$; all remaining sites have outer distances at most $B$.

Every inner radius is at most $q$. Equality occurs exactly at an
aligned junction of $K_B$, having two outer contacts at $B$; call
such a site a **double**. The others contribute at most one.
If $k$ is the number of doubles then
$$
              h+j+i+1\le\mu(B)\le 2j+i+k,\qquad
              k+j\ge h+1.                                    \tag{1}
$$

Define
$$
 M=Dr,\quad J^2=1+q^2+2Cq,\quad
 H^2=r^2+q^2+2crq,\quad K^2=2+2\cos5\alpha.
$$
The following are all realized:
$$
                  D>L>B>M>J>rL>H>K.                          \tag{2}
$$
Indeed $K$ is the outer chord at offset $m-2$. At each of the
offsets $m,m-1$ the selected middle index set intersects its
translate, since $2j>h$; these give $M,rL$. Every double gives
$J$ with the outer polygon, and (1) guarantees that even after
shifting the double indices by $m$ one of them meets a selected
middle index, giving $H$.

The inequalities down to $rL$ are in 2098 and 2099.
We recall $0<q<r^2<r<x<1$, from
$$
 f(r^2)-B^2=r(1-r)^2(1+r),\qquad
 f(x)-L^2=4c(1-c)^2(1+c).
$$
Thus
$$
                r^2 L^2-H^2=(r^2-q)(r^2+q+2cr)>0.
$$

Here is the comparison $H>K$, important because the last two
levels can be very close. Write $\lambda=1-r$ and
$P=2(c-C)=\lambda(1+r+2c)$. We have
$$
 B^2-K^2=P(2x-r),\qquad B^2-M^2=\lambda^2(1+r),
 \qquad x-r=\lambda(2c-1-r)/(4c).
$$
Using these identities and the display for $f(r^2)-B^2$ gives
$$
 \frac{2c(H^2-K^2)}{(1+r)\lambda^2}
     =4c^2-2c-1-r+\frac{4c^2\lambda r}{r^2+q+2c}
     >\frac{G}{r^2+c},
$$
where
$$
 G=(4c^2-2c-1-r)(r^2+c)+2c^2\lambda r.
$$
The strict step uses $q<r^2$. Reducing by $r^2+2cr=1+2C$ yields
$$
 G=16c^5-16c^3+5c-1+(-12c^3+2c^2+7c-1)r .
$$
The coefficient of $r$ is negative at $.9$ and decreasing thereafter;
$c>.9$ by 2089. Replacing $r$ by $x$ therefore gives the strict
lower bound $2c(1-c^2)(4c^2-2c-1)>0$. This proves (2).

## 2. The cap below a two-step angle

We need the strict inequalities
$$
            (Dq)^2 < r^2+q^2+2rqx < K^2 .                    \tag{3}
$$
The first follows from $r>q$ and $rx>q>cq$.
For $h\ge9$, $C\ge1/2$, hence $c>.939$ by the increasing cubic
$4c^3-3c$. In particular $x>.76$. Since $r<x,\ q<r^2$,
the middle expression is smaller than $x^2(1+3x^2)$. Now
$$
 K^2-x^2(1+3x^2)
  =2(1-c)\big(24c^7+24c^6-24c^5-40c^4-2c^3+18c^2+4c-1\big)>0.
$$
For example, the bracket expanded in $z=c-.939$ has coefficients
(strictly in ascending powers) greater than
$0.2,26,240,680,850,550,180,23$ respectively, by the binomial
formula. This also shows $K>1$ and $K>3r/2$.

For $h=7$, the elementary bounds
$$
 .9009<c<.901,\quad .62<x<.625,\quad .22<C<.223,\quad
 .60<r<.602,\qquad .29<q<.31                                  \tag{4}
$$
suffice. The bounds on $c$ follow from opposite signs of
$8c^3-4c^2-4c+1$ at the endpoints and its increase above
$\sqrt3/2$; the others follow by substitution in the formulas
of §1. Here $\cos5\alpha=-x$, so $K^2>.75$ while the middle
expression in (3) is below $.602^2+.31^2+2(.602)(.31)(.625)<.70$.
In particular $K>.866>r$ and $rL<1<M$.

## 3. Counting all interleaving lengths

Fix $K\le s<B$. Among pairs with **no** inner endpoint the only
possible lengths in this interval are $K$ from the outer polygon
and $M,rL$ from the middle polygon. Indeed the outer-middle
offsets below $B$ have squared length at most
$1+r^2+2r\cos5\alpha<K^2$, since $1+r+2\cos5\alpha>0$
(using (4) at seven, and $\cos5\alpha>-.5$ thereafter).
The next middle chord is at most $rK<K$. Thus at most $h$
pairs in this group contribute to any one length. No two inner
sites contribute, by (3) and $\operatorname{diam}(K_B)=Dq$
from the disk-body proof of 2099 §1.

**Contact bound.** A noncentral inner site $Y$ contributes at
most **two** pairs at $s$ to the outer and middle sites combined.

Suppose otherwise. Each layer alone gives at most two contacts
by circle intersection. A tie in one layer puts $Y$ on the
perpendicular bisector of a chord of that layer, so its antipodal
direction is an integer multiple of $\alpha$ relative to an outer
vertex. There must be a middle contact; its angular error from
that antipodal direction is strictly less than $2\alpha$ by (3).
Write $y=|OY|$. The middle contact implies $y\ge K-r$.

* If the antipodal direction bisects an outer gap, every
  possible middle contact has error $\alpha$ and hence squared
  distance $s^2=r^2+y^2+2cry$. Outer distances with errors
  $\alpha,3\alpha$ strictly exceed $s$: even at $3\alpha$ the
  difference of squares is $(1-r^2)(1-y)>0$. The remaining
  outer distances are strictly less than $K$, since
  $1+y+2\cos5\alpha>0$. At seven this last inequality uses
  $y\ge K-r>.264$ and $x<.625$; for $h\ge9$ it is automatic.
* If the antipodal direction points to an outer vertex, the
  only possible middle contact is at error zero, so $s=r+y$.
  The outer distances at errors $0,2\alpha$ are larger than $s$
  since $x>r$. At seven, the squared difference at $4\alpha$ is
  $1-r^2-2(C+r)y>0$ by (4), while at $6\alpha$ it is
  $1-r^2-2(c+r)y<0$ since $y>.264$. These exhaust the possibilities.
  For $h\ge9$ even the distance at $4\alpha$ is strictly smaller
  than $s$, as we now check.

For this last test, $r>.75$ because $2+2C>f(.75)$ at $c=.939$
and the difference increases with $c$ thereafter. Also
$$
 \frac{x-r}{1-r}
       =\frac{(1-c)(1+r+2c)}{2(x+r+2c)}<.033
$$
by $c>.939,\ x>.76,\ r>.75$ (write the ratio of sums as
$1+(1-x)/(x+r+2c)$). Consequently
$$
 1-r^2+r(\cos4\alpha-r)
    =(1-r)(1-2r^2)+2r(x^2-r^2)
    <(1-r)(1-2r^2+.132r)<0 .
$$
In particular $\cos4\alpha-r<0$. Since $y\ge K-r>r/2$ by §2,
the desired squared difference
$1-r^2+2y(\cos4\alpha-r)$ is negative as well. This completes
the contact bound.

The center, if present, cannot contribute in our interval except
at $h=7,\ s=1$, where it supplies $h$ outer contacts. None of the
three non-inner lengths in the interval equals one then, by (2)
and (4). Thus even in this case, and otherwise by the contact bound,
$$
                        \mu(s)\le h+2i<n
$$
since $i<j$. The five different lengths in (2) from $M$ down
to $K$ force the claimed run of ranks. Other realized lengths
may interleave them.

## 4. A further witness at the minimum

The $k$ double indices meet the $j$ middle indices without a shift
by (1), so $r-q$ occurs. By [2089](../top-three-rank-obstruction-2089/theorem.md)
$$
             r-q<1-r,\qquad r-q<2r\sin\alpha .
$$
For clarity, the first inequality follows by testing
$f(2r-1)<B^2$ for $2r-1>0$, and for the second use
$1-r=8c\sin^2\alpha/(1+r+2c)<2r\sin\alpha$.
The minimum is thus at most $r-q<1-r<.41<K$.
No minimum edge can meet the outer polygon or join two middle
sites. Between a middle and an inner site the radial difference
is at least $r-q$, with equality only for a radius-$q$ site
on the same ray. Hence at most $k$ such pairs can be minimal.

For $i\ge3$ noncollinear inner sites, their minimum edges form
a simple plane graph: disjoint edges cannot cross by strict
triangle inequalities, and no site lies in the interior of a
minimum edge. Its edge count is at most $3i-3-k$, by extending
to a triangulation with at least $k$ hull vertices (all the
radius-$q$ sites are strictly exposed). If collinear, at most
$i-1$ edges occur among them; this also covers $i=1,2$.
Adding at most $k$ gives strictly fewer than $3i<n$, since
$i<j\le h$. The diameter itself has multiplicity $h<n$,
so this last witness proves the count of seven. $\square$

The [replay](verify.py) checks the algebra and small rational
guards; it does not substitute a finite scan for the proof.
