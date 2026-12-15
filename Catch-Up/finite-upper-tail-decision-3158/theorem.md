# A finite test for all integer upper-tail contexts in Catch-Up (3158)

**Abstract.** Given any fixed odd block, it is decidable whether one counter can replace it before *every* strict upper tail of integer labels in the two-level Catch-Up game. A successful isolated-response test fixes the candidate. Two alternating sums bound the number of tail labels that can still matter; a homogeneous-cone argument gives an explicit cutoff for their magnitudes. For a whole low-slack class the isolated response suffices by itself. No efficiency or sharpness of the cutoffs is claimed.

## 1. Game and decision theorem

Use [Catch-Up][article]: at least one pick, continue while strictly behind, pass on equality or overtaking, compare scores at exhaustion. The special opening from a tied start passes after one pick. Win, draw, loss have values +1,0,−1 for the actor. A pick value fixes only that next choice, with optimal play thereafter.

The following is the two-level tree of [3140, §2][3140] and [3150]. In this theorem **labels and parameters are integers**.

* At E(S,u), with S even and u≥0, taking x passes to the other player at O(S minus x,x−u). Empty draws at zero and loses otherwise.
* At O(S,v), with S odd and v signed, taking x≥v passes to the other player at E(S minus x,x−v); taking x<v leaves the same player at E(S minus x,v−x).

Adding a sufficiently large common translation to the labels and the odd deficits only realizes each finite tree under the literal rules. The decision below ranges over **all** these parameters, not only the finite-height bands in §6.

Fix a finite odd set B of distinct positive integers. Write X=max B, P=B minus X and G=Γ(P), where Γ is the sum of consecutive sorted pair widths on an even set and Γ(∅)=0. An integer a>0 is a **replacement** if for every finite integer tail T strictly above both X and a, including T empty, the boards

    B ∪ T        and        {a} ∪ T

have equal values and equal action values at each y∈T, for every parameter of their node type. We require distinct labels in each board. No bottom-action correspondence is required.

**Theorem.** A singleton replaces itself. For |B|≥3 use the following finite test.

1. Find an integer a in [X,X+G] such that

       O(B,v)=sign(a−v)        for X−G≤v≤X+G.                       (1)

   If none exists, no replacement is possible. If one exists, it is unique. Put

       A = second largest member of P,
       W = X+G−a,         J = max(0, W−2(a−A)−2).

2. Compare **values only** on the two boards for these tail sizes k and parameters, omitting empty ranges:

| Node | Tail size k | Parameter |
|---|---|---|
| O | 2m, 1≤m≤J−2 | a+1≤v≤a+J−m |
| E | 2m+1, 1≤m≤J−4 | 0≤u≤J−m−3 |

   In each comparison use only tails with

       a < t₁ < ⋯ < tₖ ≤ (k+1)! · (sum B + a + J + 1).              (2)

The candidate works if and only if every comparison passes. Thus a search over unknown tail lengths, unbounded labels and unbounded signed parameters is reduced to explicit finite ranges.

Both W and J are even. In particular W=1 cannot occur. For W≤8 no comparison in step 2 is needed, since a−A≥2 gives J≤2. This includes W=0. The criterion concerns integer contexts for the fixed block; it does not assert one uniform cutoff over tails with arbitrary rational denominators.

## 2. Isolated response

We will use two height-independent consequences of [1542]: at E(C,u), u>Γ(C) loses and u=Γ(C) cannot win. The empty set satisfies both statements. Also, on m disjoint unit pairs, E at deficit 1 draws for m odd and E at deficit 0 draws for m even. Indeed the cutoff in the paired corollary of [1542] starts at 0,1 and each subsequent term either increments the preceding one or repeats the term two places back. Thus it is nonnegative and at least 1 at odd indices. These statements apply in the two-level tree by translating sufficiently high, with the even deficit unchanged.

The empty-tail test requires (1) for all signed v. At v<X−G the pick X passes at deficit X−v>G, winning. At v>X+G every x in B is short and leaves deficit v−x>Γ(B minus x), since

    Γ(B minus x) ≤ G+X−x.

Indeed sum C−Γ(C) is twice the sum of the odd ranks of C; the latter cannot decrease on replacing the bottom |P| labels by another selection of this size. The isolated value is therefore a loss above X+G. At v=X one can obtain either −E(P,0) by taking X, or E(P,0) by taking an optimal opening y of P first, then X, giving the opponent the same odd parameter y. Thus O(B,X)≥0, and if O(B,X)=0 then E(P,0)=0. This proves the candidate range and shows that (1) gives the required sign for all signed parameters. The zero fixes a uniquely. The singleton case is immediate.

A draw at O(B,a) requires a+sum B even. In a literal translated game the total changes by (|B|+1) times the translation, an even amount. Since sum P and G have the same parity, W and hence J are even. From now on assume (1).

## 3. Two low-pick bounds

For an odd sorted list R=(r₁,…,r₂ₗ₊₁) put

    σ(R)=r₁−r₂+r₃−⋯+r₂ₗ₊₁
        = min R + Γ(R minus min R)
        = max R − Γ(R minus max R).

Thus σ(R)≥min R+l. Put Q=a+J. The definition of J gives

    Q+2(a+1) ≥ X+G+2A.                                             (3)

Here a **low** label belongs to B, and every tail label is above a. We bound the payoff for player I who makes the low picks. The other player is II.

### Odd node: two low picks

Suppose I is at O(B ∪ T,v), v>a and T even. A low x is short, and taking another low z passes to II. For this two-pick choice put

    I₀ = v+Γ(T).

If I₀≥Q, the choice gives I at most a draw; if I₀>Q, it loses. For T empty the choice always loses, by (1).

For nonempty T, II takes y=max T. With R=T minus y and w=v+y, the signed deficit of I is w−x−z. The following invariant applies while R is odd and I is to act at the even node on (B minus {x,z}) ∪ R:

    I's deficit = w−x−z,       w−σ(R) ≥ I₀ > a.

Initially w−σ(R)=v+Γ(T). Since σ(R)≥a+1 and x,z≤a, I's deficit is positive, proving that II's move does pass.

If I takes a tail label t and |R|≥3, II takes its immediate successor y′ in R if one exists, and otherwise its predecessor. Remove both, change w to w+y′−t and keep the invariant. In fact deleting two consecutive entries changes σ by at most y′−t in absolute value when y′>t. When t=max R it changes σ by exactly t−y′ downward, since the top rank is odd. These inequalities give the required lower bound and hence a positive deficit for I again.

If R={t} and I takes t, II acts at odd parameter x+z−(w−t) on B minus {x,z}. This is the same as after low picks x,z in O(B,w−t), with w−t>a. That choice loses for I by (1).

The remaining possibility is a third low pick l by I. II takes y′=max R. With C=B minus {x,z,l}, the board for I consists of C and the even set R minus y′ above it. Its sum of sorted pair widths is Γ(C)+y′−σ(R). The new signed deficit h=w−x−z+y′−l therefore satisfies

    h − Γ(C) − y′ + σ(R) = w+σ(R) − [x+z+l+Γ(C)]
                          ≥ I₀+2σ(R) − (X+G+2A)
                          ≥ I₀−Q.                                  (4)

For the first inequality, x+z+l+Γ(C) is sum B minus twice the sum of the odd ranks of C. Its maximum is attained by keeping the bottom |B|−3 labels for C. This deletes X and the top pair of P, giving exactly X+G+2A, including when C is empty. The last inequality uses (3). Thus h is nonnegative, including the case of an exact tie which passes to I. The width rule proves the claim, strictly when I₀>Q.

### Even node: one low pick

At E(B ∪ T,u) with T odd put

    I₁ = u+σ(T).

If I₁+2≥Q every low pick x gives I at most a draw; if I₁+2>Q it loses. With just one tail label every low pick loses without a bound.

To prove this, answer y=max T, leaving R=T minus y and w=u+y. Player I acts again with deficit w−x, and

    w−Γ(R) ≥ I₁ > a.

Initially equality holds on the left. Whenever I takes a label t in R, answer with its partner y′ in the current sorted adjacent pairing, setting w to w+y′−t and deleting both labels. Since Γ falls by |y′−t| this maintains the invariant; the new deficit stays positive.

When R becomes empty, I is in exactly the continuation after x in O(B,w), losing by (1). If instead I takes a second low z while R is nonempty, the resulting odd node is the continuation after x,z in O(B ∪ R,w). Its odd bound has

    w+Γ(R) ≥ I₁+2Γ(R) ≥ I₁+2,

since R is nonempty even with distinct integer labels. Apply the preceding result. In the one-tail case R was empty immediately, as asserted.

## 4. Why the finite list of sizes and parameters suffices

First allow unbounded integer tail labels in step 2. Induct on |T|, proving equality for all parameters. The base T empty is (1). Every first pick in T has the same value on both boards by the induction hypothesis, since the actor change and next parameter coincide. Thus an explicitly tested value equality always suffices; action tests need not be added.

At an even node on a nonempty odd tail, the singleton-board pick a loses to the largest tail label by the width bound. In detail, y=max T leaves the opener at u+y−a>Γ(T minus y). Thus the best tail value is the singleton-board value. Write |T|=2m+1. One tail label was handled in §3. Otherwise

    I₁+2 ≥ u+a+1+m+2.

Outside the tests, this is strictly above Q, except possibly at m=J−3≥1, u=0 and equality throughout. In that exceptional case σ(T)=a+1+m. Thus min T=a+1 and T minus its minimum consists of m unit pairs. The singleton board has m+1 unit pairs, an even number since J is even. Its tied value is a draw. Low options on the original board are at most a draw by §3, so cannot improve it. In every other untested case they lose.

At an odd node with |T|=2m≥2 and v≤a, taking max T wins, by induction and the compressed child's deficit strictly exceeding its span. At v>a,

    I₀ ≥ v+m ≥ a+1+m.

Outside the tests this is strictly above Q except possibly when m=J−1≥1, v=a+1 and Γ(T)=m. In that exceptional case T consists of m unit pairs with m odd. The singleton board can avoid losing by taking a first, short by one, leaving E(T,1), a draw. Thus two low picks on the original board, worth at most a draw by §3, cannot improve that value. In the other untested cases two low picks lose.

It remains to handle a low x followed by a tail y. We give the delayed-pick comparison of [3150, §4][3150] explicitly, since smaller tested even nodes need not have every low reply losing. If y<v the choices commute: either first pick is short and the second passes. Otherwise open y first. The opponent at E(B ∪ (T minus y), y−v) has an optimal tail reply by induction: its value and all tail action values agree with the singleton board, where the low action loses. We may therefore minimize over tail replies z alone. Against the original x,y compare that same z. Put

    T′=T minus {y,z},       h=v+z−y−x.

After x,y,z, player I acts at deficit h if h≥0 and II continues at −h if h<0 on (B minus x) ∪ T′. After y,z, I acts at odd parameter x+h on B ∪ T′. Playing x now gives the same outcome if h≠0. If h=0, taking x would change the actor at equality. Instead I wins by taking max T′ if T′ is nonempty. If it is empty, (1) gives sign(a−x), winning unless x=a=X. In that case the original tied continuation on P draws by §2, and (1) gives a draw as well. Each relevant reply therefore leaves I at least the payoff of x,y against that reply. Minimizing over the tail replies only in the reordered line cannot disadvantage I, proving that y first does at least as well.

On the singleton board the same comparison works directly, with no possible double low. Its empty-tail tie leaves an empty draw. Hence its value is achieved by a tail choice; this also justifies the use of its nonloss in the exceptional odd case. No untested original low choice can improve that common best tail value. This completes the induction including J=0 and J=2.

## 5. Bounding unbounded tail labels

Fix one of the parameter comparisons of step 2, with k≥1. If unequal values occur, fix an integer witness and record all comparison signs on **both entire finite trees**, including alternatives not taken under optimal play. Only the k tail labels are unknowns; the node parameter at the root is fixed by the outer loop.

On a given sign branch, each next parameter is a signed sum of the root parameter and the labels already picked, each with coefficient ±1. The next comparison uses a new label not previously picked on that path. Empty-node comparisons simply use the last deficit. Thus each coefficient of a tail variable in a recorded test is 0 or ±1. Enforce the signs by integer inequalities, replacing strict positivity of an integral expression by ≥1, strict negativity by ≤−1, and equality by both weak inequalities. Include t₁≥a+1 and tᵢ₊₁≥tᵢ+1. The resulting system

    C t ≤ b,       t ≥ 0

has entries of C of absolute value at most 1 and right sides of absolute value at most B₀=sum B+a+J+1. Indeed the root parameter is at most a+J, the fixed labels contribute at most sum B on the original board and at most a≤X+G≤sum B on the singleton board, and the strict conversion costs at most one. Every integer solution preserves all recorded signs, hence the values and their inequality.

Here is a direct small-witness argument. Homogenize to

    C z ≤ b s,      z ≥ 0,      s ≥ 0

in dimension k+1. The witness (t,1) lies in this nonnegative cone. Every nonzero point in the cone is a nonnegative combination of feasible nonzero integer rays whose coordinates are at most k!·B₀. To see this, take all homogeneous inequalities tight at the point. If their rank is k, a nonzero generator of their common null line is given by the signed k-row minors of k independent tight rows, oriented along the point. Each determinant has at most k! products, each of absolute value at most B₀, because only the column of s can have entries larger than one in magnitude. This includes coordinate constraints. If the rank is smaller, choose a nonzero direction in the tight-row nullspace whose coordinate sum is zero. It is independent of the point, which has positive coordinate sum. The direction has both signs, and zero entries on any coordinates already zero at the point. Move both ways until a new constraint becomes tight. Both positive travel distances exist and are finite by nonnegativity; the new tight row is independent of the old ones. The original point is a convex combination of the endpoints. Repeating increases the tight rank and proves the decomposition.

Reduce to at most k+1 generators: if the positively weighted rays are linearly dependent, subtract a suitable multiple of a dependence from their weights until one becomes zero, keeping the other weights nonnegative. Reverse the dependence sign if necessary to have a positive component. The represented point has not changed.

Now the height coordinate s is 1. Every ray of positive integer height has coefficient at most 1. For every zero-height ray subtract the integer part of its coefficient times that integer ray from the witness. The remaining combination is nonnegative, so the new point is still in the cone, still integral and still of height exactly 1. Thus nonnegativity, strict ordering converted to integer inequalities, and every recorded comparison are all preserved. Each coordinate is at most (k+1)k!·B₀ as in (2). Any failure has a witness in the stated box. There is no homogenization or factorial search for k=0; the empty-tail test was done directly.

## 6. Literal play, example and scope

For B ∪ T of minimum L and span D with L≥2D−1, the [3150, §5][3150] height transfer gives even-board value and tail-action equality for 0≤d≤L. On an odd board it gives value equality for 0≤d≤2L and tail-action equality for D≤d≤2L. Indeed a≥X, so with nonempty tail compression does not lower the minimum or enlarge the span; the singleton after an empty tail is immediate. These bands concern the physical game. They do not restrict the universal two-level test. We do not claim that all low actions lose in explicitly tested even contexts.

For example take

    B={100,104,107,110,111,112,113}.

Here X=113, G=8. For the consecutive signed parameters 105,…,121 the isolated response consists of eight wins, one draw and eight losses. Both single-pick and whole-turn exhaustive recurrences verify these finite values in the included checker (the board already has sufficient height for the odd comparisons). Thus a=113, W=8, A=111 and J=2. The theorem proves substitution against every integer tail strictly above 113 without any further test. The gap 107−104=3 already fails the first pivot test at width 4.

This is a decidability result for high-board contexts, not a solution of the [initial-segment conjecture][formal]. Prior-art searches through 2026-12-15 were limited; no priority, formal verification or external peer review is claimed. Source hashes are in `sources.tsv`. Run `sha256sum -c 3158.sha256` and `node verify.js | diff -u replay.txt -`. The checker includes an exact BigInt reference procedure and a separate bitmask implementation for bounded regressions. It compares the two isolated tests on every odd block of at least three counters with minimum one and span at most nine. For accepted blocks there, all 15 nonempty subsets of the next four integers above a are used as tails at sample parameters. Separate traces check the low-pick strategies, including both unit-pair boundaries and the width equality in (4). The examples include a second isolated profile with W=10 and J=4; only the ranges and selected strategies are tested in this case, not the complete box. The finite regressions supplement the general proof; they do not certify a large factorial search.

[article]: https://www.nealen.net/papers/catch-up-a-game-in-which-the-lead-alternates-2015.pdf
[formal]: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean
[1542]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/sharp-high-translation-and-entry-1542/theorem.md
[3140]: https://github.com/blakestone-x/math/blob/0066870dff35f882ffa1d7402ea907dbe8984b2a/Catch-Up/folded-gap-separated-pairs-3140/theorem.md
[3150]: https://github.com/blakestone-x/math/blob/2d57f2cb9f0233d1fa96db7754f276c6c5c6b136/Catch-Up/odd-bottom-block-compression-3150/theorem.md
