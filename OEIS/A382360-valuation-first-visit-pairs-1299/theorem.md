# Exact power pairs in the binary valuation-step greedy sequence

## Primary statement and scope
Let a(1),a(2),... be OEIS A382357: a(1)=1, and a(n+1) is the least positive integer not previously used whose 2-adic valuation differs by exactly one from that of a(n). Let h(k) be the unique position of 2^k, OEIS A382360 (offset zero).

**Theorem.** For every j>=0,

h(2j+1)=h(2j)+1,

and the three consecutive terms starting at position h(2j) are

(2^(2j), 2^(2j+1), 3*2^(2j)).

Moreover h(2j+2)-h(2j+1)>=3. Thus every maximal consecutive run consisting of powers of two is exactly the prescribed pair, never an isolated power or a longer run.

This proves the empirical formula in https://oeis.org/A382360 and the empirical pair observation in https://oeis.org/A382357. This is a narrow structural theorem, not a new proof of the already established full permutation assertion and not an asymptotic for h.

## Queues and existence of all first visits
The integers of valuation k are the increasing queue

Q_k=(2^k,3*2^k,5*2^k,...).

At each visit to a level its least unused queue entry is selected. Indeed all entries at that level have the same eligibility relative to the preceding term, so skipping a smaller unused entry violates greedy minimality. If c_k entries have already been consumed, the next candidate there is (2c_k+1)2^k. The level path starts at zero and moves by one at every step. The next step always exists, because the upper neighboring queue is infinite.

Here is the standard elementary first-visit argument, also present in the canonical A382357 comments. Suppose levels were bounded. Some level k is then visited infinitely often. Its neighboring level l must also be visited infinitely often: otherwise some fixed unused entry B remains there forever, and every successor to a sufficiently late visit at k is at most B. Infinitely many distinct positive integers at most B is impossible. Propagation to the upper neighbor contradicts boundedness. Thus all levels are reached, and their first visits occur in increasing level order. The first entry at level k is 2^k, so h(k) is defined without assuming full surjectivity.

## First-visit toggle
For k>=1, the first visit to k necessarily comes from k-1. Let t be the number of entries consumed at level k-1 by that moment, including the preceding term. Then t>=1. At this first visit to k, the upper queue k+1 is still untouched. The next two eligible queue heads are

lower: (2t+1)2^(k-1),   upper: 2^(k+1).

Since 3<4<5, the next step is upward exactly when t>=2. On the other hand t=1 exactly when the preceding visit to k-1 was its first visit, namely when h(k)=h(k-1)+1.

Define epsilon_k to mean h(k+1)=h(k)+1. The preceding equivalence proves

epsilon_k is true if and only if epsilon_(k-1) is false, for k>=1.

Since a(1)=1 and a(2)=2, epsilon_0 is true. Induction gives epsilon_k true exactly for even k. This proves the formula.

After the first visits to levels 2j and 2j+1, the competing heads are 3*2^(2j) and 2^(2j+2). The former is smaller, giving the third term. For odd k the next first visit to k+1 is not immediate; its time difference is positive and odd because the level walk is nearest-neighbor. It is therefore at least three. Distinctness excludes returning to an already used power, so the stated pairs are maximal.

## Reusable queue lemma
The same toggle proof applies to any nearest-neighbor greedy walk on levels 0,1,..., starting with the first entry of level zero, whose queue entries are distinct positive integers, increasing within each infinite queue, provided that for every k>=1,

Q_(k-1)[2] < Q_(k+1)[1] < Q_(k-1)[3].

Here brackets count entries starting at one. All first visits exist by the bounded-level argument above. If h(k) is the first visit to level k, then h(2j+1)=h(2j)+1 for every j, and the next selected entry is Q_(2j)[2]. Only the first three entries of the queues matter to the toggle; arbitrarily changing their later tails while preserving increasing, distinct integer entries leaves this theorem valid.

## Prior-art screen, 2026-12-12
* Primary entries: https://oeis.org/A382357 and https://oeis.org/A382360 (Remy Sigrist, March 22, 2025). The latter still presents the displayed formula as empirical.
* The full A382357 permutation conjecture already has an accepted Lean proof at https://lefttosolve.com/p/oeis-a382357 and a separate Omega/TrureTuring proof: https://the-omega-institute.github.io/trureturing-mdbook/Blueprint/D5/S3/Combinatorics/Permutation/ValuationStepPermutation.html . Its reviewed blueprint uses queue recurrence and a downward-crossing potential to prove full surjectivity. Those results and the elementary queue formulation are not claimed new here.
* Searches for A382360 proof and A382357 paired powers returned no proof of this exact first-visit identity. The cited blueprint does not state it. Repository default-branch searches for A382357 and A382360 returned no matches. These checks limit duplication; they do not establish historical priority.

## Replay
verify.py compares literal least-unused selection with the queue model, then checks two million queue steps and the published h-prefix through exponent21. This is an implementation check; the first-visit toggle proves the theorem for every exponent.

## Fourth term after a first power pair

The fourth term starting at h(2j) is 5·2^(2j−1) for j≥1,
and is 6 for j=0. Indeed put k=2j≥2. The first visit to level
k−1 immediately follows the first visit to k−2 by the toggle.
Its next step consumes the second entry at k−2. On the second
visit to k−1 the lower head is therefore at least 5·2^(k−2),
while the untouched upper head is 2^k, so the walk goes up.
Thus exactly two entries at k−1 have been consumed when the
first k appears. After the three displayed terms at levels
k,k+1,k, the lower head is 5·2^(k−1), smaller than the upper
head 3·2^(k+1). When k=0 only that upper level is available.
