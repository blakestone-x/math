# Strict cut-arc prefixes and cap-free pivot-exit dominance (3256)

Let a finite set of distinct planar points have actual distance ranks \(\lambda_1<\cdots<\lambda_{K-2}=d<\lambda_{K-1}=1<\lambda_K=D\), where \(K\ge3\) and \(D>1\). An active is a real diameter endpoint. A cut is a true unit pair between two nonactives. Let \(H\) be the strict polygon of original actives and cut endpoints. The standard strict convexity, original mate, and same-open-shore comparisons used below are [2444 §1](https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md#1-ordered-chords) and [1960 §1](https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md). Only their local geometric proofs are used.

## A. Original prefix and actual maximum low chord

Fix a true cut \(UV\). Read \(r\ge2\) genuine points \(W_1=U',\ldots,W_r=B\) along one open shore from \(U\) towards \(V\), with \(UB=1\) and \(B\) an **original active**. It is harmless if more vertices follow \(B\); the reading is just the original prefix up to \(B\). Then
\[
   UU'<UW_2<\cdots<UB=1,\qquad s=UU'\le\lambda_{K-r}.
\]
Indeed \(B\)'s original diameter mate \(Y\) lies strictly across the cut; it is neither cut endpoint. The strict diagonal-sum inequality on \(U,W_j,B,Y\), with \(W_jY\le BY\), gives \(UW_j<UB\) for every previous site separately. Hence no previous cut site can have \(U\) as a unit mate. Each later \(W_j\) in any comparison therefore has an original mate different from \(U\), on the opposite arc or at \(V\), whose distance to \(W_j\) is maximal among distances to that mate. Apply the same strict diagonal-sum inequality on \(U,W_i,W_j,Y_j\). In particular the degree-one property of the source \(U\) is **sufficient, not necessary** for this strict prefix. The original closing active arm is enough. If one replaces that arm by a generic unit endpoint that can have \(U\) as its only mate, strict comparison at that particular closing endpoint must instead be proved.

All inner shore chords are below one and strictly increase under proper interval inclusion. Consequently a genuine side among \(W_1,\ldots,W_r\) of rank at least \(K-r\) forces \(U'B=d\): extend it through \(r-2\) nested actual intervals, one endpoint step at a time, up to \([U',B]\). The last rank is at least \(K-r+(r-2)=K-2\) and at most \(K-2\). This gives the exact \(\delta\) input without a regularity argument whenever such an original side exists. Otherwise \(d\) must be furnished separately. If \(r=K-2\) and \(U'B<d\), every inner shore chord has rank exactly its index span, since only \(r-1=K-3\) low ranks remain and every chord extends to an interval chain of all those spans. This exact uniform-turn case alone does not give a contradiction; it is the residual of the tape.

## B. The three actual coordinate identities

Assume in addition the other real arm \(VA=1\), \(AB=D\), and \(VU'=1,\ U'B=d\), all on original sites. Put \(a=AU,\ b=BV,\ s=UU'\) and \(p=D^2-1,\ \delta=1-d^2\). Thus \(a,b,s\in(0,1]\) (usually strict near sides). The diameter forces \(A,B\) onto opposite shores, while \(U',B\) lie on the same open shore. In coordinates \(U=(0,0), V=(1,0)\), a site at radii \((t,1)\) has coordinates \((t^2/2,\pm t\sqrt{1-t^2/4})\); a site at radii \((1,t)\) has coordinates \((1-t^2/2,\pm t\sqrt{1-t^2/4})\). Hence
\[
 p=C(a,b)=2ab\cos\bigl(\arcsin(a/2)-\arcsin(b/2)\bigr),\qquad
 \delta=Q(s,b)=2sb\cos\bigl(\arcsin(s/2)+\arcsin(b/2)\bigr).
\]
These do not identify \(a\) with \(s\), move an actual site, or create additional original unit edges. \(C,Q\) increase in each variable on this box. With \(x=\arcsin(t/2)\) and \(y=\arcsin(v/2)\), the derivative factors, after dividing by positive \(2v\cos(x\mp y)\), are \(1-\tan x\tan(x\mp y)\); on \(0<t,v\le1\) they are positive in the interior, and for \(Q\) can vanish only at \(t=v=1\).

Now suppose a further **real** site \(X\) satisfies \(AX=D,\ UX=d,\ BX=z\le1\) (the true pivot exit). Write
\[
 r_a=\frac{p+a^2}{2Da},\quad \rho=\arcsin(r_a),\quad \theta=\arcsin(z/(2D)).
\]
Take \(A=(0,0),B=(D,0)\). The first coordinates of \(U,X\) are \(a r_a\) and \(D-z^2/(2D)\); their unsigned second coordinates are \(a\sqrt{1-r_a^2}\) and \(z\sqrt{1-z^2/(4D^2)}\). If \(U,X\) are on opposite sides of \(AB\), then \(UX^2=1+2az(\sqrt{1-r_a^2}\sqrt{1-z^2/(4D^2)}+r_a z/(2D))>1\), impossible. Thus the active pivot exit necessarily reads
\[
          \delta=E_D(a,z):=2az\cos(\rho+\theta).
\]
The derivative of \(E_D(a,z)\) in \(z\), at fixed \(a\), is \(2a\cos(\rho+2\theta)/\cos\theta\). Consequently its monotonicity needs a gate, for example \(\rho+2\theta<\pi/2\) on the proposed interval. The coordinate identity itself has no heading or scale hypothesis.

## C. A cap-free dominance consequence

For any actual \(r_a\le1,\ D>1,\ 0<a,z\le1\), one has \(E_D(a,z)<Q(a,z)\). In fact convexity of arcsine gives
\[
 \arcsin r_a-\arcsin(a/2)\ \ge\
 \frac{(D-1)(D+1-a^2)}{2Da\sqrt{1-a^2/4}}
 \ >\ \frac{(D-1)z}{2D\sqrt{1-z^2/4}}
 \ \ge\ \arcsin(z/2)-\arcsin(z/(2D)).
\]
For the strict middle compare, \((2-a^2)/(a\sqrt{1-a^2/4})\ge2/\sqrt3\) by squaring and using \(4(1-a^2)(3-a^2)\ge0\); the strict \(D>1\) adds a positive term, while \(z/\sqrt{1-z^2/4}\le2/\sqrt3\). Both resulting angle sums are in \([0,\pi]\), where cosine is strictly decreasing. Hence whenever \(a\le s\) and \(z\le b\), a true pivot exit is impossible:
\[
                      E_D(a,z)<Q(a,z)\le Q(s,b)=\delta .
\]
This includes equality \(a=s,z=b\), and does not require the monotonicity of \(E_D\). It is only sufficient: it says nothing if either of the two real near-length dominances fails.

## D. Application scope: roles not implied by this theorem

The coordinate and prefix lemmas need no weak-gap condition, marked switch, diameter-forest topology, rich-rank count, number of sites, matching/shared assumption, or vacancy count. They do need actual arms, actual witnesses, and (for the exit formula) a true pivot. In the motivating 20-site, three-component application, separate geometric and counting proofs furnish those actual input roles as follows:

* \(K=12, |H|=20\), strict upper-rank tapes on 8/9 or 9/10 open lists, adjacent forced unit neighbors, and genuine terminal scans supply \(r=9\) or \(10\). At \(r=9\), a real rank-three (Tau) side suffices for \(U'B=d\). At \(r=10\), a real rank-two side would suffice; the all-minimum possibility needs the stronger upper-rank/regular-chain argument specific to that application.
* The shared staircase gives the useful extra opposite-side conclusion \(a\le\ell\) at a type-10 terminal by inspecting a neighboring real type-9 long shore. That is an adjacency-and-palette result, not a consequence of the local coordinate equations or of abstract degree one. A balanced singleton may only give \(a\le\tau\) through its own opposite prefix.
* The three-component population, actual vacancy and true-bare arguments force a sole Tau vacancy base, isolate two real middle exits, and guarantee that at least one of their own actual full pairs exists. The actual target beyond the arm must be active; the P3 middle is checked by matching the difference of its true two list sizes to the signed spans. A leaf opposite the exit is ruled out by a separate same-side projection using the real advance and scale cap; it cannot be passed to the pivot equation as if \(AX=D\).
* The mixed and pure first-two marked products give the remaining scalar contradictions when \(a\le s,z\le b\) is unavailable. Those products come from original marked switches, the actual vacancy Ptolemy cap and original rich-gap bounds. They are not far-exit identities.

No broader coverage follows from the local extraction alone.
