# Independent audit: normalized tight-trio dichotomy

**2026-12-17 · PASS for the stated scope.** Internal mathematical review, not external peer review or formal verification. The second branch permits different subgroups; no common subgroup or full recursive structure theorem is inferred.

Reviewed `theorem.md` SHA-256 `3468fb9f45beff57724e622d726c7a45642527249149edba1be5c12aafa5f0fa`. The two commit-pinned 3381 inputs fetched for this review were:

* All-thresholds theorem: `36fc17fa92256062afcea979c0471a3cb590a378ece26f18122edd78242af84d`.
* Proper-transform proof: `5c5bfbf111975917157ce15fb04db1607622a48e4a52e1e73599db066f713b5c`.

## Checks

1. **Complement operation.** A point absent in an opposite coordinate forces the size of the retained coordinate to be at least \(m+1\). Complementing the other two changes its degree by \(a-2m-1\) and reflects each of the two remaining degrees about \(a/2\). Both cutoffs match \(m'=a-m-1\), as do the size excess and the exact count. Complementation preserves aperiodicity, the single partial slice convention, and a generating progression.

2. **Integer lift.** With two-point kernel \(\Lambda\), size excess doubles, triple count quadruples, and the defect at the odd integer \(2m+1\) is one. The three degree responses are strict. The lifted overlap has size at least \(2m+2\), and union/intersection cannot increase the triple count by the ordered-pair identity. Thus the transformed model exists. The model's one-sided difference under each kernel translation is a union of its period cosets but has size less than one period, forcing \(\Lambda\le H\).

   I checked the intermediate conclusion *inside* the proper-transform proof, not only its final lemma. Its §3 puts the actual third coordinate inside the model and makes \(H\) proper; §7 bounds the number of incomplete slices by one. Its smaller-group hypotheses are supplied by the all-thresholds theorem. If \(H>\Lambda\), exact stabilizer \(\Lambda\) of the lifted third coordinate forces an incomplete slice, which descends to a single partial coset of the nontrivial proper quotient subgroup. Thus \(H=\Lambda\). The odd threshold then leaves residue one, forcing zero model errors and giving exactly the required normalized trio on descent.

3. **Base case and induction.** I checked the scanned [Lev 1999, pp. 317–318](https://www.numdam.org/article/AST_1999__258__317_0.pdf#page=3) directly. Condition (*) is the non-strict inequality \(|A+B|\le |A|+|B|-1\); Theorem 1 requires both sizes greater than one. Here equality holds at \(m=0\) and the induction size floor is two. Aperiodicity turns a quasi-period into one partial coset; a nongenerating progression would also lie partially in a single proper nontrivial subgroup coset.

   A proper positive overlap exists by aperiodicity. For \(q\ge2m+1\) the transformed sum of squares increases strictly within a finite range, as needed for reverse induction. For \(m+1\le q\le2m\), the sizes after complementation are at least \(q\ge\max(2,2(q-m-1)+1)\). In the small-overlap case the possibly larger temporary parameter \(a-m-1\) is used only for the lift lemma, not as an induction step. The next complement reduces to \(m-q\) and both differences have size at least \(2m+1-q\), satisfying the full floor.

4. **Cyclic rigidity and the converse.** A generating progression yields a sliding-window count with adjacent differences at most one. On every low run, both ends force the stated layer counts. Multiple runs would exceed the available budget at each layer \(1\le j\le m\), since there are at least \(2m+1\) low sites. This argument applies to both remaining coordinates. With \(a+b\le N\), the high interval begins at \(\alpha+\beta+md\); the negative complement of the third interval begins at \(-\gamma+d\). Their common start gives exactly \(\alpha+\beta+\gamma=(1-m)d\). Conversely the alignment gives the correct degree tests in each orientation, and the two outer tails give the required triple count.

As an additional diagnostic, I tested small cyclic groups through order 12 and several small products, sorting the sizes and translating the first two coordinates to contain zero. Reconstructing the third coordinate by the degree test produced both kinds of examples, with no contradiction to the dichotomy or the signed alignment. These finite checks are not used as proof.
