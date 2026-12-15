# A folded-gap law and all nonlosing openers in Catch-Up (3140)

**Abstract.** Successive absolute differences of arbitrary pair widths determine an exact Catch-Up threshold on a class of high boards. The test for the next separating gap uses only the last threshold, not the total width of all earlier pairs. Below threshold there is a unique winning first pick, often not the maximum. At threshold we classify all drawing picks. A second statement uses the same invariant to classify arbitrary deficits when only a specified bottom prefix has the separation property. Nothing here settles the consecutive-integer draw conjecture.

## 1. Game and main theorem

Use the [original game][original] and its [formal problem statement][formal]. The mover trails by d≥0 (at zero the mover is designated). Pick one positive counter, adding it to one's score, and continue with the **same** player while strictly behind. On equality or overtaking, pass. At exhaustion the player with the larger score wins, and a tie draws. If taking everything cannot catch, playing out those forced points or stopping with a loss is equivalent. The special opening from equal scores also passes after one pick. Values +1, 0, −1 are from the current mover's viewpoint. The counter set is finite and distinct. We use integers as in the problem, with an extension to positive rational labels and a nonnegative rational deficit by clearing denominators.

Let

    S = {A₁ < M₁ < A₂ < M₂ < ⋯ < Aᵣ < Mᵣ},       r ≥ 1,
    gᵢ = Mᵢ − Aᵢ,        f₀ = 0,        fᵢ = |gᵢ − fᵢ₋₁|.

Assume the **strict separation test**

    Aᵢ − Mᵢ₋₁ > fᵢ₋₁          (2 ≤ i ≤ r).                         (1)

Call i a pivot if gᵢ≥fᵢ₋₁, including equality. Index 1 is a pivot. Write p(k) for the last pivot through k. Put L=min S, D=max S−L. With s₁<⋯<s₂ᵣ the same counters, put

    W* = (sᵣ₊₂ + ⋯ + s₂ᵣ) − (s₂ + ⋯ + sᵣ),

using zero for both empty sums. Either height condition is sufficient:

* **Uniform:** L≥2D−1 and 0≤d≤L, in integer units.
* **Grouping:** L≥d+W* and d≥0.

For rational inputs the uniform test means that it holds after taking a common integer scale for the counters and d; the grouping test is homogeneous.

**Theorem A.** Under (1) and either height condition the exact value is

    sign(fᵣ − d).

If d>fᵣ every first pick loses. For 0≤d≤fᵣ:

* If fᵣ>0, **only** M_{p(r)} avoids loss. It wins below fᵣ and draws at fᵣ.
* If fᵣ=0, necessarily d=0 and r≥2. Exactly two picks draw: Mᵣ and M_{p(r−1)}. Every other pick loses.

For example take minimum 95 and offsets

    0,5; 11,13; 17,20; 21,29; 38,41; 47,48.

The widths are 5,2,3,8,3,1 and the successive thresholds are 5,3,0,8,5,4. The only nonlosing pick at any deficit 0 through 4 is 124, not 143. The value flips from win to draw to loss at 3,4,5. In integer units fᵣ has the parity of the total, since absolute value does not change parity. The strict sign in (1) cannot simply be weakened: on {5,6,7,8} it is equality, the fold gives zero, but deficit two draws. The unit-pair result [1246] or the direct check in the verifier gives this draw.

## 2. The exact two-level game

We give the proof in a height-independent tree. Its two node types count **picks**, not turns. The two players will be called P and Q, with P the player we protect. A strategy securing P means P can avoid losing; a strict guarantee means P wins.

* At an even node E(U,u) the designated actor has u≥0 to catch. Empty means the actor loses for u>0 and draws at u=0. A pick x passes to the other player at the odd node O(U minus x, x−u).
* At an odd node O(V,a) the actor chooses y. For y≥a the **other** player acts at E(V minus y, y−a), including equality. For y<a the **same** player continues at E(V minus y, a−y).

In this tree the odd parameter a can be any signed number. It is a deficit **minus a common translation**: if the labels are increased by B, the actual odd deficit is B+a, and all even deficits stay fixed. A sufficiently large B realizes the whole finite tree with every even-node pick passing. Indeed even deficits along a path change in magnitude by at most D per two picks; starting at u they are at most u+rD on at most 2r counters. Starting instead at a given odd node needs only a further finite allowance for its first comparison. Thus there is no claim that someone already ahead can choose to play.

For grouping height, [3087, Theorem A][3087] proves exactly that every even-node pick passes on all legal histories. For uniform height, [1542, §§1–2][1542] proves invariance of the even-board value under a sufficiently large common translation, keeping 0≤d≤L fixed. For the opener conclusions we also need action values when d≤fᵣ. Write Γ(U) for the sum of adjacent sorted pair gaps of an even set, zero on the empty set. We have fᵣ≤Γ(S). With at least four counters Γ(S)≤D−1 because at least one positive integer gap is outside the pairs. For every first pick x and reply y the next signed deficit d+y−x has magnitude at most 2D−1≤L. Hence each remaining even board falls within the same uniform height and deficit range, so [1542] preserves each such continuation value. The sign and the designated actor on equality are unchanged. This preserves the value of each first pick. With two counters the comparison is terminal. These are the only transfers needed for Theorem A.

## 3. The reserve invariant

Let Pₖ denote the first k complete pairs, with P₀ empty; this subscripted symbol denotes a set, not a player. Permit arbitrary extra labels **above** Mᵣ in the ambient ordered set. At index k let J be any subset of {k+1,…,r}. The **reserve** R(J) consists of both counters of every pair in J, of total width H=Σ_{j∈J}gⱼ. It need not be a consecutive suffix. The core C is any 2k-element subset of the ambient set disjoint from R(J). Define

    Δₖ(C) = sum C − sum Pₖ ≥ 0,
    Bₖ = Pₖ minus {Mₖ}           (k≥1).

The separation test is imposed on the original prefix through r, not on arbitrary holes or replacements in C. We prove three guarantees simultaneously by induction on the **number of remaining counters**. Each guarantee secures P, and is strict as specified.

1. **Even defense.** Q acts at E(C ∪ R(J),u). If t=u−Δₖ(C)≥fₖ+H then P is secure, strictly if t>fₖ+H.
2. **Odd defense.** For k≥1, P acts at O(Bₖ ∪ R(J), Mₖ−t). If t≥fₖ+H then P is secure, strictly if t>fₖ+H.
3. **Pivot attack.** For a pivot k, Q acts at O(Bₖ ∪ R(J), Mₖ−e). If |e|≤fₖ−H then P is secure, strictly if e<fₖ−H.

A useful instance of 3 is the following. For any m≥1, put p=p(m). Then

    fₘ = fₚ − (gₚ₊₁ + ⋯ + gₘ),

since each step after p subtracts its width. Thus if |e|≤fₘ, Q acting on Pₘ minus {Mₚ} with odd parameter Mₚ−e secures P, strictly for e<fₘ. This is 3 with k=p and J={p+1,…,m}. We call it the **signed opening**; its sign convention is essential when e<0.

### Even defense

The empty case is the terminal rule. If Q takes a reserve counter x, answer with its partner y. The signed new deficit for Q is u+y−x≥u−gⱼ. It is nonnegative and still satisfies the bound with that pair removed, preserving strictness. Q acts even on equality.

Otherwise k≥1 and Q takes x in C. Let y be the largest remaining member of C. If y≥Mₖ, answer y. On C′=C minus {x,y} the new signed deficit h obeys

    h − Δₖ₋₁(C′) = t + 2(y−Mₖ) + gₖ ≥ t + gₖ ≥ fₖ₋₁ + H,

since fₖ+gₖ≥fₖ₋₁. Thus h≥0 and even defense applies with k−1. The reserve is untouched.

The only other possibility is y=Aₖ and C=Bₖ ∪ {x} with x≥Mₖ: there are exactly 2k−1 ambient counters below Mₖ. Then Δₖ(C)=x−Mₖ and P now acts at odd parameter x−u=Mₖ−t. Use odd defense on one fewer counter.

### Odd defense

First suppose J is nonempty. Write j=max J. P takes Mⱼ, giving Q an even node at deficit h=t+Mⱼ−Mₖ>0. Q must pick some z, passing to P at odd parameter z−h.

* If z=Aⱼ, this parameter is Mₖ−(t+gⱼ). Use odd defense with j removed from J.
* If z∈Bₖ, P takes Aⱼ. The new signed deficit of Q is h′=t+Mⱼ+Aⱼ−Mₖ−z. The core C′=Bₖ minus {z} has 2k−2 members and Δₖ₋₁(C′)=Aₖ−z. So

      h′ − Δₖ₋₁(C′) = t + (Mⱼ+Aⱼ−Mₖ−Aₖ) > t + gₖ ≥ fₖ₋₁ + H.

  Here Aⱼ>Mₖ. Even defense applies with k−1 and j removed.
* Otherwise z belongs to a different reserve pair ℓ<j, with partner z′. P takes Aⱼ, and the new core is C′=Bₖ ∪ {z′}, of size 2k. The reserve loses **both** j and ℓ. Since Δₖ(C′)=z′−Mₖ,

      h′ − Δₖ(C′) = t + Mⱼ+Aⱼ−z−z′ > t.

  This uses Aⱼ>Mℓ. Even defense applies with unchanged k.

In the last two branches the displayed positive bounds prove that P's choice does pass to Q. The new cores are disjoint from the surviving whole pairs. This handles preemption even if Q crosses to another reserve pair.

Now J is empty. If t>gₖ+fₖ₋₁ or t=gₖ+fₖ₋₁=fₖ, P takes Aₖ, giving Q deficit t−gₖ≥fₖ₋₁ on Pₖ₋₁. Even defense applies. The boundary t=gₖ+fₖ₋₁>fₖ belongs instead to the next branch: merely securing a draw there would not prove strictness.

In every remaining case k≥2 and e=gₖ−t satisfies

    −fₖ₋₁ ≤ e ≤ fₖ₋₁,       e < fₖ₋₁ if t>fₖ.

Take w=M_{p(k−1)}. This pick is short: the odd parameter is Mₖ−t=Aₖ+e≥Aₖ−fₖ₋₁>Mₖ₋₁≥w by (1). P continues at an even node and takes Aₖ. The resulting odd parameter for Q is w−e on Pₖ₋₁ minus {w}. This is the signed opening above, on fewer counters.

### Pivot attack

Q at odd parameter Mₖ−e chooses y. If y belongs to reserve pair j, then y−Mₖ≥Aₖ₊₁−Mₖ>fₖ by (1), so y−Mₖ+e>0. P acts at an even node and takes y's partner y′. Q now acts at odd parameter Mₖ−e′ with e′=e+y−y′. Removing j decreases H by gⱼ, and

    |e′| ≤ |e| + gⱼ ≤ fₖ − (H−gⱼ).

An original strict upper inequality remains strict. Apply pivot attack again.

Otherwise y∈Bₖ and y≤Aₖ. The amount still missing for Q is

    u = Mₖ−e−y = Aₖ−y + gₖ−e ≥ Aₖ−y + fₖ₋₁ + H,

because fₖ=gₖ−fₖ₋₁. If positive, Q continues at an even node on C′=Bₖ minus {y} together with the same reserve. Since Δₖ₋₁(C′)=Aₖ−y, even defense applies and strictness is preserved. If u=0, equality passes to P: necessarily y=Aₖ, fₖ₋₁=H=0 and e=fₖ. P draws on the empty set, or takes the signed opening at zero on Pₖ₋₁, using pivot attack with fewer counters. There is no strict assertion in this equality branch. This completes the simultaneous induction.

## 4. Values and every first choice

At the initial even node, even defense with C=Pᵣ and J empty caps the mover's outcome at a draw for d≥fᵣ and forces a loss for d>fᵣ. For d≤fᵣ, the signed opening with e=d gives a win when strict and otherwise at least a draw. This proves the value.

Here we check the **other** openings, inducting on the number k of pairs. Work at 0≤d≤fₖ. If gₖ>fₖ₋₁ then any opener x<Mₖ loses: the answer Mₖ in even defense gives t′=d+gₖ>fₖ₋₁. This includes k=1.

Suppose gₖ≤fₖ₋₁, so fₖ=fₖ₋₁−gₖ and fₖ₋₁>0. Opening Aₖ loses: the opponent takes w=M_{p(k−1)} then Mₖ. Indeed Aₖ−d≥Aₖ−fₖ₋₁>w so the first response is short; the resulting signed opening on the lower prefix has parameter e=−gₖ−d in [−fₖ₋₁,fₖ₋₁), a strict win for the opponent. Opening Mₖ likewise loses if gₖ<fₖ₋₁: the opponent takes w then Aₖ with e=gₖ−d in that same interval, as in odd defense.

Finally let x∈Pₖ₋₁ be the first pick. The opponent takes Mₖ, handing over even deficit d+Mₖ−x>0. If the opener takes Aₖ now, the opponent acts at odd parameter x−(d+gₖ) on Pₖ₋₁ minus {x}. This is exactly the result of opening x on Pₖ₋₁ at deficit d+gₖ≤fₖ₋₁, where by induction all but w lose. If the opener takes any other z, the opponent takes Aₖ: on C′=Pₖ₋₁ minus {x,z} the new signed deficit h satisfies

    h − Δₖ₋₂(C′) = d + Mₖ+Aₖ−Mₖ₋₁−Aₖ₋₁
                   = d + gₖ + 2(Aₖ−Mₖ₋₁) + gₖ₋₁ > fₖ₋₂,

by (1) and fₖ₋₁+gₖ₋₁≥fₖ₋₂. Hence even defense wins against this deviation.

For gₖ<fₖ₋₁, w already works by the signed opening. When gₖ=fₖ₋₁, d=fₖ=0 and Mₖ works. The pick w works too: use pivot attack at p(k−1) with **all** later pairs through k in reserve. Their widths sum to f_{p(k−1)}, so e=0 is allowed. This gives exactly the two drawing choices claimed and proves Theorem A.

## 5. Theorem B: arbitrary deficits with a separated bottom prefix

This section is a separate consequence, using the longest-turn reduction of [1556, §2][1556]. It is not used in Theorem A. Let S={s₁<⋯<sₙ}, n≥1, now of either parity and with **uniform** height L≥2D−1. Put T=sum S. We do not impose (1) above the indicated prefix.

If d≥T the answer is sign(T−d). At d=0 an odd board wins by [1542]; an even board satisfying (1) uses Theorem A. For 0<d<T set

    q = least i with s₁+⋯+sᵢ ≥ d.

If n−q is even the mover wins. Otherwise set

    2r = n−q+1,      Pᵣ = {s₁,…,s₂ᵣ},      E = sum(S minus Pᵣ) − d.

Assume (1) on Pᵣ alone, and write f=fᵣ, w=M_{p(r)}, Z=max S. The exact answer is:

| Case, in order | Value |
|---|---|
| E<0 | sign(f+E) |
| E>f | win |
| E=f=0 | draw |
| 0≤E≤f, f>0, Z>w+E | win |
| 0≤E≤f, f>0, Z≤w+E | sign(E−f) |

For a board consisting of separated pairs, possibly followed by a larger singleton, this classifies **every** integer deficit. Given sorted input the rule takes linearly many arithmetic operations and comparisons.

**Proof.** By [1556, §2][1556], the n−q even branch wins. In the other branch E>Γ(Pᵣ) wins. For E≤Γ(Pᵣ), any q−1 picks can be taken without the turn ending earlier, and each possible 2r-counter remainder U has

    Δ = sum U − sum Pᵣ ≥ 0,
    h = E−Δ,         |h|≤min U.

The original mover continues at deficit −h if h<0; otherwise the opponent acts at deficit h. The case q=1 is the empty selection with h=−d<0. This is the exact selector of [1556], not a restriction to one possible first turn. All such U inherit the uniform height. Section 2 transfers their values to the two-level tree, where the ambient extras above Pᵣ are allowed in even defense.

When E<0, leaving Pᵣ yields sign(f+E). If −E≥f, every possible U gives the original mover t=−h−Δ=−E≥f in even defense, strictly for −E>f. Thus the value is exact. For E>f within the selector, leave Pᵣ to hand over a loss. At E=f=0 leaving Pᵣ draws and every other U has Δ>0, so t=0 in even defense prevents an improvement.

Suppose 0≤E≤f and f>0. If Z>w+E then Z is outside Pᵣ: E≥0 requires q≥2. Leave U=Pᵣ minus {w} plus {Z}. The original mover remains behind by Z−w−E>0 and opens Z. In the two-level tree the opponent faces odd parameter w+E on Pᵣ minus {w}, precisely the signed opening e=−E with |e|≤f and e<f. Thus this wins. The tree comparison proves the value on U, and under uniform height a winning first choice in this tree transfers here as well: the deficit on U is at most D and in fact at most Z−w≤D−1 since w≥s₂. Hence all two-pick child deficits are at most 2D−1, as in §2.

Finally let Z≤w+E. Necessarily w=Mᵣ: if p(r)<r then Z−w≥A_{p(r)+1}−w>f_{p(r)}≥f≥E. Thus gᵣ≥fᵣ₋₁ and gᵣ−fᵣ₋₁=f≥E. When Δ≤E, the only possible U is Pᵣ with Mᵣ replaced by X≥Mᵣ, possibly unchanged: omitting any earlier member costs more than gᵣ≥E. The opponent acts at E−Δ, and the adjusted fold is f+Δ. The result for the original mover is sign(E−f−2Δ), at most sign(E−f).

When Δ>E, the original mover continues. Whatever x is picked in U, the largest remaining y is at least Mᵣ; otherwise U would be Pᵣ with Mᵣ replaced by x, costing at most Z−Mᵣ≤E. Answer y. The even-defense identity on U minus {x,y} gives

    h′ − Δᵣ₋₁ = −E + 2(y−Mᵣ) + gᵣ ≥ fᵣ₋₁,

strictly for E<f. This means the original mover cannot improve on sign(E−f); leaving Pᵣ attains it. This proves Theorem B.

## 6. Prior work, scope and checks

The [2015 paper][original] asks about optimal play from a tied start on consecutive labels of even total. The [formal statement][formal] and [community problem][target] still list that challenge as open at this check. See also [the Cowgill collaboration][cowgill] for related reductions and tests. The present high-board family does not imply that the relevant positions can be forced from such starts. [1542, §4][1542] separately supplies cooperative entry in its stated range.

The [Collé project][colle] analyzes geometrically spaced unit pairs in a different regime. [1246] uses a prefix potential for unit pairs at high translation, including tightly spaced configurations not covered by (1). In its overlap with (1), the unit-width fold alternates between 1 and 0. Here varying widths are permitted without a common width lattice, and the reserve and preemption arguments classify all opening picks. [1542], [1556] and [3087] supply the stated height and selector reductions. The web and repository checks on 2026-12-14 and 2026-12-15 (UTC) were not exhaustive; no priority, formal certification or external review is claimed.

Run `sha256sum -c 3140.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The verifier compares legal single-pick minimax, whole-turn minimax on a separate family, opening choices and both signs of the three strategy bounds. The exhaustive Theorem B integer sweep covers each subset with both endpoints at spans 1 through 10, minimum 2D−1, and deficits 0 through T+1, skipping only queries for which the required prefix fails (1). The grouping sweep uses separated shapes through span 9 at the exact grouping bound or minimum 1. Separate examples include rational inputs and six pairs. The three proof bounds are also tested by literal play on selected large translates with arbitrary holes, overhangs and nonconsecutive reserves. These finite checks supplement the proof.

[original]: https://www.nealen.net/papers/catch-up-a-game-in-which-the-lead-alternates-2015.pdf
[formal]: https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean
[target]: https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two
[cowgill]: https://github.com/bocowgill-collaborations/catch-up-research
[colle]: https://mathematics.distributed.systems/problems/open-erdos-combinatorics.html
[1246]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/high-translated-cutoff-1246/theorem.md
[1542]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/sharp-high-translation-and-entry-1542/theorem.md
[1556]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/all-deficit-paired-prefix-classifier-1556/theorem.md
[3087]: https://github.com/blakestone-x/math/blob/d516f3ab8cc57a5bfb1f7fe91e05e337a11dd48d/Catch-Up-game/exact-pairing-height-two-pair-values-3087/theorem.md
