# One antipodal support family for every pair in a planar set

Let S be a finite noncollinear Euclidean planar point set and h the number of extreme vertices of conv(S); 'nonextreme' includes points on hull edges that are not vertices. There is a single family K of at most h unordered hull-vertex pairs, any two crossing or sharing an endpoint, with the following property for **every** ordered pair of distinct sites (X,Y). There is an oriented pair (A,B) supported on K such that

* either A=Y or |XA|>|XY|;
* either B=X or |YB|>|XY|;
* either (A,B)=(Y,X) or |AB|>|XY|.

Witnesses for opposite site directions are reversed. In particular a diameter must be its own witness and belongs to K. For two nonextreme sites neither endpoint coincidence can occur.

## Proof

For unit vector u=(Y-X)/|Y-X| let v be its positive quarter-turn. Let A lexicographically maximize the pair of scalar projections (⟨u,p⟩,⟨v,p⟩) on S and B lexicographically minimize the same pair. They are unique extreme hull vertices: the support face for u is a vertex or closed segment, and transverse tie breaking selects one of its endpoints. Replacing u by −u swaps the two lexicographic extrema. Write L=|XY|. From ⟨u,A-X⟩≥⟨u,Y-X⟩=L and the equality condition for Euclidean projection, |AX|>L unless A=Y. The analogous statement for B follows by reversal. Finally ⟨u,A-B⟩≥L. If this width is >L we are done. If it equals L, Y is in the maximum face and X is in the minimum face, hence
⟨v,A⟩≥⟨v,Y⟩=⟨v,X⟩≥⟨v,B⟩.
For |AB|=L the transverse difference must be zero. Then both inequalities are equalities; uniqueness of the two lexicographic extrema gives A=Y and B=X. This proves all three comparisons, including either-endpoint coincidences and width ties. The statement is purely necessary, not a realization criterion.

For every direction, the lexicographic choice equals the maximizing/minimizing choice at angles just after that direction in the positive sense. Apart from the at most h outward edge-normal directions modulo π, the selected unordered pair is constant on each open interval between successive events. At each event the pair is the one immediately after it, so K formed by these support pairs has at most h members. For two different unoriented axes, choose a common sufficiently small positive angle to perturb both axes; this realizes the lexicographic choices strictly, including when faces were tied, and preserves the alternating cyclic order of the four directed normals u,w,−u,−w (up to reversal). The maximizing hull vertices proceed in weak counterclockwise order as the normal rotates: they are successive vertices in the convex polygon's edge-normal fan. Thus the four chosen vertices alternate in their two prescribed pairs, or an endpoint repeats. The chords cross or share a vertex. Parallel axes give the same unordered pair by consistency. This proves the result.

## Marking implications

At the second-largest length d, if a hull chord XY is not itself selected in K, a diameter AB in K must host it with A=Y or XA a diameter, and B=X or YB a diameter. In particular every d chord with no incident diameters at its endpoints lies in K. A third-largest pair t similarly requires itself when a hull chord, or a longer host in K of length D or d satisfying the endpoint comparisons. For a t spoke XH from a nonextreme point, the maximizing vertex must be H or a hull d-neighbor of X, while the minimizer must be a hull D- or d-neighbor of H. For mutually nonextreme XY at t, the endpoints come from the respective hull d-neighbors, and the host has rank D or d. These all refer to the same K; selecting an unrelated thrackle separately for each chord is only a relaxation.

For h=14 one can avoid importing any structural classification: enumerate every inclusion-maximal clique of the graph on the 91 hull chords, with two chords adjacent iff they cross or share an endpoint. Every K extends to one of the 8,178 maximal cliques; this is a finite combinatorial superset of all potential hull templates. The supplied checker exhausts these via Bron–Kerbosch and independently reproduces exactly the same clique list via odd star cycles with their gap leaves, by direct bitset comparison. Across the 4,482 dihedral nine-diameter forest types the number of maximal templates containing any one type is at most 32. These template counts alone do not exclude any diameter forest.

The supporting-line sweep is the classical rotating-calipers construction ([Toussaint, 1983](https://cgm.cs.mcgill.ca/~godfried/publications/calipers.pdf), crediting [Shamos](https://euro.ecom.cmu.edu/people/faculty/mshamos/1978ShamosThesis.pdf)). The claim here concerns the simultaneous strict distance comparisons for this consistently selected subfamily, not all potentially antipodal pairs and not priority for the sweep. Run `node verify-h14-templates.cjs` for the finite template counts in `replay.txt`.
