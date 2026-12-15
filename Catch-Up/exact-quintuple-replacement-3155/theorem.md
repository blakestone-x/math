# Exactly which five-counter Catch-Up blocks act as one? (3155)

**Abstract.** We characterize the odd bottom blocks of sizes three and five that can be replaced by a single counter against every strict upper tail in the two-level Catch-Up game. One of the two five-counter families violates the first folded-gap test. Its replacement uses the **sum** of the two widths rather than their absolute difference. The two reduction rules have a unique terminal form when used repeatedly at the bottom. We give an arbitrary-depth family and precise first-pick and value transfers to ordinary high boards.

## 1. Game and statements

Use [Catch-Up][article]: the actor trails by a nonnegative deficit or is designated at zero. Take at least one counter, continue while strictly behind, and pass on equality or overtaking. At exhaustion compare scores. The special first move from equal scores also passes. Action values fix the next pick and then assume optimal play. We report +1,0,−1 for win, draw, loss for the actor.

In the two-level game of [3140, §2][3140] the remaining number of distinct counters gives the node type.

* At E(S,u) on an even set, u≥0, picking x passes to the other player at O(S minus x,x−u). Empty draws at u=0 and loses otherwise.
* At O(S,v) on an odd set, v may be signed. Picking x≥v passes to the other player at E(S minus x,x−v), including equality. Taking x<v leaves the same player at E(S minus x,v−x).

These rules are realized by adding a sufficiently large common translation to all counters and **only** the odd deficits; all picks at even nodes then pass. We use positive integer labels, integer parameters and integer replacements. The results also apply to rational data by clearing denominators. Ordinary finite-height bands are specified in §5.

Say an odd block B is **replaceable by a** if, for every finite set T of distinct labels strictly above both max B and a, the boards B ∪ T and {a} ∪ T have equal values for all parameters of the corresponding node type and the same first-pick value for each y∈T. We do not require the individual bottom actions to match. Empty T is allowed, but the necessity argument below needs only one-counter tails and value equality.

**Theorem A.** For a triple p<z<X put h=z−p and b=X−z. It is replaceable if and only if b>h, and then a=X+h.

For a five-counter block use the notation

    p < z < A < M < X,       h=z−p,     b=A−z,     g=M−A,     c=X−M.

Exactly the following two disjoint regimes are replaceable:

| Regime | Necessary and sufficient test for this row | Unique replacement |
|---|---|---|
| Folded | b>h and c>g−h | X+|h−g| |
| Summed | h≥b+2g, 2c≤h+b−g, b+2g+c>h and b+2c>h | X+h+g |

If neither row applies, no single label gives even **value** equivalence against all one-counter upper tails. In each valid row, all low picks lose at an even node; at an odd node with T nonempty some optimal action belongs to T.

**Theorem B.** Either rule may be iterated on the first three or first five labels of the current board, provided the unused tail is strictly above the new label. The terminal list under these two rules is independent of legal choices. The result preserves values and each surviving original tail action in the ranges of §5. This is not a classification of larger indecomposable blocks or a rule for replacing an arbitrary interior block.

## 2. A necessary test and a general sufficient test

For an even sorted set U write Γ(U) for the sum of the gaps of the pairs at consecutive ranks (1,2),(3,4),…; Γ(∅)=0. [1542, §1][1542] after sufficiently large translation gives a loss at E(U,u) if u>Γ(U). Also, if C is an even selection of the same size as the bottom prefix P then

    Γ(C) ≤ Γ(P) + sum C − sum P,

since sum C−Γ(C) is twice the sum of the odd ranks, which cannot have decreased.

**One-tail test.** If a works against every single upper counter in value, then necessarily

    O(B,v) = sign(a−v)       for every signed v.                     (1)

Indeed fix v and choose Y arbitrarily large. At E(B ∪ {Y},Y−v), opening Y hands over O(B,v); any pick x∈B loses to reply Y, since the opener then faces 2Y−v−x>Γ(B minus x). Similarly the singleton alternative a loses to Y in the compressed game. Thus the two values are the negatives of the odd values on B and {a}. This proves (1) and uniqueness.

**Summed-width test.** Let B=P ∪ {X} where P is any even set below X, and put a=X+Γ(P). If (1) holds then B is replaceable by a, with the low-choice conclusions of Theorem A. No pivot hypothesis is needed.

We verify the hypotheses for the delayed-pick argument of [3150, §§3–4][3150]. The empty-tail base is (1). At an even node with a nonempty odd tail T, take any low x and answer with y=max T. The opener faces u+y−x on C=B minus x and the even reserve T minus y. For t=min T the sum of the sorted pair widths of the combined board is at most

    Γ(P)+X−x + y−t < u+y−x,

since t>a and u≥0. The inequality uses consecutive pairing within each part, because the parts are even and the reserve lies above C. Thus the opening loses.

At an odd node with a nonempty even tail, v>a, an initial low x is short. If followed by another low l, answer y=max T, putting t=min T. The core is C=(B minus {x,l}) ∪ {t}, with sum displacement X+t−x−l and the even reserve T minus {t,y} strictly above C. The opener's signed deficit is v−x+y−l, strictly greater than the width bound Γ(P)+X+t−x−l+y−t. Thus y passes back and the opener loses.

For completeness, induct on |T|. Tail actions agree by the smaller state. At odd v≤a and positive even |T|, max T wins: the compressed child has span strictly below the deficit max T−v. At v>a it remains to delay a low pick x followed by y∈T. If y<v the two picks commute, since either is short as the opening and the second passes. If y≥v, play y first. Every low reply loses by the even-node argument. After any tail reply z the opener faces odd parameter v+z−y. Taking x now gives the same position and actor as x,y,z unless v+z−y=x. In that tie, instead use the maximum-tail win if tail labels remain. Otherwise the opener has O(B,x)=sign(a−x), a win unless x=a, which here requires P empty and makes the undelayed terminal outcome a draw as well. This includes the singleton comparison itself. Taking worst replies proves that no low opening improves on the best tail choice. This establishes the general test.

## 3. Triples and the folded row

For a triple u<w<Y put H=w−u, k=Y−w. A direct consequence of [3143, formula (4)][3143] and its selector proof is

    O({u,w,Y}, Y−t) =
        sign(H+t)        if t<0,
        +1               if 0≤t<k,
        sign(t−H)        if t≥k.                                   (2)

To check the scope: for a sufficiently large translation the odd deficit is at most the minimum when t≥Y−u, so the actor wins by [1542]. Otherwise the longest initial turn has two picks and the [3140, §5][3140] selector on the single pair has excess t and overhang k. This gives (2) for **all** positive k, even when k>H. A zero at t=−H forces the candidate Y+H. When k≤H, t=k violates (1); when k>H the triple is covered by [3150] (or the summed-width test). This proves the triple assertion.

Now let Q={p,z,A,M}, B=Q ∪ {X}. Write H=h+g. Suppose b>h. By [3143] the first two pairs pass the pivot test, with threshold F=|g−h|. If g≥h the last pivot ends at M, so [3150] applies exactly when c>F. If g<h the last pivot ends at z, and X−z=b+g+c>F automatically.

To see necessity in the remaining case g>h and c≤F, the signed odd value at v=X+F is zero: after a large translation use the selector of [3140, §5][3140] with excess −F. This forces a=X+F by (1). But at v=X−c=M the same selector has excess c and overhang c, so its no-overhang value is sign(c−F)≤0 instead of +1. Both uses have longest first turn two since the given odd parameter exceeds p and the translation can be taken sufficiently large. This proves the folded row.

## 4. The summed row and all its boundaries

Assume b≤h. For every integer s>0,

    O(B,X+s) = E(Q,s)
             = sign(|g−h|−s)   if s<g+b,
               sign(H−s)       if s≥g+b.                           (3)

For the first equality, translate sufficiently high, so the longest first turn has length two and leaves an odd remainder; the largest one-pick total is still s short. Apply the forced-length result [3143, §4][3143]: the bottom two counters are one pair, hence pass the required prefix test. The second equality is [3143, Theorem 2][3143].

Because H≥g+b, the zero at s=H forces a=X+H. If |g−h|<g+b, choose s=max(1,|g−h|); this is below g+b and H, but (3) is nonpositive. Thus (1) requires |g−h|≥g+b, equivalent to

    h≥b+2g.                                                         (4)

Conversely (4) makes (3) exactly the required sign for s>0 and makes E(Q,t)=sign(H−t) for every t≥0. At v=X−t with t>H the actor wins by taking X. It remains to determine when the actor wins for **every** 0≤t≤H.

Set

    U=h−g,       L₀=g+2c−h,       R=b+g+c,       S=b+g+2c.

We claim that within [0,H] the winning parameters t are precisely the union

    [0,b]  ∪  (L₀,R)  ∪  (U,c)  ∪  (max(U,L₀),S).                  (5)

All comparisons are exact, not rounded. In this game an odd pick either passes immediately or is followed by exactly one further pick before passing, since it enters an even node when short. We check both possibilities.

**Passing at once.** The label x must satisfy t≥X−x. Taking X gives the opponent E(Q,t), never a loss in this range. Taking p cannot pass since X−p>H. For M, the opposing four-board has widths h and g+c with intervening gap b and deficit t−c. By [3143, Theorem 2][3143] this is a loss exactly when

    c+|h−g−c| < t < b+g+2c,

since the higher branch would require t>H+2c. This is the last interval of (5), as its lower endpoint equals max(U,L₀). For A the lower branch would require t>g+c+|h−c|≥H, and for z it would require t>b+g+c+|h+b−c|>H. Their higher branches require still larger t. Thus neither can win.

**A short pick followed by another.** Write x<y for the two chosen labels. This is possible exactly for t<X−x, by taking x first. The opponent then acts on a triple u<w<Y at odd parameter x+y−X+t. Put

    t′=Y+X−x−y−t,       H′=w−u,       k′=Y−w.

By (2), the two-pick choice wins exactly when t′<−H′ or k′≤t′<H′. The table lists all possibilities, restricted to 0≤t≤H and the stated legality t<X−x. In the first row, for y=z,A,M,X respectively the minimum of t′−H′ over this range is 2b+2c, 2c, 2c, 0, by substitution.

| Pair | t′ | H′ | k′ | Winning condition within the legal range |
|---|---|---|---|---|
| p,y | as above | | | none |
| z,A | b+2g+2c−t | h+b+g | c | t>L₀ |
| z,M | b+g+2c−t | h+b | g+c | L₀<t≤b+c |
| z,X | b+g−t | h+b | g | t≤b |
| A,M | g+2c−t | h | b+g+c | L₀<t≤c−b |
| A,X | g−t | h | b+g | none |
| M,X | −g−t | h | b | t>U |

In the z,A row legality is t<R, and the z,M and A,M wins lie inside the same interval. For M,X legality is t<c. Together with the passing choices this proves (5).

Under (4) one has U≥b+g>b. If L₀>b, the integer t=b+1 is not covered in (5). Hence L₀≤b is necessary. It implies c<U, so the third interval is empty and the fourth begins just above U. To cover U we need R>U, and to cover H we need S>H. Conversely those three inequalities cover the entire interval. They are exactly

    2c≤h+b−g,       b+2g+c>h,       b+2c>h.

This proves (1) precisely in the stated summed row. Since Γ(Q)=H, the general summed-width test proves contextual sufficiency. Together with the one-tail test this finishes Theorem A.

## 5. Composition and ordinary game consequences

A step replaces the **bottom** triple or quintuple by its certified label, with every surviving label strictly larger than the replacement. The sorted list loses two or four elements, so every reduction terminates. If both steps are possible on one list, the triple requires b>h, excluding the summed row. It gives A+h, which must be strictly below M, so g>h. The folded quintuple requires c>g−h. Thus after the triple one may reduce the new triple A+h,M,X with first gap g−h to X+g−h, exactly the folded quintuple result. The remaining tail test is identical. Inducting on list length now proves that any two complete legal reductions have the same terminal list. For sorted input this list is obtained in linearly many comparisons and arithmetic operations by keeping just the current first label and a cursor through the remaining input. This is a normal form for these **two** rules only.

Each step preserves the two-level value and any future surviving original tail action. At even nodes every original action swallowed by a step loses: until its removal its value was preserved. At odd nodes no such identification of individual low actions is asserted.

For the literal board let L and D be the **initial** minimum and span and assume L≥2D−1 in integer units. As long as labels survive above a substitution, the minimum increases and the maximum stays fixed. A final singleton needs no further height test. Thus the same uniform height holds at every step. The [3150, §5][3150] transfer, which uses only the two-level conclusions and [1542], applies throughout:

* On an even board and 0≤d≤L, values and surviving original action values agree; removed original actions lose.
* On an odd board and 0≤d≤2L the values agree. For D≤d≤2L each surviving original action value agrees as well. These action bounds are not extended to smaller d.

Indeed increasing the minimum and decreasing the span only enlarge these bands. For an odd board at deficits below the action band, the initial and all intermediate odd boards win since d<D≤L, including a final singleton whose label is at least L. The action counterexample of [3150] explains why a separate band is needed.

**Unbounded depth.** Choose x₀>0 and arbitrary positive integers s₁,…,sₖ. Set xᵢ=xᵢ₋₁+13sᵢ. Start with x₀ and, for every i in order, append the four labels

    xᵢ₋₁ + 4sᵢ,    xᵢ₋₁ + 5sᵢ,    xᵢ₋₁ + 6sᵢ,    xᵢ₋₁ + 8sᵢ.

An arbitrary further tail above xₖ is allowed. Each step uses the summed row with gaps (4,1,1,2)sᵢ, leaving xᵢ. The input does **not** include intermediate synthetic labels. The next original label is greater than xᵢ, so all strict-tail tests hold. The first separator violates the post-pivot test, and the usual fold there would predict a shift 3s₁ instead of 5s₁. Already for two blocks with no extra tail the single summed-width proposal on the whole board also fails: the total paired width below its maximum is 10s₁+5s₂, but the actual replacement is only 5s₂ above that maximum. A common upward translation enforces the literal height condition without changing any gaps.

## 6. Scope and reproduction

This is a classification for the specified block sizes and contexts, not a proof of the [initial-segment conjecture][formal]. The mathematical dependencies are pinned in `sources.tsv`. Prior-art checks through 2026-12-15 were not exhaustive; no priority, formalization or external review is claimed. Run `sha256sum -c 3155.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The verifier exhausts 49 triples and 2,592 quintuples in their stated gap boxes, compares each legal passing or two-pick branch in the four-window calculation, and tests nested reductions, literal action transfers and normal forms. These checks supplement the proof.

[article]: https://www.nealen.net/papers/catch-up-a-game-in-which-the-lead-alternates-2015.pdf
[formal]: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean
[1542]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/sharp-high-translation-and-entry-1542/theorem.md
[3140]: https://github.com/blakestone-x/math/blob/0066870dff35f882ffa1d7402ea907dbe8984b2a/Catch-Up/folded-gap-separated-pairs-3140/theorem.md
[3143]: https://github.com/blakestone-x/math/blob/a0e564455ac6729da18b05cfb8a13ede43158fae/Catch-Up/post-pivot-gap-prefix-characterization-3143/theorem.md
[3150]: https://github.com/blakestone-x/math/blob/2d57f2cb9f0233d1fa96db7754f276c6c5c6b136/Catch-Up/odd-bottom-block-compression-3150/theorem.md
