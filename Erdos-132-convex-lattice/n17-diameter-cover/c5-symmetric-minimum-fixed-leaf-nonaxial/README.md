# Symmetric nonregular diameter pentagons: fixed-site nonaxial leaf on the minimum-deficit half

**Theorem.** Let a planar set have diameter one, at most eight distances, maximum diameter degree three, and diameter vertex-cover number at least four. Suppose its diameter graph has a nonregular symmetric five-cycle trunk, and its fixed trunk vertex has a nonaxial leaf. In the half of the symmetric family where that fixed vertex has the **smallest** deficit, the set has at most fifteen points. This excludes the stated family at seventeen points, not the opposite half, the axial case, trunks without a fixed-site leaf, or the five-distinct-deficit sector.

Use the [nonregular trunk shape reduction](../c5-nonregular-shape-and-finite-support.md) to write, in trunk order,
\[
 X_0=(0,0),\quad X_1=(C,T),\quad X_2=(h,-1/2),\quad
 X_3=(h,1/2),\quad X_4=(C,-T),
\]
where \(C=\sqrt{1-T^2}\), \(h=C-\sqrt{1-(1/2+T)^2}\). Set \(\theta=\arcsin T\); the old deficits are \(2\theta\) at \(X_0\), \(\gamma\) at \(X_1,X_4\), and \(\beta=\pi/2-\theta-\gamma\) at \(X_2,X_3\). The three corresponding squared chord labels are
\[
 S_{2\theta}=4T^2,\quad S_\gamma=h^2+1/4,\quad S_\beta=1-2T,
 \qquad S_t=2-2\cos t.
\]
The half claimed here is \(0<T<T_*=(\sqrt5-1)/4\); then \(2\theta<\gamma<\beta\). The equality threshold and this order follow from the trunk reduction.

## 1. The fixed-site leaf determines the entire palette

Write the fixed-site leaf as \(L=(\cos\phi,\pm\sin\phi)\), with \(0<\phi<\theta\). Its ray is interior to the two trunk spokes. Its two chord angles to \(X_1,X_4\) are \(y=\theta-\phi\) and \(z=\theta+\phi\), both strictly below the smallest old angle \(2\theta\), and distinct. Its two distances to \(X_2,X_3\) are strictly between the largest old nonunit length \(\ell_\beta=\sqrt{S_\beta}\) and one by the outside-ray monotonicity of the arc. They are distinct as their squared difference in magnitude is \(2\sin\phi>0\). Thus these four labels are novel and the six references already measure all eight labels. No other length can be introduced by other leaves or nonleaves.

The [odd-trunk lemma](../diameter-degree-four-structure.md#2-exact-odd-trunk-profiles-when-the-diameter-has-multiplicity-at-most-ten) says that every other diameter edge attaches a leaf to one of the five sites. With at most one leaf per site, the three vertices \(\{X_0,X_2,X_3\}\) cover all diameter edges unless there is a leaf at \(X_1\) or \(X_4\). Reflect the trunk if necessary to place that required middle-deficit leaf \(M\) at \(X_1\), retaining both signs for \(L\). Its two angularized distances to its neighboring trunk spokes \(X_0,X_2\) sum to \(\gamma\), because its ray is strictly between theirs. Each angle must be shorter than \(\gamma\); the only available labels are \(y,z,2\theta\).

For \(T\le1/8\), there is already a contradiction. The sine inequality at \(63/500\) gives \(\theta<63/500\), and \(\gamma\ge\pi/6\) because \(h\) increases from its value at \(T=0\). Therefore \(4\theta<\gamma\). Even the largest available pair \(2\theta,2\theta\) has sum below \(\gamma\). This covers the lower endpoint regime analytically.

## 2. Twelve algebraic one-parameter branches

Since \(y+z=2\theta<\gamma\) and \(2y<2\theta\), the only gap pairs still possible at \(M\) are:
\[
 \begin{array}{c|c|l}
 \text{gaps} & \text{constraint} & \text{cases for the angle from }X_1X_0\\ \hline
 z,z & \phi=\gamma/2-\theta & \gamma/2\\
 2\theta,y & \phi=3\theta-\gamma & 2\theta,\ \gamma-2\theta\\
 2\theta,z & \phi=\gamma-3\theta & 2\theta,\ \gamma-2\theta\\
 2\theta,2\theta & \gamma=4\theta & 2\theta
 \end{array}
\]
There are six rows-with-ordering, each with two signs for \(L\). The direction of \(M-X_1\) is obtained by rotating \(X_0-X_1\) through the prescribed angle toward \(X_2-X_1\). This is the positive rotation: their cross product is \(C(1/2+T)-T\sqrt{1-(1/2+T)^2}>0\), as is seen by squaring the positive factors. Compute all angle additions and subtractions through the sine/cosine pairs of \(\theta,\gamma/2\) and \(\gamma\), which are algebraic in \(T\). The phase check retains only \(0<\phi<\theta\) by testing sines; in all listed curve formulas \(|\phi|<\pi/2\), so this is exact.

For \(\gamma=4\theta\), there is a unique possible \(T\) in \((0,T_*)\). To see this, write \(w=\sqrt{1-(1/2+T)^2}\). Throughout \(0<T<T_*<1/3\), \(w>1/2,\ h<1/2,\ h'<5/3\). Also \(S_\gamma\ge1/4\) and \(S_\gamma<1\), so
\[
 \gamma'=\frac{h h'}{\sqrt{S_\gamma-S_\gamma^2/4}}<3<4\theta'.
\]
At the two ends, \(\gamma-4\theta\) has opposite signs (at \(T=T_*\) we have \(\gamma=2\theta\)). The unique root is enclosed by \((13791710\pm2)/10^8\) by directed signs of \(S_\gamma-16T^2(1-T^2)\), which have the same signs as \(\gamma-4\theta\) on this range. On that bracket vary the independent parameter \(\sin\phi\) throughout \([0,T]\), with exact positive-root cosine. Thus even this branch has only one phase variable to subdivide.

## 3. Exact outward checks and the regular-limit guard

For each of the twelve choices, the checker encloses \(M\) and the eight measured square labels from \(L\) and the trunk. If any squared distance from \(M\) to a reference exceeds one or misses all eight measured intervals, it excludes the whole cell. It covers the physical ranges in closed dyadic children and reports a hard failure at any unresolved cell.

The only other terminal cells have a **single** short label: the distance from \(L\) to its nearer spoke endpoint, whose verified square is below \(1/100\). All other seven measured squares lie in either \(0.381966\pm0.005\) or \(1\pm0.005\). A two-step short path stays below the smallest long distance, so equality or that short distance forms equivalence classes, each equilateral and of size at most three. Representatives between distinct classes have their squares in the two stated long bands.

The exact two-band Gram test computes the doubled four-point Gram determinant with interval edge squares for every two-color assignment. Of 64 local assignments, 21 are possible by this necessary test. Beginning with the four sorted triangle types, require each added vertex to complete only permissible quadruples, giving prefix counts \(4,6,5,0\) at orders 3, 4, 5, 6. Thus there are at most five primary classes, and \(|S|\le15\). No exact collision of two palette labels at the regular boundary is assumed.

## Replay

Place this verifier directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. It uses the digest-pinned directed arithmetic from the primary checker at `52f35278303633fb0e8fd339b1848404e2673ec0`, and imports no short-middle geometric implication. There are **6,078** directed cells across the twelve choices, maximum depth 19, with 25 terminal size guards and no unresolved cell. The isolated \(\gamma=4\theta\) root bracket and the two-band certificate are included in the receipt. This result is only the stated minimum-deficit fixed-site **nonaxial** branch of the nonregular symmetric trunk.
