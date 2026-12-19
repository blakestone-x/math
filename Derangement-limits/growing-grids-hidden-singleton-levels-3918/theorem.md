# Hidden singleton levels in growing pinned permutation grids

December 19, 2026 UTC. Independently internally audited.

Use the fixed prescribed-template model of [batch 3905](https://github.com/blakestone-x/math/blob/0aae5dbf11d8447fe8c67ba89495f4968e951683/Derangement-limits/arbitrary-block-descent-decoding-3905/theorem.md) with \(k\ge2\) stages and \(m\) active points. Call a level **visible** if at least one block has length at least two, and **hidden** if every block has length one. There are \(L\) visible and \(D\) hidden levels. For each hidden level \(i\), its sequence of stage labels in increasing pin-value order is a word \(P_i\) of length \(r_i\in[1,k]\) with distinct letters. Put \(P=\sum_i r_i\). The visible levels can have arbitrary block sizes and interleavings, and the placement of all levels is arbitrary. Write \(U\) for the number of distinct permutation outputs. Uniformly over these templates at fixed \(k\),
\[
 0\le 1-\frac{U}{F_m}\le C_k e^{-c_km},\qquad
 F_m=[z^m]\,\frac1{(1-kz)^{L+1}}\prod_{i=1}^D\frac1{1-kz+z^{r_i}}.
\]
The constants \(C_k,c_k>0\) depend only on \(k\). Thus \(F_m\) depends only on the visible count and hidden length multiset, not on their placement or prescribed stage labels. The anchors have the feasible-encoding law specified below, up to the stated error, for a particular canonical decoder.

## Feasible encodings and inversion

Delete the entire value interval of each visible level, retaining the ordered stage labels of all remaining active points and hidden pins. Keep a separate stage word in each of the `L+1` value gaps around the deleted visible levels. In gap `g`, validity means that its prescribed hidden words `P_i` occur as disjoint contiguous subwords in their given order. This is necessary because each level occupies a whole consecutive value interval; it is sufficient by declaring those occurrences to be pins and all other letters active. A canonical declaration is obtained by matching the first required pattern at its earliest end, followed recursively by earliest ends of the remaining patterns. Induction proves that this greedy scan succeeds whenever a feasible declaration exists: moving the first match earlier leaves every later matching block available. The words and visible intervals give the output whether or not a different valid declaration exists, because active points and hidden singletons are just identical length-one ordered objects within each stage.

Let `B` be the sum of `s-1` over all blocks of sizes `s`. An output with `B+k-1` descents forces all stages nonempty with every seam descending in every representation. Starting at the first point of each stage, successively scan to the next descent, consume the known length minus one for each non-singleton block in that stage's template order, and take the next descent to be the stage seam. This is valid even if a run merges blocks with a seam: inside a stage only individual non-singleton blocks descend, and a seam follows every block in that stage. For each visible level choose a recovered pin from one long block. Its full value minus its one-based known local offset gives the number of values below the whole level interval. Thus all visible intervals, including singleton pins in them, are recognized. Deleting them and reading the remaining full labels in each gap recovers the unique feasible encoding. Hence there are at most `F_m` outputs and every feasible encoding with maximum descents has a distinct output, once the feasible encoding formula is proved.

A positive-length hidden word `P_i` has no proper border since all letters are distinct. Let \(A_i(z)\) count all words avoiding it, and \(B_i(z)\) words ending at its first occurrence, with ordinary generating variable `z` per letter. Every word either avoids it or consists of a first-hit word followed by a free suffix, so \(A_i=(1-B_i)/(1-kz)\). Appending `P_i` to an avoiding word creates its first occurrence at the end: a crossing occurrence would overlap the terminal occurrence, contrary to no border. Conversely the prefix before the terminal `P_i` of a first-hit word avoids it. Therefore \(B_i=A_i z^{r_i}\) and \(A_i(z)=1/(1-kz+z^{r_i})\). Each gap factors successively as avoiding prefix plus its matched pattern, then arbitrary suffix; this is the unique greedy factorization. There are `m` letters excluding the fixed matched patterns and visible pins, giving the stated coefficient. This proves the counting formula for feasible encodings.

## Uniformly exponentially few nondecoded outputs

For the uniform feasible encoding, condition on the free lengths of each avoiding prefix and each gap suffix. The labeled prefixes are then independent uniform avoiding words of those lengths and the suffixes uniform unrestricted words. Fix adjacent stages (j,j+1). We only need to find a unit object of stage `j+1` at lower value than a unit object of stage `j`, among active points and hidden pins. Indeed any such length-one object in a stage has value at least its stage's first point and at most its last point: subject to pin blocks descending internally, distinct objects are ordered in bands of disjoint increasing values. Thus the seam is a descent.

If the deterministic concatenation of matched patterns already has this inversion, the seam is guaranteed. Otherwise all its letters `j` precede all its letters `j+1`. Discard the free prefix of the slot containing the first matched `j+1`, if there is one. This is a single slot determined by the template. Before the last matched `j`, every remaining free prefix belongs to a pattern omitting `j+1`; a free `j+1` would yield an inversion with that last match. After the first matched `j+1`, every free prefix belongs to a pattern omitting `j`, and a free `j` suffices. Between the two matches, every remaining free prefix belongs to a pattern omitting both letters. In the middle find a free `j+1` in the first half of the ordered free positions and a free `j` in the second half. All free suffix segments in these regions are unrestricted. If there is no `j` among the matched letters the early region is empty; if there is no `j+1` the late region is empty.

For an avoiding prefix whose forbidden word omits a target letter, replacing any position by that letter cannot make a forbidden occurrence. Given all other coordinates, the target letter is therefore one of at most `k` allowed choices. The same lower conditional probability `1/k` follows when conditioning on only some other coordinates by averaging. Thus the probability of missing the target in any specified `n` such free positions is at most \((1-1/k)^n\), also over several prefixes and suffixes. If the discarded prefix has length at most `m/4`, one of the early, middle, late regions has at least `m/4` free positions (up to harmless rounding), so the failure bound is exponentially small for that adjacent pair. In the middle each half has at least \(m/8-O(1)\) positions.

It remains to bound the discarded prefix length. Its coefficient at length `n`, divided by \(k^n\), is the probability that an iid `k`-letter word of length `n` avoids its prescribed pattern. Testing disjoint windows of the pattern's length `r ≤ k` bounds this by `(1−k⁻ʳ)^⌊n/r⌋ ≤ Cₖ ρₖⁿ` for a fixed \(\rho_k<1\). After normalizing every free length coefficient by `k` per letter, the coefficient sequence \(H(\ell)\) of all other factors is nondecreasing: at least one factor is \(1/(1-z)\) for a gap's unrestricted suffix, and all coefficients are nonnegative. The denominator for the length distribution is at least \(H(m)\) (the discarded prefix of length zero), whereas its length-`n` numerator is at most \(C_k\rho_k^nH(m-n)\). The chance length exceeds `m/4` is thus \(O_k(e^{-c_km})\), uniformly regardless of placement or number of patterns. Union over the `k-1` seams proves the count assertion.

Decode maximal-descent outputs by the unique feasible encoding, then recover anchors by the greedy declaration, and assign arbitrary anchors to undecoded outputs. Uniform feasible encodings and uniform distinct outputs restrict to the same uniform distribution on the good encoding image. That event has probability \(1-O_k(e^{-c_km})\) in both models (use \(U\le F_m\) and injectivity on good encodings), so the TV distance between their anchor laws is at most \(C_ke^{-c_km}\). The uniform feasible law is explicit: condition the free lengths to sum to `m`, each prefix length weighted by its `A_i` coefficient, each suffix length by \(k^{\rm length}\); then draw the independent words given lengths, concatenate the patterns, and insert the visible intervals.

## Crossover for fixed visible count

Let \(X_i\) be the number of letters before the first occurrence of \(P_i\) in an iid infinite \(k\)-letter stream. Substituting \(z/k\) in the first-hit formula and removing the shift for the pattern's own \(r_i\) letters gives its probability generating function
\[
 f_i(z)=\frac{k^{-r_i}}{1-z+k^{-r_i}z^{r_i}} .
\]
Take independent \(X_i\) with these laws and \(J=\sum_iX_i\). The feasible-encoding coefficient is
\[
 F_m=k^{m+P}\mathbb E\!\left[\binom{L+m-J}{L}\mathbf1_{\{J\le m\}}\right],
\quad
 \mathbb E J=\sum_i(k^{r_i}-r_i),\qquad
 \operatorname{Var}J=\sum_i[k^{2r_i}-(2r_i-1)k^{r_i}].
\]
The last two formulas follow by differentiating at one. A hidden length-one pin costs \(k-1\) free positions on average; a hidden length-two level costs \(k^2-2\), not twice the length-one cost. All waiting distributions have uniform geometric tails at fixed \(k\).

Fix \(k,L\), and let \(m\to\infty\). If \(\mathbb E J/m\to\lambda<1\), then \(U\sim k^{m+P}m^L(1-\lambda)^L/L!\). Indeed \(D=O(m)\), \(\operatorname{Var}J=O_k(m)\), so \(J/m\to\lambda\) in probability, and the normalized binomial expression is bounded. Interpret the factor for \(L=0\) as 1.

In the critical window \(D\to\infty\) and \((m-\mathbb E J)/\sigma\to x\in\mathbb R\), where \(\sigma^2=\operatorname{Var}J\), the asymptotic is
\[
 U\sim \frac{k^{m+P}\sigma^L}{L!}\,\mathbb E[(x-Z)_+^L]
\]
for standard normal \(Z\), with the last expectation read as \(\Pr(Z\le x)\) when \(L=0\). The centered normalized sum satisfies the Lyapunov CLT because its distributions lie in a fixed finite family with uniformly bounded exponential moments and variances bounded below. Moments of every fixed order of the normalized sum are uniformly bounded, by expanding a higher even integer power: each occurring independent centered index appears at least twice in any nonzero term. This gives uniform integrability of the scaled binomial.

For pure length-one hidden patterns, a fixed-\(L\) supercritical equivalent also holds. Suppose \(D/m\to\rho>1/(k-1)\), possibly \(\rho=\infty\), and set \(q=1-1/k\), \(u=1/[q(1+\rho)]\) (zero at infinity). Then
\[
 U\sim k^{m+D}\Pr(J=m)(1-u)^{-L-1},\qquad
 \Pr(J=m)=\binom{D+m-1}{m}k^{-D}q^m.
\]
Indeed \(\Pr(J=m-a)/\Pr(J=m)\to u^a\) for fixed \(a\), by the negative-binomial formula. Each successive ratio as \(a\) grows is at most \(m/[q(D+m-1)]\), eventually bounded away from one. Dominated convergence against \(\binom{L+a}{L}\) proves the equivalent.

This theorem counts one fixed template rather than a union over templates. It does not claim that an arbitrary choice among ambiguous declarations of the hidden levels has the stated anchor law. The avoidance generating function is the one-pattern unbordered case of [Guibas–Odlyzko](https://doi.org/10.1016/0097-3165(81)90005-4); the proof here includes the direct recurrence. Classical grid context: [Alshammari and Bevan, asymptotic enumeration of monotone grid classes](https://arxiv.org/abs/2408.00607). No matching growing prescribed-template result was identified in the earlier 3905 search; no priority claim is made.


Run `node check.cjs` for 1,050 mixed templates, 833,889 raw records, 733,911 feasible encodings and 452,684 exact maximal-descent decodes, plus 12,528 negative-binomial coefficient replays and 72 pattern-avoidance cases. This checks finite reconstruction and coefficient recurrences, not the asymptotic proof.


See also the [supercritical formula for mixed hidden lengths](supercritical.md).
