# The phase portrait of flat Klein double bubbles and the disappearance of the band phase

## 1. Results

Use the normalization of [3390]: the glide length is 1, the horizontal translation period and total area are \(A>0\), and the three positive areas satisfy \(a\le b\le d\). Put
\[
 \ell=\min(1,A),\qquad m=a/\ell^2,\quad n=b/\ell^2,\quad
 T=A/\ell^2,\quad D=\min(3A,4)/\ell .
\]
Thus \(3\le D\le4\), \(T\ge1\), and the actual area domain is \(0<m\le n,\ m+2n\le T\). On the infinite Möbius strip use \(D=4\) and no upper area constraint. By [3390] and [3380] we need the minimum of the four unit-period scores \(F,C,L,D\) (planar, symmetric chain, lens, band), where \(L(m)=2+c\sqrt m\) and \(c=\sqrt{8\pi/3-2\sqrt3}\). The Klein perimeter is \(\ell\) times the minimum, and the realizations are those of [3390]. At \(A=1\) the horizontal and radial versions of each winning chain or lens both occur.

Write
\[
 \beta=\pi/6,\quad h_0=\pi/3+\sqrt3/2,\quad
 k=4\sqrt{2\pi/3+\sqrt3/4},\quad m_1=1/c^2.
\]
Let \(m_d\) be the smaller positive solution of \(4m+h_0=k\sqrt m\); let \(m_L\) be the unique positive solution of \(4m+h_0=2+c\sqrt m\); and set
\[
 D_*=L(m_L),\qquad
 m_B=m_B(D)=((D-2)/c)^2,\qquad
 m_e=m_e(D)=\min(m_L,(D-h_0)/4).
\]
In particular \(m_d<m_1<m_L\) and \(3<D_*<4\). The planar–chain–lens triple point \((m_0,n_0)\) is independent of \(D\); it is exactly the first triple point of [3369], with \(0<m_0<m_d\).

**Phase sections.** The following are sections in \(n\) at fixed \(m\), read from left to right, and clipped to \(m+2n\le T\) on the compact surface. Set \(E=\min(L,D)\).

* For \(0<m<m_0\), the transition is \(F\) to \(L\) at the unique crossing \(F(m,n)=L(m)\). The crossing graph \(P(m)\) is strictly decreasing, with \(P(0+)=1/\pi\).
* For \(m_0<m<m_d\), the order is \(F,C,L\). The entry graph \(U(m)\), where \(F=C\), is strictly decreasing from \((m_0,n_0)\) to \((m_d,m_d)\).
* For \(m_d\le m<m_e\), the chain wins from the diagonal up to the exit graph \(V_D(m)\) and then \(E\) wins. At \(m=m_d\) the planar score ties the chain also on the diagonal. More generally the chain exit for \(m_0<m<m_e\) has \(C=L\) below \(m_B\) and \(C=D\) above \(m_B\), whenever the indicated section is present.
* At \(m=m_0\) the chain wins just at the triple point. At \(m=m_e\) it wins just on the diagonal, tied there with \(E\). For \(m>m_e\) only \(E\) wins. In these statements \(E=L\) for \(m<m_B\), \(E=D\) for \(m>m_B\), and both tie when \(m=m_B\). Endpoints on transition graphs include both adjacent phases. There is no minimizing planar–band tie.

There is a second triple point (chain–lens–band) strictly off the diagonal when \(3\le D<D_*\), at \(m=m_B\). It is on the diagonal at \(D=D_*\) and disappears for \(D>D_*\). The exit graph before clipping by the constant score has \(C=L\), is analytic on \(m_0<m<m_L\), and increases then decreases with a unique strict maximum at a point \(m_\#\in(m_1,m_L)\). The \(C=D\) exit graph decreases strictly. Thus the \(C=L\) part is truncated before, at, or after its maximum according as \(D\) is below, equal to, or above \(L(m_\#)\).

For clarity this also specifies the **ray orders**. Let \(r=n/m\ge1\), \(r_0=n_0/m_0\). If \(D<D_*\), let \(r_1\) be the second triple point's ray ratio; \(1<r_1<r_0\). Ignoring isolated ties, rays \(r<r_1\), \(r_1<r<r_0\), \(r>r_0\) have orders \(F,C,D\), \(F,C,L,D\), \(F,L,D\), respectively. At \(r=r_1\) the lens interval shrinks to that triple point, and at \(r=r_0\) the chain interval shrinks to the first triple point. When \(D=D_*\) use \(r_1=1\), including the diagonal triple interpretation; when \(D>D_*\), rays \(1\le r<r_0\) have order \(F,C,L,D\). To use the ray descriptions on an actual Klein bottle stop at \(m=T/(1+2r)\).

**Aspect-ratio statement.** All of the non-band transition graphs described above lie strictly below the upper constraint \(m+2n=T\) wherever present. In particular all their triple points actually occur on the compact surfaces for the stated values of \(D\). Let
\[
 D_{\rm cut}=\frac{36+c^2+\sqrt{c^4+72c^2}}{18},\qquad
 A_-=\frac{D_{\rm cut}}3,\qquad A_+=\frac{12}{c^2}.
\]
Then \(D_*<D_{\rm cut}<4\) and \(1<A_-<4/3<A_+\). The band phase has nonempty interior for \(0<A<A_-\) (horizontal bands) and \(A>A_+\) (radial bands). It is absent altogether for \(A_-<A<A_+\). At \(A=A_-\) or \(A=A_+\) the corresponding band score ties the lens just at the equal-area triple of the surface. The horizontal and radial band scores coincide formally at \(A=4/3\) but are never minimizing there. The planar, chain, and lens phases are present on every compact aspect ratio.

## 2. Comparisons on the extended active chart

We use the notation \(x,y,z=1-y,t=y-z,\delta,v_\pm\) and \(j,M\) of [3390, §2], writing \(M\) for its segment function and writing \(n\) for its normalized larger mass. In unit-period coordinates
\[
 \begin{aligned}
 m&=xz+z^2M(v_-)+x^2M(\delta),&
 n&=xy+y^2M(v_+)-x^2M(\delta),\\
 W&=C/2=xj(\delta)+yj(v_+)+zj(v_-),&
 \tan\delta&=\frac{t}{\sqrt3+2yz/x}.
 \end{aligned}
\]
At active parameters \(C\le L\), one has \(4x^2<c^2m\) by \(W>1+x\). With \(c^2<5,\ M(v_-),M(\delta)<1/5\), this gives
\[
 3x^2<5xz+z^2,\qquad x/z<(5+\sqrt{37})/6<1.85.
\]
Write \(p_-=\sin(v_-)/z,\ p_+=\sin(v_+)/y\); then \(C_m=2p_-\ge C_n=2p_+>0\). Since \(\sqrt3\tan\delta\le t\), we have \(\sin v_+\le y\). Therefore
\[
 n p_+^2\le xy+y^2M(v_+)
 <1.85y(1-y)+.41y^2\le 1.85^2/5.76<.6
\]
using \(M(\pi/3)=2\pi/9-\sqrt3/6<.41\). The planar inequality \(nF_n^2>12/5\) from [3369, §3] gives
\[
                              C_n<F_n                            \tag{2}
\]
on the entire active extended chart. The other planar inequality \(F_m>L_m\) there is independent of the chain. For \(m\le m_1\) and \(C\le L\) we have \(C\le3\), hence the short-chart comparisons of [3369, §3] apply; in particular \(C_m<L_m<F_m\).

Whenever \(C\le\min(F,L,D)\) at positive areas, the chain cannot escape at an excluded chart boundary. Indeed the same limits from [3390, §2.2] apply with unit period: at \(x=1\) the score exceeds 4, the corner \(x=0,y=1\) has zero smaller mass, \(x=0,y<1\) loses strictly to \(F\), and \(y=1,x>0\) loses strictly to \(L\). At finite interior parameters the inverse is analytic, including the sorted diagonal. For fixed \(m\), the active \(n\)'s are bounded by the chart formulas. These facts justify continuation of all the comparisons used next.

## 3. Determining all sections and rays

The fixed-\(m\) continuation argument of [3369, §4] now applies on the extended chart by (2). Explicitly, \(F(m,n)\) is strictly increasing in \(n\) to infinity. Where \(F<E\), a winning chain can only gain relative to \(F\) as \(n\) increases, since \(C_n-F_n<0\); where \(F>E\) it can only gain relative to \(E\) as \(n\) decreases, since \(C_n>0\). Thus if \(F=E\) has a crossing above the diagonal, any chain interval must contain this crossing, and its two exits come only through equality to the controlling score (or by reaching the diagonal). If \(F(m,m)\ge E\), any winning chain must continue to the diagonal as \(n\) decreases. The closedness and endpoint checks in §2 exclude missed intervals or premature chart loss.

For \(m\le m_d<.18<m_1\), \(L<3\le D\), so the sections and unique first triple are exactly those of [3369]. In particular the decreasing graphs \(P,U\), their endpoints, and strict \(C=L=F\) uniqueness need no new long-chart slope. On the diagonal the score of the existing chain is \(4m+h_0\) with \(x=2m-M(\beta)/2\); it exists throughout \([m_d,m_L]\). Here \(m_d\in(.1,.18)\), \(m_L\in(.349,.350)\), \(D_*\in(3.309,3.311)\), and \(4m+h_0<k\sqrt m\) for \(m_d<m\le m_L\) (the larger positive root's square exceeds \(1\)). These are comparisons of quadratics in \(\sqrt m\). Thus for \(m_d\le m<m_e\) the chain starts no higher than \(F\) and strictly below \(E\). It decreases relative to \(F\) as \(n\) increases whenever it wins; its only exit is \(C=E\), where \(F>E\). At \(m=m_e\) the chain already ties \(E\) on the diagonal and increases strictly with \(n\); for \(m>m_e\) the diagonal chain is absent or above \(E\), and \(F(m,m)>E\). To see the latter, if \(m_e=(D-h_0)/4\) use strict \(F(m_e,m_e)>D\) and monotonicity; otherwise use strict \(F(m_L,m_L)>L(m_L)\) and \(k>c\). The fixed-\(m\) argument proves the claimed sections. At \(m_B<m_L\) the chain starts strictly below \(D=L\) and exits at the second triple. At \(m_B=m_L\) the exit is exactly on the diagonal; for \(m_B>m_L\) no chain is present there.

Analyticity of transition graphs follows from the implicit function theorem with \(F_n>0\), \(F_n-C_n>0\), or \(C_n>0\) as appropriate. The C–band slope is \(-C_m/C_n<0\). For the C–lens graph \(V\) the slope has the sign of \(L_m-C_m\). To determine ray order even where this sign changes, use the axial-stress identity [3390, (4)] with \(H=1\):
\[
 Q=W-mC_m-nC_n
     =(\sqrt3/2-x)\cos\delta-\tfrac t2\sin\delta<1 .
\]
On \(C=L\) it gives
\[
                         mV'-V=(Q-1)/C_n<0.
\]
Thus the exit ray ratio decreases strictly from \(r_0\) to 1 for every \(D\), including the \(C=D\) segments. The entry ratios also decrease strictly since \(P,U\) decrease. This implies all the stated ray orders and their degenerate triple cases.

## 4. Feasibility and the unique maximum on the lens exit

Let \((m,V(m))\) be on the \(C=L\) exit with \(m_1\le m\le m_L\), and write \(D'=L(m)\in[3,D_*]\), \(e=j(\beta)-1\). Convexity and monotonicity of \(j\) give \(W\ge x+j(\beta)\), because \(yv_++zv_-=\beta+t\delta\), so
\[
 x\le X=D'/2-j(\beta),\qquad .452<X<.61,\qquad
 m=4(X+e)^2/c^2 .
\]
We show \(y<.62\). At \(y=.62\), for any \(X\) in this range the explicit tangent formula gives \(.084<\delta(X,.62)<.097\) (use \(t=.24,\ 2yz=.4712\), and \(u-u^3/3\le\arctan u\le u\)). Thus \(v_-<.44\). By convexity of \(M\), \(M(v)\le v M(\beta)/\beta<.347v\) on \([0,\beta]\). Consequently
\[
 B(X,.62)<.38X+.1444(.153)+.034X^2
       <\frac4{4.92}(X+.047)^2 <m .
\]
For the middle inequality subtract the left polynomial from the right; its value at \(.452\) is greater than \(.0016\) and its derivative is positive for \(X\ge.452\). Also \(c^2<4.92,\ e>.047\). The established chart signs \(B_x>0,\ B_y<0\) would give \(m=B(x,y)\le B(X,.62)\) if \(y\ge.62\), a contradiction. With \(y<.62\) and \(x<.61\), the tangent formula gives \(\delta<.096\); hence \(j(v_+)<1.07\) and \(j(\delta)<1.002\), using \(\sin v\ge v-v^3/6\). Because \(W\ge3/2\), we also obtain \(x>.42\).

Put \(S_{\mathrm{seg}}=y^2M(v_+)+z^2M(v_-)\). One has \(v_+<.663\) already from \(\delta\le t/\sqrt3,\ t<.24\), and \(M(.663)<.236\). For this last constant, \(M\) is increasing and evaluation at \(v=.663\) using alternating Taylor bounds gives
\[
 M(v)\le \frac{v(1/3-v^2/15+2v^4/315)}{(1-v^2/6)^2}<.236 .
\]
This follows from \(v-\sin(2v)/2\le(2/3)v^3-(2/15)v^5+(4/315)v^7\) and the lower bound for \(\sin v\) above. Thus \(S_{\mathrm{seg}}<.236(.62)^2+.182(.38)^2=.1169992<.117\), using \(M(v_-)<.182\) and the monotonicity of \(.236y^2+.182(1-y)^2\) for \(y\ge1/2\). As \(m+n=x+S_{\mathrm{seg}}\),
\[
 m+2n\le D'-2j(\beta)+2S_{\mathrm{seg}}-m<D'/3 .
\]
Indeed \(j(\beta)-D'/3+(D'-2)^2/(2c^2)\) decreases on \([3,D_*]\) and at \(D_*\) exceeds \(.118\), using \(m_L>.349,\ D_*<3.311,\ j(\beta)>1.04719\). All these strict numerical comparisons follow by rational substitution and \(3.14159<\pi<3.14160,\ 1.73205<\sqrt3<1.73206\).

This places the longer segment of the \(C=L\) exit inside the upper area face for every compact instance: \(D'\le D\) there, and \(D/3\le T\). The portion with \(m\le m_1\) also fits because both \(m\) and \(V(m)\) increase to the already checked endpoint \(m_1\) (the short slope \(C_m<L_m\)), where \(m+2n<1\). At a C–band exit, \(d(m+2V_D)/dm=1-2C_m/C_n\le-1\), so feasibility continues from the second triple to the diagonal. The planar exit and chain entry have \(m\le m_d<.18,\ n\le1/\pi\), hence \(m+2n<1\). This proves all feasibility assertions about the non-band transition graphs.

It remains to prove there is exactly one maximum of \(V\). For \(m\le m_1\) its slope is positive by the short pressure comparison. At \(m_L\) the extended chart gives \(p_-=p_+=1\), hence \(L_m-C_m<0\) since \(m_L>c^2/16\). We show that every zero of the slope after \(m_1\) is a strict downward crossing.

For this purpose work in the box \(.42\le x\le .61,\ .5\le y\le .62\) just obtained and write \(G=Bp_-^2\) where \(B=m\). Put \(D_0=\sqrt3+2yz/x,\ T_i=\cot(v_-)\delta_i\) for \(i=x,y\), and \(U=zT_y\). Differentiating the tangent formula,
\[
 \delta_x=\frac{2tyz}{x^2(D_0^2+t^2)}<.11,\qquad
 \delta_y=\frac{2(D_0+t^2/x)}{D_0^2+t^2}<.85 .
\]
The same box gives \(M(\delta)<.034,\ M'(\delta)<.38,\ \cot(v_-)<2.4,\ x/z<1.61\). The identities \(z=(1-t)/2\) and \(\cot(v_-)=(\sqrt3 D_0+t)/(D_0-\sqrt3 t)\) give
\[
 U=\frac{(\sqrt3 D_0+t)(D_0+t^2/x)}
         {(\sqrt3+y/x)(D_0^2+t^2)}
   \ge\frac{\sqrt3}{\sqrt3+y/x}>.539 .
\]
Here \(D_0\ge\sqrt3t\) proves the middle inequality. Using \((\sin^2 v\,M(v))'=\sin^2 v\), differentiation of
\(G=\sin^2v_-[x/z+M(v_-)+(x/z)^2M(\delta)]\) gives
\[
 \begin{aligned}
 G_x/\sin^2v_-={}&1/z-2(x/z)T_x-\delta_x
    +(x/z)^2[M'(\delta)\delta_x+2M(\delta)(1/x-T_x)]>0,\\
 G_y/\sin^2v_-={}&(x/z^2)[1-2U+2(x/z)M(\delta)(1-U)]
                     +\delta_y[(x/z)^2M'(\delta)-1]<0 .
 \end{aligned}
\]
In the first line \(1/x>T_x\) and \(2-2(1.61)(2.4)(.11)-.11>0\). In the second, \((1.61)^2(.38)<1\), and the first bracket decreases with \(U\) and is already negative at \(U=.539\) using \(M(\delta)<.034\). Also from the chart formulas
\[
 n_x\ge y-2xM(\delta)-x^2M'(\delta)\delta_x>0,\qquad
 n_y\ge x-x^2M'(\delta)\delta_y>0
\]
in the box. Therefore increasing \(x\) at fixed \(n\) decreases \(y\), increases \(m\) by the chart signs, and strictly increases \(G\). At a zero \(V'=0\) we have \(C_m=L_m\) and \(\sqrt G=c/4\). Differentiating the implicit \(C=L\) equation again there yields
\[
             C_n V''=L_{mm}-C_{mm}
                    =-\frac{\partial_m G\big|_n}{\sqrt{mG}}<0 .
\]
Since the derivative is positive at the left of this portion and negative at its right, and every zero crosses strictly downward, there is exactly one. This proves the asserted shape of the extended exit.

## 5. When is a band actually optimal?

From the sections, no band can win for \(m<m_B\). If \(D<D_*\), the second triple is feasible by §4 and the \(m=m_B\) ray section beyond its exit contains band–lens ties with room on the \(m>m_B\) side, where the band wins. If \(D\ge D_*\), the chain has already ended at \(m_B\) (allowing the diagonal triple when equal), so the band has an open phase exactly when \(m_B<T/3\); at equality only the equal-area point is feasible for it. The same criterion also holds for \(D<D_*\) by the strict feasibility of its second triple.

When \(A\le1\), the criterion is always strict since \(D=3,\ T\ge1\). For \(1\le A\le4/3\), \(D=3A,\ T=A=D/3\), so it is equivalent to \(9(D-2)^2<c^2D\). The function \((D-2)^2/D=D-4+4/D\) increases strictly for \(D>2\); its value crosses \(c^2/9\) exactly at \(D_{\rm cut}\) in \((D_*,4)\). The lower endpoint comparison follows also from \(3m_L<D_*/3\) in §4. For \(A\ge4/3\), \(D=4,\ T=A\), and the strict criterion is \(A>12/c^2\). This proves both disappearance and reappearance, the equal-area ties at the two thresholds, and absence of band ties at \(A=4/3\). Finally the three non-band phases occur in every aspect: the first triple and adjacent strict phases have feasible neighborhoods since its upper area constraint is strict.

## References and scope

- [3390] [The double-bubble problem on every flat Klein bottle](https://github.com/blakestone-x/math/blob/8db01241b02540ecb101ed4e474271d47cb45830/Square-Partitions/flat-klein-bottle-all-double-bubbles-3390/theorem.md).
- [3380] [The double-bubble problem on the infinite flat Möbius strip](https://github.com/blakestone-x/math/blob/2da281b572d1ff821f6cacc63ed1f1974ffeaf7b/Square-Partitions/flat-mobius-double-bubble-classification-3380/theorem.md).
- [3369] [The two triple points and all phase transitions of the cylindrical double bubble](https://github.com/blakestone-x/math/blob/25903c62b4cc88d494516d97325c06ca316b9d92/Square-Partitions/cylinder-double-bubble-phase-topology-3369/theorem.md).

This determines phase topology and slope signs, not closed-form coordinates of the implicit triple or maximum. It adds to the exact minimizer formulas in [3390] and [3380]; it does not classify non-minimizing stationary configurations. No external peer review, formal verification or priority is claimed.