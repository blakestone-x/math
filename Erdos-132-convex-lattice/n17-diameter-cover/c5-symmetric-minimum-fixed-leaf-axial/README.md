# Symmetric nonregular diameter pentagons: fixed-site axial leaf on the minimum-deficit half

**Theorem.** Let \(S\) be a planar set with diameter one, at most eight distances, maximum diameter degree three, and diameter cover number at least four. Suppose it has a nonregular symmetric diameter five-cycle trunk with an **axial leaf at its fixed vertex**. If the fixed trunk vertex has the smallest deficit, then \(|S|\le15\). This completes the fixed-leaf minimum-deficit half at seventeen points together with the [nonaxial proof](../c5-symmetric-minimum-fixed-leaf-nonaxial/README.md). It does not exclude an absent fixed leaf, the maximum-deficit half, or the five-distinct-deficit branch.

Use the [shape reduction](../c5-nonregular-shape-and-finite-support.md) and write the trunk in diameter-cycle order
\[
 X_0=(0,0),\ X_1=(C,T),\ X_2=(h,-1/2),\ X_3=(h,1/2),\ X_4=(C,-T),
\]
where \(C=\sqrt{1-T^2}\), \(w=\sqrt{1-(1/2+T)^2}\), \(h=C-w\), and \(0<T<T_*=(\sqrt5-1)/4\). Write \(\theta=\arcsin T\), with deficits \(2\theta\) at the fixed site, \(\gamma\) at \(X_1,X_4\), and \(\beta\) at \(X_2,X_3\). Here \(2\theta<\gamma<\beta\). The old squares are \(S_{2\theta}=4T^2,\ S_\gamma=h^2+1/4,\ S_\beta=1-2T,\ 1\), where \(S_t=2-2\cos t\).

## 1. One new long label is automatic, so there are only five leaf trajectories

The fixed axial leaf is \(L=(1,0)\). In addition to the four trunk labels, it measures the short angle \(\theta\) and the long square \(D_*=(1-h)^2+1/4\), strictly between \(S_\beta\) and one by arc monotonicity. These six labels are distinct throughout the open parameter range. As in the nonaxial proof, the cover bound forces another leaf \(M\) at one of the two middle-deficit sites: otherwise \(X_0,X_2,X_3\) cover all diameter edges by the [odd-trunk structure](../diameter-degree-four-structure.md#2-exact-odd-trunk-profiles-when-the-diameter-has-multiplicity-at-most-ten). Reflect to take its host to be \(X_1\).

In fact **\(D_*<|M-L|^2<1\)**. Traverse the open minor unit arc about \(X_1\) from \(X_0\) to \(X_2\), using the positive orientation. At a direction vector \(e\), the derivative of the squared distance to \(L\) is \(-2(L-X_1)\cdot J e\), where \(J\) is rotation through \(+\pi/2\). At \(e_0=X_0-X_1=(-C,-T)\) and \(e_1=X_2-X_1=(-w,-1/2-T)\), the dot product is \(T>0\) and \((1-C)(1/2+T)+Tw>0\), respectively. Every intermediate direction lies in their positive cone, so the distance decreases strictly from one to \(D_*\). Thus \(ML\) always spends one of the two remaining labels, a *long* one.

The angles subtended at \(X_1\) by \(M\) and its two spoke neighbors \(X_0,X_2\) sum to \(\gamma\). Both are strictly below \(\gamma\), and cannot be distinct new levels because the only other new slot is single. Thus at least one of these angles is either \(\theta\) or \(2\theta\), or both are equal. Measured from the \(X_1X_0\) direction towards \(X_1X_2\), the candidate ray is therefore one of the five values
\[
 \eta=\theta,\quad 2\theta,\quad\gamma-\theta,\quad\gamma-2\theta,\quad\gamma/2 .
\]
In this order call their indices \(0,1,2,3,4\). Each is an explicit algebraic coordinate trajectory over \(T\), calculated through the sine/cosine pairs for \(\theta,\gamma/2,\gamma\) and angle addition, with no angle-domain singularity.

Two other monotonicities used below hold for any such interior leaf \(M\): \(S_\gamma<|M-X_3|^2<1\) and \(S_\beta<|M-X_4|^2<1\). The endpoint distances to \(X_3\) on the host's two spokes are respectively \(S_\gamma,1\), and the endpoint distances to \(X_4\) are \(1,S_\beta\); these nonneighbors of the host lie in the corresponding outside sectors because of their opposite extreme contacts. The strict monotonicity is the [usual extreme-contact arc argument](../diameter-degree-four-structure.md#1-a-three-edge-matching-and-a-seven-point-crossing-support).

## 2. Exact outward support test and the small-parameter size bound

The certificate covers \(0<T<T_*\) by directed bisection of its closed hull. It rejects a candidate if its \(M\)-to-reference distances require at least nine distinct labels or some exceeds one. For the inclusion-only numerical test, a subcollection of pairwise disjoint squared-distance intervals certifies distinctness; sort by right endpoint and greedily keep the one finishing first. A second safe test uses the six known distinct levels and \(ML>D_*\): two disjoint candidate intervals below \(D_*\) that both miss the six known levels would supply two more new labels, making nine.

There is one possible size guard at \(T\le1/1000\), in trajectories \(0,1,2,3\). Apart from its known gap \(\theta\) or \(2\theta\), the other gap of \(M\) has squared length in \(0.267949\pm0.005\), as does \(S_\gamma\). The cell check verifies that this other gap exceeds both old shorts. It is shorter than \(\gamma\) and hence not the \(S_\gamma\) label or either higher old nonunit. Thus it is a new middle label; together with the new high label \(ML\) it fills the palette. The other three long squares \(S_\beta,D_*,1\) lie in \(1\pm0.005\), and \(ML\) is between \(D_*\) and one so it lies in that high band too. The only shorts are the two original ones with angles \(\theta,2\theta\).

Short adjacency gives equivalence classes because twice either short length is below the smallest long length. Such a class contains at most three points: the ratio of its two possible squared levels is
\[
 \frac{S_{2\theta}}{S_{\theta}}=2(1+C)>2+\sqrt3 .
\]
The [exact four-vertex two-distance determinant test](../d4-symmetric-long-middle-shared-one-one-plus-three-one/README.md#independent-exact-planar-two-distance-cap), independently replayed here, gives no possible planar quadruple at that ratio (every possible root above one is at most \(2+\sqrt3\)). The representatives of different classes lie in the two specified long bands. The exact two-band Gram test gives 28 permissible local quadruple labels and prefix counts \((4,13,1,0)\) through six vertices. Thus at most five classes exist, and at most fifteen points overall.

## 3. Exact regular-near exclusion

On \([0.308,T_*)\), \(\gamma<3\theta\): here \(\theta>0.308\) and the strictly increasing \(\gamma\) is at most its regular value \(\pi/5\). (Its monotonicity follows from the parameterization and the strict increase of \(h\).) Throughout this strip \(\gamma>2\theta\) as before. Thus in each trajectory the other gap, or the common axial gap \(\gamma/2\), is a new short label distinct from \(\theta,2\theta\): for indices \(0,2,4\) it is strictly between \(\theta,2\theta\); for \(1,3\) it is strictly below \(\theta\). The high label \(ML>D_*\) is already another novel one. It suffices to find any third new label.

* For \(0,2,4\), use \(|M-X_3|^2\). The directed test verifies it exceeds \(S_\beta\). It is also strictly below \(D_*\). To prove the last inequality, at the regular endpoint these three trajectories coalesce to an axial leaf at \(X_1\), the rotated copy of \(L\), giving \(|M-X_3|^2=D_*\) exactly. Interval automatic differentiation of the explicit coordinates proves that \(|M-X_3|^2-D_*\) has positive derivative on the entire strip \([0.308,T_*]\) separately for the three trajectories, so the difference is strictly negative before the endpoint. This places it between \(S_\beta\) and \(D_*\), novel and distinct from both previously new labels.
* For index \(1\), \(|M-X_4|^2>S_\beta\) by monotonicity and the cell test verifies \(|M-X_4|^2<D_*\). It is likewise the third novel label.
* For index \(3\), use \(|M-X_4|^2>D_*\) (checked). It is strictly less than \(|M-L|^2\). Indeed \(\eta=\gamma-2\theta>0\) and the cell bounds \(\sin\eta<0.01\); the arc has acute \(\eta\). In the stated coordinates
\[
 M\cdot(X_4-L)=(2C+1)(C-1)(1-\cos\eta)+T(2C-1)\sin\eta>0 .
\]
For \(C>0.9,T>0.25\) the two coefficients are respectively \(>-0.3\) and \(>0.2\), and \((1-\cos\eta)/\sin\eta=\tan(\eta/2)<0.01\). Since \(|X_4|=|L|=1\), this positive dot product gives the claimed strict squared-distance comparison. So \(|M-X_4|^2\) is another new high label, distinct from \(ML\).

Hence regular-near cells meeting the relevant verified inequalities cannot realize at most eight labels. The derivative bound is performed on a slightly enclosing upper interval, with no numerical identification of the endpoint equality.

## Replay

Place the directory beside `d4-symmetric-short-middle` and run `node verify.js | diff -u replay.txt -`. The unchanged primary proof file is digest checked and used only for directed arithmetic. The receipt verifies the two-band Gram and exact two-short determinant tables, the positive derivative intervals, and the five completed phase covers. There are **757 directed cells**, maximum depth 13, with seven small-parameter size guards, nine regular-near exclusions and 127 new-label count finishes. No numerical sample contributes to exclusion, and any unresolved cell hard-fails. The outcome is only the fixed-site minimum-deficit axial branch.
