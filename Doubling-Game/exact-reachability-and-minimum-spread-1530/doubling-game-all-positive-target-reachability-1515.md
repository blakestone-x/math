# Complete arbitrary positive-target reachability for the doubling game

Primary source Schürenberg–Freudenberg arXiv:2612.34504v1 “Fair balancing of numbers under the doubling rule”, 21 Dec 2026, https://arxiv.org/html/2612.34504v1. Their Theorem 2 characterizes reachability of a *fair* multiset. We prove a full characterization for *every positive target multiset*, and a strong-component theorem underlying it. This subsumes the minimum-spread result 1510. We use their elementary odd-gcd and odd-count invariants, Lemma 4.4 two-field cycle, Lemma 4.5 measuring cup, and in the single-even case Lemma 4.7. Novel step is a reversible half-cup toggle plus descent of odd part of cup. No claim about fixed labeled-target permutations (only multiset), shortest complexity or targets with zero fields. Targeted search 22 Dec found no matching arbitrary-target result. Fresh audit requested.

## 1. Exact theorem

Let k≥3, initially positive integer counts d and desired positive integer target multiset t of same total. Let G=gcd(d). Necessary conditions:
(i) every target count is divisible by G;
(ii) odd part of gcd(t) equals odd part of G;
(iii) after division by G, target odd count does not exceed initial odd count.
There is one extra condition:
(iv) if all normalized target counts are odd, the normalized target multiset must equal the initial normalized multiset.

**Theorem.** Conditions (i)–(iv) are sufficient. Equivalently for normalized gcd-one initial state, all positive multiset targets of same total with odd gcd part one and no larger odd count are reachable, except an all-odd target can only be reached if it was the initial multiset.

**Necessity.** Every move is integer linear and preserves divisibility by G, so division through by G commutes with moves. Odd gcd part is invariant, and odd count cannot increase (source Invariants 1 and 2). Once any field becomes empty it stays empty; positive targets must be reached through positive states. If target normalized all odd then initial all odd and any move between two odd positive counts decreases odd count by two, so no move can have occurred. The target multiset must be identical. All conditions necessary.

The proof of sufficiency uses the following stronger statement.

**Strong component lemma.** Fix k≥3, total M, and a mixed parity number 1≤o<k. All positive gcd-one multisets with exactly o odd counts lie in a single strongly connected component under moves each involving one odd and one even field. Every step preserves positivity and odd count; it is reversible by a finite sequence of legal odd–even moves. In particular no forward-only even–even moves are needed.

Note: graph on multisets identifies permutations of field names. All arguments construct explicit legal moves on actual fields, but combining paths to equal canonical multisets may relabel the second path. This is appropriate for the source's unlabeled fair/spread targets. No arbitrary fixed label claim.

## 2. Elementary reversible moves

For any pair consisting of positive odd and even counts, their sum S is odd. Fix an ordering of the two field labels, write x for one count. The forced move within this pair replaces x by least positive residue 2x mod S, by source Lemma 4.4. Since doubling is a permutation modulo odd S, every such move is reversible by iterating legal moves on this pair, and no field can be emptied or odd count reduced.

Consequently we may freely use the following inverse moves:
- if one field has even count 2a, and another has odd count p, inverse halve the even field and transfer a to the odd field, obtaining a,p+a;
- this inverse is legal in the reversible sense: the resulting pair has opposite parity, both positive, and forward from p+a>a pays a to the half-field restoring 2a,p; odd total cycle realizes inverse.

With a fixed even cup Z=2u, u odd, and opposite-parity noncup pair (p odd,f even), assume f>u. Define a **toggle** that transfers u from f to p, swapping their parities and restoring the cup:
1. inverse halve Z into odd p, obtaining Z=u odd, p+u even;
2. f pays u to Z, restoring cup Z=2u and leaving f−u odd.
Both steps are reversible odd–even moves; both counts positive. The net effect on noncup pair is (p,f)→(p+u,f−u). It swaps the sole local odd count, not the global number.

## 3. Obtain a cup2 with reversible moves (at least two even fields)

Assume at least one odd field and at least two even fields, with global gcd1. Choose any even field; repeatedly inverse halve it into an odd field while its half is even, until it has count c=2u with u odd. These moves preserve all parities and positivity. We now iterate to decrease u.

If u>1, some noncup count x is not divisible by u, since all counts including 2u otherwise have common divisor u. Pair x with any noncup field of opposite parity; one exists because at least one odd and at least two even fields, and the cup is even. Mark the label of x and let S be this pair's fixed odd total. While its current x>u, do one of:
- if x even, inverse-double this pair to replace x by x/2 (and other count by S−x/2);
- if x odd and other count f=S−x>u is even, apply cup toggle to make x+u even, then inverse-double this pair, giving new x=(x+u)/2;
- if x odd and f≤u, then f is positive even and f<u, so stop with the small count f.

The first two alternatives strictly decrease x and preserve nondivisibility by u (because x/2 or (x+u)/2 divisible by u would imply old x divisible by u). They are all legal: inverse-doubling in an odd-total pair is reversible, and the toggle requires f>u. Hence after finitely many repetitions a field has count z with 0<z<u; equality x=u is excluded by nondivisibility. This field has count smaller than the old cup's odd part.

If z is even, inverse halve it into an odd field until it has count 2v with odd v≤z/2<u. If z is odd, choose any even count >z and let it pay z to that odd field, obtaining new cup 2z and leaving the payer odd and positive. Such an even payer exists: the old cup is 2u>z. Set v=z<u. Thus in all cases obtain new cup with strictly smaller odd part. All moves are reversible odd–even. Global gcd remains one, since odd gcd part is invariant and at least one odd field remains. The fixed number of even fields remains at least two. Iterate until u=1, obtaining cup2.

For k≥3 with exactly one even and at least one odd, there are at least two odds. In this case source Lemma 4.7 supplies a cup2 using only reversible odd–even moves: in its proof the case of a nonmultiple even donor cannot occur because the only even field is the cup itself. Its other case uses only an odd donor, an odd recipient and the cup, so the first transfer move is odd–even and the subsequent pair cycle is odd–even; its final reduction moves likewise odd–even. The iteration terminates exactly as in their lemma. Thus all mixed parity cases yield cup2 by reversible moves.

## 4. Canonicalization and strong connectivity

With cup Z=2 fixed, any chosen noncup opposite-parity pair of odd total S can be transformed to any other *labeled* pair of positive counts summing to S, using reversible odd–even moves and returning cup2.

Indeed pick one label with count x. If x=1 stop. If x>1 is even, inverse-double that pair to x/2. If x>1 is odd, the other count is positive even≥2; use the cup toggle with u=1 to make x+1 even and inverse-double the pair to (x+1)/2. Both strictly decrease x, so obtain x=1. The same reduction from any desired pair also reaches labeled x=1, hence reversing that reduction gives a path to the desired pair. The cup stays at 2 throughout the full composite operations.

Keep the cup fixed. For every additional even field, pair it with any odd field and use this local reachability to set the even field to exactly 2, transferring all surplus to its odd partner. This makes all even fields equal to 2 while preserving positivity and parity. If exactly one even field existed, this stage is empty.

Finally, when o≥2, use the source Lemma 4.5 measuring cup2 to transfer pairs of tokens from each odd field except a designated one to that designated odd field, until every other odd field equals 1. Here both donor and recipient are odd, so each use consists only of reversible odd–even moves and restores the cup. When o=1, this stage is empty. The canonical multiset is:
- k−o copies of 2;
- o−1 copies of 1;
- one odd count M−2(k−o)−(o−1).
This last count is positive because any mixed state of this parity has M≥2(k−o)+o. Every state of fixed k,M,o,gcd1 reaches this same multiset by reversible odd–even moves. Reversing the second state's path (after relabeling the canonical fields) gives mutual reachability. This proves the strong component lemma.

## 5. Reduce the odd count to any admissible smaller positive count

Normalize by G. Suppose target has t_o odd counts with 1≤t_o<k, odd gcd part one, and initial o≥t_o. Initial o and target t_o have same parity since total M fixed. If o>t_o, it is at least t_o+2≥3. If two odd counts unequal, perform the move between them (larger pays smaller). It leaves both positive even, reducing o by exactly two. If all odd counts equal x and at least one even field y≠2x exists, first perform a legal move between x and y. Since parity differs the counts are unequal; the resulting odd count |x−y| is not x (equality would require y=0 or 2x). Another odd count remains x. We now have unequal odds and may reduce by two.

If no even field exists and all odd counts equal, gcd1 implies x=1 and M=k; no positive target has fewer odds at that total. If there are even fields but all equal 2x, gcd1 implies x=1, so M=2k−o; a positive target with fewer odd counts has minimum possible total 2k−t_o>M. Both obstructions contradict target existence. Thus reduction can always continue to t_o. Since there is always an odd field, gcd remains one by the odd gcd invariant. If initial all odd, at least one reduction gives an even field. Once odd count equals t_o, the state and target are mixed gcd-one positive multisets, so the strong component lemma finishes.

## 6. All-even targets

Now normalized target has no odd counts, and odd gcd part one. Its gcd is 2^a, a≥1. Its total M is even, hence the normalized initial gcd-one state has even positive odd count o≥2 (at least one odd, so at least two). Construct a positive predecessor of the target by inverse halving one coordinate of minimum 2-adic valuation a, adding that half to any other coordinate. In the previous state the minimum valuation is exactly a−1: both involved coordinates have odd multiples of 2^{a−1}, all others still divisible by 2^a. This inverse step is a valid *reverse* of the actual forward move from the receiving half-field's partner (which now has its old positive count plus that half), without claiming this reverse is itself a legal forward move. The odd gcd part is unchanged because it is invariant along the corresponding forward move.

Repeat this reverse construction exactly a times. At the end there is a positive predecessor with gcd1 and exactly two odd fields (the final two affected coordinates, while all others remain even). Since k≥3 it is mixed. The initial state reaches this predecessor by Section 5, reducing its odd count to two if necessary. Follow the recorded forward moves to the desired all-even target. This proves sufficiency in the final case.

The all-odd target case is exactly condition (iv). The theorem follows.

## 7. Consequence and limits

This characterizes arbitrary positive multiset targets, substantially extending the source's fair-only reachability theorem and hence providing another proof of the 1510 minimum-spread theorem. Mixed parity SCC structure is explicit. It also shows that all moves necessary to navigate a fixed mixed odd-count component can be realized by odd–even pair cycles, with no parity attrition. We do not claim a polylogarithmic move count: inverse pair steps may cost as many as the multiplicative order of 2 modulo the odd pair total. Even-zero target reachability, arbitrary fixed labels, shortest sequence and two-player strategies are separate questions.

## 8. Upgrade to fixed labeled target tuples (15:17 UTC)

In fact the strong component lemma and reachability theorem also hold on the actual labeled field tuples, not only multisets. After reaching a canonical multiset (all even fields2, odd mass distributed as above), choose any prescribed set E* of k−o labels for the final even fields and a prescribed residual odd label j* outside E*. We can arrange these labels by reversible odd–even moves:

If there are at least two even fields, let E be the current even label set. If E∩E* is nonempty, keep a field of this intersection fixed as cup2. For each current even label i∈E\\E* and desired even label j∈E*\\E, the noncup pair (i,j) has counts (2,p odd). By labeled local pair reachability in Section 4 with the fixed cup, swap their counts to (p,2). This corrects both labels while preserving the property all evens2. If initially E∩E* is empty, select any even cup and a different even field i (possible since at least two), swap i with any desired-even odd label j via this cup, then reselect j as the fixed cup (it now holds2). The intersection is now nonempty, and perform the same mismatch swaps.

If exactly one even field exists, all other ≥2 fields are odd. If the desired cup label differs from the current cup, use the current cup to transfer pairs from the desired label to another odd field until it holds1. The actual move between old cup2 and desired field1 changes their counts to 1 and2 respectively, placing the cup at the desired label. All moves reversible odd–even.

After arranging the parity label set, keep any even cup2 fixed. Transfer pairs from every odd field except j* to j* until all those fields hold1. This gives a canonical **labeled** tuple, the same for every state with given k,M,o and chosen parity set E*, residual label j*. All steps are reversible odd–even, so the mixed-parity strong component is also connected on labeled tuples. Consequently Sections 5–6 reach the exact labeled target: the desired predecessor of an all-even target is formed with the prescribed labels; the strong component reaches that exact predecessor. For an all-odd target, necessity now says the exact tuple must equal the initial tuple, since no move could have occurred. This is the only change. Thus the full theorem classifies arbitrary positive labeled targets as well.
