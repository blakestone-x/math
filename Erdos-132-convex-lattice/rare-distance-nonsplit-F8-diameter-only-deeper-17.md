# The diameter-only deeper case of the nonsplit residue-F8 norm is impossible

**Reduction, not a full local closure.** Suppose an Erdős–Pach #132 counterexample on 17 points has unramified nonsplit dyadic metric extension \(L/K\) with residue field of \(K\) equal to \(\mathbb F_8\). If the diameter is the only deeper color, the configuration is impossible. Together with the [proper-tier](rare-distance-nonsplit-F8-proper-tiers-17.md) and [two-old-color](rare-distance-nonsplit-F8-two-old-colors-17.md) exclusions, any remaining counterexample in this local type must have all eight squared colors at one difference valuation. The all-one-valuation case is not addressed here; neither base ramification nor global ratio-field degree is restricted.

## 1. The 17 points are singleton or doubled children

In the deepest-diameter case there are exactly two occupied difference valuations: a further intermediate occupied level would join the diameter and some other colors in another proper threshold, already excluded. In the single parent at the shallower occupied level, group the 17 points by their \(\mathbb F_{64}\) residue digit in \(L\). Pairs within a child are diameter and all cross-child pairs are root, in the seven frequent colors. Their ordinary normalized squared colors are distinguished by \(N_{\mathbb F_{64}/\mathbb F_8}(a-b)\) on child digits \(a,b\), as in the [preceding norm normalization](rare-distance-nonsplit-F8-proper-tiers-17.md).

No child can contain four equidistant points, and a child of three would be a diameter triangle. An additional diameter edge then must be in a different child and be disjoint from the triangle. Two disjoint diameter edges of a planar set cross properly, so this edge would have to cross all three sides, impossible. Because the diameter occurs on at least four pairs, there can be no child of three. All children therefore have weight one or two. Write \(d\) for the number of double sites, \(s=17-2d\) for the singleton sites. In this case \(4\le d=\mu_\Delta\le8\).

## 2. Common monochromatic incidence bound

Write \(h\) for the number of active root residues and \(m\) for the count of those containing a single actual root color (mono residues). For any doubled child let \(A,B\) be its two points. In a mono residue of squared color \(r^2\), every root neighbor of the child sees both points at that same radius; there can be at most two such neighbors. If there are two distinct points \(C,D\), they are the opposite equal-circle intersections and satisfy
\[
                 C D^2=4r^2-\Delta^2.
\]
Normalize the common root squared valuation to zero. Then both terms on the right have positive valuation, hence the nonzero gap \(C D\) is deeper too. So \(C,D\) lie in the same child (therefore another double), their gap equals \(\Delta\), and the mono squared radius in this case must be \(r^2=\Delta^2/2\). In particular a doubled site either has at most one singleton neighbor in a mono residue, or has one doubled neighbor and no other neighbor at that residue.

All such mono double-to-double adjacencies use the same actual color \(r^2=\Delta^2/2\), thus at most one mono residue. They match doubled sites disjointly: a double cannot see two other doubled sites all in that mono color. If there are \(p\) such matched pairs, they contribute \(4p\) edges and block \(2p\) doubled sites from giving singleton neighbors in that mono hue. The total number of mono double-to-singleton edges is therefore at most \(2dm-4p\). With the at most \(\binom{s}{2}\) mono singleton-to-singleton edges, this gives
\[
           \sum_{\lambda\ {\rm mono}} E_\lambda
              \le 2dm+\binom{17-2d}{2}.
\]
Each mono hue is frequent, so the left side is at least \(18m\). For \(m=4\) and \(d=4,\ldots,8\) the right side is \(68,61,58,59,64\), always below 72; increasing \(m\) cannot help since \(2d<18\). Thus there are at most three mono residues, implying \(h\le5\) because the seven frequent colors are partitioned among active residues and \(m\ge 2h-7\). For \(m=3\) the right side is \(60,51,46,45,48\), permitting only \(d=4\). Finally if \(m\ge1\), \(d\ge7\) is impossible (the right side is at most \(14m+3\) or \(16m\)).

## 3. Five active residues

For \(h=5\) the only allocation remaining has two double-color residues and three mono residues, and \(d=4,\ s=9\). At least four of the six pairs of doubled sites belong to a two-color residue, because the other pairs form a mono matching. Normalize one such pair to digits \(0,1\) by translation and multiplication, so its mixed norm residue is 1. These affine digit operations scale all norm residues by a common nonzero scalar. For the nine singleton sites, at least 30 of their \(\binom92=36\) pairs must be mono: the three mono hues require at least 54 total edges, and Section 2 bounds their total contribution involving any double by \(2\cdot4\cdot3=24\). Thus at most six singleton-to-singleton pairs have mixed residues.

The [standalone checker](verify_nonsplit_F8_diameter_only_deeper_17.js) tests all palettes of this type up to Frobenius, preserving normalized mixed residue 1. It tests every third and fourth double site compatible with the palette and the mono matching rule (in one hue only). It then enumerates each compatible set of nine singleton sites using the stated mono exceptions and at most six mixed singleton pairs. It also imposes the two-color common-neighbor cap eight against each double site (a fixed pair of distinct centers and two squared radii allows at most eight circle intersections), and the monotone upper edge-count test \(E_\lambda\le42\) for each mixed hue and \(E_\lambda\le24\) for each mono hue, because the seven frequent colors require 126 of the 132 root edges. These pruning conditions hold for every completion, with no absolute Euclidean placement assumed.

There are 20 palette representatives, 9,220 candidate third/fourth double pairs, 722 admissible double cores, a maximum of 24 singleton candidates for one such core, and 2,964 recursion nodes. No complete weighted board survives. No lower frequency test is needed after these constraints in this branch.

## 4. At most four active residues: exact unweighted support and extension test

There are \(17-d\ge9\) occupied child sites. Normalize any two of them to \(0,1\). For each size-\(h\) palette containing 1 up to Frobenius, enumerate **all** normalized nine-site subsets \(P\) containing \(0,1\), with every pairwise norm in the palette. The checker takes the binary span \(W\) of each such \(P\) and examines each possible extension digit in the full 64-element field, not just later recursion candidates: an extension is any \(x\notin P\) with \(N(x-y)\) in the palette for every \(y\in P\). This covers all larger supports containing the particular \(P\). The only possible pruning in the initial nine-site recursion is insufficient compatible remaining candidate count.

| Active residues | Palette reps | Max candidate pool beyond \(0,1\) | Recursion nodes | Nine-site supports |
|---:|---:|---:|---:|---:|
| 1 | 1 | 2 | 1 | 0 |
| 2 | 2 | 6 | 2 | 0 |
| 3 | 5 | 14 | 29 | 0 |
| 4 | 8 | 26 | 19,777 | 10,344 |

For \(h=4\), there are two types. In 48 cases \(W=\mathbb F_{64}\) and the exact extension test gives at most one extra site, so the whole support has size at most ten, i.e. \(d\ge7\). At least one of four active residues for seven colors is mono; this contradicts Section 2 for \(d\ge7\).

In the other 10,296 cases \(W\) is one of three binary four-dimensional subspaces, each of size 16, and the extension test proves **every compatible digit lies in \(W\)**. For each such \(W\) the verifier computes the full lists of \(w\in W\setminus\{0\}\) giving each root norm value. Their sizes are \(3,3,3,6\). Each size-three fiber is the nonzero part of a two-dimensional binary plane; the size-six fiber splits as the nonzero parts of two binary planes meeting only at zero. These are assertions on the actual finite lists, not a presumed structural equivalence of all 16-site sets.

## 5. The three norm planes cannot realize a four-residue palette

For each size-three fiber, its Cayley graph on \(W\) is four disjoint complete four-site graphs (cosets of its two-dimensional plane). If this residue were mono, a four-site clique could not be fully occupied (four equidistant points are impossible). Three occupied sites must all be singleton, since a doubled site in that clique would have neighbors at two different sites of the same mono hue, violating Section 2. With two occupied sites of weights \(u,v\in\{1,2\}\), their complete cross count \(uv\) is at most \(u+v\). Thus in any case the mono count is at most the physical population of its clique, at most 17 over the four cliques. So the residue cannot be mono frequent. Conversely, its weighted root count is at most \(\frac32\sum_x w_x^2\le\frac32(17+2d)\le49.5\) by \(2w_xw_y\le w_x^2+w_y^2\) on each edge of the 3-regular site graph. It cannot hold three frequent colors. Hence each size-three fiber holds exactly two of the seven colors, and the size-six fiber is mono.

The size-six fiber is the union of the nonzero vectors in two complementary binary planes of \(W\), so its Cayley graph is exactly the rook graph on a \(4\times4\) board, using one coordinate from each plane. These are finite *mono adjacency* rows and columns, not split metric axes.

In this rook graph the double sites' induced edges form a matching by Section 2. Let \(p_r,p_c\) count the matched pairs in a shared row and column, respectively. Each row or column contains at most two double sites. The total distinct rows and columns occupied by doubles are \(d-p_r\) and \(d-p_c\). The two double sites in a matched pair cannot have a singleton neighbor in this mono graph (already two common neighbors on the other doubled site); the other \(d-2(p_r+p_c)\) isolated doubles can have at most one singleton neighbor each. Thus the number of possible singleton sites is at most
\[
       (4-d+p_r)(4-d+p_c)+d-2(p_r+p_c).
\]
The product counts sites outside both all double rows and all double columns; every other singleton is adjacent to at least one isolated double. For \(d=4\), \(p_r+p_c\le2\) and the bound is at most four, fewer than nine. For \(d=5\) we require \(p_r,p_c\ge1\) and \(p_r+p_c\le2\), so the bound is one, fewer than seven. For \(d\ge6\), the row and column caps require \(p_r+p_c\ge2(d-4)>d/2\), already incompatible with a matching. This excludes all norm-plane supports.

Combining Sections 2–5, every diameter-only deeper board is impossible. The result is restricted to that deeper case, not a bound on the remaining digit arrangements with all eight colors at a single occupied valuation.

Replay with Node.js 18 or later, no packages or inputs:

    node verify_nonsplit_F8_diameter_only_deeper_17.js
