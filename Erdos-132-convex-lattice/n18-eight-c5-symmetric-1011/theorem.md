# Symmetric fully-whiskered pentagon: at most one additional site

Let H consist of two interlaced regular pentagons with a common center O, the first of radius1 and the second of radius

    r=2cos(pi/10)-1,

at the intervening angular positions. Equivalently, with zeta=exp(2pi*i/20),

    H_j=zeta^(2j) for even j,
    H_j=r*zeta^(2j) for odd j, 0<=j<=9.

**Theorem.** If a planar set S contains H and determines at most eight positive distances, then S is contained in H union{O}. In particular |S|<=11, so H cannot be the hull of an18-point eight-distance counterexample.

This is an extension obstruction, not a claim that the fully-whiskered C5 hull is impossible. H is realizable, strictly convex, and has exactly six positive distances. Its diameter is D=1+r=2cos(pi/10), attained by the five core diagonals and their five opposite leaves. Indeed r<1, and r>cos(pi/5) follows by writing c=cos(pi/10): r-cos(pi/5)=2c(1-c)>0. Thus the interlaced leaf sites are strict hull vertices.

## Application to fifteen exact hull words

`hull-words.json` contains precisely the fifteen six-rank words from the root's completed h10 C5 retry10-10. The checker verifies all45 pair ranks under R(j)=j+2 and sigma(j)=-j, and verifies the ten prescribed diameter edges.

Any rank-preserving permutation of a noncollinear realization extends to a plane isometry, by congruence of an anchor triangle and uniqueness from three distances. R has order5 and preserves convex order, so it is the72-degree rotation about O. The even and odd sites form concentric regular pentagons. Reflection sigma fixes hull sites0 and5. Since O lies inside the core pentagon, these fixed sites are on opposite rays. Normalize core radius1. The core diagonal0-4 has length2cos(pi/10), while diameter0-5 has length1+r, forcing the stated leaf radius. Thus every valid realization of these fifteen words is H up to similarity.

Eight additional, genuinely eight-rank chiral C5 words are NOT covered by this note.

## Finite saturation covering every possible additional point

The core pentagon contributes two length classes, the leaf pentagon two, and cross-pentagon pairs three by reflection/rotation. One cross class equals the core diameter, giving at most six positive classes. The modular check below shows these six are distinct. Denote their set by K.

Suppose Q is a new site of a set with at most eight distances. Among its distances to the first seven hull anchors, either at least three belong to K, or at least five lie among at most two new values, so three are equal. All triples of hull sites are noncollinear.

* In the first case, choose three anchors and their three assigned old squared lengths. There are C(7,3)*6^3=7560 assignments. Subtracting their distance equations determines Q uniquely.
* In the second case, Q is the circumcenter of one of the35 anchor triples.

These two lists cover Q without guessing either new distance.

## Exact modular certificate and lifting

All hull coordinates belong to the cyclotomic field Q(zeta). Reduce integral expressions modulo10061 with zeta mapped to6344, a primitive twentieth root. The checker verifies primality, primitive order, Phi20(zeta)=zeta^8-zeta^6+zeta^4-zeta^2+1=0, all35 nonzero anchor determinants, and injectivity of the six squared hull lengths together with0,1,r².

In complex-coordinate form write a candidate as(q,qbar), where qbar denotes its actual complex conjugate before specialization. Its squared distance to anchor(a,abar) is(q-a)(qbar-abar). Two differences of squared-distance equations form a nonsingular linear system for q,qbar. Every assigned-old candidate is tested against its first actual squared-distance equation and then against the necessary cardinality bound: its ten distance residues together with the six old residues have at most eight values. Every circumcenter is tested by the same cardinality bound.

Exactly245 assigned-old cases and8 circumcenter cases survive; their residue points are precisely the ten hull sites and O. A residue conclusion alone would not suffice, so the following lift is explicitly checked:

* Every surviving assigned-old case reduces to an existing hull site. Its three squared distances to the selected anchors are old lengths; injectivity of the old palette together with0 identifies the actual three assignments with those of that hull site. Three noncollinear anchors then force actual Q to equal that existing site.
* A surviving circumcenter reducing to a hull site has three equal distances there in the residue field. Those actual distances belong to K union{0}; injectivity makes them actually equal, so the actual circumcenter is the same hull site.
* A surviving circumcenter reducing to O has three equal anchor norms. Since1 and r² have distinct residues, all three anchors lie on the same actual pentagon circle, whose center is O.

Consequently a genuinely new Q can only be O. The center is itself admissible: its radii1,r are two new lengths, so H union{O} has exactly eight positive distances. The bound11 is therefore sharp for sets containing H.

Run `python3 check.py`; only the Python standard library is required. The certificate is a finite exact field sieve plus a geometric lift, with no floating-point tolerance and no rank-search rerun.
