# Rectangular coordinates for the reflected ABCCBAD seven-cycle

**Proposition (coordinates and another sign cut).** Before removing coincident-deficit loci, the physical reflected \(\mathrm{ABCCBAD}\) diameter cores with all deficits in \((0,\pi/3)\) are parametrized by \(0<r<1/2,\ 1/2<C<1\), with explicit square-root coordinates below. The \(D\)-short versus \(CC\)-skip-three collision has only one physical projected factor, not two: its parameter line is \(C=r+1/2\). This note does not exclude extensions along this or the other remaining curves.

Retain \(t=a+b+c\), \(s=b+c\) and the [reflected closure](c7-four-deficits-2221-reflected-collision-cuts.md). Let \(r=\cos t\), \(C=\cos c\), and \(S=C+r-1/2\). Then \(S=\cos s\). All three are positive; define
\[
 \tau=\sqrt{1-r^2},\qquad \sigma=\sqrt{1-S^2},\qquad \gamma=\sqrt{1-C^2}.
\]
The five first vertices, after rotating the central directed edge \(p\) to the positive horizontal axis, are
\[
 P_0=(0,0),\quad P_1=(-r,-\tau),\quad
 P_2=(C-\tfrac12,\sigma-\tau),\quad
 P_3=(-\tfrac12,\sigma-\tau-\gamma),\quad
 P_4=(\tfrac12,\sigma-\tau-\gamma).
\]
The remaining \(P_5,P_6\) are the reflections of \(P_2,P_1\) in the vertical axis. Indeed the first three directed edges in these coordinates are \((-r,-\tau)\), \((S,\sigma)\), and \((-C,-\gamma)\); the fourth is \((1,0)\), and the rest reverse-reflect. These follow by dividing the original edge directions by \(p=-e^{-it}\), or directly by taking their successive turn angles.

Conversely any point of the open rectangle gives \(t=\arccos r,\ c=\arccos C,\ s=\arccos S\), with \(c<s<t\). Define \(a=t-s,\ b=s-c,\ d=\pi-2t\). All four are in \((0,\pi/3)\). For \(a\), \(s>\arccos(1/2+r)>t-\pi/3\) because \(\tan(t/2)>1/\sqrt3\). For \(b\), hold \(t\) fixed and vary \(c\): \(s'(c)=\sin c/\sin s<1\), so \(b\) is below its value at \(c=0\), which is \(\arccos(1/2+r)<\pi/3\). The bounds for \(c,d\) are immediate. The displayed vertices have unit consecutive edges and the required turn word. Their other distances have index gap two or three. The former have squared length \(2-2\cos x\) for a deficit \(x\); the latter have squared length \(f(x,y)=1-8\sin(x/2)\sin(y/2)\cos((x+y)/2)<1\) for two successive deficits. A skip-three chord cannot vanish because three unit vectors summing to zero would have consecutive \(120^\circ\) turns, outside the strict sector. Thus these are indeed distinct vertices with this diameter core, not merely a formal closure. Coinciding-deficit values are removed when requiring exactly four values. The sample \(r=1/4,\ C=3/4\) has four distinct cosines \((1+3\sqrt5)/8,\ (3+\sqrt{21})/8,\ 3/4,\ 7/8\) in letter order.

The nine formal squared labels can now be read without complex phases:
\[
\begin{array}{c|c}
 A &2-2(rS+\tau\sigma)\\
 B &2-2(CS+\gamma\sigma)\\
 C &2-2C\\
 D &4r^2\\
 AB &\tfrac14+(\sigma-\tau-\gamma)^2\\
 BC &(\tfrac12+r)^2+(\sigma-\gamma)^2\\
 CC &(2C-1)^2\\
 AD &1-2r(2C-1)
\end{array}
\]
together with the unit label. In particular \(C\)-short \(=CC\) means \(C=\cos(\pi/5)\), and \(D\)-short \(=CC\) means exactly \(C=r+1/2\) because \(2r\) and \(2C-1\) are positive.

For the latter collision, in the \((u,v,p)\) model write \(z_C=p/(uv)\). The physical positive-root equation is
\[
 p+p^{-1}=z_C+z_C^{-1}+1.
\]
The sign-reversed equation is impossible. The exact checker takes quadratic norms of these two linear-in-\(p\) equations after reduction and verifies that their numerators are the two different projected factors previously retained for \(D\)-short \(=CC\). Discarding the wrong-sign factor leaves eleven physical projected factors total, before applying any subsequent exact extension exclusions. Separately, on the \(B\)-short \(=AB\) factor \(H_0=u^2v^2+u^2v+uv+v+1\), the split solution \(p_+=u(1+v)/S^\ast\) is literally \(-1\) since \(uv(u(1+v)+S^\ast)=H_0\). Thus only \(p_-=-S/S^\ast\) can be physical there.

**Replay.** `python c7-four-deficits-2221-reflected-rectangle.py | diff -u c7-four-deficits-2221-reflected-rectangle-replay.txt -` with Python 3 and SymPy 1.14. The script checks the sign-specific factor cut; the rectangle derivation is elementary as above.
