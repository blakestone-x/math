# A concentric normal form for all distances in a selected diameter run

Use the scope and notation of [2810][runs]: the largest two distances of the original planar set are \(D>1\) and one, the original diameter graph is a forest, and \(X_1,\dots,X_s\) (\(s\ge2\)) are consecutive pivots with selected isolates \(Y_1,\dots,Y_s\) of the same displacement \(q\). Write \(X_0,\ldots,X_{s+1}\) for the extreme-mate extension, \(\ell\) for the common spanning chord, \(\lambda=(1-q^2)/D^2\), and \(F_j=D^2(1-T_j(C))/(1-C)\), \(C=\ell^2/(2D^2)-1\). In particular \(F_0=0\).

**Theorem.** The extended path and its selected isolates are concentric. If \(O\) is the common center and \(\rho=D/\sqrt{2(1-C)}\) is the original radius, then
\[
  Y_i=O+\lambda(X_i-O), \qquad q=(1-\lambda)\rho .
\]
For \(0\le j\le s+1\) and \(1\le i\le s\), the mixed squared distance is
\[
                 |X_j-Y_i|^2=q^2+\lambda F_{|j-i|}.                 \tag{1}
\]
Together with [2810][runs], this gives the exact three-family squared multiset on the union of the extended path and the isolates:
* original–original, lag \(h=1,\ldots,s+1\): \(F_h\) occurs with weight \(s+2-h\);
* isolate–isolate, lag \(h=1,\ldots,s-1\): \(\lambda^2F_h\) occurs with weight \(s-h\);
* mixed, lag zero: \(q^2\) occurs with weight \(s\); mixed lag \(h=1,\ldots,s\): \(q^2+\lambda F_h\) occurs with weight \(2\min(s,s+1-h)\).

Weights are added when expressions coincide. This does not assert their multiplicities in the full original set. If \(s\ge3\) and \(D\le7/6\), the run forces at least these six strictly ordered distinct realized lengths, where \(w=\sqrt{D^2-1/4}-\sqrt3/2\):
\[
        q\le w<\lambda\ell<\sqrt{q^2+\lambda\ell^2}<\ell<1<D .   \tag{2}
\]
In particular it spends three distinct labels above the short threshold on the original, mixed, and isolate lag-two chord types.

**Proof.** Write \(R\ne I\) for the planar rotation through the common signed angle from [2810][runs]. The identity for consecutive step vectors shows that the isometry \(x\mapsto Rx+(X_1-RX_0)\) takes each point of the extended path to the next. Since the rotation is not the identity, its unique fixed point \(O\) exists, and the extended path lies on a circle centered there. From \(|X_1-X_0|^2=2\rho^2(1-C)=D^2\) the radius is as stated. The midpoint of its two supporting mates at any selected pivot is \(O+C(X_i-O)\). The selected isolate lies along the ray from \(X_i\) towards that midpoint by [2808][homothety]. Thus \(Y_i=O+(1-q/\rho)(X_i-O)\). Comparing the difference of two selected isolates with the exact homothety of [2808][homothety] shows \(1-q/\rho=\lambda\). In particular the radial coefficient is positive.

Expand (1) directly: if \(u,v\) have norm \(\rho\), then \(|u-\lambda v|^2=(1-\lambda)^2\rho^2+\lambda|u-v|^2\). The weights for the first two families are the counts of pairs in the respective index intervals. In the mixed case a positive lag \(h\) is realized at \(X_{i+h}\) for exactly \(\min(s,s+1-h)\) possible \(i\), and symmetry gives the same count at \(X_{i-h}\). The two counts are disjoint when \(h>0\).

For (2), [2810][runs] gives \(q\le w<\lambda\ell\) and \(\ell<2/3\). Its bound \(\ell^2\ge D(D-1)\), and \(\cos\theta>\sqrt3/2\) for \(\theta=\arcsin(\ell/(2D))\), give
\[
 \frac{q^2}{1-\lambda}=q\rho
 \le w\rho<\frac{2}{3}D(D-1)\le\frac23\ell^2<\ell^2.
\]
Here \(\rho=D/(2\cos\theta)<D/\sqrt3\) and \(w<2(D-1)/\sqrt3\) as in [2810][runs]. Since \(0<\lambda<1\), these inequalities imply
\[
 \lambda^2\ell^2 < q^2+\lambda\ell^2 <\ell^2.
\]
All three lag-two types actually occur for \(s\ge3\), \(q\) is an observed selected displacement, and mixed lag one is one because its endpoints are a selected isolate and one of its actual supports. Original lag one is \(D\). This proves the stated ordering. \(\square\)

The multiset is a necessary local shape constraint in the order-21 palette ledger. It is not a global bound on distances, their occurrence counts, or the location of separate runs; the unrestricted Erdős conjecture is not resolved.

[runs]: https://github.com/blakestone-x/math/blob/6a5dba3534cd384fc9255e304ec32a24a5d3d775/Erdos-132-convex-lattice/one-turn-diameter-seam-runs-2810/theorem.md
[homothety]: https://github.com/blakestone-x/math/blob/72d77ebe987f4651adff9ae795193c1413c66491/Erdos-132-convex-lattice/adjacent-equal-displacement-seam-homothety-2808/theorem.md
