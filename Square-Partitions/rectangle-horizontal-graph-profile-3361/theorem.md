# Exact equal-area profile for graph sides and a horizontal separator

Fix \(a>0\) and two ordinary areas \(A_L,A_R\ge1\). Put \(W=A_L+A_R+2a\). In \((0,W)\times(0,1)\), consider partitions with absolutely continuous functions \(f,g:[0,1]\to(0,W)\) such that \(f<g\) everywhere. The ordinary labels lie to the left of \(f\) and right of \(g\), respectively. The band between the graphs is split at some height \(h\in(0,1)\) by one horizontal segment, into two exceptional labels of area \(a\) each. All walls are free and internal interface is counted once.

Define, for \(0<\lambda\le1/2\),
\[
\begin{aligned}
C_\lambda&=\sqrt{1-\lambda^2}+\frac{\arcsin\lambda}{\lambda},\\
a_\lambda&=\frac{\arcsin\lambda-\lambda\sqrt{1-\lambda^2}}{4\lambda^2},\\
a_*&=a_{1/2}=\frac12(\pi/3-\sqrt3/2).
\end{aligned}
\]
If \(a>a_*\) take \(\lambda=1/2\). Otherwise use the unique \(\lambda\in(0,1/2]\) with \(a_\lambda=a\).

**Theorem.** The exact infimum in this graph class is \(C_\lambda+4\lambda a\). For \(a>a_*\) it is attained uniquely for the given left/right and lower/upper label assignments. The central segment is at \(h=1/2\), and the four outer arcs are the reflected unit-circle arcs of [3358][L], with segment length \(2(a-a_*)\). In particular at \(a=2/5\) the exact value in this class is \(4/5+\pi/3+\sqrt3/2\). For \(0<a\le a_*\) the infimum is not attained with the strict condition \(f<g\): the minimizing sequence has a throat shrinking to zero. For every competitor there is also the exact nonnegative height-gap estimate
\[
L-(C_\lambda+4\lambda a)\ \ge\
\lambda a\,\frac{(2h-1)^2}{h(1-h)} .
\]
This theorem does not assert that an unrestricted four-label partition minimizes within this graph class. In particular, curved, tilted, and multiple exceptional separators are not covered.

## 1. A supporting-vector identity

Set \(w=g-f\). The constraints are \(\int_0^h w\,dy=\int_h^1 w\,dy=a\), and the length is
\[
L=\int_0^1\big(\sqrt{1+f'^2}+\sqrt{1+g'^2}\big)\,dy+w(h).
\]
Let \(s(y)=-\lambda y/h\) below \(h\) and \(s(y)=\lambda(1-y)/(1-h)\) above \(h\), and write \(c(y)=\sqrt{1-s(y)^2}>0\). The vectors \((c,-s)\), \((c,s)\) are unit vectors. The quantities
\[
D_f=\sqrt{1+f'^2}-c+sf',\qquad
D_g=\sqrt{1+g'^2}-c-sg'
\]
are nonnegative by Cauchy–Schwarz. Since \(s\) vanishes at the walls and has jump \(2\lambda\) at \(h\), integration by parts on the two subintervals gives
\[
\int_0^1 s w'\,dy=\lambda a\!\left(\frac1h+\frac1{1-h}\right)-2\lambda w(h).
\]
Also \(2\int_0^1 c\,dy=2\int_0^1\sqrt{1-\lambda^2z^2}\,dz=C_\lambda\). Consequently, for every \(0<\lambda\le1/2\), the exact identity is
\[
L=C_\lambda+4\lambda a+
  \lambda a\,\frac{(2h-1)^2}{h(1-h)}
  +(1-2\lambda)w(h)+\int_0^1(D_f+D_g)\,dy.
\]
This gives the lower bound. Equality requires \(h=1/2\), \(f'=-s/c\), and \(g'=s/c\) almost everywhere, and requires \(w(h)=0\) if \(\lambda<1/2\).

## 2. Attainment and the zero-throat limit

Write \(u=\min(y,1-y)\) and
\[
q_\lambda(y)=\frac{\sqrt{1-(2\lambda u)^2}-\sqrt{1-\lambda^2}}{2\lambda}.
\]
This is nonnegative with \(q_\lambda(1/2)=0\); its derivative away from \(1/2\) is \(s/c\) when \(h=1/2\). Hence the equality slopes correspond to
\[
f(y)=b-q_\lambda(y),\qquad g(y)=b+\ell+q_\lambda(y)
\]
for constants \(b,\ell\), where \(\ell=w(1/2)\). Direct integration yields \(2\int_0^{1/2}q_\lambda\,dy=a_\lambda\); the area of either half of this band is \(\ell/2+a_\lambda\). Also
\[
q_\lambda(y)=\int_u^{1/2}\frac{2\lambda t}{\sqrt{1-(2\lambda t)^2}}\,dt .
\]
For \(u<1/2\) this is strictly increasing in \(\lambda\); it tends uniformly to zero as \(\lambda\downarrow0\). Thus \(a_\lambda\) is continuous and strictly increasing from zero to \(a_*\), as needed for the specified choice of \(\lambda\).

If \(a>a_*\), choose \(\ell=2(a-a_*)>0\) with \(\lambda=1/2\). Set \(b=A_L+a_\lambda\), so the left ordinary area is \(A_L\) and the right ordinary area is \(A_R\). Both side clearances are strictly positive: \(q_\lambda\le q_{1/2}\le1-\sqrt3/2<1\). All conditions are met, and the identity gives equality. Conversely the equality requirements and the prescribed areas force exactly these \(f,g,h\).

If \(0<a\le a_*\), the equality slopes at the specified \(\lambda\) would give \(\ell=2(a-a_\lambda)=0\), which is excluded. Take \(\lambda_j\uparrow\lambda\) from below, \(h=1/2\), \(\ell_j=2(a-a_{\lambda_j})>0\), and \(b_j=A_L+a_{\lambda_j}\); these are admissible by the same side-clearance check. Their lengths, by the identity at \(\lambda_j\), are \(C_{\lambda_j}+4\lambda_j a+(1-2\lambda_j)\ell_j\), tending to the claimed infimum. The limit is not asserted as a four-region partition with the same graph decomposition when its throat vanishes.

[L]: https://github.com/blakestone-x/math/blob/5bf8b20768d693d380175fe3c5c61537b4b65890/Square-Partitions/rectangle-two-exception-localization-3358/theorem.md
