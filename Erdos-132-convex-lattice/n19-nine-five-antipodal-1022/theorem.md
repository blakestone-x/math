# Sharp eleven-point bound for the circle-ten stabilizer-two sector

**Theorem.** Let T be a finite planar set with at most nine positive distances. Suppose it contains ten points S on a circle and the additive stabilizer of the angular difference set S−S has order exactly two. Then |T|≤11. This is sharp. In the progression branch below, every extra site must be the circle center; that center is allowed exactly when the quotient progression step has order twelve. The finite exceptional branch allows no extra site.

In particular this closes the order-two-stabilizer sector of the nineteen-point circle-ten case. It makes no assertion about the remaining trivial-stabilizer sector, nor about centrally symmetric cores with larger difference stabilizer. All computations are exact classical certificates, not Lean proofs.

## Reduction to five quotient angles

Normalize the circle radius to one and view its angular coordinates in R/Z. Nine chord lengths imply |S−S|≤19. If H is the difference stabilizer of order two, the difference set is a union of two-point cosets and so has size at most18. Kneser's inequality gives 2|S+H|−2≤18. Since |S|=10, equality follows and S+H=S: the ten sites are five antipodal pairs. The quotient A=S/H has five points, its difference set has cardinality nine, and that difference set is aperiodic because H was the full stabilizer. Consequently the ten-site core already determines nine positive lengths, leaving no new length for any addition.

## Five-angle classification

**Lemma.** Let A be five distinct elements of R/Z. Suppose D=A−A has cardinality nine and trivial translation stabilizer. Then either:

1. A is a five-term arithmetic progression, whose step has order at least ten or infinite order; or
2. A is contained in a coset of the order-ten subgroup H, and D=H\{1/2}. After translation A chooses exactly one member of each antipodal pair of H.

This is a scoped application of Kemperman's structure theorem, not a new general inverse theorem. Source: Vsevolod F. Lev, *Critical pairs in abelian groups and Kemperman's structure theorem*, arXiv:math/0508179v2, Section3, TheoremC and the four elementary-pair definitions on printed pages6–7: https://arxiv.org/pdf/math/0508179 .

## Derivation

Apply TheoremC to (A,−A). Its hypotheses hold because |A−A|=|A|+|−A|−1 and the sumset is aperiodic. The theorem decomposes each summand into an elementary residual subset in one coset of a nonzero subgroup K, with the complement a union of full K-cosets. The four elementary types are: a singleton factor; common-step progressions; two complementary subgroup pieces sharing one boundary element; or two disjoint complementary subgroup pieces. The last two have sumsets respectively a whole subgroup coset or a subgroup coset with one point removed.

First show that the original pair must itself be elementary. Otherwise take its TheoremC decomposition A0⊂A, B0⊂−A. If A\A0 is empty, then A lies in one K-coset, and so does −A. Since B0 is nonempty, its complement inside −A cannot contain a full K-coset disjoint from B0. Thus B0=−A also, and (A,−A) was elementary after all. Likewise if B\B0 is empty. Consequently, in a non-elementary decomposition both complements are nonempty. As A0 is nonempty and |A|=5, K is finite and 2≤|K|≤4.

The circle group has exactly one element of order two, namely η=1/2. The symmetric set D contains0 and has odd cardinality. Its other elements occur in opposite pairs; therefore η cannot belong to D. A full coset of an even-order circle subgroup inside A would put η in D. Thus |K| cannot be2 or4.

If |K|=3, A consists of one complete K-coset and exactly two points in a second K-coset. Internal differences supply all of K; cross differences supply the complete cosets g+K and −g+K, regardless of the two points chosen. Hence D=K∪(g+K)∪(−g+K), with possible coincident cosets. It is K-periodic, contradicting the assumed trivial stabilizer. This eliminates every non-elementary decomposition.

Now examine the elementary types. TypeI is impossible because both sets have size5. TypeII gives the progression alternative; order nine would make D the full order-nine subgroup, so the step has order at least ten or infinite order. TypeIII makes D a subgroup coset of cardinality nine, again periodic. In TypeIV the subgroup has order |A|+|−A|=10, and D is a coset with one point omitted. Since0∈D the coset is the subgroup itself. Since D=−D and0∈D, the missing point is the unique nonzero self-inverse pointη. Thus D=H\{η}. No two points of A can be antipodal in H; five points in ten positions must choose one from each of the five opposite pairs.

## Geometric lift and finite exception

For the ten-site core above, its quotient A has the preceding properties. A progression quotient lifts to the ten points ±exp(ikθ), k=0,…,4. The order-ten exceptional quotient lifts to a subset of a regular20-gon: choose one from each quotient opposite pair and then take both actual antipodes.

The 32 binary transversals of the five quotient pairs include two whose differences have only five elements. The other30 give D=Z10\{5}; under geometric translations/reflections they have exactly three shapes, represented by quotient index sets

    (0,1,2,3,4), (0,1,2,4,8), (0,1,3,4,7).

`grid20.py` checks all transversals, forms their exact dihedral representatives, and uses an order20 root modulo1021. Each core has nine nonzero old squared lengths, exhausting the nine-distance palette. Any extra site has three old distances to a fixed noncollinear anchor triple. Their differences determine its coordinates over the cyclotomic field. The determinant and spectrum are checked nonzero/injective modulo the prime. All729 assignments per shape are tested against all ten anchor distances; none survives. Hence these exceptional cores have no extra site at all within nine distances. The entire check is independently repeated at prime2081, with the same three empty candidate sets.

## Exact antipodal-progression saturation

In the progression alternative, write the physical core as ±exp(ikθ), 0≤k≤4. The quotient step δ=θ/π has order at least ten or infinite order. Choose its representative 0<θ<π and set t=tan(θ/2); this parameter covers every such core, including progression words that wrap around the circle. No semicircle hypothesis is used.

The script `verify.py` works over Q[t]. Set E=1+t² and form the real and imaginary parts of (1−t²+2it)^k, multiplied by E^(4−k). Their five positives and five negatives form the core on the circle of squared radius E^8. Its nine old squared distances are generated directly. The open admissible phases are exactly those where all ten core points remain distinct and all nine old values remain distinct/nonzero; every core in this progression branch meets these conditions. The script removes only inadmissible palette collisions or covered center/circle roots, not any unexamined angle interval.

Use the first three consecutive positive anchors, which are noncollinear because they are three distinct circle sites. Every extra Q has an old distance to each of them. Subtracting the three squared equations gives Q=(X/d,Y/d), with polynomial X,Y,d after common-factor cancellation. All9³=729 old assignments are enumerated. The initial polynomial is the first assigned squared equation. Subsequent constraints are, for each remaining core site P,

    ∏_(L old) (|Q−P|²−L)=0,

with denominators cleared. All root calculations use exact gcds in Q[t]. Factors forcing E=0, an anchor denominator=0, zero old lengths, or old collisions are discarded as invalid. Factors forcing Q onto the original circle or to its center are recorded as covered. If an initial equation vanishes identically, the roots of the first nonzero product constraint are handled as the union of its factor root sets, and each is intersected with all remaining product constraints. Thus generic branches are not silently lost. There are no budgets, approximate roots, or unverified specialization steps.

The asserted complete counts are729 assignments:21 circle/center identities,100 initial exclusions,608 compatibility-processed branches, and zero remaining off-circle/noncenter roots. Therefore every actual extra point lies on the original circle or is its center.

## No further circle sites and exact equality case

Translate the quotient progression to A={0,d,2d,3d,4d}. Its difference set is D={kd:−4≤k≤4}. Any possible new circle quotient x has x−A⊂D; since0∈A it has x=kd for some−4≤k≤4. If0≤k≤4 it is an existing quotient position, and both antipodal lifts are already core sites. If−4≤k≤−1, choose i=k+5, which belongs to{1,2,3,4}. Then x−id=−5d is not in D: equality with jd for−4≤j≤4 would give a nonzero step multiple between1 and9 equal to0, contradicting the order bound. Hence there are no additional circle sites. Only the unique center can be added, proving |T|≤11.

The radius is among the nine old lengths precisely when cos(kθ)=±1/2 for some1≤k≤4. This forces3kδ to be integral. Since the order of δ is at least ten, it must equal twelve. Conversely order twelve makes k=4 satisfy the condition. Thus the eleven-point equality case occurs precisely for the antipodal progression whose quotient step has order twelve, together with the center, up to the permitted rotations/reflections of the core. For example take regular24-gon vertices with indices0,1,2,3,4,12,13,14,15,16 and append the center. Its nine chord lengths already include the radius, so it has exactly nine distances and the required order-two difference stabilizer.

## Portable files and replay

Six files: `theorem.md`, `verify.py`, `replay.txt`, `grid20.py`, `grid1021.txt`, `grid2081.txt`.

    python verify.py
    python grid20.py 1021
    python grid20.py 2081

The symbolic checker uses SymPy; optional python-flint accelerates exact arithmetic. The grid checker uses only the Python standard library. Both generate all inputs internally. The finite-grid proof uses nonzero old palette residues at every site, so an actual new point reducing to an existing vertex is automatically rejected by its nonzero old distance to that vertex. No general residue-injectivity assumption is made. The Kemperman theorem is the only non-elementary classification input; its precise primary source and all five-point deductions are stated above.
