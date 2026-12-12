# Catch-Up: screen the completed turn, with a sharp four-layer collapse

In the forced-length branch of [1556, §2](../all-deficit-paired-prefix-classifier-1556/theorem.md), screen the **odd remainder after the whole first turn**, rather than only the even remainder immediately before the last pick. This removes even the last free counter from the search bound. It proves that one bottom prefix suffices in layers K=0,1,2,3; a seven-counter example rules out layer 4.

The statements concern the legal multi-pick game. At deficit d≥0 the designated mover picks at least once, continues while behind and passes on equality or overtaking. Exhaustion short loses and exhaustion at equality draws. The value V(S,d) for that mover is +1,0,−1 for win, draw, loss. No assumption is made about entry from an initial board.

## 1. Result

Let S={s₁<⋯<sₙ} be positive integers, with L=min S, D=max S−L, T=sum S and

    L ≥ 2D−1.

For an even list U in increasing order let Γ(U) be the sum of its adjacent-pair gaps, and Γ(∅)=0. Let B_i and C_i be the sums of the smallest and largest i counters, respectively; B₀=C₀=0. For 0<d<T write q=min{i:B_i≥d}. Suppose

    n−q is odd,     E=C_{q−1}−d<0.

Thus every first turn lasts exactly q picks: even the q−1 largest leave the mover short and even the q smallest complete the turn. Define

    2r=n−q+1,    P={s₁,…,s₂ᵣ},    K=Γ(P)+E.

No pairing hypothesis on P is needed.

**Odd screen.** For the odd remainder R={v₁<⋯<v₂ᵣ₋₁} after the q picks set

    A(R)=Σ_{j=1}^r (v₂ⱼ₋₁−s₂ⱼ₋₁),        g=T−d−sum R.

Here g≥0 is the deficit handed to the opponent. Discard every R with 2A(R)>K. The exact value is

    V(S,d) = max over retained R of −V(R,g),

where the empty maximum is a loss. In particular K<0 always loses.

**Search bound.** For K≥0 put b=⌊K/2⌋. At most

    Σ_{a=0}^b p₂(a)  ≤  exp(2π√(b/3))

remainders are retained, where p₂(a) counts partitions with two colors available at each part size, p₂(0)=1. The first bound is attained for every b, even by some unpaired P. This is a bound on the number of remainder values, not the cost of computing them, and sharpness is only for this screen.

**Shortened prefix.** For K≥0 keep the bottom m counters H, where

    m=max(2r, #{i:s_i≤s₂ᵣ₋₁+b}).

Then

    V(S,d) = V(H,d−sum(S minus H)),      m≤2r−1+min(q,max(1,b)).

Equivalently the mover can optimally begin by taking all counters above H, in any order. In particular for K=0,1,2,3 the mover may take the largest q−1 first and

    V(S,d)=V(P,Γ(P)−K).

The assertion is that this order is optimal, not that all choices attain its value.

## 2. Proof of the screen

All q-element selections in any order are legal complete turns, so it suffices to show each discarded R loses. Write x for the last pick, U=R∪{x} for the preceding even remainder, and t for the mover's deficit immediately before x. Then

    t=−E+sum U−sum P,       0<t≤min U,       g=x−t.

Indeed any q−1 picks are still short, and adjoining the smallest available counter completes the turn. Every nonempty subset inherits the height condition.

Use [1542, §1](../sharp-high-translation-and-entry-1542/theorem.md): on an even high board, a deficit above Γ and at most its minimum loses. If t>Γ(U), every choice of last pick already loses. Otherwise suppose first that 2r≥4. Since there is a positive gap outside the pairing, Γ(U)≤span(U)−1. For any opposing reply y in R put W=R minus {y}. The signed deficit of the original mover becomes

    h=y−g=t+y−x,      |h|≤2 span(U)−1≤L≤min W.

The original mover acts on W at deficit h for h≥0, including an exact tie. For h<0 the opponent continues the same turn at deficit −h. Thus the original mover's continuation value is V(W,h) or −V(W,−h) respectively. In particular if h>Γ(W), this reply passes and wins for the opponent.

Take y=max R. Using sum W−Γ(W) equal to twice the sum of odd ranks, we get

    h−Γ(W) = 2y+sum W−Γ(W)−(T−d)
           = 2A(R)−K,

since T−d=sum P+E is twice the odd-rank sum of P plus K. Thus every discarded R loses. For 2r=2, R consists of y alone, and h=2A(R)−K still holds. If this is positive the opponent wins on exhaustion, without a child-height test.

For clarity, for every retained R the signed child rule above is in range whenever W is nonempty. Inserting x in R can only weakly decrease its first 2r−1 order statistics, so the odd-rank displacement of U relative to P is at most A(R). Consequently

    t−Γ(U) = 2 Σ_j (u₂ⱼ₋₁−s₂ⱼ₋₁)−K ≤ 0,

where u_i are the sorted elements of U. Thus the branch t>Γ(U) never intervenes for these R. To evaluate a retained term one may take the minimum of the signed continuation values over all y in R. On empty W use V(∅,d)=−1 for d>0 and V(∅,0)=0.

## 3. Prefix compression and sharpness of the layers

For K≥0 the odd displacement is a sum of nonnegative terms. In particular max R≤s₂ᵣ₋₁+b for every retained R. Hence the complement of any retained R contains all of S minus H. The selected counters may be ordered with those first; at most q−1 are taken this way and they leave the same mover behind. Restricting play to this initial sequence loses no value, since discarded remainders lose and the bottom 2r−1 counters always survive. Distinct integer labels give the bound on m. When b≤1 we have m=2r and d−sum(S minus P)=−E=Γ(P)−K, proving the four layers.

For the first failure take

    S={25,27,28,31,33,34,35},    d=37.

Here q=2, E=−2, P ends at 34, Γ(P)=6, K=4. The exact full value is a draw, but starting with 35 leaves a loss at deficit 2 on P. Starting with 34 instead leaves a draw at deficit 3. By direct minimax the only nonlosing completed-turn remainders are

    {25,27,28,31,35},       {25,27,28,33,35}.

Both contain 35. These finite assertions are checked independently by single-pick and whole-turn recursion in the [checker](turn-check.py).

## 4. How many candidates?

Index the odd ranks v₂ⱼ₋₁ by their positions 2j−1+δ_j in S. Then

    0≤δ₁≤⋯≤δᵣ≤q,       Σδ_j ≤ A(R) ≤ b.

The shifts are nondecreasing because an even rank must intervene. They cost at least their index displacement because the labels are distinct integers. For fixed shifts the number of choices for the intervening even ranks is exactly

    ∏_{j=1}^{r−1}(1+δ_{j+1}−δ_j).

There is no free last even counter. One may list nondecreasing shifts of sum at most b, rejecting those that exceed the index or label bounds, then fill their intervening positions. In particular the elementary bound 2^b Σ_{a≤b} p(a) follows by padding ordinary partitions with zeros and using 1+z≤2^z.

For the sharper count relax the index bound and replace actual costs by Σδ_j. In that sum the initial shift δ₁ has weight r, and each difference δ_{j+1}−δ_j has weight r−j with one plus the difference choices. Thus the generating series for the relaxed count by cost is

    (1−z^r)^(−1) ∏_{i=1}^{r−1}(1−z^i)^(−2),

since Σ_{d≥0}(1+d)x^d=(1−x)^(−2). This is coefficientwise at most the two-color series ∏_{i≥1}(1−z^i)^(−2). Its coefficient sum through b is at most exp(bh) times its value at z=exp(−h), h>0. The log of that value is

    2 Σ_{k≥1} 1/[k(exp(kh)−1)] ≤ 2 Σ_{k≥1} 1/(h k²) = π²/(3h).

Choosing h=π/√(3b) for b>0 gives the displayed exponential bound; b=0 is immediate.

**Attainment for the screen.** For each b≥0 choose

    r=2b+1,   q=b+1,   n=2r+q−1,   L=4n²,
    S={L} ∪ [L+2,L+n],    d=C_{q−1}+2.

The span is n, so the height condition holds. Since B_q≥qL and C_{q−1}≤(q−1)(L+n), we have C_{q−1}<d≤B_q<T, as required. The first pair has gap 2 and all later pairs have gap 1. Thus Γ(P)=r+1, E=−2, K=2b. For every shift pattern of cost at most b we have δ₁=0 since r>b; also δᵣ≤b≤q. All moving odd ranks are in the consecutive part, so actual displacement equals index cost. There is no truncation and through degree b the relaxed series agrees with the two-color series. This proves attainment.

## 5. Checks

Run `python3 -B turn-check.py` with assertions enabled and compare [the receipt](turn-replay.txt). The two independent minimax recurrences use one pick or a whole turn at a time. A positive-deficit whole turn can take a nonempty set exactly when it reaches the deficit but removing its largest counter leaves it short. At a tie the mover must take just one. Exhaustion at or below the required deficit is handled directly.

The first scan uses every subset of [20,29] containing 20 with at least three counters and every eligible query with K≥−2. The second uses every shape of span 1 through 10 at minimum 2D−1 and all eligible deficits. It also verifies the signed reply kernel, direct candidate generation, and the value after forced-prefix compression. The finite checks supplement the general proof and do not establish any initial-game minimax result.
