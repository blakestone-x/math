# Catch-Up: a paired-prefix classifier for arbitrary deficits

Write the remaining positive counters in increasing order as S={s₁,…,sₙ}, n≥1. Put L=s₁, M=sₙ, D=M−L, T=sum S, and assume

    L ≥ 2D−1.

Use [actual multi-pick Catch-Up](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean): the mover trails by d or is designated at a tie. Pick at least once, continue while behind, and pass on equality or overtaking. Exhaustion short loses; exhaustion at equality draws. Write V(S,d)=+1,0,−1 for win, draw, loss for the mover.

**Result.** The rule below classifies every integer deficit d≥0, with no upper bound by M. On disjoint adjacent pairs, or such pairs followed by a single larger counter, it is a linear scan of the sorted counters. For one query it suffices that the relevant **bottom prefix** consists of adjacent pairs; the rest may be irregular. For all shapes the result gives a translation law depending on the longest possible first turn, and reduces any remaining case to the even-board kernel of [1542](../sharp-high-translation-and-entry-1542/theorem.md). The general subset step is not claimed to be linear.

## 1. The rule

Write B_i and C_i for sums of the i smallest and i largest counters, respectively, B₀=C₀=0. For an even set U define Γ(U) as the sum of the gaps in its sorted adjacent pairing, so Γ(U)≤span(U) when nonempty and Γ(∅)=0. Call a prefix **paired** if each gap in this pairing is one. For a paired prefix of r pairs with increasing bases A_i use [1246](../high-translated-cutoff-1246/theorem.md)'s cutoff

    f₀=0,  f₁=1,
    f_i = f_{i−1}+1    if A_i−A_{i−1} ≤ f_{i−1}+1,
          f_{i−2}      otherwise.                                  (i≥2)

If d>T the mover loses; at d=T the game draws. For d=0 use 1542: odd size wins (including a singleton), a paired even board wins for odd r and draws for even r, and other even boards use its fixed-deficit recursion.

Now suppose 0<d<T. Take

    q=min{i:B_i≥d}.

This is the **maximum** length of a first turn, not necessarily the minimum. No q picks can leave the mover behind, and taking the smallest first realizes length q.

* If n−q is even, the mover wins.
* Otherwise put 2r=n−q+1 and let P={s₁,…,s₂ᵣ}, Z=max P. Define

      E=C_{q−1}−d.

  If E>Γ(P), the mover wins. For E≤Γ(P) use the next table when P is paired, and §2's subset rule otherwise.

**Paired-prefix table** (E≤Γ(P)=r). Parity here is that of E+r, equivalently T+d.

| Condition | Outcome |
|---|---|
| E<0 | Draw if parity is even and −E≤f_r; loss otherwise |
| E≥0, odd parity | Win |
| E≥0, even parity, E>f_r | Win |
| E≥0, even parity, E=f_r=f_{r−1}+1 and M−Z>f_r | Win |
| Remaining E≥0, even parity | Draw |

The strict overhang condition in the fourth row matters. For S={11,12,13,14,15,17} and d=30, q=3, P={11,12,13,14}, E=f₂=2. Taking the largest two, 15 and 17, hands over a draw. Taking 14,15,17 wins: it hands over deficit 16 on {11,12,13}, where every pick leaves a loss for the same mover.

For already sorted input the paired rule uses O(n) arithmetic operations and comparisons, not a claim of O(n) bit cost. All prefixes of even size are paired on a board of adjacent pairs possibly followed by one larger singleton. The singleton-only case needs no cutoff calculation.

## 2. Longest turn and the residual kernel

Suppose n−q is even. Take the smallest q−1 counters, still trailing by d−B_{q−1}≤s_q. The remaining board is odd and inherits the height bound. By 1542 the same mover wins for size at least three. For size one the shortfall is strictly below the last counter since d<T. This proves the first case.

Now n−q is odd. If E>Γ(P), taking the largest q−1 counters gives the desired win whenever E≤L: take their largest last, so the pre-final sum is strictly below d. Indeed the largest selected counter exceeds E (a singleton with excess E has value d+E). The opponent loses on P at deficit E by 1542.

If E>L then q≥2, n≥3. Replace the set of q−1 largest counters by the q−1 smallest through successive swaps, each replacing a selected counter by its unselected immediate predecessor in S. Such a swap exists until the selected set is the bottom prefix. Excess decreases from E to B_{q−1}−d<0 by steps at most D−1, since there are at least two positive gaps in S. At the first excess e≤L we have

    e > L−(D−1) ≥ D.

Again the selected counters can be taken with the largest last; the opponent loses at this excess on the even complement, whose Γ is at most D and whose minimum is at least L.

**Subset rule.** Suppose E≤Γ(P). Any q−1 distinct counters may now be picked, without the turn having ended before the last of those picks. For q≥2 this follows from

    C_{q−2} ≤ C_{q−1}−L < d

since Γ(P)≤D<L when n≥3. For q=1 the prefix is empty. For each possible even remainder U of size 2r put

    Δ(U)=sum U−sum P,    h=E−Δ(U).

After these picks the original mover leads by h. If h≥0 the opponent acts, including at a tie; if h<0 the original mover continues. The empty prefix has h=−d<0. Also |h|≤min U: for h≥0 use h≤Γ(P)≤D≤L, and for h<0 adjoining the smallest counter of U to the prefix gives q counters totaling at least d. Consequently the exact answer is

    max over U of    V(U,−h)   if h<0,
                    −V(U,h)    if h≥0,

with each even-board value in the fixed-deficit kernel of 1542.

**All-shape translation.** For any integer t≥0 translate every counter by t and d by (q−1)t, starting with 0<d<T. The inequalities B_{q−1}<d≤B_q preserve q and the translated deficit stays short of the new total. The values of E, Γ(P), Δ(U) and h do not change. By the even translation law of 1542 and the preceding cases, the outcome is unchanged. This concerns the value; it need not preserve the entire play tree.

## 3. Why the paired table controls all choices

Assume P is paired and E≤r. Let P_i be the first i pairs, and for any set U of size 2i in S write Δ_i(U)=sum U−sum P_i. We use the following implications from 1246 §§2–3.

* At deficit u, with parity that of u+sum U, the mover loses if

      u−Δ_i(U) ≥ 1+(i mod 2)     for odd parity,
      u−Δ_i(U) ≥ f_i+2           for even parity.

* For even parity, protect a specified player. Write h for the other player's score minus the protected player's score. If h+Δ_i(U)≤f_i, the protected player can avoid losing **except possibly** when all of the following hold: i≥1, f_i=f_{i−1}+1, h+Δ_i(U)=f_i, the other player acts, and U is P_i with its maximum replaced by some counter at least that large.

For clarity about scope, here these implications are used only at absolute deficits at most min U. They apply even if S above P is unpaired. Embed S in a paired superset by appending to P all consecutive counters Z+1,…,M, adding M+1 if needed to complete the final pair. Translate that superset upward far enough that its minimum is at least twice its span and at least the absolute deficit plus Γ(U). This meets 1246's invariant hypotheses for the translated U; that proof allows arbitrary even subsets of its paired board. The first i pairs, Δ_i and f_i are unchanged up to translation of the counters. Since U already inherits 1542's height and the absolute deficit is fixed and at most min U, its value, hence also which side can avoid loss, is unchanged. The empty child, when needed, is handled directly.

At the end of the q−1 picks in §2 use the opponent as the protected player. The signed h is exactly as there, and

    h+Δ_r(U)=E,     h+sum U ≡ E+r ≡ T+d   (mod 2).

**Negative E.** The original mover still acts in every case. Their unsigned deficit u satisfies u−Δ_r(U)=−E. If parity is odd then −E≥1+(r mod 2) by positivity and parity. If parity is even and −E>f_r then −E≥f_r+2, since f_r≡r mod 2. In either case all choices lose. Otherwise the opponent is protected by the second implication (a rise has positive cutoff, so the exception is impossible at negative E). Leaving P by taking the largest q−1 counters gives the original mover a draw at −E by the paired corollary of 1542. Thus the value is a draw.

**Nonnegative E.** Leaving P hands the opponent deficit E. For odd parity with E>0 this loses for the opponent, and likewise for even parity with E>f_r. At even parity with E≤f_r, leaving P gives a draw. To improve that draw the second implication requires its exception: E=f_r=f_{r−1}+1 and U=P with Z replaced by some X≥Z. Moreover the original mover must act, so h=E−(X−Z)<0. This is possible only when M−Z>f_r.

**Replacement win.** We show the exception just identified really wins for the original mover, and treat odd parity at E=0 at the same time. For the even case choose X=M with X−Z>E. For the odd case E=0 forces r odd and q≥2, so again X=M>Z. Leave U=P minus {Z} plus {X} by taking its complement. The original mover is still behind by X−Z−E and takes X, handing the opponent deficit Z+E on P minus {Z}.

Every pick y there is strictly below Z+E. For r=1 the opponent exhausts the board short. Otherwise the opponent remains behind by u=Z+E−y on R=P minus {Z,y}. We have u<D≤L since Z+E<X≤M and y≥L. Also

    Δ_{r−1}(R)=Z−1−y,    u−Δ_{r−1}(R)=E+1.

At even parity this is f_r+1=f_{r−1}+2. At odd parity it is one and r−1 is even. Thus the loss implication applies after **every** y. This proves the replacement win and completes the table.

## 4. Uniform first-turn bands and reachable examples

A separate consequence of 1542 needs no paired prefix. Fix 1≤q<n and k=n−q. The following intervals of positive d, when nonempty, force **every** first turn to use q counters, with the same outcome under optimal continuation regardless of the q chosen:

| Remaining k | Inclusive interval | Original mover |
|---|---|---|
| even | C_q−L ≤ d ≤ B_q−Γ({s_{q+1},…,s_n})−1 | wins |
| odd, at least three | C_q−L ≤ d ≤ B_q | loses |
| one | C_q−L+1 ≤ d ≤ B_q | loses |

Indeed C_q−L>C_{q−1}, so every q−1 picks remain short and any q complete. The excess is between zero and L, strictly below L for k=1. Thus the two odd rows follow at once from 1542. For even k and remainder U, the excess minus Γ(U) is

    T−d−(sum U+Γ(U)).

The parenthesized quantity equals twice the sum of the even-ranked members of U, so is largest on the top k counters. The stated upper bound on d therefore makes the excess strictly greater than Γ(U). This proves the even row. In particular a common narrower band for both parities is

    C_q−L+1 ≤ d ≤ B_q−D−1,

with all excesses between D+1 and L−1.

In the even-total game on [1,195], take either remaining set

    S={100,101,105,107},    S′={100,101,104,105,107}.

Both have 2-pick narrower band [113,193]. At d=151 on S the mover wins regardless of the two picks. On S′ the mover loses regardless of the two picks. Their sums are 413 and 517, and in both cases the largest hole is 195. Thus 1542's entry theorem (L=100, 195≤2L−3) realizes both positions after opening 1 and reply 2, since the sums and d are odd. These are **possible histories**, not forced entry or an initial minimax determination. The [initial draw conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two) remains open.

## 5. An optional criterion for translating the entire play tree

This criterion does not require high shape. Let 0=e₁<⋯<eₙ be fixed integer offsets, with counters L+e_i and deficit aL+b for fixed integers 0≤a≤n and b, at positive integer bases L with nonnegative deficit. For −n≤c≤n define

    H(c) = sum of the floor((n+c)/2) largest offsets
           minus the sum of the floor((n−c)/2) smallest offsets.

Every labelled history has the same pass, continue and terminal decisions at all bases satisfying

    L > H(a−1)−b,    and, if a<n,    L > H(−a−1)+b.

Indeed assign disjoint groups of offsets to the original mover and the opponent, with cardinality difference c and offset-sum difference z. The signed lead is (c−a)L+z−b. For fixed c the maximum z is H(c): use largest offsets on the positive side and smallest on the negative, using as many on each side as possible since adding one to both cannot reduce the maximum. The minimum is −H(−c). The function H is nondecreasing, since increasing c by one adds a nonnegative offset on the positive side or removes one on the negative side.

For c<a the sign must be negative and for c>a positive to agree with the eventual comparison at large L. The worst inequalities occur at c=a−1 and c=a+1 respectively by monotonicity; c=a is independent of L. This proves the criterion, even for checking whether taking every remaining counter would catch. The two strict inequalities are exact for agreement with the eventual signs on **all disjoint assignments**, since the extrema are attained. They are only sufficient for actual legal histories, which need not realize the extrema.

## Checks

Run `python3 check.py` with assertions enabled and compare `replay.txt`. The checker compares with literal single-pick minimax (including same-turn continuations), tests translated values, enumerates all first-turn choices in the finite band checks, and checks signed-assignment thresholds. The proof does not require computation. No priority or formal-verification claim is made.
