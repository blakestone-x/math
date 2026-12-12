# A two-sided inner diameter fork rules out nine active sites

**Theorem.** A nineteen-point exactly-nine-distance counterexample with seven strict hull vertices, all diameter-active, and exactly three hull pairs at the second-largest length must have **exactly eight** of its twelve inner sites active at the inner diameter. The 446 labeled rows of the [opposing-junction reduction](../n19-h7-three-pair-junction-incompatibility-1279/theorem.md) reduce to 368: all 56 remaining nine-active rows and 22 eight-active rows are excluded. The remaining data are necessary incidence labels, not realizations. The full three-pair sector is not closed.

Normalize the second-largest length to one. Let \(D>1\) be the diameter and \(R<1\) the diameter of the twelve sites off the hull, also the third-largest length. Every hull-inner length is at most one. Put
\[
                        p=D^2-1,\qquad \Delta=1-R^2 .
\]
The following two local tests cannot coexist at the same lengths. No disjointness between the tests is needed.

## Lower bound from a fork

Suppose \(P,A,F\) are distinct hull vertices, \(C,X,Y\) distinct inner sites and
\[
 PA=PF=D,\qquad PC=AX=FY=1,\qquad CX=CY=R,
\]
\[
 AC,FC,FX,AY,PX,PY\le R .
\]
Then **\(\Delta>p\)**. This does not assume a site at the junction of the contact arcs of \(A,F\).

Put P at zero and the internal bisector of APF on the positive horizontal axis. Write \(A=(a,b), F=(a,-b)\), so \(a=D\cos t, b=D\sin t\) with \(0<t\le\pi/6\) since \(AF\le D\). Exchange \((A,X)\) and \((F,Y)\) and reflect as needed so C is in the closed upper half-plane. Its first coordinate is positive since \(2F\cdot C\ge D^2+\Delta>0\). Thus C has angle \(v\in[0,\pi/2)\).

Write \(r=PY\), with \(0<r\le R\). The vertical coordinate of Y is positive because
\[
                   4bY_y=FY^2-AY^2\ge\Delta>0 .
\]
Also \(2F\cdot Y=p+r^2>0\), so \(Y_x>0\). Write \(\phi\in(0,\pi/2)\) for its direction. All angular separations used below are strictly less than \(\pi\); in particular the angles from PF to PC and PY are \(v+t\) and \(\phi+t\). We have
\[
 2r\cos(\phi-v)=\Delta+r^2,\quad
 2Dr\cos(\phi+t)=p+r^2,\quad
 4Dr\sin t\sin\phi\ge\Delta.                          \tag{1}
\]

If \(|\phi-v|\le v+t\), use \(FC\le R\) to obtain
\[
 \Delta+r^2\ge 2r\cos(v+t)\ge r(D^2+\Delta)/D .
\]
This gives \((1-r/D)\Delta\ge (1-r/D)rD\), hence \(\Delta\ge rD\) since \(r<D\). By (1), \(\sin t\sin\phi\ge1/4\). As this product is at most \(\sin^2((t+\phi)/2)\), we have \(t+\phi\ge\pi/3\). Consequently
\[
                         p+r^2\le Dr\le\Delta .
\]

Otherwise \(\phi>2v+t\), since \(v-\phi>v+t\) is impossible. Now
\[
 \cos(\phi-v)-\cos(\phi+t)
 \ge \cos\phi-\cos(\phi+t)\ge\sin t\sin\phi .
\]
By (1) this yields
\[
 D(\Delta+r^2)\ge p+r^2+\Delta/2 .
\]
Using \(r^2\le R^2=1-\Delta\) gives
\[
 \Delta/2\ge p-(D-1)=D(D-1)>p/2.
\]
This proves the lower bound in both cases. Both X and Y are needed before the initial choice of upper half-plane; the argument after that choice uses only Y.

## Upper bound from one marked leg

Take distinct hull vertices \(P,B,Q,F\) and inner sites \(Z,W\) with
\[
 PQ=BF=D,\quad BP=s\le R,\quad FQ=c\le R,
 \qquad PZ=BZ=QW=FW=BQ=1,\quad PF\le1,\quad ZW=R.
\]
These letters are local to this test. It covers the one- and two-mark instances of batch 1279 after naming one marked leg BQ. We give an independent elementary bound **\(\Delta\le2p/3\)**, requiring no interval search.

Ptolemy's inequality gives \(D^2\le sc+BQ\cdot PF\le sc+1\), so \(p\le sc\). Put \(\alpha=\angle PBQ\), \(\beta=\angle PBZ\). Then
\[
                 \cos\alpha=(s-p/s)/2,\qquad \cos\beta=s/2.
\]
Since \(p/s\le c<1\), we have \(\pi/3<\beta<\alpha<2\pi/3\). Both rays BQ and BZ lie on the same side of BP: on opposite sides their smaller separation would exceed \(2\pi/3\), contradicting \(QZ\le1\) with both radii one. Therefore
\[
 QZ=2\sin((\alpha-\beta)/2)
    =\frac{p}{2s\sin((\alpha+\beta)/2)}
    \le\frac{p}{\sqrt3 s}.
\]
Interchanging \((B,P,Z)\) with \((Q,F,W)\) gives \(BW\le p/(\sqrt3 c)\).

Write \(e=Q-B,\ u=Z-Q,\ w=W-B\). Then \(|e+u|=|e-w|=|e|=1\). Expanding \(|e+u-w|^2=R^2\) gives
\[
              \Delta=2u\cdot w\le2(QZ)(BW)
                         \le\frac{2p^2}{3sc}\le\frac{2p}{3}.
\]
This contradicts the fork bound.

## Applying the tests

Use the complete marked hull pairs, diameter pairs and ordered contact lists of batch 1279. Every inner diameter endpoint is nonsmooth, so its occurrence or absence from a center's endpoint list decides exactly whether it contacts that center. For the fork try every pair of diameter partners at P and each contact C of P not contacting either partner. Among the R-neighbors of C seek a contact of each partner that contacts neither P nor the other partner. For the upper bound try both directions of every inner diameter and of every marked hull pair BQ, requiring all the stated distances. Each noncontact used in the fork is at most R since the second length is one. The checker finds the upper-bound configuration on **every** input row.

Run with assertions enabled from this directory:
```sh
python3 ../n19-h7-three-pair-full-support-1249/verify.py --residual > rows.txt
python3 ../n19-h7-three-pair-junction-incompatibility-1279/verify.py rows.txt --residual > cases.txt
python3 verify.py cases.txt
```
The checker pins the ordered 446 incidence lines by digest. The receipt separates one and two marked legs. Add `--ledger` to report the selected lower tuple \((P,A,F,C,X,Y)\), if any, and upper tuple \((P,B,Q,F,Z,W)\) for each original index, or `--residual` to print the remaining 368 lines before the summary.
