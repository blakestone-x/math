# Two rare distances at original planar orders 7 through 13 (3056)

**Theorem.** Let S be any set of n distinct points in the Euclidean plane, where 7 ≤ n ≤ 13. Then at least two distinct realized positive lengths each occur on at most n unordered pairs of S.

This is a synthesis/reproduction of previous small-order reasoning and explicit multiplicity counts on previously classified few-distance sets. Marchetto [5] already treated every order here, marking 11 and 12 conditional on Wei’s classification; our input for that census is the independent classification in [3]. No novelty, priority, or all-orders result is claimed. The cases 11–13 below use a computer-assisted classification.

## 1. A bound on the number of distance classes in a failure

By the classical diameter-pair bound (also discussed in Section 1 of [1]), the greatest realized length occurs on at most n pairs. If there were fewer than two rare lengths, the diameter would therefore be the sole rare length. If S determines d distinct positive lengths then at least 1+(d−1)(n+1) pairs are required. Comparison to n(n−1)/2 gives the upper bounds 3,4,4,5,5,6,6 for d at n=7,8,9,10,11,12,13, respectively. This counts all unordered pairs of the original set.

## 2. Orders 7 to 10, by the Erdős–Fishburn classifications

Theorem 1 of [1] gives g(2)=5, g(3)=7 and g(4)=9 and classifies original 7-point three-distance sets and original 9-point four-distance sets. The 7-point sets are the regular heptagon, with profile (7,7,7), and the regular hexagon with its center, with profile (12,6,3): six hexagon sides and six radii coincide, with six step-two chords and three diameters. That exhausts order 7 under the bound above.

For order 9 the theorem gives at most four similarity classes. Explicitly exhibit the following four classes; the different multiplicity profiles prove they are nonsimilar, so no matching of drawings is required. The regular nonagon gives (9,9,9,9). In the triangular lattice, use coordinates (a,b) representing (a+b/2,√3 b/2). For
```
T1 = {(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(1,1),(-1,2)}
T2 = {(0,0),(1,0),(0,1),(-1,1),(1,-1),(1,1),(-1,0),(2,-1),(0,2)}
```
the four squared labels 1,3,4,7 occur respectively (16,9,7,4) and (15,9,6,6) times, using a²+ab+b² on differences. Finally, with ω = exp(2πi/3), take aω^j for a in {1,1+√3,−2−√3} and j=0,1,2. Within a fixed signed radius a the squared length is 3a², occurring three times. Between different a,b the squared lengths (a−b)² and a²+ab+b² occur three and six times. This gives squared labels 3, 6+3√3, 12+6√3, 21+12√3 with respective multiplicities (6,18,6,6). Every class has two rare lengths; each nonregular class has a multiplicity ≥15.

For n=8,10, the bounds from [1] force d=n/2. The pair count is then exact: the original diameter is unique and each remaining length has multiplicity n+1. Delete one endpoint of the diameter **only as a classification device**: each other length persists since at most n−1 pairs disappear. The resulting set is classified at order 7 or 9 as above. It cannot be nonregular: its multiplicity ≥12 or ≥15, respectively, is already larger than the corresponding original n+1. It remains to rule out a regular odd polygon restored by one point p, with each prior length occurring on exactly two pairs to p and one additional diameter pair. This would be a regular (2t+1)-gon with t=3 or 4. Normalize its circumcircle to the unit circle. The point p is not the center, because the center sees all vertices at one distance, not the given repeated pairs and a unique diameter. Equal-distance paired vertices are exchanged by reflection in the line from the center to p. Thus the singleton vertex lies on this line (alternatively, the sum of the vertices is zero). Rotate it to (1,0) and write p=(x,0). Let c_j=cos(2πj/(2t+1)) for 1≤j≤t. There is equality of unordered sets
```
{x²+1−2x c_j : 1≤j≤t} = {2−2c_j : 1≤j≤t}.
```
The range lengths force |x|=1. Their sums using Σc_j=−1/2 then give t(x²+1)+x=2t+1, hence x=1, making p an existing site. This is impossible. This same small-order route and the nine-point examples are given in [2], Section 4; we reproduce their calculations here. No claim on a point-deleted subset is used as a substitute for the original multiplicity claim.

## 3. Orders 11, 12 and 13 via the exact real-plane census

[3], Proposition 6 and Theorem 28, give the complete classification over the real Euclidean plane up to similarity, not merely over a lattice or among extensions of a nominated shape. Use the immutable author code/data [4]. For 11 points at most five distances there are 4 classes; for 12 at most six there are 1 with five and 14 with six; for 13 at most six there are 3 with six. There are no smaller palettes at these orders in this classification. The additional 64 eleven-point six-distance classes are not needed, since the original pair count rules them out in a failure. None of these counts is inferred solely from g(5) or g(6).

Replay the authors' complete 282-core extension on the immutable inputs, then count pairs anew, using exact squared lengths in each number field rather than approximating coordinates or grouping near values. Count each unordered pair once. Deduplicate by the authors’ similarity key for each real embedding; check that any repeated key has the same multiplicity profile. The four relevant eleven-point profiles are (2,9,10,13,21), (3,10,10,12,20), (3,10,12,12,18), and (11,11,11,11,11). All fifteen twelve-point classes have at least three rare lengths; the full profiles are in the replay. The three thirteen-point profiles are (3,6,12,15,18,24), (6,12,12,12,12,24), (13,13,13,13,13,13). As a redundant check, the same recount for all 19 ten-point classes of Proposition 6 with at most five lengths gives at least two rare lengths per class. A shorter independent check for the twelve-point six-distance branch uses the same eleven-point classification: a six-distance failure has a unique diameter and five classes of size 13. Delete one diameter endpoint. Every surviving distance still occurs, the three nonregular eleven-point models have a class larger than 13, and the remaining regular 11-gon cannot be extended by the argument in §2 (with t=5). The single twelve-point five-distance model is already checked by the exact replay. Similarity preserves multiplicities and squares preserve equality of positive lengths. These checks exhaust every palette that could occur in an original failure at n=7 through 13.

[1] Paul Erdős and Peter C. Fishburn, *Maximum planar sets that determine k distances*, Discrete Mathematics 160 (1996), 115–125, [publisher DOI](https://doi.org/10.1016/0012-365X(95)00153-N), [full text](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Erdos2.pdf).
[2] [Independent investigation of Erdős Problem 132: large distance graphs and convex extension](https://erdosproblems.ai/wiki/research/erdos_132/independent/large_distance_graph_and_convex_extension), §4. This is attribution of the small-order deduction, not a replacement for primary classification [1].
[3] Alon Amit and Claude (Anthropic), *The largest planar seven-distance sets*, [Hexagon 2610.00534v3](https://hexagonmath.org/pdf/2610.00534v3), Proposition 6 and Theorem 28 (p. 17 for the latter); the paper credits Szöllősi–Östergård, Wei and Shinohara for earlier portions of those classifications.
[4] [Exact g7-v3 author commit](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances); the five SHA-256 pins are checked by the companion verifier before module loading.

[5] Juan Patricio Marchetto, July 2026, [Erdős–Pach rich-but-not-too-rich distances, exact prior version](https://github.com/JuanMarchetto/erdos-132-note/blob/1bf0d9f870eaab3034899cdedfd33354b559abac/paper/note.tex), SHA-256 b89af43fc2f7d0af18f62cc1957dc63213da8a7b951644ab0cc51b162e094b40 (prior attribution only).

Reproduction (Python 3.10+ with SymPy 1.14 and network access for the five immutable files):
```sh
sha256sum -c 3056.sha256
set -o pipefail
python3 -IB verify.py | sed -E 's/extended in [0-9]+ s/extended/' | diff -u replay.txt -
```
The elapsed time alone is normalized. The checker replays the published core extension and verifies exact multiplicities; it does not independently rebuild the full candidate classification or polynomial rejection certificates from scratch.
