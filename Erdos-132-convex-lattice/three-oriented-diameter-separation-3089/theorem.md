# Three oriented diameters between two short sets (3089)

**Abstract.** Three pairwise disjoint diameters with no further diametral pairs among their endpoints cannot all cross between two sufficiently small sets, even after bounded perturbations of the six endpoints. Applied to the two minimum paths in [3082], this closes the bare five-path plus two isolated diameter edges at order 23 in the strict seam-free, at-most-ten-distance regime.

Throughout, the greatest two distinct distances of a finite planar set are \(D>1\) and one. Put \(p=D^2-1\), \(\psi=\arccos(1/D)\).

## 1. A two-set obstruction

**Lemma.** Let \(A_iB_i\), \(1\le i\le3\), be three disjoint diameter edges forming an induced matching: on their six endpoints no other pair is diametral. Suppose there are sets \(E,F\) and points \(X_i\in E,\ Y_i\in F\) with \(|A_iX_i|,|B_iY_i|\le\epsilon\). Then
\[
              \operatorname{diam}E+\operatorname{diam}F+4\epsilon
                       \ \ge\ \frac{4\sqrt p}{D}.                    \tag{1}
\]
It is not assumed that the matched points are unit from the opposite endpoint, or that they occur in any particular order.

**Proof.** For any orientations of two edges let their vectors be \(u,v\). The sum \(u+v\) can be written by exchanging heads as the sum of two vectors each of length at most one, since both crossed pairs are nondiameters. Thus \(|u+v|\le2\). First regard the directions modulo \(\pi\). Choose signs so that the vector angle realizes the projective separation \(\alpha\in[0,\pi/2]\). Then \(2D\cos(\alpha/2)\le2\), whence \(\alpha\ge2\psi\). In particular three such projective directions give \(6\psi\le\pi\) by their three cyclic gaps.

Now **fix** the actual orientations \(u_i=B_i-A_i\) from the \(E\)-side to the \(F\)-side. We may no longer reverse an individual vector. Every pair of these drawn directions has minor angle at least \(2\psi\) by the projective bound. Some pair has minor angle at least \(4\psi\):
* In a common closed semicircle order the three directions in an interval of length \(\pi\). Both successive differences are at least \(2\psi\), so the extreme pair works.
* Otherwise the three cyclic gaps around the full circle are all less than \(\pi\). The largest is a minor angle and is at least \(2\pi/3\ge4\psi\).

For that pair \(i,j\),
\[
 |u_i-u_j|\ge2D\sin(2\psi)=\frac{4\sqrt p}{D}.
\]
On the other hand \(u_i\) differs from \(Y_i-X_i\) by a vector of length at most \(2\epsilon\), and likewise for \(j\). The triangle inequality gives (1). \(\square\)

## 2. The bare five-path at order 23

**Theorem.** Let \(S\) consist of 23 distinct planar sites with at most ten actual positive lengths, and write \(m\) for the minimum. Suppose the original diameter graph apart from isolates is exactly \(P_5+K_2+K_2\), and
\[
 m<w:=\sqrt{D^2-1/4}-\sqrt3/2 .
\]
Assume no diameter-isolate is unit from two distinct diameter mates of an original pivot. Then two different lengths occur on at most 23 original unordered pairs each.

**Proof.** Suppose otherwise. By the original reduction [3082] there are 12 supported isolates (isolates having a unit partner), their minimum graph consists of exactly two paths including the possibility of a singleton, and there are exactly eight minimum pairs between actives and supported isolates. Here actives are the nine diameter endpoints; unsupported isolates are not used as partners. These eight pairs form a matching, as in [3082] and [2221, part 1][2221] (at least two components and \(D<1.16,\ m<w\) by the scale below). We use no assertion about which diameter mate supplies a particular unit contact.

For the scale, the first and last edges of \(v_1v_2v_3v_4v_5\) together with the two separate diameter edges form an induced matching of size four. The projective gap argument gives \(8\psi\le\pi\), hence \(D\le\sec(\pi/8)<13/12\) as in [3082]. Indeed \(\cos^2(\pi/8)=(2+\sqrt2)/4>144/169\). We have
\[
 p=w^2+\sqrt3\,w<25/144,\qquad w<12/125,
\]
since \((12/125)^2+(12/7)(12/125)>25/144\) and \(\sqrt3>12/7\). In particular
\[
 \frac{D^2}{w^2}>1+\frac{125}{7}+\left(\frac{125}{12}\right)^2>121,
 \qquad
 \frac{16p}{D^2w^2}>
      \frac{16(1+125/7)}{(13/12)^2}>16^2.                           \tag{2}
\]
Thus \(D>11m\) and \(4\sqrt p/D>16m\).

Only one active is unmatched. Select **three** induced-matching diameter edges whose six active endpoints all have distinct supported partners at distance \(m\). If the unmatched active belongs to the five-path, take the two separate edges and any surviving path edge. If it belongs to a separate edge, take the other separate edge and the first and last edges of the five-path. In particular the lemma applies even in the second case: different diameter components are not required for two edges when their endpoints induce just those edges.

The supported partners of the ends of any selected edge are at least \(D-2m>9m\) apart. If on the same minimum path they therefore require an index gap of at least ten, so that path has at least 11 vertices. Since there are just 12 supported vertices on two nonempty paths, this forces an eleven-vertex path and a singleton. Only the extreme pair of the long path could serve a same-path edge, and at most one of the selected edges can use the singleton by matching. That accounts for at most two of the three edges, impossible. Hence all three edges have their two supported partners on different paths.

Let \(E,F\) be the two path vertex sets. With respective sizes \(a,b\), \(a+b=12\), their diameter sum is at most \((a-1+b-1)m=10m\) by walking along the minimum edges. Orient each selected diameter from the endpoint matched into \(E\) to the endpoint matched into \(F\). Inequality (1) with \(\epsilon=m\) gives \(4\sqrt p/D\le14m\), contradicting (2). \(\square\)

This theorem settles the stated branch, not eleven actual lengths, other diameter graphs or unrestricted Erdős–Pach #132.

## 3. Reproduction

Run `sha256sum -c 3089.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The [supplemental checks](verify.py) verify the rational comparisons, the induced triple for each of nine possible unmatched actives, and the two-path placement argument for all six unordered size splits. The angular lemma is analytic. See [source digests](antecedents.tsv).

[3082]: https://github.com/blakestone-x/math/blob/58f32b09d777d4f3bc7c6e9b41705aff35a92721/Erdos-132-convex-lattice/order23-bare-P5-two-supported-paths-3082/theorem.md
[2221]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
