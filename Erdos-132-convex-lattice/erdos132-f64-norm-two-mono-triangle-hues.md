# At least two monochromatic triangle hues in the F64 norm-plane branch

Use the same scoped 17-site model as the [one-triangle theorem](erdos132-f64-norm-forced-mono-triangle.md): split unramified dyadic residue \(\mathbb F_{64}\), all pairs root, and scalar-\(\mathbb F_8^\times\) root palette with eight actual squared colors. Identify sites with points of \(E=\mathbb F_{64}\) and hues with \(N_{E/k}(x+y)\), \(k=\mathbb F_8\). There is precisely one doubled hue \(d\), normalized to 1 by a common multiplication. Full \(\mathbb F_4\)-lines are excluded. A triangle of three distinct sites on an affine \(\mathbb F_4\)-line has a single residue hue.

**Result.** There must be affine \(\mathbb F_4\)-triangles in at least two distinct monochromatic hues. In particular the real configuration contains equilateral triangles of at least two different squared lengths. This is a further structural restriction, not a contradiction for the full branch.

## The assumption and its exact necessary tests

The one-triangle theorem gives at least one monochromatic triangle. Assume all monochromatic triangles have the same hue \(r\ne1\). A candidate board must then satisfy precisely the same elementary filters as in the prior checker:
- reject a collinear \(\mathbb F_4\)-triple at any hue other than \(1\) or \(r\);
- reject a full \(\mathbb F_4\)-line or a binary parallelogram with independent \(k\)-directions whose three hues are all monochromatic;
- require each doubled-hue token graph to be two-colorable: for a fixed step \(w\) of norm 1, two occupied \(w\)-edges with representative separation \(z\) must have different actual colors when \(z\notin w k\) and \(N(z),N(z+w)\ne1\).

The last two tests are the previously proved polarized-norm rectangle obstruction and its opposite-edge token consequence. No assumption about the ratio of the colors of hue 1 is used.

## Anchor normalization and plane cover

Frobenius \(x\mapsto x^2\) preserves the distinguished hue 1 and acts on \(k^\times\setminus\{1\}\) in two orbits of size three. In the binary polynomial-coordinate model \(E=\mathbb F_2[Z]/(Z^6+Z+1)\), the two canonical labels are 14 and 15. Apply the appropriate Frobenius power to put \(r\) at one of them.

Translate one vertex of a chosen triangle of hue \(r\) to zero. The other two are proportional over \(\mathbb F_4\), with one ordering of their ratio equal to a fixed \(\omega\in\mathbb F_4\setminus\mathbb F_2\). Their ordered sites are therefore \(0,b,\omega b\) with \(N(b)=r\). Multiplying by \(a/b\), where \(a\) is a fixed element of norm \(r\), is a norm-one normalization. Thus we may take the fixed triangle \(A=\{0,a,\omega a\}\), with labels \([0,8,25]\) for \(r=14\) and \([0,4,45]\) for \(r=15\).

There are exactly five affine planes containing the anchor \(\mathbb F_4\)-line; they are linear after the translation above. Each site not on that line belongs to exactly one of the five planes, by taking its affine span with the line. Fourteen sites remain off the line because its unoccupied fourth point cannot be used. Some anchored plane must therefore contain at least three further sites, hence at least six total. Testing every anchored eight-set (five of the 12 off-line sites in a plane) yields no possibilities, so an actual completion has a plane with exactly six or seven sites, all containing \(A\).

For each six- or seven-site candidate seed, reduce by the affine maps of the form \(x\mapsto t(x+b)^{2^j}\) with \(N(t)=1,\ b\in A,\ j\in\{0,3\}\), retaining only maps carrying \(A\) to itself. The two Frobenius powers preserve \(r\); all maps used preserve both distinguished hues, binary parallelograms, subfield directions, and the token conditions. There are six such maps for either value of \(r\). These are symmetries of the necessary finite conditions, not claims about real realization.

## Exact completion

For each normalized seed, complete it with points outside its plane. Reject an outside pair if adjoining it already breaks a necessary test, and recheck all new tests on every addition. The search only removes points when those tests fail or if the remaining candidate list is too small. Its exact counts are:

| Allowed monochromatic triangle hue \(r\) | Anchored seeds before normalization | Normalized six-seeds | Normalized seven-seeds | Recursion nodes | 17-site supports |
|---:|---:|---:|---:|---:|---:|
| 14 | 119 | 20 | 5 | 101,414 | 0 |
| 15 | 116 | 19 | 3 | 86,213 | 0 |

No frequency or real-coordinate pruning is used. The standalone \(\texttt{node verify_f64_norm_two_mono_triangle_hues_17.js}\) verifies both field orbits, the anchors and their six symmetries, the plane-extension counts, and all 187,627 recursive nodes. A 250,000-node assertion aborts if exceeded rather than certifying absence. The two cases exhaust the assumption that only one monochromatic hue has triangles, giving the stated strengthening.
