# Six distinct collinear anchor lengths: the normalized large configurations form a finite set

**Theorem (computer-assisted).** For a planar set with at least 17 points and at most eight distinct positive distances, suppose four collinear anchors with successive gaps proportional to 1:u:v have six distinct line lengths. The set of possible normalized pairs (u,v) is finite. Every such pair is algebraic and satisfies [Q(u,v):Q]≤25. This does not classify the possible isolated pairs, prove those pairs are realizable, or solve Erdős–Pach #132.

This strengthens the [single-polynomial locus](generic-six-line-distances.md). It uses only radius profiles at the anchors, not distances between other points.

## 1. Raw affine guards and the finite-intersection criterion

For A=(0,1,1+u,1+u+v), label the six old squared colors 1,u²,v²,(1+u)²,(u+v)²,(1+u+v)², and add two unknowns X,Y. All actually used colors can be padded to eight distinct positive colors. Every additional point gives a radius tuple (r₀,r₁,r₂,r₃) on these labels, with no label appearing on three anchors. Each tuple gives at most two distinct locations, because the radii to the first two anchors fix the horizontal coordinate and squared height. An actual set with 17 points thus requires at least seven distinct tuples at one palette.

Each tuple gives two affine rows in X,Y, as in the generic note. Let M consist of every square minor of any matrix using these rows and also the affine rows asserting that a single color is zero or that two are equal, with two variable columns and one augmented column. This is a finite family of polynomials. The column degrees are at most 1,1,3 respectively, so every nonzero raw minor has total degree at most five. These minors determine every relevant decision: variable and augmented ranks; whether a collection of tuples is compatible; and whether a compatible affine space forces a forbidden palette zero or equality. We do not impose order or positivity of unknown colors or heights, so the test safely overcounts.

Suppose an actual pair (u,v) lies on exactly one irreducible factor f, over Q, of the nonzero polynomials in M. For *every* raw minor, vanishing at that pair is then equivalent to being zero modulo f: a nonzero minor vanishing at the pair would otherwise have a different irreducible factor vanishing there. Consequently, all the relevant rank and feasibility tests at the pair agree with tests in the fraction field of Q[u,v]/(f), the generic field on that irreducible curve. A condition such as “the palette is not forced to contain zero or equal colors” transfers by the same rank tests: adjoining the forbidden equality row is already included in M. Conversely, if no factor vanishes, the generic rational function field applies, and the earlier exact test gives at most one tuple.

Below we show that every possible generic curve has at most six compatible radius tuples at one nondegenerate palette. Thus an actual pair must be a common zero of **at least two distinct irreducible factors of the raw minors**, not necessarily two of the explicitly enumerated event curves. This last distinction is essential: if two residual polynomials have gcd one, their common zeros can still be isolated, and this proof retains them. The distinct factors have no common complex component; otherwise their common absolutely irreducible component and its conjugates would give a common rational factor. Bézout bounds the number of affine common zeros of a factor pair by at most 5·5. The union over finitely many factor pairs is finite. Each point in a finite intersection defined over Q has algebraic coordinates; its Galois orbit also lies in that same intersection, so [Q(u,v):Q]≤25.

## 2. Complete event-curve enumeration

The checker keeps both profile rows for every tuple, with their polynomial entries. Write their variable determinant D and the Cramer numerators P,Q, so the rank-two palette is (P/D,Q/D).

- **Variable rank:** all irreducible factors of nonzero D are among u,v,u+1,u+v,u+v+1. They are positive for u,v>0. At rank one, every nonzero variable coefficient is up to sign 1, Aⱼ or Aⱼ−1. This follows by taking subset sums of 1,Aⱼ−1,−Aⱼ, the coefficients in each profile row. These are nonzero for all positive gaps, so rank one cannot drop to zero in this region either. Thus original profile variable ranks are constant throughout the region of interest.
- **Individual nongeneric profiles:** if variable rank is zero, generic consistency on an irreducible f requires f to divide both augmented constants; if variable rank is one and is generically inconsistent over Q(u,v), it requires f to divide both nonzero augmented 2×2 minors (using the nonzero one if the other is identically zero). Take irreducible factors of these gcds. If coprime equations happen to vanish simultaneously at a point, that point is an isolated branch retained by §1, not an event curve. Exactly eight rank-one profiles are already consistent over Q(u,v); each forces one of X,Y to be zero and is invalid everywhere in the positive domain.
- **Full-rank palette collisions:** 24 of the 576 rank-two profiles force zero or an equal palette color over Q(u,v), so their polynomial identities forbid them everywhere positive because D never vanishes. The other 552 give distinct generic palettes. For each unordered pair of origins, substitute the first palette into the second profile's two rows and clear D. At a generic collision curve the resulting two polynomials both vanish modulo f, so enumerate the irreducible factors of their gcd. If one residual is identically zero, use the other. These residuals are determinants, so can also be regarded as raw guards from §1. Palette degeneracies confined to a curve can make a full-rank origin *invalid*, never valid when it was identically invalid before.

The program verifies 664 irreducible individual/rank event factors. There are exactly 152,076 unordered origin pairs. As an optimization it can certify two residuals are coprime by specializing one variable modulo 65,521 with preservation of both degrees in the other variable. A positive-degree common factor in the remaining variable would then remain a common factor, since otherwise the product degree of a residual would fall. The tests use both directions before skipping a gcd, so a factor involving just one variable cannot be missed. All remaining gcds and factors are exact over the integers. The event union is 676 factors, 84 linear, 288 quadratic and 304 cubic. No symbolic order or geometric sign assumptions enter this enumeration.

## 3. Generic profile caps on all event curves

In the quotient by each irreducible event f, polynomial remainders give its generic equalities. Discard the five positive rank factors and all same-sign factors that cannot vanish for positive u,v. Also discard any f forcing a coincidence of two old colors. For every other f, there is no rank change of an original tuple, and the possible profile types are exactly the following.

1. Full-rank origins are grouped by equality of their fixed palettes. The collision factors from §2 give these groups by transitive closure. Any other generic profile on f is in the list of individual residuals attached to f. Thus the largest full-rank group's multiplicity plus the number of all attached profiles is a safe initial cap. This needs no quotient palette order or signed geometry.
2. If that cap reaches seven, count more precisely. Attached rank-zero profiles contribute a fixed number. Every attached rank-one profile gives an affine line in the two palette variables, and lines are identified by proportionality of all three coefficients modulo f. A line forcing palette zero or coincidence is discarded. Any palette with active rank-one profiles is either on one such line or the intersection of two nonparallel lines; this exhausts all rank-one-only possibilities. At an intersection check zero/equality and evaluate every such line. Finally take each full-rank palette group and count precisely the valid rank-one lines passing through it; that covers every simultaneous use of a full-rank origin.
3. All these generic tests use polynomial congruence, including the extra zero/equality tests. They do not introduce additional **event curves**: if any raw test changes at a special value on a surviving curve, the resulting exceptional point is already retained by the two-raw-factor rule in §1.

| Outcome | Number of irreducible event factors |
|---|---:|
| No positive-root pair by sign/rank check | 258 |
| Forces equality of two old colors | 5 |
| Initial cap at most six | 376 |
| Exact quotient cap equal to two | 26 |
| Exact quotient cap equal to three | 11 |
| Seven compatible tuples | 0 |

This proves the desired generic exclusions, hence the finite-intersection theorem by §1. It deliberately makes no claim eliminating the remaining isolated points.

## Replay

Use Python 3.11+ and SymPy 1.14. Run the four projection shards (may run in parallel) and the final quotient replay from the same directory:

    python verify_six_guard_curves.py 0 4
    python verify_six_guard_curves.py 1 4
    python verify_six_guard_curves.py 2 4
    python verify_six_guard_curves.py 3 4
    python verify_six_guard_curve_caps.py

Each shard emits its exact event-factor list and the profile/pair witnesses attached to every factor. The final program checks counts and all generic quotient cases.