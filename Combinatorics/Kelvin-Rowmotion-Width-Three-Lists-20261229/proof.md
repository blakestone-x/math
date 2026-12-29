# Width-three Young diagrams: constant-sized algebraic candidate lists and two infinite-family separations

**Status:** Internally independently audited mathematical research, 29 December 2026 UTC; not the full width-three conjecture, no external peer review or priority guarantee.

## Abstract
For width-three Ferrers posets, a prescribed global antichain polynomial determines at most twelve possible diagrams up to transposition, each reconstructed from a positive root of one of two explicit degree-six integer polynomials. We also give two infinite families with identical global antichain polynomials, and prove the empty-antichain rowmotion orbit polynomial separates each pair throughout both unbounded families. The latter proof uses a finite exact affine symbolic domain certificate for a compressed recurrence, not extrapolation from finite input sizes. Other candidate collisions remain unresolved.

**Source:** Tony Lee's [MathOverflow 519995, Dec 25 2026](https://mathoverflow.net/questions/519995/can-one-hear-the-shape-of-a-young-diagram-from-rowmotion) asks whether rowmotion orbit polynomials determine the diagram and specifically whether total+empty-orbit invariants suffice for width three. This manuscript gives a constant-sized candidate algorithm and a restricted separation theorem. The prior width-two theorem is [already proved in this repository](https://github.com/blakestone-x/math/tree/7e4382b3452d0dfad41a5c78d753480370ce632c/Combinatorics/Kelvin-Rowmotion-Width-Two-Reconstruction-20261229). Existing Ferrers and fence/rectangle rowmotion literature is credited there; basic antichain enumeration and elementary symbolic recurrence techniques are not claims of invention. Current targeted prior-art review found no matching degree-six inverse bound or exact empty-orbit formula for these particular families; priority remains provisional. The original broad source question remains open.

## 1. Bounded candidate theorem
Let F(z)=1+Nz+Kz²+Tz³ be the antichain polynomial of a width-three Young diagram, ordered coordinatewise, so T>0. There are at most twelve Young diagrams up to transpose with this exact polynomial, independently of N. All can be recovered by solving two explicit nonzero integer polynomials of degree six, with at most one diagram per positive integer root of each, and testing shape inequalities. This replaces a size-dependent diagram enumeration by a fixed-degree algebraic candidate list. As a result, proving width-three reconstruction from F and the empty-orbit polynomial E is equivalent to proving separation within these bounded lists; no assertion that such separation always holds is made.

## Classification and formulas
A width-three diagram cannot contain the staircase (4,3,2,1), since its antidiagonal consists of four mutually incomparable cells. Conversely any antichain of four, read in increasing row index and decreasing column index, forces inclusion of that staircase. If there are at most three rows or at most three columns, transpose as necessary and write λ=(a,b,c), a≥b≥c≥1; retain only width three (equivalently a≥3, b≥2). Otherwise, at least four rows and columns, and either row 2 has length at most 2 or row 3 length at most 1. In the former case transpose, yielding the latter. Thus λ=(a,b,1^c) with a≥b≥2,c≥2 and, in the actual four-or-more rows/columns classification, a≥4. Allowing smaller a gives redundant representatives but does not invalidate upper bounds, provided width-three check remains. The families may intersect after transposition; taking the union of transpose classes can only lower their combined count. Within either parametrization each triple uniquely determines a diagram.

Family I: three rows. N=a+b+c. Let Q=ab−b(b+1)/2, the two-antichains using rows 1 and 2. Choose upper column x greater than lower column y. Then
K=Q+c(N−c)−c(c+1).
T=Σ_{y=1}^b (a−y) min(c,y−1)
 = c[Q−a(c+1)/2+(c+1)(c+2)/6].
Indeed Σ min(c,y−1)=cb−c(c+1)/2 and Σ y min(c,y−1)=cb(b+1)/2−c(c+1)(c+2)/6, valid including b=c and c=1. This establishes all formulas by literal counting, with no dynamics assumption.

Regard the third-row length as indeterminate x. Set
D=3x(x+1);
A=6x[K−x(N−x)+x(x+1)]+x(x+1)(x+2)−6T;
B=(N−x)D−A.
The T identity gives a=A(c)/D(c), b=B(c)/D(c). Since c>0, division is legitimate. Substitute into K:
P_I(x)=2AB−B²−BD+2x(N−x)D²−2x(x+1)D²−2KD².
This is an integer polynomial, exactly degree six: leading terms D=3x²+…, A=13x³+…, B=−16x³+…, hence P_I leading coefficient −416−256−18−18=−708. The BD term has degree five; constant K term degree four. Thus at most six distinct real roots, let alone positive integer roots. Each valid positive integer root uniquely gives a,b by rational division. Require a,b integers with a≥b≥x, then verify coefficients; this recovers precisely all Family I candidates.

Family II: double-hook λ=(a,b,1^c). N=a+b+c. A pair using one tail cell and a cell of row 1 or 2 has upper column ≥2. A triple must use one tail cell and both first rows. Thus
K=Q+c(N−c−2);
T=c Σ_{y=2}^b(a−y)=c(Q−a+1).
This includes b=2 (then T=c(a−2)), a=b, and arbitrary c≥2. For width three, T>0 is mandatory. In particular c divides T. Set D=x, A=x[K−x(N−x−2)+1]−T, B=(N−x)D−A. Again a=A(c)/D(c), b=B(c)/D(c). The polynomial
P_II(x)=2AB−B²−BD+2x(N−x−2)D²−2KD²
vanishes at c. Leading terms A=x³+…, B=−x³+…, D=x; exact leading coefficient −3 at degree six from 2AB−B². No exceptional parameters kill this coefficient. Therefore at most six admissible positive roots c≥2, and at most six diagrams in this parametrization. Apply integrality and shape constraints, optionally canonicalize transpose pairs. This proves the twelve bound including all boundary overlaps.

## Infinite collisions of F alone
For any integer c≥2, set a=3c−1 and b either 2c−1 or 2c. Compare (a,b,c) and (a+1,b,c−1). Both are width-three Young diagrams (a≥b≥c, a≥5), with equal N and different shapes not transposes since both have precisely three rows, first row length >3. Their K difference (second minus first) is b−N+4c−1=3c−1−a=0. To compute T difference, start with T sum above and observe that changing a by +1 adds min(c−1,y−1) for each y while changing c by −1 subtracts a−y precisely for y≥c+1. Thus difference
=(c−1)b−c(c−1)/2−(b−c)a+[b(b+1)−c(c+1)]/2
=(b−2c)(b−(2c−1))/2 at a=3c−1, zero by construction. This is an exact infinite obstruction to using F alone. No collision of F+E is asserted.

## 2. Empty-orbit separation of two infinite families
For c≥2, w∈{0,1}, d∈{0,1}, write λ(w,d)=(3c−1+w,2c−1+d,c−w). For each fixed d, the two diagrams w=0 and w=1 have identical global antichain polynomials (proved in Section 1). Nonetheless their distinguished empty-orbit polynomials E always differ. Specifically for c≥5 their coefficient vectors (constant through cubic) are:
- (w,d)=(0,0): (1,7,12c−7,4c²−6c+1).
- (1,0): (1,8,12c−9,4c²−6c+2).
- (0,1): (1,7,12c−15,4c²−8c+7).
- (1,1): (1,6,12c−13,4c²−8c+6).
Hence singleton coefficient alone separates these two global-collision families. For c=2,3,4 explicit table below also gives unequal singleton coefficients.

## Exact recurrence and certified event reduction
Use ideal row lengths (i,j,l), with a≥i≥j≥l≥0 and j≤b,l≤z, where (a,b,z)=λ. The next ideal under rowmotion has row lengths (max(p,q,r),max(q,r),r), where p=i+1 if i<a else 0; q=j+1 if j<b and i>j else 0; r=l+1 if l<z and j>l else 0. This follows because minimal elements of the complementary ideal are exactly the listed candidates: row 1 can extend whenever not full, row 2 can extend when row 1 strictly exceeds it, row 3 likewise. The number of maximal elements of an ideal is [i>j]+[j>l]+[l>0]; its antichain representation has that size. Starting at (0,0,0), the orbit ends upon first return to zero. Rowmotion is a permutation on ideals.

Whenever i>j>l, let m=min(a−i,b−j,z−l). For m>0 the next m ordinary steps increase all three coordinates by 1. An event step may thus jump to (i+m,j+m,l+m), recording the current histogram contribution and m−1 additional contributions of size 3 (since gaps remain strict and l becomes positive). Otherwise use exactly one ordinary recurrence step. This compression is algebraically exact.

For c≥10 certify paths as prefix, loop, suffix. All states at anchors have l=0. Write H(t)=(c+3,t,0) for d=0 and H(t)=(c+2,t,0) for d=1. The prefix goes from zero, inclusive, to the given start anchor, exclusive. A block starts at H(t), inclusive, and ends at H(t+dir), exclusive. A suffix runs from the terminal anchor, inclusive, to zero, exclusive.
- d=0, both w: initial anchor H(5), blocks t=5,…,c−2 with dir=+1, terminal H(c−1). 
- d=1,w=0: initial H(c−1), blocks t=c−1,…,5 with dir=−1, terminal H(4).
- d=1,w=1: initial H(c), blocks t=c,…,4 with dir=−1, terminal H(3).

The symbolic verification gives the following histogram contributions. Prefix and suffix counts include exactly the start state, not destination state. Every block has exactly the same histogram (0,0,12,4c−9), with no singleton or empty. The table lists the number of compressed events, not ordinary steps.
w,d | prefix histogram | suffix histogram | prefix events | loop events at lowest / interior / highest t | suffix events
0,0 | (1,5,39,16c−31) | (0,2,26,11c−22) | 63 | 17/18/17 | 40
1,0 | (1,6,37,16c−30) | (0,2,26,11c−22) | 62 | 18/18/18 | 40
0,1 | (1,3,21,9c−17) | (0,4,24,12c−21) | 35 | 17/18/17 | 40
1,1 | (1,2,11,5c−9) | (0,4,12,8c−12) | 19 | 16/18/17 | 24

For the lowest-t block in (1,1), verifier returns last coefficient 4c−t−5; domain t=4 makes it 4c−9. In all other blocks equality is literal coefficientwise. The number of blocks is c−6 for d=0, c−5 for (0,1), and c−3 for (1,1). Summing gives exactly the four stated formulas. All paths have verified admissible ideal states, and every event state has i>0 except the initial zero. Strict incremental jumps cannot encounter zero. Thus concatenation gives the entire empty orbit without earlier return.

## Why the symbolic check establishes an infinite theorem
All states, distances, and histograms are maintained as integer affine forms f(c,t)=f_c c+f_t t+f_0. Domains are integer c≥10 and affine lower/upper bounds L(c)≤t≤U(c). Each comparison is certified by two endpoint rays: f≥0 over the domain holds if f(10,L(10)) and f(10,U(10)) are nonnegative and both endpoint slopes f_c+f_t L' and f_c+f_t U' are nonnegative. This is sufficient because along a fixed c every t is between endpoints, and along c each endpoint value is affine. Strict integer comparison is f−1≥0. Every branch (strict comparison and min/max selection) must satisfy a uniform certificate, otherwise the verifier throws and no proof is returned. Domain splitting into lower endpoint, interior, upper endpoint handles ties at loop boundaries. For c≥10 all displayed ranges are nonempty. Constant prefix/suffix use t=0, and symbolic loop runs just once on each of three domains. The code executes fewer than 160 compressed events per shape type, independent of c. This is symbolic exact arithmetic, not numerical interpolation or empirical extrapolation. The included exact symbolic-certificate.js was executed and returned the table above without any exception.

### Small parameter check
Direct literal recurrence below computed the following exact vectors for c=2…9. In order w,d=(0,0),(1,0),(0,1),(1,1):
2: (1,6,10,5), (1,3,8,3), (1,7,9,7), (1,6,11,6)
3: (1,7,29,19), (1,8,27,20), (1,3,10,10), (1,6,23,18)
4: (1,3,20,21), (1,8,39,42), (1,7,33,39), (1,6,35,38)
5: (1,7,53,71), (1,8,51,72), (1,7,45,67), (1,6,47,66)
6: (1,7,65,109), (1,8,63,110), (1,7,57,103), (1,6,59,102)
7: (1,7,77,155), (1,8,75,156), (1,7,69,147), (1,6,71,146)
8: (1,7,89,209), (1,8,87,210), (1,7,81,199), (1,6,83,198)
9: (1,7,101,271), (1,8,99,272), (1,7,93,259), (1,6,95,258)

The supplied `symbolic-certificate.js` reproduces the unbounded prefix, block and suffix certificates and literal small-case tables; actual execution is in `symbolic-output.txt`.

## 3. Verification record
Two independent cold referees re-derived the classification, pair/triple counting, leading degree-six coefficients and all boundary/transpose cases. Author checked 10,074 family parameter triples. One direct independent cell enumeration recovered all 970 canonical width3 diagrams through N=24, max observed list2, checked 198 infinite-family pairs. The second enumerated all 9,295 partitions through N=25 (1,119 width3 canonical diagrams, 1,098 global F buckets, 21 collision buckets), recovered exact buckets by roots of both polynomials, then performed a separate BigInt scan through N=200 (846,024 canonical width3 diagrams, 456 F collision buckets, max observed list size3, zero polynomial failures and 1,998 collision-family checks). These are finite corroboration, not proof of a stronger bound than12. Two independent cold audits verify the affine certificate's logic, recurrence compression, path completion, and finite endpoints. The first reproduced the source and ran 64 direct mask instances (43,976 states); the second independently certified 44,196 affine endpoint checks, direct generic cell-poset checks on 44 shapes/11,876 states, and 784 ordinary recurrence cases through c=200 (43,389,304 states). All agreed. These finite corroborations are not the proof of the infinite parameter range. The included `verify-list.mjs` checks exact bucket recovery across 2,713 partitions, 504 canonical width3 diagrams, 492 global polynomial buckets and 198 explicit collision pairs. Actual output `verification-list.json`. `symbolic-certificate.js` verifies its affine comparisons over the whole c≥10 domain; `symbolic-output.txt` was reproduced exactly by the director's runtime.

## 4. Limits
The constant-sized list does not imply that E separates every candidate. The two infinite global F collision families are separated via singleton coefficient, but other concrete collisions exist, e.g. (10,8,6) vs (10,9,5), and (19,16,13) vs (20,14,14). Their presence is why this is not a full width3 reconstruction theorem. A global diophantine classification or independently sufficient E invariant is still necessary.
