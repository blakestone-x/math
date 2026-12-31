# Verification

The elementary support proof receives independent mathematical checks of the collapse of two supports sharing two labels, the singleton-XOR obstruction, the linear four-support case split by label multiplicity, and exact possible odd sums of a rank-four basis. No computation is required in this proof. The signed cyclic-four lift was also independently checked, including all optional signed Fano relations, nonzero residues and conversion to an even two-factor plus matching.

Supplementary exact finite certificates: the complete affine odd-coset support classification was checked independently twice. The author's V8 replay (3.9 s) enumerates all spanning subsets of the eight odd vectors and all admissible functional multiplicities, excludes lower rank and forbidden singleton-XOR triples, and verifies every remaining support family rainbow or a Fano template. Counts by number k=4 through 8 distinct supports:

| k | actual rank four | geometry excluded | rainbow | Fano |
|---|---:|---:|---:|---:|
| 4 | 36736 | 11144 | 25368 | 224 |
| 5 | 12208 | 3696 | 8344 | 168 |
| 6 | 2240 | 560 | 1624 | 56 |
| 7 | 232 | 0 | 224 | 8 |
| 8 | 28 | 0 | 28 | 0 |

One independent implementation reverses functional order, performs exact pivot rank and DSATUR conflict coloring, and explicitly checks Fano permutations; another independently exploits affine-group orbits and meet-in-the-middle enumeration. Both reproduced the classification; the original source was independently replayed. These are exact supplementary diagnostics, not proof dependencies or statistical inference. All counts represent row-space encodings, not isomorphism classes of graphs.

Prior: Fu–Luo–Tian–Ye v1, Houdrouge–Miraftab–Morin, Máčajová–Škoviera 2005 and projective/affine/abelian Fano-coloring work credited. Rolling 90-day and older equivalent-term and repository source-ID searches found no same binary rank-four signed lift. Priority remains provisional. No external peer review or formal proof-assistant certification.


The coordinating review independently checked the elementary basis classification and signed lift, replayed the author and both alternate exact implementations and matched their terminal counts, compiled the four-page manuscript twice, and visually inspected all pages.
