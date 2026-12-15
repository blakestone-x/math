# Replacing an odd Catch-Up block by one counter against any strict upper tail (3150)

**Abstract.** A large low block can be replaced by one synthetic counter, even if the remaining labels have arbitrary spacings and fail every later folded-gap test. The substitution preserves all upper-tail action values in the two-level game. Its proof delays a low pick and repairs the change of actor that would otherwise occur at equality. We give the precise transfer to ordinary high boards, a value-only extension, a counterexample to an overstrong action claim, and a neutral-block deletion rule.

## 1. Definitions and theorem

In [Catch-Up][article], the player to act trails by d≥0 or is designated at equality. Take one of the distinct positive counters, adding its value to one's score. Continue taking while strictly behind, and pass on equality or overtaking. Exhaustion compares the scores and equality draws. The special first move from a tied start also passes after one pick. Values +1,0,−1 mean win, draw, loss for the actor; an action value fixes only that next pick and optimizes thereafter.

We use the two-level game of [3140, §2][3140] (even and odd refer to the number of counters remaining).

* At E(S,u), u≥0, a pick x passes to the other player at O(S minus x, x−u). At empty E the actor draws at zero and loses otherwise.
* At O(S,v) the parameter v can be signed. Picking x≥v passes to the other player at E(S minus x, x−v); x<v leaves the **same** player acting at E(S minus x, v−x).

Equivalently add a sufficiently large common B₀ to all counters and to the odd-node deficits only. Every even-node pick then passes. Odd moves compare B₀+x to B₀+v, retaining exactly the displayed rule. For each finite tree and starting parameter this is literal Catch-Up, not a rule allowing voluntary stops or moves by a leader. The ordinary finite-height statements below specify when the translation is unnecessary.

Take a lower block

    B = P ∪ {A},      P = {A₁ < M₁ < ⋯ < Aᵣ < Mᵣ},      Mᵣ<A.

Here r≥0, with P empty if r=0. For P write gᵢ=Mᵢ−Aᵢ, f₀=0, fᵢ=|gᵢ−fᵢ₋₁|. A pivot is an i with gᵢ≥fᵢ₋₁. Impose the following tests:

1. For each pivot i<r, require Aᵢ₊₁−Mᵢ>fᵢ.
2. If r≥1 and w is the upper endpoint of the last pivot, require A−w>F, where F=fᵣ.

Set a=A+F. Let T be **any** set of distinct labels strictly above a. Write

    S=B ∪ T,             S′={a} ∪ T.

The tail need not consist of pairs and has no spacing constraint beyond its strict separation from a. Use integral data, or rational data by clearing denominators uniformly.

**Substitution theorem.**

* If |T| is odd, E(S,u) and E(S′,u) have the same value for every u≥0. Every first pick in T has exactly the same value on both sides. Every pick in B on the left and the pick a on the right lose.
* If |T| is even, O(S,v) and O(S′,v) have the same value for every signed v. Every first pick in T has exactly the same value on both sides. If T is nonempty, some optimal first pick belongs to T. We do **not** identify the action values of the lower picks at odd nodes.
* For T empty the common odd value is sign(a−v).

This is a statement about a whole upper-tail context, not just the isolated block. It also preserves each position encountered while only tail labels have been removed, with the corresponding node type and parameter.

## 2. Prefix facts and the isolated block

For a 2r-element core C chosen from P together with any larger labels, put Δ(C)=sum C−sum P≥0. Use the following results of [3143, §2][3143], based on [3140, §3][3140].

* At E(C ∪ R,u), let R be any disjoint reserve of ordered intact pairs above P, of total width H. No gap test is needed for these extra pairs. If u−Δ(C)≥F+H the actor cannot win, and loses for strict inequality. This includes P empty: respond with the partner, decreasing the deficit by at most that width, and pass even on equality.
* At the even node E(P,u) the value is sign(F−u). For r≥1, at O(P minus w,w−e) the actor cannot win for |e|≤F and loses if also e<F.

The reserve used here always consists of an even set paired consecutively in its own sorted order. Its width H is no larger than its span when nonempty, and zero when empty.

We first evaluate O(B,v). For r=0 the singleton gives the formula. Otherwise, if v>A every pick x leaves the same player behind on C=B minus x with adjusted deficit

    v−x−Δ(C)=v−A.

Thus v≥a prevents a win and v>a loses. Taking A realizes sign(a−v) for every v>A by the value on P. If v≤A, set t=A−v. At t>F, taking A hands over a loss. At 0≤t≤F and F>0, take w first. It is short because v≥A−F>w. Continue with A, handing the opponent the odd parameter w+t on P minus w. The signed opening with e=−t is strict, so this wins. The remaining case v=A, F=0 draws: A hands over a draw and every x<A keeps the mover at adjusted deficit zero, hence unable to win. This proves the isolated formula.

## 3. Two ways to punish low picks

**Even loss.** For |T| odd, consider any first pick x in B at E(S,u). Answer y=max T. The opener is behind by u+y−x>0 and acts on core C=B minus x with reserve T minus y. Write t=min T. We have

    u+y−x−Δ(C) = u+y−A > F+y−t ≥ F+H,

because t>a=A+F and the reserve's width H is at most y−t. Thus every such opening loses. This argument also works for the singleton block {a}, using F=0 there.

**Two low picks.** For |T| even and positive, suppose v>a at O(S,v). An initial pick x in B is short. If the same player then takes a second low z, answer y=max T. With t=min T, form

    C=(B minus {x,z}) ∪ {t},      R=T minus {t,y}.

The core has 2r elements, Δ(C)=A+t−x−z, the reserve width satisfies H≤y−t and the opener's signed deficit h after y satisfies

    h−Δ(C) = v−x+y−z−Δ(C) = v−A+y−t > F+H.

In particular y does pass back to the opener, who loses. If B is a singleton the double low choice is absent.

## 4. Delaying a low pick and repairing equality

Induct on |T|, for all parameters and both possible actors, proving substitution for the given B and also the corresponding assertions for a singleton block. The empty-tail base is §2. For either parity, any first pick y∈T has equal values under substitution by induction: both its actor change and the next parameter are identical, with one fewer tail element. For odd |T| the even loss in §3 now proves the claim.

Suppose |T| is even and positive. We must show a tail opener is optimal on **each** side. If v≤a, take y=max T. It passes to the other player at an even node with deficit y−v. By induction one may compress that remaining board to {a} ∪ (T minus y). Its sum of sorted pair widths is at most its span, strictly below y−a≤y−v. The deficit-above-width loss rule ([1542, §1][1542], after translating high enough) therefore gives a win for the opener. This argument works verbatim for the singleton block.

Now v>a. Fix a player X starting with a low x. This is short. By §3 following with a second low loses, so it suffices to show that for each continuation y∈T, opening y directly does at least as well as x then y. If y<v, then y is also short and y then x produces the identical odd node for the opponent at parameter x+y−v. This is the two-level game: the second pick passes. If y≥v, including equality, compare:

1. After x then y, the opponent acts at O((B minus x) ∪ (T minus y), x+y−v).
2. After y first, the opponent acts at E(B ∪ (T minus y), y−v).

In line 2 every low response loses by §3. For any response z∈T minus y, compare with that very same response z in line 1. Write

    T′=T minus {y,z},     C=B minus x,     h=v+z−y−x.

Line 1 is now at an even node on C ∪ T′: X acts at h when h≥0, while the opponent continues at −h if h<0. Line 2 gives X an odd node on B ∪ T′ at parameter v+z−y=x+h. If h>0, taking x leaves X short by h. If h<0, taking x passes at −h. In both cases this exactly matches line 1.

At h=0 delaying x and then taking it would switch the actor on a tie. Instead X acts at O(B ∪ T′,x). If T′ is nonempty then x≤A≤a, and the maximum-tail win for this smaller state proved above applies. If T′ is empty, §2 gives sign(a−x), a win unless x=a. That last possibility requires A=x=a and F=0. Line 1 then has X at E(P,0), a draw by §2, so the available draw in line 2 still suffices. This repairs every tie.

Thus each response in line 2 either loses for the opponent or gives X at least the corresponding outcome in line 1. Taking the minimum over responses, then the best possible y, proves that low-first options cannot improve on the best tail opener. The proof includes the singleton case and finishes the induction.

## 5. Ordinary heights, examples and limits

Let L=min S and D=max S−L. For integer labels assume L≥2D−1 (for rational data, apply the test after taking a common integer scale). For T nonempty, S′ has minimum at least L and span at most D. The translation facts [1542] and [3140, §2][3140] give the following direct statements for the **untranslated** game.

* If |T| is odd, the even-node result, including all first-pick conclusions, holds for 0≤d≤L. Indeed for d at most the sorted-pair width sum, every first-action value transfers by [3140]; above that sum every action loses in both the literal and the sufficiently high game by [1542]. Apply this comparison separately to S and S′. Alternatively it suffices that both boards satisfy [3087]'s grouping bound: the minimum is at least d plus the sum of the largest k−1 entries minus the sum at ranks 2 through k, for board size 2k.
* If |T| is even, equality of **values** holds throughout 0≤d≤2L. The odd-node action conclusions hold on the subinterval D≤d≤2L. There each first pick x on either board with a nonempty remainder leaves an even child at |d−x|≤L; the actor change is just the odd rule at v=d. Nonempty children inherit uniform height and their values transfer by [1542]. Empty children use the terminal rule. When T is empty the compressed singleton a may exceed max S; it has no nonempty child and its comparison with d always agrees with the odd rule. For 0≤d<D≤L the two odd games both win by [1542], with d<a for a singleton. The case D=0 has no such additional interval.

The odd action distinction is real. Take B={11,12,14}, so F=1 and a=15, and T={16,17}. Here L=11 and D=6. At d=3 both games win, but opening 17 loses before compression and wins afterward. The opponent would face deficit 14 on {11,12,14,16}, a win by [1542], or on {15,16}, a loss by the gap comparison. Even **inside** the action band there is no lower-choice identification: at d=15 the original choices 11,12,14 have respective values loss, win, loss, whereas the synthetic choice 15 loses; both boards win by 17. These finite examples are checked in the verifier.

**Neutral deletion.** If a nonempty even P passes the pivot tests and F=0, it can be deleted in front of any nonempty set of larger labels: use its smallest label for A, so a=A and the remaining labels form T. This gives equal values in the stated ranges, and preserves the actions strictly above A in the action ranges. If the upper set is empty, the even value sign(−u) is already that of the empty game.

**Positive reduction.** If a pivot i has gᵢ>fᵢ₋₁, the first i pairs satisfying the pivot tests can be replaced, before any larger labels, by the single pair {Mᵢ−fᵢ,Mᵢ}. Use the first i−1 pairs followed by Aᵢ as B and include Mᵢ in T: it is strictly greater than Aᵢ+fᵢ₋₁ and the latter equals Mᵢ−fᵢ. The test on Aᵢ holds because it is above the first label after the previous pivot or is that label, and the thresholds since that pivot only decreased. For i=1 this is the identity. These consequences require the tested lower prefix but no spacing test on the later labels.

This is a reduction for a class of positions, not a proof that either player can force entry from consecutive labels, and not a resolution of the [initial draw conjecture][formal]. Related primary and repository sources were checked on 2026-12-15; no priority, formalization or external review is claimed.

Run `sha256sum -c 3150.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The finite sweeps use all eligible odd prefixes of at least three counters on boards of span 2 through 11 at minimum 2D−1, plus grouping-height, signed-translate, rational and longer examples. They supplement the proof. Source hashes are in `sources.tsv`.

[article]: https://www.nealen.net/papers/catch-up-a-game-in-which-the-lead-alternates-2015.pdf
[formal]: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean
[1542]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/sharp-high-translation-and-entry-1542/theorem.md
[3087]: https://github.com/blakestone-x/math/blob/d516f3ab8cc57a5bfb1f7fe91e05e337a11dd48d/Catch-Up-game/exact-pairing-height-two-pair-values-3087/theorem.md
[3140]: https://github.com/blakestone-x/math/blob/0066870dff35f882ffa1d7402ea907dbe8984b2a/Catch-Up/folded-gap-separated-pairs-3140/theorem.md
[3143]: https://github.com/blakestone-x/math/blob/a0e564455ac6729da18b05cfb8a13ede43158fae/Catch-Up/post-pivot-gap-prefix-characterization-3143/theorem.md
