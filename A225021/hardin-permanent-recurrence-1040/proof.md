# A225021: an exact sector certificate for the empirical recurrence

## Result and attribution

Hardin's empirical order30 recurrence in [OEIS A225021](https://oeis.org/A225021) is valid for every n>=31. This is the natural domain using its offset1 initial values. The recurrence is a(n)=sum_(j=1)^30 C_j a(n−j), with coefficients, in order,

    18,−50,−745,4314,9186,−105283,25054,1280251,−1742965,−8687898,
    19526759,32128538,−112791204,−46192053,383508114,−96539514,
    −782622789,556582824,907171190,−1065928104,−465301022,1019495948,
    −75774692,−460095348,170353464,64111672,−41996720,2265472,
    1450752,−135168.

This proves the printed empirical formula rather than proposing a new recurrence. The sequence/formula are credited to R. H. Hardin, April24,2013. It is a classical computer-assisted proof using a finite exact certificate, not Lean. No minimal-order claim is made.

The canonical page was checked December11,2026; it still calls the formula empirical, and links Hardin's data table but no proof. Searches by A-number and proof, and searches of main in blakestone-x/math and lefttosolve2/open-math-agents, found no earlier proof. This is a bounded provenance search, not a universal novelty guarantee. Related transfer techniques are standard.

## Model and the important convention

We count ordered (n+1)-by-3 arrays with entries0,1,2 whose **contiguous** 2x2 blocks all have the same permanent. Thus the requirement is global equality across every such block, not merely equality within each pair of rows. The permanent of [[a,b],[c,d]] is ad+bc. No wraparound or symmetry quotient is used. The phrase 'each2x2 permanent' in the primary definition is interpreted as contiguous blocks, as confirmed by its first term253 and subsequent listed values; arbitrary row/column minors are not the objects here.

The common permanent t is an integer between0 and8. In every array with at least two rows there is at least one2x2 block, so t is uniquely determined. Therefore the nine sectors t=0,...,8 are disjoint and exhaustive. Sector7 happens to be empty, but retaining it causes no issue.

## Transfer construction

List the27 rows r in {0,1,2}³ lexicographically. For each t define a27-by-27 integer matrix M_t with

    (M_t)_(b,a)=1 if a_0 b_1+a_1 b_0=t=a_1 b_2+a_2 b_1,
               0 otherwise.

Here a is the old row and b the appended row. Let v_(t,0) be the all-ones vector and v_(t,n)=M_t^n v_(t,0). Induction on n shows its b-coordinate counts exactly the sector-t arrays with n+1 rows and final row b: the new two blocks have permanent t precisely when the matrix entry is1, and all old blocks remain unchanged. Thus, for n>=1,

    a(n)=sum_(t=0)^8 1^T v_(t,n).                    (1)

At n=0 the sector interpretation duplicates single rows; no use is made of a canonical a(0). We introduce v_(t,0) only as a transfer initial vector. All recurrence terms in the claimed range n>=31 have indices>=1.

## Exact certificate and proof of the infinite conclusion

Using the coefficient vector C above, the attached checker establishes the following nine vector identities:

    v_(t,31) − sum_(j=1)^30 C_j v_(t,31−j) = 0 in Z^27,
    for each t=0,...,8.                              (2)

These are243 individual integer equalities, computed directly from the definition of M_t, without numerical approximations or a guessed characteristic polynomial.

For n>=31 multiply (2) by M_t^(n−31). Since v_(t,k)=M_t^k v_(t,0), the result is

    v_(t,n) − sum_(j=1)^30 C_j v_(t,n−j)=0.

Applying1^T and summing sectors proves the claimed recurrence through (1), for every n>=31. This is why the finite certificate proves infinitely many indices: it is an identity of complete state vectors propagated by the same linear operator. Matching a finite scalar prefix alone would not establish this.

## Reproduction and controls

Run `python check.py`, with Python3 and its standard library only. It verifies (2), checks every one of the17 published initial terms, and independently constructs the edges by the literal permutation definition of a2x2 permanent. The edge counts for t=0,...,8 are121,24,57,6,36,2,6,0,1, totaling253. Literal enumeration of all729 two-row and19683 three-row ternary arrays independently recovers253 and1935 valid arrays, including their sector counts. The checker also verifies30 additional scalar recurrence instances as a diagnostic, not as the justification for the all-index conclusion.
