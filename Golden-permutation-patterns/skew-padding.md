# Strict bad local optima at unbounded sizes and fixed parental breadth four

The two-neighbor escape test from [the slot comparison lemma](adjacent-slot-flux.md) cannot be proved for all sufficiently large parent circles of breadth at least four. For **every** \(t\ge0\) there is a parent of length \(10t+10\), of circular breadth four, and a breadth-three child whose score is strictly higher than those of **both** neighboring insertion slots in the same parent rotation. These parents are not asserted to be greedy. This is not a counterexample to A371823.

Write \(u\oplus v\) puts \(u\) first and adds \(|u|\) to each value of \(v\). The skew sum \(u\ominus v\) puts \(u\) first but shifts its values up by \(|v|\). Let
```text
γ = (1,8,5,2,9,6,3,10,7,4)
p = (9,6,3,10,7,4,1,8,5,2).
```
Let \(A_t\) be the skew sum of \(t\) copies of \(\gamma\) (empty for \(t=0\)). Use the linear parent \(A_t\oplus p\). Insert its new maximum in the last block, immediately before its third letter. Write \(Q_-,Q_0,Q_+\) for the three child patterns of the base \(p\) obtained by using gaps 1, 2 and 3, respectively. The three padded children are \(A_t\oplus Q_i\). At \(t=0\) their scores are 707, 718 and 629. In \(Q_0\) the new label 11 and old 10 have positional distance two and value difference one.

**Breadth across seams.** Both \(\gamma\) and \(p\) are rotations of a circle of breadth four. For a circular pair to have breadth below four its positional distance must be one or two. Across two neighboring skew copies the gaps between values for the adjacent pair and the two distance-two pairs are 13, 16, and 6 (the last two letters of \(\gamma\) are 7,4 and its first two 1,8). At the cyclic seam from the end of shifted \(p\) to the first skew copy, they are 11, 14, and 4. From the last copy of \(\gamma\) into shifted \(p\) the corresponding values are separated by at least four. This covers every seam for \(t\ge1\); there is a breadth-four pair inside a block (1 and 2 in \(\gamma\)). Inserting the new maximum does not shorten any old linear distance; inspecting the two immediate neighbors of the new maximum rules out breadth two, and the displayed pair shows breadth three.

**General padding mechanism, no computation beyond the base scores needed for unboundedness.** Write \(\mathcal P(w)\) for all patterns including the empty one. Every pattern of \(A_t\) of length exceeding \(|\gamma|\) uses at least two copies and is therefore a skew sum of two nonempty patterns. Such a pattern is indecomposable as a direct sum: any proper cut within its first nonempty skew block has a larger value to its left than a letter in a later block, and the same cross-block obstruction applies to any cut. A sum-indecomposable pattern \(U\) is the uniquely recoverable first sum component of \(U\oplus V\).

For fixed \(Q\), take \(K=\max(|\gamma|,|Q|)\). All patterns of \(A_t\oplus Q\) have the form \(U\oplus V\) with \(U\in\mathcal P(A_t),V\in\mathcal P(Q)\). When \(|U|>K\) the resulting patterns are disjoint from all pairs using shorter \(U\), by unique first component; the separate \(U,V\) are recoverable. Consequently
\[
 |\mathcal P(A_t\oplus Q)|=H_t|\mathcal P(Q)|+O_{K}(1),
 \qquad H_t=\#\{U\in\mathcal P(A_t):|U|>K\}.
\]
Here the short-pair contribution is bounded independently of \(t\) by the finite number of short permutations times \(|\mathcal P(Q)|\). Moreover \(H_t\to\infty\), since decreasing patterns of all lengths up to \(t\) are obtained by using one point per copy. Thus any finite list of strict comparisons between equal-length base rows is preserved for all sufficiently large \(t\). In particular the bad strict peak above persists arbitrarily far out.

**Exact certificate for all \(t\), including the finite prefix.** Let \(B\) be the union of the pattern sets of \(\gamma,Q_-,Q_0,Q_+\), including the empty pattern. It is closed under taking subpatterns. Every \(U\in\mathcal P(A_t)\setminus B\) is sum-indecomposable: any sum-decomposable pattern in \(A_t\) must come from a single copy of \(\gamma\). Outputs with such first component cannot equal any outputs with prefix in \(B\) because the first sum component of a nonempty prefix in \(B\), or of a suffix if the prefix is empty, belongs to \(B\). Therefore, writing \(h_t=|\mathcal P(A_t)\setminus B|\), the exact three counts, including empty, are
\[
 h_t(708,719,630)+(R_-,R_0,R_+),
\]
where \(R_i\) counts distinct \(U\oplus V\) with \(U\in B\cap\mathcal P(A_t)\) and \(V\in\mathcal P(Q_i)\).

Every permutation has a unique decomposition into skew-indecomposable components, by cutting after each prefix consisting of the largest values. A word in \(B\) embeds in \(A_t\) precisely when these components can be grouped into at most \(t\) successive blocks, each of which embeds in \(\gamma\). This follows by recording which copy of \(\gamma\) contributed which nonempty part of the embedding; conversely each such grouping gives an embedding. The [standalone checker](verify_skew_padding.js) uses this finite dynamic program. Of 1,311 words in \(B\), 766 eventually occur in the padding; all 766 already occur by \(t=3\). The residual counts are:

| t | Prefixes in B | Left | Middle | Right |
|--:|--:|--:|--:|--:|
|0|1|708|719|630|
|1|405|285,627|290,082|253,703|
|2|744|525,327|533,560|467,052|
|≥3|766|540,881|549,371|480,912|

The middle component is strictly largest in both summands, or in the residual when \(h_t=0\). This proves the theorem for every \(t\).
