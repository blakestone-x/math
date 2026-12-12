# The even-base conjecture in OEIS A277056

Classical proof of the recorded even-base formula. No odd-base formula is claimed.

For base b>=2 put R_N=(b^N-1)/(b-1). Let a(b) be the least positive integer k for which kR_N contains every base-b digit for all sufficiently large N. For every even b=2m>=6, we prove

    a(b)=(b-2)b^(m-1)+b^(m-2)+(b^m-1)/(b-1)+m-1.

This is precisely the conjecture printed in the Formula section of https://oeis.org/A277056 (Zabolotskiy and Alkan, September 26, 2016). An equivalent and more transparent expression is

    a(b)=(b-1)(s+1),  s=[1,0,2,3,...,m-1]_b.

For m=3 the displayed s is [1,0,2]_b. The identity between these expressions follows by multiplying the digit sum for s by b-1 and telescoping. The literal conjecture excludes bases 2 and 4. Their actual values are a(2)=2 and a(4)=7, addressed below.

## 1. Exact eventual digit formula

Write k=(b-1)q+r, 0<=r<=b-2.

If r=0, q>=1, then

    kR_N=(q-1)b^N+(b^N-1-(q-1)).

For N larger than the digit length of q-1, the low N-digit block is the digitwise (b-1)-complement of q-1 padded with leading zeros; the high block is q-1, omitted when zero. For q=1 the product is the repdigit b-1, so its digit set is only {b-1}. For q>1 the eventual digit set consists of the digits of q-1, their complements, and b-1.

If r>0 and q=0, the product is a repdigit and is not pandigital. Suppose q>0 has length ell with digits d_0,...,d_(ell-1), least significant first. Set e_0=0 and, for 0<=i<ell, set

    t_i=r-d_i-e_i+b e_(i+1),
    e_(i+1)=1 if d_i+e_i>r, and 0 otherwise.

For N>=ell+2,

    kR_N=q b^N+(rR_N-q).

The low block has digits t_0,...,t_(ell-1), followed by r-e_ell, followed by r in every remaining position. Consequently the exact eventual digit set is

    {d_i:0<=i<ell} union {t_i:0<=i<ell} union {r,r-e_ell}.

In particular its cardinality is at most 2ell+2. This description is exact, not a finite-length heuristic.

## 2. A matching-path lemma

Fix even b=2m and 1<=r<=b-2. On vertices 0,...,b-1 put an edge between DISTINCT x,y when x+y is congruent to r or r-1 modulo b. Ignore loops. This graph is one path. Here is an explicit order of its vertices.

If r=2t is even, the order starts at t and is

    t, t-1, t+1, t-2, t+2, ..., t-m  (mod b).

If r=2t+1 is odd, it is

    t, t+1, t-1, t+2, t-2, ..., t+m  (mod b).

Successive edges alternate between the two congruences. The vertices are distinct and exhaust all b residues; the endpoints are the two fixed points of the even-sum involution. Thus no other edges occur. A path with an even number of vertices has a unique perfect matching, and a path with an odd number has none; this follows by successively matching an endpoint to its only neighbor.

We need two consequences, with positions numbered from zero.

(A) After deleting r-1 and r, a perfect matching exists only when r=1. For r=2t>=2 their positions are 2t-2 and 2t, both even, leaving an odd component between them. For r=2t+1>=3 the positions are 2t-1 and 2t+1, both odd, again leaving an odd component. For r=1 the deleted positions are 0,1. The remaining unique matching has every edge x+y congruent to 1 modulo b, and in fact x+y=b+1 because its vertices are 2,...,b-1.

(B) For r>=3, after deleting 0,1,r-1,r, a perfect matching exists exactly when r is odd. If r=2t>=4 the deleted positions are four consecutive positions 2t-3,...,2t, beginning at an odd position: the initial component has odd length. If r=2t+1>=3 the deleted positions are 2t-2,...,2t+1, beginning at an even position, so both remaining components have even length. In this case the matching is exactly the involution x -> r-x modulo b. Indeed it has no fixed point and the deleted set is invariant under it, so it supplies a perfect matching, which must be the unique one. Its high-sum edges (x+y=r+b) are precisely the pairs among r+1,...,b-1. There are (b-r-1)/2 such edges.

## 3. Multiples of b-1

The case q=1 is unsuccessful. For q>1, complementation partitions the digits into m pairs {j,b-1-j}, 0<=j<m. The eventual digit set in Section 1 is complete exactly when the digits of q-1 meet every pair. In particular, the pair {0,b-1} must also be met: the extra middle digit b-1 does not itself supply zero.

Thus q-1 has at least m digits. Among all integers whose digits meet every pair, the smallest has exactly m digits and is

    s=[1,0,2,3,...,m-1]_b.

To minimize lexicographically, the leading digit is 1 (0 is not allowed), the next is 0, and then the smallest representative of each remaining pair is used in increasing order. This uses each pair exactly once; a longer integer is larger. Hence the least successful multiple of b-1 is k_*=(b-1)(s+1), and it is successful.

## 4. Excluding smaller nonmultiples: short q

Suppose r>0 and k<k_*. Then q<=s, so q has at most m digits. Length ell<=m-2 is impossible by the bound 2ell+2<b.

If ell=m-1, the final carry must be e_ell=1; otherwise at most 2ell+1=b-1 digits occur. All the 2ell digit occurrences d_i,t_i and the two distinct extra digits r,r-1 must then be distinct, since their total number is b. Each pair {d_i,t_i} is an edge of the graph in Section 2, and the pairs form a perfect matching after deleting r-1,r.

By (A), r=1 and every edge has d_i+t_i=b+1. But the carry equation gives

    d_i+t_i=r-e_i+b e_(i+1).

For r=1, the value b+1 forces e_i=0 and e_(i+1)=1 for EVERY position. Two consecutive such transitions are impossible. There are ell=m-1>=2 positions. This excludes the case.

## 5. Excluding smaller nonmultiples: q of length m

Since q<=s and s begins with 10, every such q begins with 10. Its top two digits are d_(m-1)=1 and d_(m-2)=0. At the zero digit, the outgoing carry is zero for every r>=1. At the leading one, the outgoing carry is again zero. Thus e_m=0, t_(m-1)=r-1, and t_(m-2) is r or r-1.

If r=1, the five occurrences consisting of the two top q digits, the two top t digits, and the middle digit r use only digits 0 and 1. If r=2, these five occurrences use only digits 0,1,2. The remaining m-2 positions supply at most 2m-4 digits, so neither case can cover all b digits.

For r>=3 these five occurrences use exactly the four digits 0,1,r-1,r, with one repetition. There are exactly b-4 remaining digit occurrences d_i,t_i, 0<=i<m-2. To cover all b digits they must therefore be distinct and form a perfect matching after deleting those four digits.

By (B), r is odd and every remaining edge has sum congruent to r, not r-1. The carry equation then forces e_i=0 at every remaining input position. A low-sum edge has output carry zero; a high-sum edge has output carry one. There can therefore be at most one high-sum edge, and if it occurs it must occupy the highest remaining position i=m-3. Because r<=b-2 is odd, r<=b-3, and (B) gives at least one high-sum edge. It follows that (b-r-1)/2=1, so r=b-3.

The unique high-sum edge is {b-2,b-1}. Therefore the third leading digit of q must be at least b-2. But s has third leading digit 2, and b-2>=4. This contradicts q<=s. Every smaller nonmultiple is excluded, completing the proof.

## 6. Small bases and scope

In base 2, k=1 never contains zero, whereas k=2 shifts the repunit and supplies zero, so a(2)=2. In base 4, direct use of the eventual digit formula excludes k=1,...,6 and verifies k=7; hence a(4)=7. The conjectured expression would give 15 at b=4 and is not asserted there. Odd bases are not covered.

## Verification and prior-source check

The attached standard-library checker independently compares the eventual digit formula with actual long-repunit products, audits both graph matching claims in finite bases, and runs exact digit-mask dynamic programming for finite bases. The proof above, not those finite checks, establishes the all-even-base result.

The current OEIS page explicitly labels this even-base formula a conjecture. Targeted searches for A277056 with proof/solved/Lean and a default-branch search of blakestone-x/math found no prior proof; this is a preliminary priority check, not an exhaustive literature certification. The accessible primary page also provides values through base 14, agreeing with this formula at the even bases. No OEIS submission or external communication has occurred.
