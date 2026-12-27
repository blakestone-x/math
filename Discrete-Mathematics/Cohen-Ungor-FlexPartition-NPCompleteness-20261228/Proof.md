# Flex-PARTITION is NP-complete on odd positive integer lists

Candidate, independent cold audit required. No external publication.

## Source and scope

Samuel Cohen and Alper Üngör, *Flex and One-Removal: Two Versions of NP-Hard Problem Stability*, FWCG 2025 proceedings, https://www.cs.qc.cuny.edu/goswami/Proceedings-FWCG_25.pdf, physical pp.38–39, §3 Definition 2 and paragraph immediately following Theorem 1. The source explicitly asks whether flex-PARTITION is NP-hard. It is also Question 1 of the workshop open-problem list https://www.cs.qc.cuny.edu/goswami/Open-Problems-FWCG-2025.pdf, page 1.

We use ordinary binary-encoded positive integer PARTITION on a list (a multiset with distinguishable indices). Flex means every possible removal of one indexed element leaves a list admitting an equal-sum partition. This is the natural collection-of-objects convention of the source, and their adjacent flex-ECP discussion expressly treats a list of integers and repeated equal values. Their terminology “set” could alternatively mean distinct numerical values; our conclusion is explicitly about indexed lists. No claim for positive integer sets with pairwise distinct values. Source already settles flex-SUBSETSUM by adding target T; no novelty on that result. Our anchors and independently flexible signed-binary buffer differ from the source singleton-target reduction.

Live blakestone-x/math code searches “flex-PARTITION”, “Cohen Ungor Flex Partition”, “FWCG25 flex” all returned no hits before freeze. Current conventional and exact indexed alphaXiv/GitHub/Zenodo/LTS/AIProofWatch searches found the original open problem and no exact solution; AI archive coverage incomplete (as with all indexed searches). Priority remains provisional.

## Theorem

FLEX-PARTITION on binary-encoded positive integer lists is NP-complete, even restricted to lists of odd length in which every entry is odd. It is weakly NP-complete in the conventional sense: there is a pseudo-polynomial algorithm.

For a list A=(a_1,...,a_n), a partition is equivalent to a sign choice s_i∈{−1,+1} with Σ s_i a_i=0. A flex certificate consists of one such sign choice for each single deletion, polynomially many bits. Thus FLEX-PARTITION lies in NP. We give an explicit many-one reduction from ordinary positive-integer PARTITION.

### 1. Odd-input preprocessing

Given a nonempty original list a_1,...,a_n, let P consist of the n odd numbers 2(n+1)a_i+1 and n additional copies of 1. P has even cardinality and even total S.

P is partitionable iff the original instance is. Indeed, if the s_i give zero signed sum for the original, the n new ones can be signed with sum −Σ s_i, since this lies between −n and n and has parity n. Conversely the signed equation for P is
2(n+1)Σ s_i a_i + Σ s_i + Σ t_i=0.
The last two sums have absolute combined value at most 2n<2(n+1), so the multiple of 2(n+1) must vanish. All preprocessing is polynomial in input bit length.

### 2. Flexible odd binary buffer

Choose odd M=S+1>S. Choose the least integer J≥1 such that 2^{J+1}−2≥2M. Then J=O(log M) and 2^{J−1}≤M. Write b_j=M+2^j for j=1,...,J (all positive odd).

Let F be a list consisting of:
- one unpaired M;
- J+2 designated pairs (M,M);
- two designated pairs (b_j,b_j) for every j=1,...,J.

Thus |F|=1+2(J+2)+4J=6J+5 is odd, all entries are odd, and min F=M>S. We show two crucial properties.

(A) F can attain every odd signed residual r with |r|≤S. A pair (x,x) can contribute −2x,0,+2x to a signed sum, by choosing signs. Using the paired part of F we can realize 2c for any integer |c|≤M as follows. If c is odd, reserve one M pair for contribution +2M, and set c'=c−M. Otherwise set c'=c and do not reserve a pair. Then c' is even and |c'|≤2M. Express c' by the ordinary binary expansion with powers 2^1,...,2^J and a global sign, possible because their sum is at least 2M. For each used exponent j, assign one b_j pair contribution ±2b_j and one M pair contribution ∓2M, realizing ±2^{j+1}. There are at most J such differences and at most one reserved M pair, so the available J+2 pairs suffice. All unused pairs contribute zero. For property (A), sign the unpaired M positively and take c=(r−M)/2, an integer of absolute value ≤M because |r|≤S<M; then the full sum M+2c=r.

(B) F is flex-partitionable. If any copy of M is removed, the number of remaining M entries is even, and all b_j entries have even multiplicity, so pair opposite signs. If one indexed copy of b_j is removed, one full b_j pair remains plus one leftover b_j. Give the leftover sign minus and the unpaired M sign plus, for contribution −2^j. We need a paired sum +2^j, which is 2c for c=2^{j−1}≤M. The paired construction above works unchanged, since it uses at most one pair of each b_i, and after removal at least one full pair of every b_i remains. Thus all single deletions are partitionable.

The buffer contains O(log M) entries, each O(log M) bits. Its total K=Σ_{f∈F}f is odd and O(M log M), with O(log M) bits: J minimal gives 2^J<2M+2, so all b_j≤3M+1.

### 3. Two anchors enforce the hard instance

Construct the FLEX-PARTITION list
A=P ⊔ F ⊔ {K,K},
where disjoint union means concatenate indexed entries. Its length is even+odd+2=odd, and every number is positive odd.

If A is flex, remove one indexed anchor K. In any zero signed sum of the remaining list, reverse all signs if necessary so the surviving K is positive. Since the sum of all F entries is K, the anchor plus signed F contributes exactly 2Σ_{f∈F: f signed +} f. This is either zero (all F negative), or at least 2M>S. The signed P contribution has absolute value at most S. Zero total therefore forces every F sign negative and Σ_P signs·p=0. So P is partitionable, hence the original yes.

Conversely suppose P is partitionable, and fix a zero signed assignment for P. There are three types of indexed deletion in A.

- Delete one anchor K. Sign the surviving K positively, all F negatively, and use the fixed partition of P; cancellation is exact.
- Delete p_i from P. The surviving fixed P signs sum to −s_i p_i, an odd integer of magnitude p_i≤S. Cancel the two K anchors by opposite signs. Property (A) supplies an F signed sum +s_i p_i, making the total zero.
- Delete one entry from F. Cancel anchors, retain the fixed partition of P, and use property (B) on F minus that indexed entry.

Thus every deletion leaves a partition exactly when the original instance was yes. This is a polynomial-time many-one reduction, with output length O(n+log S) and polynomial bit-size. It establishes NP-completeness under the stated restrictions.

### 4. Pseudo-polynomial algorithm and computational sanity check

For each index j separately, compute the total of remaining entries. If odd reject; otherwise ordinary subset-sum dynamic programming checks attainment of half that total. For an N-entry instance of total weight W, this takes O(N²W) simple bit/Boolean operations and O(W) working memory, with early exits. Hence weak NP-completeness, not strong NP-hardness.

An independent exact BigInt bitset dynamic-programming smoke run checked every nondecreasing original positive list of length 1,...,4 with entries ≤5 (125 lists, 37 yes), comparing ordinary PARTITION against every indexed deletion of the produced instance. All 125 agreed. Also every produced F was flex and every odd residual in [−S,S] was achievable, by actual subset-sum bitsets rather than the proof's constructive signs. This finite run is supplementary only; the general reduction above is exact. Checker separately preserved.

## Limitations

The strict distinct-number variant and multi-item removal robustness are not resolved here. The result is an indexed-list answer to the source question, which is the ordinary computational problem convention. It is not a complexity claim for equal-cardinality partition, which the source reports tractable under flex.
