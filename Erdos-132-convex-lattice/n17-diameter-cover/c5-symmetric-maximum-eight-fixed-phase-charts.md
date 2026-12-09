# Six one-parameter charts for the remaining symmetric maximum-deficit five-cycle

Consider a 17-point set with at most eight distances whose diameter graph is subcubic and has vertex-cover number at least four. If it has a symmetric nonregular diameter five-cycle in the maximum fixed-deficit half, the preceding [minimum-site](c5-symmetric-maximum-beta-axial-mirror-pair/README.md), [fixed axial](c5-symmetric-maximum-fixed-leaf-axial/README.md), and [complete-palette](c5-symmetric-maximum-fixed-leaf-full-palette-middle/README.md) exclusions show that:
1. Its fixed site supports a nonaxial leaf \(L\), and at most one minimum-deficit site has a leaf.
2. The five trunk points together with \(L\) use at most seven distances.

The latter now gives a finite list of phase families, each with just one real parameter; no generic two-parameter fixed-leaf search remains in this half.

Use the [symmetric trunk coordinates](c5-nonregular-shape-and-finite-support.md)
\[
 X_0=0,\ X_1=(C,T),\ X_2=(h,-1/2),\ X_3=(h,1/2),\ X_4=(C,-T),
\quad C=\sqrt{1-T^2},\ k=1/2+T,\ w=\sqrt{1-k^2},\ h=C-w .
\]
Here \(T_*=(\sqrt5-1)/4<T<1/2\), and let \(\theta=\arcsin T\). By reflection take \(L=(\cos\phi,\sin\phi)\) with \(0<\phi<\theta\). The four trunk labels are \(B=1-2T<D_c=h^2+1/4<D_0=4T^2<1\). The only potentially additional labels are
\[
 S_\pm=2-2\cos(\theta\mp\phi),\quad
 H_\pm=1+D_c-2h\cos\phi\pm\sin\phi.
\]
Thus \(S_+,S_-,H_+,H_-\) are the squares from \(L\) to \(X_1,X_4,X_2,X_3\), respectively. We have
\[
 0<S_+<S_-<D_0<1,\qquad
 B<H_-<H_+<1,\qquad
 S_+<H_-,\quad S_-<H_+,\quad S_+<D_c .
\]
The first chain follows from chord-angle order; \(H_-(\theta)=B\), \(H_+(\theta)=1\) and \(\partial_\phi H_-<0<\partial_\phi H_+\). For the remaining cross-comparisons write \(e=1/2-T,\ r=w/(1+k)\), and \(U=2C-r(1+2k)=(1-D_c)/w\). Then
\[
 H_--S_+=B+2(L-X_1)\cdot(w,-e)>0,\qquad
 H_+-S_-=w[2(L_x+rL_y)-U]>0
\]
because \(L_x\ge C\), \(0\le L_y\le T\), and \(U<2C\). Finally \(S_+<2-\sqrt3<.27\) while \(D_c\) increases on the half and \(D_c(T_*)=(3-\sqrt5)/2>.38\).

There are consequently only these eight possible equalities when at most seven labels are measured:
\[
 S_+=B;\quad S_-=B,\ D_c,\ H_-;\quad
 H_-=D_c,\ D_0;\quad H_+=D_c,\ D_0 .
\]
An equality does not imply an actual configuration, and simultaneous equalities are allowed. In each branch solve \(\|L\|=1,\ L\cdot N=a\) with the corresponding row:
\[
\begin{array}{c|c|c}
\text{equality}&N&a\\\hline
S_+=B&X_1&(2-B)/2\\
S_-=B&X_4&(2-B)/2\\
S_-=D_c&X_4&(2-D_c)/2\\
S_-=H_-&X_3-X_4&(D_c-1)/2\\
H_-=D_c&X_3&1/2\\
H_-=D_0&X_3&(1+D_c-D_0)/2\\
H_+=D_c&X_2&1/2\\
H_+=D_0&X_2&(1+D_c-D_0)/2
\end{array}
\]
The equal-square row follows by taking the difference of the two squared distances; all other rows expand \(|L-X_i|^2\). Every normal has squared length \(1\) or \(D_c>.38\). The at most two choices
\[
  L=aN/|N|^2\ \pm\sqrt{(1-a^2/|N|^2)/|N|^2}\ JN
\]
with \(J\) the counterclockwise quarter turn give exact one-parameter charts in \(T\), rejecting negative radicands and out-of-arc points, with no vanishing denominator. These charts do not assert closure of the at-most-seven-label cases. The opposite symmetric half, and trunks with five distinct deficits, are outside the reduction.


## Pairing the two \(D_c\) equalities

In fact two pairs of rows always coincide:
\[
 S_+=B\ \Longleftrightarrow\ H_+=D_c,\qquad
 S_-=B\ \Longleftrightarrow\ H_-=D_c.
\]
Allow the signed full fixed arc \(-\theta<\phi<\theta\) in this proof. At \(\phi_0=\theta-\beta\) with \(\beta=\arccos k\) we have \(S_+=B\) and \(L=(Ck+Tw,Tk-Cw)\). Substitute \(h=C-w\), \(C^2=1-T^2\), \(w^2=1-k^2\), and \(k-T=1/2\) to get
\[
 \begin{split}
 2hL_x-L_y
   &=2C^2 k-Tk-2T w^2 \\
   &=2k-2T=1.
 \end{split}
\]
So \(H_+=1+D_c-2hL_x+L_y=D_c\). It is the unique such angle, since \(H_+\) is strictly increasing on the full signed arc: \(H_+'(\phi)=2h\sin\phi+\cos\phi\ge C-2hT>0\). Reflection proves the other equivalence. Both solutions lie in the signed arc because \(0<\beta<2\theta\).

There are therefore **six functional charts, not eight independent ones**. The two paired charts are explicitly \(\phi=\theta-\beta>0\) and \(\phi=\beta-\theta>0\), respectively, and each automatically spends at most six fixed-leaf colors. A configuration spending exactly seven fixed-leaf colors must use one of just four equations \(S_-=D_c,\ S_-=H_-,\ H_-=D_0,\ H_+=D_0\). In each exact-seven chart, each further diameter leaf has a finite list of angle functions: if one of its two positive spoke gaps has one of the seven known lengths then its complementary angle is determined by its site deficit; otherwise both gaps must use the only new length, and the leaf is axial. This does not yet exclude any of those four charts.
