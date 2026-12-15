# The exact prefix test for a folded Catch-Up law, and the first failed gap (3143)

**Result.** On high boards the absolute-difference formula of [3140] holds on every even bottom prefix, at every small deficit, **if and only if** one checks the gaps immediately above pivots. No test is needed above a nonpivot. At the first failed test we give the entire new value function and the outcome of **each** first pick. A final consequence removes the layer bound from a forced-length prefix reduction in this class.

## 1. Definitions and statements

In [Catch-Up][rules], the current player trails by d≥0 or is designated to move at equality. Take at least one counter, keep taking while strictly behind, and pass on equality or overtaking. Thus starting at zero also models the special opening. Exhaustion tied draws; otherwise the larger score wins. We report +1,0,−1 for win, draw, loss from the mover's viewpoint; a first-pick value assumes optimal play thereafter. All counters are distinct positive integers, d is an integer, and rational data can be treated by clearing denominators. This is not a claim about the [initial-segment conjecture][target].

For an ordered even board

    A₁ < M₁ < A₂ < M₂ < ⋯ < Aᵣ < Mᵣ

write Pᵢ for the first i pairs and put

    gᵢ=Mᵢ−Aᵢ,      f₀=0,      fᵢ=|gᵢ−fᵢ₋₁|.

An index i is a **pivot** if gᵢ≥fᵢ₋₁, including equality. Write p(i) for the last pivot through i; p(1)=1. The new test is

    Aᵢ₊₁ − Mᵢ > fᵢ     only for pivots i<r.                       (P)

For example widths 8,2,1 and separating gaps 9,1 pass: the first threshold is 8, the next is 6, but the gap 1 above the second pair need not exceed 6 since index 2 is not a pivot. In particular the crossed-low inequality (3) below fails on this example: 1+2·1+2=5<8.

Use these same two height transfers as in [3140, §2][3140]. For a queried even board with minimum L and span D, use either

* L≥2D−1 and 0≤d≤L (**uniform**, in integer units), or
* L≥d+W* and d≥0 (**grouping**), where W* is the sum of the largest r−1 labels minus the sum of labels at ranks 2 through r, zero if r=1.

**Theorem 1 (prefix equivalence).** At uniform height on the full board, (P) is equivalent to

    V(Pᵢ,d) = sign(fᵢ−d)    for every 1≤i≤r and every 0≤d≤L.         (1)

Equivalently one may require the same prefix formulas for all fixed d≥0 after sufficiently large common translations of the labels. This is a condition on **all** even prefixes; a later pair can restore the formula on the final board.

**Theorem 2 (unrestricted last pair).** Take a nonempty prefix Q=Pₘ satisfying (P) internally, and append **any** pair A<M above Q. For the enlarged board under either height transfer let

    F=fₘ,       w=M_{p(m)},       g=M−A,       b=A−w.

The following are exact first-pick values:

| Pick | Value |
|---|---|
| x in Q other than w | loss |
| w | sign(F−g−d) |
| A | loss if d<b, otherwise sign(F−g−d) |
| M | sign(g−F−d) if d≤g; loss if g<d<g+b; sign(F+g−d) if d≥g+b |

Consequently the value is

    sign(|g−F|−d)       for 0≤d<g+b,
    sign(g+F−d)         for d≥g+b.                                  (2)

The endpoint g+b belongs to the second line. If b≤F that line gives an additional nonloss interval [g+b,g+F]. This describes the upper choice M, whether or not a different choice already avoided loss below it. In particular, at b=F>0 the interval consists of a single drawing deficit.

## 2. What survives from the reserve proof

We spell out the dependency on [3140]. In its two-level game, an even node E(U,u) has actor deficit u≥0. Taking x passes to an odd node O(U minus x,x−u) for the other player. At O(V,a), taking y≥a passes to an even node at y−a; taking y<a leaves the same player acting at an even node at a−y. A signed odd parameter a represents deficit B+a after a sufficiently large common translation B of all counters. No voluntary continuation on catching is allowed. [3087] transfers the entire grouped tree at grouping height. At uniform height [1542] transfers the even value; it preserves each first choice for d≤Γ(U), with Γ the sum of sorted pair widths, by the child-deficit argument of [3140, §2][3140]. For d>Γ(U) all picks lose by [1542], as also predicted here since g+F≤Γ on the enlarged board. The same transfer at uniform height applies to every even subboard queried within its own deficit range. The even-board comparisons below can therefore be made in the two-level game.

**Relaxation lemma.** The three guarantees of [3140, §3][3140], its opening theorem and its arbitrary-deficit selector remain true with (P) in place of its stronger condition. In particular:

* At an even node with a 2k-counter core C chosen from Pₖ and larger extras, put Δₖ(C)=sum C−sum Pₖ, with P₀ empty. Add a disjoint reserve of intact ordered pairs above Pₖ, of total width H. If the actor trails by u with u−Δₖ(C)≥fₖ+H, that actor cannot win, and loses for strict inequality.
* On Q minus {w}, an actor at odd parameter w−e cannot win for |e|≤F and loses if additionally e<F. This is the signed opening for the opposite player.
* For a board satisfying (P), the value is the folded sign. Below or at its threshold only the last pivot upper endpoint avoids loss if the threshold is positive. At zero threshold and d=0 the choices are the last upper endpoint and the upper endpoint of the preceding last pivot.

Here are the proof changes, including the reserve scope. In the simultaneous induction of [3140, §3][3140], even defense uses no gap test. Odd defense with a nonempty reserve uses only ordering: removing two different reserve pairs returns the unused partner of the crossed pair to the core. With empty reserve, the double pick only needs

    Aₖ−fₖ₋₁ > M_{p(k−1)}.

Indeed setting j=p(k−1), we have Aₖ≥Aⱼ₊₁>Mⱼ+fⱼ≥Mⱼ+fₖ₋₁. Thus the first pick is short even at equality of the signed parameter with −fₖ₋₁. In pivot attack the reserve comparison y−Mₖ>fₖ is used **only at a pivot k**, so (P) suffices. The no-reserve equality branch invokes a smaller prefix. These are all uses of separation in the three guarantees.

For clarity, the even and odd **defenses** on a core indexed by k work with arbitrary added ordered reserve pairs above Pₖ, independently of (P) on those added pairs. The induction for those defenses with a nonempty reserve only calls the two defenses on smaller boards. Its empty-reserve invocation of pivot attack occurs on Pₖ₋₁ or a smaller prefix, never on the extra pairs. Thus the stated extension does not require pivot attack to work with an untested reserve.

In [3140, §4][3140] the short pick again uses Aₖ−fₖ₋₁>M_{p(k−1)}. For the crossed low deviation there, the required strict inequality is

    gₖ + 2(Aₖ−Mₖ₋₁) + gₖ₋₁ > fₖ₋₂              when gₖ≤fₖ₋₁.       (3)

If k−1 is a pivot then gₖ₋₁≥fₖ₋₂ already suffices. If k−1 is **not** a pivot, (3) need not hold. The following replacement argument handles this point; one cannot merely delete the old gap condition.

Suppose fₖ>0 and 0≤d≤fₖ. Put j=p(k), v=Mⱼ and let all later pairs be the reserve, of total width H=fⱼ−fₖ. The signed opening v gives the asserted value. For **any** different first pick x, the opponent acts as follows.

* If x<v, answer v. The first player now trails by d+v−x. The core Pⱼ minus {x,v} has Δⱼ₋₁=Aⱼ−x, so its adjusted deficit is d+gⱼ=d+fⱼ₋₁+fⱼ>fⱼ₋₁+H. Even defense wins.
* If x>v, it belongs to a reserve pair ℓ. Answer v, which is short since x−v>fⱼ≥d by (P). Continue with x's mate y. The original player now acts at odd parameter v−e with e=x−y−d. Pair ℓ has disappeared, and

      |e|≤gℓ+d≤gℓ+fₖ=fⱼ−(H−gℓ),      e≤gℓ<gℓ+fₖ.

  Pivot attack is strict here and the opponent wins.

When fₖ=0 and d=0, k≥2 and gₖ=fₖ₋₁>0. Now (3) holds because gₖ+gₖ₋₁=fₖ₋₁+gₖ₋₁≥fₖ₋₂. Hence the crossed-low refutation and the lower-prefix induction in [3140, §4][3140] apply without any change: the opener Aₖ loses to the short preceding pivot followed by Mₖ, and x in Pₖ₋₁ faces reply Mₖ. Continuing with Aₖ reduces to opening x on Pₖ₋₁ at fₖ₋₁; a different z is refuted by Aₖ using (3). Both Mₖ and M_{p(k−1)} draw by their pivot attacks, the latter with all pairs after p(k−1) in reserve. This proves the opening conclusions since even defense already rules out every opening above threshold.

Finally [3140, §5][3140] uses the gap test, apart from the guarantees just checked, only to infer that if Z≤w+E with E≤f then the pivot w is the last upper endpoint. Indeed any pair above the pivot starts more than the pivot threshold, and hence more than f, above w by (P). This proves the relaxation lemma, including the selector.

## 3. The last pair

Write z=Mₘ for the last upper endpoint of Q. If b>F, the enlarged board passes (P): there is a new test only when w=z. In this case the relaxation lemma already gives the entire table of Theorem 2. To see the reduction, the A row is always a loss since d≥b implies d>F, and the last M interval also consists of losses. When g>F only M can avoid loss and only through g−F; when g<F only w can, through F−g; at equality both work only at zero.

It remains to handle b≤F. This implies F>0 and w=z: if the pivot occurred earlier, z−w would already exceed F. In particular, writing a=Aₘ, h=z−a and G=fₘ₋₁, we have h≥G and F=h−G.

### Top two choices

For X>z consider the actor's value at the odd node O(Q ∪ {X}, X−t). It is

    sign(F+t)      if t<0,
    +1             if 0≤t<X−w,
    sign(t−F)      if t≥X−w.                                      (4)

To see this, translate by a sufficiently large B as in §2. If X−t≤min Q then the true deficit B+X−t is at most the translated minimum: the odd board wins by [1542]. This case has t≥X−min Q>F and t≥X−w, since F≤Γ(Q)≤z−min Q. Otherwise the longest first turn has length two for large B: the minimum cannot catch, while the smallest two labels can. In the selector of [3140, §5][3140] the relevant even prefix is Q, the excess E is t, and the overhang is X−w. Its rows give (4), including t=0 since F>0. The formula allows a negative odd parameter because only the translated deficit is literal.

Opening M hands over the odd node with X=A, t=d−g. Opening A uses X=M, t=d+g. Negate (4) for the opening player. These substitutions give exactly the M and A rows, including both boundary ties.

### Lower choices

For any opener x∈Q the opponent can take M, leaving the opener at even deficit d+M−x. If the opener now takes A, the result is the odd node on Q minus {x} with parameter x−(d+g), exactly as in an opening x on Q at deficit d+g. If the opener instead takes another low counter y, the opponent answers A. On the core Q minus {x,y} the opener's signed deficit u satisfies

    u−Δₘ₋₁ = d+M+A−z−a = d+g+2b+h > G.

Thus the opponent wins by even defense. Since F>0, the relaxed opening theorem on Q proves the loss for every x other than w and the upper bound sign(F−g−d) for w. Here and below a comparison on Q in the two-level game may use a sufficiently large translate for the specified deficit.

To attain that upper bound assume d+g≤F and open w=z. If the opponent takes either new counter y, the opener is behind by d+y−z>0 and takes its mate y′. The opponent faces Q minus {z} at odd parameter z−e, e=d+y−y′. We have |e|≤d+g≤F with e<F if d+g<F, so the signed opening secures the required result. If the opponent takes a low y≤a, that pick is short since d≤F−g<h. The opponent continues on a core Q minus {z,y} with (A,M) in reserve. Their deficit u=z−d−y gives

    u−Δₘ₋₁ = h−d ≥ G+g,

strictly if d+g<F. The relaxed even defense allows this untested reserve pair and gives the same bound. This completes the table. Taking its maximum gives (2).

### Prefix equivalence and a warning about the last board

Sufficiency in Theorem 1 follows by the relaxation lemma, since every even prefix inherits (P) and uniform height. At the first failed test, the preceding prefix Q does satisfy (P) and the appended pair has b≤F, with F>0. Deficit d=g+F is no larger than Γ on that prefix, hence no larger than D≤L. At this deficit (2) is a draw rather than the folded loss, since |g−F|<g+F. The same witness works under all sufficiently large common translations. This proves necessity and the translated version.

One cannot test the final board alone. On

    17,19; 20,21; 25,26

the first four counters fail at deficit 3. The final six nevertheless give the predicted folded profile even for **individual** openings: at 0 the only drawing picks are 19 and 26 and every other pick loses; for d=1,…,17 every pick loses. These finite facts are certified by both single-pick and complete-turn exhaustive recurrence in the verifier. They also give the same final-board value at all larger translates in the uniform range: unchanged through 17 by [1542], and losses above 17 by its Γ bound.

## 4. A forced-length consequence for arbitrary tails

Let S have either parity of size n, minimum L≥2D−1 in integer units and 0<d<sum S. Put q equal to the least number of smallest counters whose sum reaches d. Suppose n−q is odd, 2r=n−q+1≥4, and

    E = sum of the largest q−1 counters − d < 0.

Let U₀ be the bottom 2r counters and suppose **only the bottom 2r−2** satisfy (P). Then, without any constraint on the last pair of U₀ or on later labels,

    V(S,d) = V(U₀,−E).

It is optimal to take the largest q−1 counters first, in any order, and apply Theorem 2. This extends the four-layer collapse of [1591] to all layers in this class; it does not contradict its general counterexample.

**Proof.** Let U₀=Q ∪ {A,M} as in Theorem 2 and put d₀=−E>0. By the selector of [1556, §2][1556], any q−1 picks are legal and leave the same mover at deficit u=d₀+sum U−sum U₀ on their 2r-counter remainder U, with u≤min U. Thus all remainders can be compared in the two-level tree by [1542]. Leaving U₀ gives the proposed bound from below. If d₀+g<F, w already wins there.

Otherwise suppose the next pick is x in U and let y=max(U minus {x}). If y≥M the opponent can take y. The mover's new signed deficit u′ on C=U minus {x,y} satisfies

    u′−Δₘ(C) = d₀+g+2(y−M) ≥ F.

This is a loss for the mover if d₀+g>F and at best a draw if equal. The w row on U₀ does at least that well. If y<M, necessarily U minus {x} is precisely Q ∪ {A}, with x≥M. The odd parameter after x is x−u=M−d₀, identical to opening M on U₀ at d₀. Thus this choice also cannot improve on U₀. These are all possible choices.

## 5. Scope and reproduction

This proof builds on the exact [3140] reserve argument and the selector in [1556]; it is not a claim of priority, formal verification or external peer review. [1542] and [3087] provide the stated height transfers. The public source hashes appear in `sources.tsv`. The original consecutive-integer game remains a separate question.

Run `sha256sum -c 3143.sha256`, then `python3 -IB verify.py | diff -u replay.txt -`. The exhaustive finite tests cover arbitrary final pairs, both height transfers, first-failure witnesses, forced-length tails, nonlattice rational examples after clearing denominators, and the profile-restoration example. Explicitly tested ranges are documented in the verifier. They supplement the induction.

[rules]: https://www.nealen.net/papers/catch-up-a-game-in-which-the-lead-alternates-2015.pdf
[target]: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean
[1542]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/sharp-high-translation-and-entry-1542/theorem.md
[1556]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/all-deficit-paired-prefix-classifier-1556/theorem.md
[1591]: https://github.com/blakestone-x/math/blob/0957ae0e6539fd732cc958063886fa314fe018eb/Catch-Up/odd-final-turn-budget-and-sharp-prefix-1591/theorem.md
[3087]: https://github.com/blakestone-x/math/blob/d516f3ab8cc57a5bfb1f7fe91e05e337a11dd48d/Catch-Up-game/exact-pairing-height-two-pair-values-3087/theorem.md
[3140]: https://github.com/blakestone-x/math/blob/0066870dff35f882ffa1d7402ea907dbe8984b2a/Catch-Up/folded-gap-separated-pairs-3140/theorem.md
