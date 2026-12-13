# A cut cannot neighbor a matched interior seam

Use the setting of [the main proof](theorem.md) with $r\ge7$,
$D<1.14$ and $0<m<w<.16$. Let $X$ be a seam site supported by
$P_{l-1},P_{l+1}$, **matched** at $XP_l=m$, and put $P=P_l$.
Suppose $X$ has a minimum neighbor $C_0$ which is an endpoint of
a cut $C_0W$. We show that $l=2$ or $l=r-1$. In fact $P$
must be at the end of its row facing the ordinary gap containing
$C_0$. No active support at $C_0$ is needed.

## 1. Three restrictions on one half-angle

Write
$$
 n=(P-X)/m,\quad d=(X-C_0)/m,\quad q=XW,\quad g=(X-W)/q.
$$
These three vectors are unit vectors and $1-m\le q\le1$:
the lower bound is by the cut and the upper one by inactivity.
In particular $q>0$. The two unit normals $N=X-U$, taking
$U$ to be each of the two supports of $X$, satisfy
$$
        n\cdot N=(p-m^2)/(2m)=\cos\zeta ,
        \qquad 0<\zeta<\pi/6 .
$$
This follows from $PU=D$, distinctness of the two supports, and
$p>m^2+\sqrt3m$. Thus the two normals are precisely the rotations
of $n$ by $+\zeta$ and $-\zeta$, and the seam span is $z=2\sin\zeta$.

From $UC_0,UW\le1$ one has $N\cdot d\ge m/2$ and
$N\cdot g\ge q/2$ for **both** normals. In the angular lift
about direction $n=0$, the allowed directions of $d$ lie in the
intersection of the intervals of half-width $\arccos(m/2)$
centered at $\pm\zeta$. The half-widths are below $\pi/2$
and $\zeta<\pi/6$, so the intervals do not wrap at $\pm\pi$.
This gives, for smaller angles,
$$
  \angle(d,n)\le\arccos(m/2)-\zeta,\qquad
  \angle(g,n)\le\arccos(q/2)-\zeta
$$
by the same argument for $g$. No same-side assumption on
$d,g$ is made.

Now $PW^2=|qg+mn|^2\le1=|qg-md|^2=C_0W^2$, so
$g\cdot(n+d)\le0$. In particular
$\angle(d,g)+\angle(n,g)\ge\pi$. The triangle inequality for
minor angles therefore gives
$$
 \pi\le\angle(d,n)+2\angle(n,g),\qquad
 3\zeta\le\arccos(m/2)+2\arccos(q/2)-\pi .
$$
The right side is at most $\pi/6+(2/\sqrt3-1/2)m$ since
$\arccos(q/2)\le\pi/3+(1-q)/\sqrt3$. Thus
$\zeta<.21$ radians and $z<.42$. These bounds allow equality
in $PW\le1$ or at either endpoint for $q$.

## 2. The row on the side of the cut endpoint

The two retained rows are consecutive cyclic blocks in the
increasing index order. The cut endpoint $C_0$ is strictly
exposed (by the unit disk centered at $W$), in one of the two
gaps between blocks. If it is in the gap immediately **before**
the row of $P$, take
$$
                   T=P_{l-2},\quad U=P_{l-1},\quad V=P_{l+1}
$$
provided $T$ exists. If it is in the gap immediately **after**
that row take instead
$$
                   T=P_{l+2},\quad U=P_{l+1},\quad V=P_{l-1}
$$
provided $T$ exists. We prove that either choice is impossible
when defined.

Indeed $U$ is in the other row. Starting at $U$ in cyclic order,
the three sites appear as $C_0,T,P$ in the first case and
$P,T,C_0$ in the second. Since all four are strict vertices,
the rays at $U$ occur in that order in a sector of width
less than $\pi$. In particular $\angle TUP\le\angle C_0UP$.

Write $\kappa=\angle XUP$. In triangle $UXP$ it is acute since
$UX=1,\ UP=D,\ XP=m$, and $D\sin\kappa=m\sin\zeta$.
Putting $h=UC_0\in[1-m,1]$, we also have
$$
     m^2=(1-h)^2+4h\sin^2(\angle C_0UX/2).
$$
Hence $\angle TUP\le\angle C_0UX+\kappa$, where both summands
are acute. Since $UT=UP=D$,
$$
 \begin{aligned}
 PT&\le 2D\sin(\angle C_0UX/2)+2D\sin(\kappa/2)\\
   &\le \left(\frac{D}{\sqrt{1-m}}+
                   \frac{\sin\zeta}{\cos(\kappa/2)}\right)m
    < 1.55m .
 \end{aligned}
$$
The last step uses $1/\cos(\kappa/2)<\sqrt2$; it does not
replace the half-angle chord by a sine of the full angle.

But $T,U,P,V$ is a three-edge diameter path with $UV=z$,
so the hinge identity of §1 of the main proof gives
$$
       p\le D^2-TV^2\le2z\cdot PT
          <2(.42)(1.55)m<\sqrt3m<p .
$$
This contradiction leaves only a missing $T$, namely an endpoint
of that row. Among the seam pivots $P_2,\ldots,P_{r-1}$ only
$P_2,P_{r-1}$ are row endpoints.

Consequently there are at most **four** incidences of this form
over the whole set: at most two eligible seam sites, each of
minimum degree at most two within $B$ by the boundary test in
the main proof. If there are just two cut participants, there
are at most **two** incidences in total, since their distance
one precludes both being minimum neighbors of the same site.
