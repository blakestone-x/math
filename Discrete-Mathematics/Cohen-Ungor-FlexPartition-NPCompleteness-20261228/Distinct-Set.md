# FLEX-PARTITION is NP-complete even for sets of distinct odd positive integers

Candidate companion to the indexed-list reduction; independent cold audit required. No external publication. The same named open problem, not an additional solution count.

## Source
Samuel Cohen and Alper Üngör, *Flex and One-Removal: Two Versions of NP-Hard Problem Stability*, FWCG 2025 proceedings https://www.cs.qc.cuny.edu/goswami/Proceedings-FWCG_25.pdf, physical pp.38–39 §3 Definition2 and open statement following Theorem1. Also FWCG 2025 Open Problems https://www.cs.qc.cuny.edu/goswami/Open-Problems-FWCG-2025.pdf p1 Q1. The original indexed-list result used repetitions; the source uses wording “set,” so we now prove the literal distinct-value version, removing that ambiguity. All inputs are positive integers represented in binary; every possible removal of one numerical element must leave a zero signed sum. This also covers ordinary indexed-list interpretation as a special case.

Current direct source, exact source and distinct-integer variant conventional search found the explicit open question and no matching solution. Earlier exact live repository and indexed AI archive checks were negative before writing the separate list result. Priority remains provisional; no external verification. Classical PARTITION and standard signed positional encoding are prior; four-term deletion-robust binary block and distinct anchors are the pertinent construction.

## Theorem
FLEX-PARTITION is NP-complete for finite sets of pairwise distinct positive odd integers of odd cardinality. Its ordinary pseudo-polynomial algorithm remains valid, hence the result is weak NP-completeness.

Membership in NP is immediate from one sign vector for each deletion. We give a polynomial many-one reduction from ordinary positive integer list PARTITION.

### 1. Distinct hard set with three allowed small target residuals

Let input a_i>0, i=0,...,n−1. Fix B=16, H=2B Σ_i a_i+20, and W_i=(2H+1)3^i. Define
P={1,3,5,7} ∪ ⋃_{i=0}^{n−1}{W_i,W_i+2B a_i}.
Every number is positive odd and distinct. Within a pair entries differ positively. Consecutive W_i differ by 2W_i>2B Σ a_i, so different pairs occupy disjoint increasing intervals, all above 7. The cardinality |P|=4+2n is even, and its sum S is even. Number bit length O(n+log Σ a_i).

For every signed sum of P of absolute value at most 2, the two signs in each tagged pair must be opposite. Indeed if some pair has equal signs, select the largest such index i. Higher pairs' W contributions cancel; the largest remaining W contribution is ±2W_i, against total lower tag magnitude at most 2Σ_{j<i}W_j. Their difference is at least 2(W_i−Σ_{j<i}W_j)>2H, since W_i−Σ lower W_j=(2H+1)(3^i+1)/2≥2H+1. All untagged residual contributions (the 2B a_j terms and four small entries) have combined absolute value at most 2B Σ a_j+16< H. Thus magnitude exceeds 2, contradiction.

Once paired signs are opposite, the signed sum takes form
2B Σ_i s_i a_i + σ_1+3σ_3+5σ_5+7σ_7.
If its magnitude ≤2, then |2B Σ s_i a_i|≤18<2B=32, so ordinary PARTITION is yes. Conversely if yes, choose pair signs realizing zero scaled sum. The distinct small set {1,3,5,7} has a zero signed sum (1+7−3−5=0) and signed sums −2 (flip the +1 sign) and +2 (reverse all signs). Hence P attains all three residuals 0, ±2 in the yes case, and none of those in the no case. This hard set differs from the original list preprocessing and uses no repeated values.

### 2. Distinct flexible binary buffer

Choose N≥12 least integer with U=2^N≥S+3, and write M=U+1 (odd), J=N+2, B0=2J+2. We construct B0 disjoint four-term blocks and one unpaired M.

For each j=1,...,J choose two separate blocks, each of type j with Δ=2^j, δ=2 if j≥2 and δ=4 if j=1. A block is the four distinct odd positive numbers
(L, L+Δ, L+δ, L+Δ+δ)
for an odd base L>M. In addition choose two reserve blocks of type1, used for odd adjustments only. All blocks are chosen greedily to be disjoint, with bases in the same short interval of odd integers
{M+2,M+4,...,M+2(16B0+1)}.
At the selection of a new block, each of the 4 offsets and each previously used entry forbid at most one base. There are fewer than 4B0 previously used entries, hence fewer than 16B0 forbidden bases. Thus a permitted base exists among 16B0+1 candidates. The unpaired M is not among block entries because bases exceed M. This is a deterministic polynomial-time selection by scanning the candidate bases. All entries of the resulting distinct set F exceed S+2 (min F=M>S+2). It has odd cardinality 1+4B0, and its total K is odd.

Useful size bounds: base offsets L−M≤32B0+2, δ≤4. For N≥12, 32B0+6=64N+198<2^N=U (true at 12 and preserved upon increment; using the slightly looser constant is harmless). Hence L<2M, every block entry b obeys b−M≤2^J+32B0+6<5U<5M; in particular 0<(b−M)/2<3M. The sum of binary powers is Σ_{j=1}^J 2^j=2^{J+1}−2=8U−2>5M. All weights are O(M) and F contains O(log S) entries, each O(log S) bits (constant-size lower bound for S). Thus K=O(M log S) polynomial bit-size.

A four-term block (L,L+Δ,L+δ,L+Δ+δ) has the baseline sign assignment (+,−,−,+), giving zero. Swapping the signs on its first two entries changes its signed sum to +2Δ. Reversing all signs gives −2Δ. Another assignment giving +2L is obtained from the reversed baseline by flipping its first sign (− to +). Hence each block may contribute 0, ±2Δ; reserve blocks may also contribute +2L where L is their own base.

The following uniform representation fact survives removal of one whole block of *any* type:
For any integer c with |c|≤3M, the remaining intact blocks (not using the singleton M) admit signed sum 2c. If c is even, use signed binary expansion of c (global sign, each Δ=2^j at most once). If c is odd, use one intact reserve block for +2L (L odd), then expand even c−L. In either case the magnitude of the even integer to represent is <5M, and the total available powers exceeds 5M. Each exponent has at least one intact nonreserve block, and at least one reserve block is intact. Unused intact blocks take baseline zero. This is an exact constructive identity, not an approximation; binary expansions of every even integer with absolute value ≤Σ 2^j exist.

It follows that F has both needed properties:
(A) For every odd residual r with |r|≤S+2, F has signed sum r: sign its singleton M positive and use blocks to realize 2c=r−M with |c|<M, since S+2<M.
(B) F is flexible under any indexed deletion, here equivalently any element deletion. Deleting singleton M leaves disjoint zero-baseline blocks. Deleting an entry b of one block leaves its other three entries. Choose baseline or its sign reversal so the deleted entry had sign +; the remaining three then sum to −b. Sign singleton M positive, making partial sum M−b. All other blocks intact, so the uniform representation fact for c=(b−M)/2∈(0,3M) supplies +(b−M). Thus total zero. This treats even deletion inside one reserve or base entry, with no special assumption.

### 3. Two distinct anchors

Construct the output set
A=P ∪ F ∪ {K,K+2}, K=Σ F.
The sets are genuinely disjoint: every F entry is greater than S (and hence every P entry), and K exceeds each F entry because F has many strictly positive entries. Both anchors are odd and distinct. |A|=even+odd+2 is odd.

If A is flexible, delete the larger anchor K+2. Reverse all signs so the surviving K is positive. Then K plus signed F equals 2Σ_{f positive sign} f; if there is any such term this exceeds 2M>S, impossible to cancel by signed P. Hence all F signs negative and P has signed sum 0. Step 1 implies ordinary input PARTITION yes.

Conversely suppose ordinary input yes. Step1 gives P signed assignments of residual 0, −2 and +2. Consider all possible removals.

- Delete K+2: assign surviving K positive, all F negative, and P residual0.
- Delete K: assign surviving K+2 positive, all F negative, and P residual−2.
- Delete f∈F: assign K positive and K+2 negative, giving −2; take P residual+2 and the flexible zero signed assignment for F minus f from (B).
- Delete p∈P: fix any zero signed assignment of P and denote its sign at p by s. The remaining P contribution is −sp. Assign K positive, K+2 negative, giving −2. Choose F residual sp+2 from (A), because p odd and |sp+2|≤S+2. Then total zero.

Thus A flexible iff ordinary input PARTITION yes. The mapping uses O(n+log S) entries of polynomial bit-length, and S itself has polynomial bit-length after the tags. Greedy block selection uses polynomially many exact integer comparisons. This is a genuine polynomial many-one reduction on pairwise distinct positive odd integer sets.

As in the list result, checking every deletion using ordinary subset-sum dynamic programming takes O(N0²W) Boolean operations for N0 output entries of total W, so NP-completeness is weak. No stronger complexity claim.

## Exact sanity check

A separate BigInt bitset checker constructed the distinct instances from ten small input lists [1], [2], [1,1], [1,2], [2,2], [2,3], [1,1,2], [1,2,3], [1,1,1], [2,3,4]. Four were yes and six no. It verified the distinct/odd check on each output, ordinary PARTITION and every deletion through exact subset-sum DP, and every deletion of F separately. All ten agreed. This finite check is supplementary to the general exact proof.

## Scope
This removes the ambiguity of “set” versus “indexed collection” in the source question. It does not settle robustness against removal of two or more entries, and does not assert strong NP-completeness. No new named problem count beyond the same flex-PARTITION program.
