# Exact local controls (2812)

The finite control has two diameter components, one run of three consecutive true leaves, two actual matched endpoints of that run, and one actual selected seam with its common span. It uses eleven sites and makes no claim that an order-21 failure exists. In fact the central fan has five true leaves: the outer two are singleton minimum runs, showing why the theorem is phrased in terms of runs rather than whole fan size.

Set \(D=11/10,\ell=2/3\). Put \(H=\sqrt{D^2-\ell^2/4}\), \(F=\sqrt{1-\ell^2/4}\), \(m=H-F\), and \(T=(0,0)\). Write \(e(t)=(\cos t,\sin t)\). Define
\[
 \sin(\delta/2)=\frac{m}{2D},\qquad
 \sin\theta=\frac{m\ell}{2D},
\]
with acute angles. Take \(W=(D,0)\), \(X=D e(-\delta)\), \(R=D e(\delta)\), \(L=(H,\ell/2)\), \(N=(H,-\ell/2)\), \(J=(m,0)\), \(Y=e(-(\delta-\theta))\), \(Z=e(\delta-\theta)\), and \(A,B=(3/5,\pm D/2)\). Thus \(\{A,B\}\) is a disjoint diameter edge and the other diameter edges are \(TX,TW,TR,TL,TN\).

The unit pairs \(TY,TZ\) are on the pivot's unit circle, and \(JL=JN=1\) by the definitions of \(F,H,m\). The minimum leaf chords are \(XW,WR\), both \(2D\sin(\delta/2)=m\). The exact seam equation gives \(D^2=1+m^2+2mF\), so \(\cos\theta=(1+mF)/D=(D^2+1-m^2)/(2D)>0\). Therefore \(XY=RZ=m\) by cosine, and \(TJ=m\) directly. These are all named equalities. The rational interval check proves every other pair is strictly between \(m\) and one, so \(Y,Z\) are supported isolates partnered to the run endpoints, \(W\) is not matched, and \(J\) is the actual selected seam of span \(\ell\). The partner chord \(YZ=2\sin(\delta-\theta)\) is strictly greater than \(m\). A hypothetical intermediate point at the midpoint angle on that same unit arc would be \((1,0)\), whose radial separation from \(W\) is \(\sigma=D-1<m\). This is the infeasible middle location in an all-minimum two-edge successor chain.

The verifier independently checks the strict rational cutoff bounds used in the proof, uses exact rational interval arithmetic with grid-enclosed square roots, and does not infer equalities from overlapping interval bounds. The theorem does not require this local control.
