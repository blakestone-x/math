# Both side-parallel singleton diameters are excluded at every nonsquare aspect

**Theorem.** In the \(17\)-point Erdős–Pach branch whose diameter graph is exactly four disjoint edges with midpoint partition \(2+1+1\), suppose the paired center's four endpoints give a nonsquare rectangle. If both singleton diameters are parallel to rectangle sides, the configuration cannot be a counterexample, at any aspect ratio. This does not assert a full exclusion when only one singleton is side-parallel (the [ratio-two theorem](../two-one-one-rectangle-long-side-aspect/ratio-two.md) covers arbitrary other orientation at aspect ratio at least 2).

Normalize corners to \((\pm u,\pm v)\), \(u^2+v^2=1,\ u>v>0\), so the diameter is 2. The prior analytic [large-aspect exclusion](../two-one-one-rectangle-long-side-aspect/both-side-parallel-sqrt-three.md) handles \(v\le1/2\), and the [near-square exclusion](../two-one-one-rectangle-long-side-aspect/both-side-parallel-near-square.md) handles \(v\ge(\sqrt5-1)/2\). The exact check below covers only their middle gap.

## 1. Old levels and the two vertical center types

The two singleton diameters cross, hence are perpendicular. Take the first horizontal (long-side-parallel) and the second vertical. The [long-side-parallel axial reduction](../two-one-one-rectangle-long-side-aspect/README.md) forces a longitudinal or transverse horizontal center. From the two horizontal endpoints and rectangle we already have seven squared levels: \(4,\ S=4v^2,\ T=4u^2\), two labels below \(S\), and two above \(T\). Here \(S<2<T\). There is at most one novel label.

For the vertical singleton use center-shift absolute values \(c,d\), so its major coordinates are \(1\pm d\). Its four near values are all \(<2\): the near maximum lies on the larger-major endpoint, and the far maximum on that same endpoint exceeds it by \(4v(1+d)\) while still \(<4\). Thus the near maximum is \(<4-4v(1+d)<2\). Its far minimum is \(>2\): set \(\mathbf A=(1+v,u)\), \(\mathbf D=(d,c)\); the far minimum is \(\|\mathbf A-\mathbf D\|^2\), and the far maximum \(\|\mathbf A+\mathbf D\|^2<4\). The triangle inequality gives \(\|\mathbf A-\mathbf D\|>2\sqrt{2+2v}-2>2\sqrt3-2>\sqrt2\). Thus the two bands are disjoint, and the old nondiameter target lists for the vertical singleton are:
* near: the two old horizontal near labels and \(S\);
* far: \(T\) and the two old horizontal far labels.

If \(c,d>0\), each band has at least three levels as a two-by-two sum, with a tie in its middle only when \(uc=(1\mp v)d\) in the respective band. Both ties cannot hold. Thus at least seven vertical labels are required. All six old nondiameter labels and the sole novel label must be used, so in one band the quartet ties to the **three old labels** in that band. (Its other band has four labels and uses the novel label.) The three tied levels form an arithmetic progression.

If instead the vertical center is axial, its two bands each have two distinct levels, so one entire band uses old labels and the other uses at least one old label. These are the two exact model families below.

## 2. Rational parameter and exact models

Use \(p=v/(1+u)\), with coordinate scale \(L=1+p^2\), \(U=1-p^2,\ V=2p\). Thus the scaled rectangle is \((\pm U,\pm V)\). In the middle gap \(1/4<p<7/20\), because \(2p/(1+p^2)\) is increasing, equals \(8/17<1/2\) at \(p=1/4\), and equals \(280/449>(\sqrt5-1)/2\) at \(p=7/20\). All lengths below are scaled squared lengths. Write \(b=\pm1\) for band (near means \(b=-1\)). Let \(t>0\) be the magnitude of the scaled horizontal axial shift. Its band mean is \(H_0+t^2\), where \(H_0=(L+bU)^2+V^2\); the two labels are \(H_0+t^2\pm2H_c t\), with \(H_c=L+bU\) for horizontal longitudinal type and \(H_c=V\) for transverse type. The vertical band base is \(Q_0=(L+bV)^2+U^2\).

**Nonaxial vertical model.** A tied band must use the three old labels just described. In the near band the largest of these is \(4V^2\), and it must equal \(H_0+t^2+6H_c t\); in the far band the smallest is \(4U^2\), and it must equal \(H_0+t^2-6H_c t\). The vertical quartet's tie gives \(Uc=(L+bV)d=H_c t\), where \(c,d\) are now scaled shifts, because its progression's step is \(4H_c t\). Its middle / mean therefore satisfies
\[
 Q_0+c^2+d^2=H_0+t^2-2bH_c t,\quad
 c=H_c t/U,\quad d=H_c t/(L+bV).
\]
These give two polynomial equations in \(t,p\) after clearing denominators. There are \(2\cdot2=4\) models from horizontal type and tied band.

**Axial vertical model.** Let \(q\) denote the positive scaled vertical axial shift (the code uses a separate temporary variable for the polynomial-ring generator). For the wholly old band, let \(l<h\) be its two chosen old labels. If \(Q_c=L+bV\) longitudinally or \(Q_c=U\) transversely, its mean and width give
\[
 q=\frac{h-l}{4Q_c},\qquad q^2+Q_0=(h+l)/2.
\]
In the other band, one label \(Q'_0+q^2+2sQ'_c q\) equals a chosen old label \(m\), with \(s=\pm1\). Substitute the displayed \(q\), and replace \(q^2\) by \((h+l)/2-Q_0\) in this second equation. The resulting two polynomial equations in \(t,p\) are exactly those used by the checker. There are 144 models: two types per singleton, two choices of wholly old band, three old label pairs there, three possible old labels in the other band, and two signs.

## 3. Projection and exact palette replay

For each model, project the two equations by their resultant in \(t\), verified nonzero. Factor in \(\mathbb Q[p]\); discard factors with a common strict sign in their Bernstein coefficients over the closed interval \([1/4,7/20]\). Also discard \(p^2-4p+1\), whose only root in this interval gives the previously handled boundary \(v=1/2\). For each retained monic irreducible factor \(P(p)\), instantiate \(\mathbb Q[p]/(P)\) with a fresh Dummy generator, asserting generator identity and the actual monic modulus; then jointly take the gcd of the two equations in \(t\) there. It is verified not to be the zero polynomial. Factor it in that field.

For each irreducible shift factor and each sign of the vertical shift or shifts, the exact checker builds the eight endpoints, and reduces their squared pair lengths modulo that shift factor. Reflections justify taking the active horizontal shift positive. The two singleton edges' own squared length \(4L^2\) is already in the palette from the rectangle diagonals; all other lengths not wholly inside the rectangle must be nonzero and strictly subdiameter. Formal equality of polynomial residues is equivalent to equality in each genuine real embedding (the quotient fields inject). The checker rejects a palette larger than eight, a zero distance or an extra diameter identity; it never rejects a geometry using an approximate angle. Retaining impossible aspects or shift embeddings only enlarges the checks.

The final replay lifts three aspect factors and three shift factors in the nonaxial models, and 48 aspect factor/model instances and 60 shift factors in the axial models. **No lifted orientation has an admissible palette.** Thus the middle aspect gap is excluded and the two earlier analytic ranges finish the theorem. The companion uses Python 3 with SymPy 1.14 and no floating-point arithmetic. This is a finite check of the eight endpoint silhouettes, not a search over full 17-point configurations.
