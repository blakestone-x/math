# Eight strictly ordered low lengths at the last weak-gap hinge

Let $S$ be a set of $19$ distinct planar sites with **exactly nine distinct distances and nine strict convex-hull vertices**. Suppose the diameter graph is a forest with at most two nontrivial components. Normalize the second-largest length to one. Write $D>1$ for the diameter, $p=D^2-1$, and $m$ for the minimum.

**Theorem.** If $m\ge\sqrt{3/4+p}-\sqrt{3/4}$, including equality, at least two distinct realized distances occur on at most nineteen unordered pairs each.

The [weak-gap reduction 2213](../weak-gap-one-two-components-nonagon-2213/theorem.md) leaves a marked hinge beside a fork. We show that just one full trapezoid of that profile, its two selected junctions, and the intermediate marked leaf force **eight** distinct lengths below one. The set has room for only seven. This is not the strict-gap, arbitrary-component or unrestricted nineteen-point theorem.

## 1. Data and orientation

Suppose there were a counterexample. Use precisely the profile of 2213. The active vertices are in cyclic order $P,X,Q,A,B,U,V,Y$; the diameters are $PU,XU,QU,QV,AY,BY$. We have
$$
 QY=UY=AV=XV=1,\qquad s=YV,\quad t=QA,\quad
 st=p,\quad 0<p<.16,\quad \tfrac12\le s/t\le2 .
$$
The two nonvertices $E,J$ are unit from $Q,A$ and $Y,V$ respectively. These are distinct actual sites; in particular $EJ<1$ by the nonvertex property in 2213. Let $\theta=\angle UQY=\arccos(D/2)>1$ and $\beta=\angle UQV\in(.45,\theta)$. All angles below are in radians. We will prove
$$
          QJ<XJ<QA<XA<UE<XY<XE<EJ<1.                     \tag{1}
$$

In the full trapezoid take
$$
 Q=(0,0),\qquad A=(t,0),\qquad
 Y=((t-s)/2,L),\qquad V=((t+s)/2,L),\quad
 L=\sqrt{1-(s-t)^2/4}.
$$
This orientation uses $QY=AV=1$, $QV=AY=D$ and the order $Q,A,V,Y$. With $h_l=\sqrt{1-l^2/4}$,
$$
  E=(t/2,h_t),\qquad J=(t/2,L-h_s).
$$
The other circle intersections are excluded by the diameter bound as in 2213. We use vectors based at $Q$, identifying a point with its vector when convenient. Write
$$
 J=(t/2,tb),\qquad E-Y=(s/2,-sc_0),\qquad
 b=\frac{2s-t}{4(L+h_s)},\quad c_0=\frac{2t-s}{4(L+h_t)} .
$$
These identities rationalize $L-h_s$ and $L-h_t$. The ratio bounds, including both endpoints, give
$$
 \begin{gathered}
 D<1.078,\quad s,t<.566,\quad s+t<.849,\quad |s-t|<.283,\\
 L>.989,\quad h_s,h_t>.959,\quad 0\le b,c_0<.11 .
 \end{gathered}                                                \tag{2}
$$
Indeed $s^2+t^2\le(5/2)p$, and $2s-t\le3s/2$ with the reflected bound for $2t-s$.

For the numerical comparisons below one may use $3.1415<\pi<3.1416$, the alternating Taylor bounds for sine through degrees seven and nine, and for cosine through degrees ten and twelve, on $[0,1.2]$. All decimal bounds are rational.

## 2. Size and direction of the marked leaf

Let $a=\angle QUX$ and $z=QX=2D\sin(a/2)$. Here $0<a<\pi/3$ because $Q,X$ are diameter mates of $U$ at mutual distance below one. The marked hinge identity of 2213 §6 with $X$ in place of the outer leaf gives
$$
 p=8D^2\sin(a/2)\sin(\beta/2)\cos((a+\beta)/2)
   =2Dz\,\Delta,\qquad
 \Delta=\sin(\beta+a/2)-\sin(a/2).                         \tag{3}
$$
Indeed the hinge has $XV=1$ and the rays $UX,QV$ enter the same side of $UQ$. The first expression increases strictly in either angle on $(0,\pi/3)$, since the derivative signs are those of $\cos(a+\beta/2)$ and $\cos(\beta+a/2)$. If $a\ge.2$ it would exceed $8\sin(.1)\sin(.225)\cos(.325)>.16$. Therefore
$$
                  0<a<.2,\qquad z<.216.
$$
Let $W=X/z$ be the unit vector toward $X$. At $Q$ the rays to $A,U,V,Y,X$ occur in that order in the upper half-plane, since the active vertices are strictly convex in the given orientation. The base angle $\angle UQX=\pi/2-a/2$ thus gives
$$
       \arg W=\arg Y+\psi,\qquad
       \psi=\pi/2-\theta-a/2,\qquad
       \pi/6-.1<\psi<\pi/2-1 .
$$
In particular $q=\cos\psi$ satisfies $.84<q<.913$, and $.41<\sin\psi<D/2$. Rotation yields
$$
       W=(-c,k),\qquad
 c=L\sin\psi+(s-t)q/2,\qquad k=Lq+(t-s)\sin\psi/2 .
$$
Hence $c>.26$, $k>0$, $q-k<.09$ and $2q-k>.68$ using (2) and $k\le1$. We will need
$$
                         0<c-2bk<D/2.                     \tag{4}
$$
The lower bound follows from $c>.26$ and $b<.11$. Since $b\ge(2s-t)/8$, the upper bound follows from
$$
      c-2bk \le L\sin\psi + s(q-k)/2 - t(2q-k)/4 < D/2
$$
by $t\ge s/2$.

## 3. Two relative bounds on the small chord

We claim
$$
                       z/t<.625,\qquad z/s<.41D.          \tag{5}
$$
For fixed $\beta$ the difference $\Delta$ decreases with $a$ and for fixed $a$ it increases with $\beta$. Hence $\Delta>\sin(.55)-\sin(.1)>.422$. By (3) and $s/D\le\sqrt{2p/(1+p)}<\sqrt{.32/1.16}$ this gives the first bound.

For the second, $\phi=\angle VQY=\theta-\beta$ satisfies
$$
 \cos\phi=(D^2+1-s^2)/(2D)\ge1-s^2/2,
 \qquad \phi\le2\arcsin(s/2)<1.02s .
$$
The cosine comparison uses $(D-1)(D-1+s^2)\ge0$ and the last step follows from $\sin(.51s)\ge.51s-(.51s)^3/6>s/2$ for $s<.566$. By $\theta>1$ and $s+t<.849$,
$$
       \beta>1-1.02s>.134+t,\qquad v=\max(.45,.134+t)<.70 .
$$
For $.45\le v\le.70$ the function $\sin(v+.1)-\sin(.1)$ is concave and exceeds $.08+.76v$ at both endpoints. Therefore
$$
     \Delta>\sin(v+.1)-\sin(.1)>.18+.76t .
$$
We also have $D^2=1+st\ge1+t^2/2$ and
$$
 \begin{aligned}
 .82(1+t^2/2)(.18+.76t)-t
 &\ge .82(.875+.5t)(.18+.76t)-t\\
 &=.12915-.3809t+.3116t^2>0 .
 \end{aligned}
$$
The first step is the tangent bound at $t=.5$, and the quadratic has negative discriminant. Thus $t<.82D^2\Delta$. Since $z/s=t/(2D\Delta)$ by (3), this proves (5).

## 4. The eight lengths

**$QJ<XJ<QA<XA$.** Expand
$$
 XJ^2/t^2=1/4+b^2+(z/t)^2+(z/t)(c-2bk).
$$
This exceeds $QJ^2/t^2=1/4+b^2$ by (4), and is below
$$
                   .25+.11^2+.625^2+.625(.539)<1
$$
by (2), (4), (5). Also $XA^2=t^2+z^2+2tzc>t^2$.

**$XA<UE$.** We have $s/2\le EY=s\sqrt{1/4+c_0^2}<.513s$. Thus
$$
           XA\le t+z<t+.41Ds<1-.513s<UE
$$
by $s+t<1$, $.41D+.513<1$ and $UY=1$.

**$UE<XY$.** Let $\omega=\angle YQE$. We have $\omega=2\arcsin(EY/2)<.3$ since $.513s<2\sin(.15)$. The unit vector $E$ has larger first coordinate than the unit vector $Y$, both in the upper half-plane. Thus $\arg E=\arg Y-\omega$ and $\angle UQE=\theta-\omega$. It follows that
$$
 1-UE^2=4D\sin(\omega/2)\sin(\theta-\omega/2)
                > Ds\sin(.85)>.75Ds .
$$
On the other hand
$$
       1-XY^2=2zq-z^2<1.826z<1.826(.41)Ds<.75Ds .
$$
This proves the strict ordering.

**$XY<XE$.** As $QY=QE=1$, subtract squared distances and use
$$
                   W\cdot(E-Y)=-s(c/2+kc_0)<0 .
$$

**$XE<EJ$.** Since $\psi+\omega<\pi/2-.7$,
$$
  1-XE^2=2z\cos(\psi+\omega)-z^2
             >(2\sin(.7)-.216)z>1.072z .
$$
By (3), $\Delta<\sin\beta<\sin\theta<\sqrt3/2$ and $D<1.078$, so $p<1.868z$. In contrast $EJ=h_s+h_t-L>0$, giving
$$
 \begin{aligned}
  1-EJ^2 &\le 2(1-EJ)\\
     &=2\left(\frac{s^2}{4(1+h_s)}+\frac{t^2}{4(1+h_t)}
                  -\frac{(s-t)^2}{4(1+L)}\right)\\
     &\le 2\left(.128(s^2+t^2)-.125(s-t)^2\right)
       \le .515p
       <1.072z .
 \end{aligned}
$$
Here $s^2+t^2\le(5/2)p$ and $st=p$. This establishes the last strict comparison. With the already noted $EJ<1$, (1) gives eight distinct positive lengths below one, a contradiction. $\square$
