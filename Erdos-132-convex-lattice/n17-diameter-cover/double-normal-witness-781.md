# A short-distance witness for crowded top distances

Let a planar 17-point counterexample have its distances normalized by diameter \(1\). Let \(m\) be the diameter multiplicity, \(d\) the second-largest distance, \(s\) the minimum distance, and \(h\) the number of strict hull vertices. In this residual the multiplicity of \(d\) is at least \(18\).

1. For \(m\ge7\), necessarily **\(d^2+s^2<1\)**. In the single ten-edge component case of [batch 780](https://github.com/blakestone-x/math/blob/0d13cced70939b0e31394fec62188bc2b1c445a3/Erdos-132-convex-lattice/n17-diameter-cover/large-component-window-packing-780.md) this gives \(s<0.444780\) (rounded upward).
2. At least \(m+18-24\) of the second-largest-distance pairs have a witness triangle with other sides \(1\) and \(r\) satisfying \(r^2<1-d^2\). At least \(m+18-h\) such pairs have a witness allowing \(r^2\le1-d^2\). In particular at \(m=10\) there are at least four strict witnesses and at least eleven weak witnesses, counted by distinct second-largest-distance pairs; the short witness pairs need not be distinct.

## Proof

A double-normal pair \(AB\) means every point lies in the closed strip perpendicular to \(AB\) at its endpoints. For any \(P\notin\{A,B\}\), writing \(r=|AB|\), its signed axial coordinate from \(A\) is
\[
 x(P)=\frac{|AP|^2-|BP|^2+r^2}{2r}.
\]
Because \(s\le |AP|,|BP|\le1\), this coordinate lies in \([0,r]\) whenever \(r^2+s^2\ge1\), and in \((0,r)\) whenever \(r^2+s^2>1\). Diameter pairs always satisfy the strict condition. [Pach–Swanepoel, Theorem 1](https://arxiv.org/html/1404.2624v1) gives at most \(3\lfloor17/2\rfloor=24\) planar double-normal pairs. Thus \(d^2+s^2\ge1\) is impossible when \(m+18>24\).

The same count shows that at least \(m+18-24\) of the \(d\)-pairs fail to be double normals. For each, take an outside point \(P\), and choose endpoint order so \(x(P)<0\). Then \(|BP|^2>d^2+|AP|^2>d^2\), so \(|BP|=1\), since \(d\) is second largest. The witness \(r=|AP|\) satisfies the strict inequality. For strict double normals the planar bound is \(h\): every endpoint must be a strict convex-hull vertex, and the same paper’s introduction bounds the number on any \(h\) points by \(h\). A pair which is not strict therefore has analogous witness \(x(P)\le0\), giving the non-strict short bound. No angular assumptions are needed for these pair-count statements.
