# A rational ten-cell competitor in the square

Let $L$ count the interior interfaces once and omit the walls. For ten prescribed areas $1/10$ in the unit square, one can achieve
$$
 4.229705<L<4.229706. \tag{1}
$$
The lower endpoint is for **this drawing**, not a bound from below on the optimum. This construction uses the incidence suggested by [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) and [Cox's candidate atlas, page 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). Their numerical value $26.025$ includes the exterior once at unit cell area. In their normalization our competitor satisfies
$$
 26.02461<\sqrt{10}(4+L)<26.02462 .
$$
Thus it rounds to that benchmark; the benchmark itself is not a certified interval. No stationarity, uniqueness or optimality is asserted.

## Drawing and areas

Use $(-1/2,1/2)^2$. In the upper right quarter put
$$
 O=(0,0),\quad A=(a,0),\quad B=(x,y),\quad D=(d,e),\quad M=(0,f),
 \quad S=(1/2,s),\quad T=(t,1/2),
$$
where
$$
 (a,x,y,d,e,f,s,t)=10^{-4}(1538,2390,1602,1685,2566,2442,1692,2150).
$$
Take the straight interface $OA$. In order $AB,BD,DM,BS,DT$ use the following quadratic arcs: from $U$ to $V=U+(X,Y)$ take
$$
 \gamma(q)=U+q(X,Y)+m q(1-q)(Y,-X),\qquad 0\le q\le1,
$$
with respective parameters
$$
 (m_1,m_2,m_3,m_4,m_5)=
 \left(\frac7{200},\frac{39}{1000},-\frac{206905299}{2854601000},
 -\frac{3808313}{113670000},\frac{1163104701}{6140581000}\right).
$$
Reflect over both coordinate axes. Do **not** include any part of either axis as a cut except $OA$ and its horizontal continuation by reflection across the vertical axis.

Every arc is strictly monotone in each coordinate in the direction of its chord: both $|X|-|mY|$ and $|Y|-|mX|$ exceed $.00018$ by substitution. Thus each arc lies in its endpoint box, in the open box except at endpoints. Since
$$
 0<a<d<t<x<1/2,\qquad 0<y<s<f<e<1/2,
$$
the boxes of nonincident arcs are disjoint. Incident arcs are separated in at least one coordinate except at their shared endpoint. The only contacts with the axes are $A,M$ and the segment $OA$, and the only outer-wall tips here are $S,T$. Reflection therefore gives an embedded partition, with no condition on matching derivatives at the reflected joins.

The signed area contribution of one directed arc is
$$
 \tfrac12\int_0^1\det(\gamma,\gamma')\,dq
 =\tfrac12\det(U,V)+m(X^2+Y^2)/6.
$$
Reverse the sign when the arc is reversed. With $E=(1/2,0)$, $N=(0,1/2)$, $C=(1/2,1/2)$, substitution gives the following positively oriented quarter areas (unlisted edges are straight):
$$
 OABDM:\ 1/20,\qquad AESB:\ 1/20,\qquad MDTN:\ 1/20,\qquad BSCTD:\ 1/10 .
$$
Equivalently, choose the first two bends as given and solve the first three area equations successively for the other three bends. The $OABDM$ pieces pair across the vertical axis into two interior regions, $AESB$ pair across the horizontal axis into two side regions, and $MDTN$ pair across the vertical axis into two further side regions. The four corners stand alone. This gives exactly ten areas $1/10$.

## Length and verification

Each arc has speed $\sqrt{X^2+Y^2}\sqrt{1+m^2(1-2q)^2}$. The degree-two and degree-three Taylor polynomials of $\sqrt{1+v}$ at $0$ are respectively a lower and upper bound for $v\ge0$ by the signs of the next derivatives. Integration gives the chord-length multipliers
$$
 1+m^2/6-m^4/40,\qquad 1+m^2/6-m^4/40+m^6/112.
$$
Take four copies of these five bounds and add $2a$, counting the axis segment just once. The [checker](rational.py) brackets each positive square root between adjacent multiples of $10^{-15}$ by integer squaring, obtaining (1) and the stated exterior-once comparison. It also checks the coordinate margins and signed areas by rational arithmetic. Reproduce with Python 3.10+ and the standard library:

```bash
set -eo pipefail
python3 -IB rational.py | diff -u rational.txt -
```

This is a stand-alone feasibility argument independent of any fragmentation estimate.
