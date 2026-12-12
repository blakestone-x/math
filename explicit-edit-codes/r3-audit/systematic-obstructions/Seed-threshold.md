# Two lower bounds for reversible seed schemes

Private proof candidate. All logarithms are binary. These results concern the tests and field lengths of one architecture. They impose no lower bound on general systematic codes.

## Statements

Fix an integer \(t\ge2\). Put \(h=\lceil\log n\rceil\), \(k=2h+3\), \(L=3(k+2)\), \(m=L-1\), \(D=8(L+t)\). Let \(n/2\le N\le n\). A good payload \(x\in\{0,1\}^N\) has no repeated length-\(k\) substring. Write \(v(x)\) for the binary parity vector of length-\(L\) substring counts. An \(S\)-bit seed \(s\) specifies a binary linear map \(H_s\) to \(r\ge1\) bits. Put \(Q=2^r\). Use the main manuscript's Vandermonde projection followed by a uniform binary matrix, or either polynomial seed family of R2 described in Section 3. Only the indicated moment conditions on these families are used.

Let \(p_x\) be the fraction of the \(2^S\) seeds for which the pair \((x,s)\) is accepted. Put \(P=2^{-N}\sum_{x\,\mathrm{good}}p_x\). An encoder may choose seeds in any manner. The uniform distribution in the proof just counts available pairs.

**Theorem 1, irregular records.** Suppose acceptance forbids a distinct good word \(y\) of length \(N\) with the same label \(H_sv(y)=H_sv(x)\) whenever a sequence of at most \(t\) deletions and the same number of insertions from \(x\) to \(y\) has two starts less than \(D\) apart in the successive current words. Then
\[
 P=O_t\!\left(\frac{Q}{n^{2t-1}\log n}\right).
\]

**Theorem 2, regular triples.** Now take \(t=2\) and drop the entire irregular test. Suppose acceptance forbids two other good words \(y,z\) of length \(N\) such that all three labels agree and each pair is joined by a regular sequence of two deletions and two insertions. Regular means that the four current starts are in \([D,N-D]\) and pairwise at least \(D\) apart. Then
\[
 P=O\!\left(\frac{Q^2}{n^6}+\frac{Q}{n^4}\right)=O(Q/n^3)
\]
where the last estimate uses also \(P\le1\) for \(Q>n^3\). The public closure and its two-color rule necessarily reject every such triple.

**Corollary, literal fixed fields.** Suppose a length-\(n\) binary code's ordinary words have a good payload and an accepted seed, with at most \(2^{n-N-S-r}\) words per fixed payload and seed. This includes a literal payload, seed and prescribed \(r\)-bit label with unrestricted additional bits. It also includes a joint representation if this same multiplicity bound is established. Then there are at most \(2^{n-r}P\) ordinary words. Their redundancy is at least
\[
 (2t-1)\log n+\log\log n-O_t(1)
\]
in Theorem 1, or \(3\log n-O(1)\) in Theorem 2. Both lower bounds survive adding \(2^n n^{-\omega(1)}\) exceptional words. The shrinking-buffer terminal branch has this negligible size since its output is determined by \(S\le n-N\) bits. The fixed-reservoir terminal branch also has this size if the lost reservoir capacity is \(\omega(\log n)\) and the extra separator is prescribed.

**Reason.** There are \(2^{N+S}P\) accepted pairs. Multiply by the per-pair upper bound. This permits arbitrary correlated choices of payloads and seeds. Moreover, if failed seeds must inject into \(S-1\) bits for every good payload, success fraction must be at least \(1/2\) at every such payload. The same lower bounds then hold for \(r\) alone since the fraction of good payloads is at least \(1-n^2 2^{-k}/2\ge15/16\) by the chain count below.

A public fixed hash selected by a different procedure need not pay the seed cost. An arbitrary coloring need not reject these pairs or triples. An encoder can also evade the counting premise by representing labels and seeds more economically than literal fields. Neither theorem excludes any of these options. In particular Theorem 2 gives no general three-logarithm lower bound for two deletions.

## 1. Almost every good word has many harmless edit positions

**Lemma.** With at most \(2^N n^{-\omega(1)}\) exceptions, each good \(x\) admits a marked set of at most \(\sqrt n\) input positions with this property. Perform single-letter insertions, deletions or flips at unmarked interior source positions, separated from one another by more than \(2k+2\). An insertion at \(p\) is just before \(x_p\). The resulting word is good.

**Proof.** Use zero-based half-open intervals truncated at \(N\). For each possible anchor \(u\in[0,N-1]\), form the set \(W_u\) of length-\(k\) words obtainable from an input segment starting at \(u\), with no operation or a flip on length \(k\), a deletion from length \(k+1\), or an insertion into length \(k-1\). Include only source segments fitting in \(x\). Each set has \(O(k)\) elements.

Under independent unbiased source bits consider two types of event.

* At anchor \(u\), some word obtained from \(x[u:u+2k+1]\) by at most one operation contains a repeated length-\(k\) substring. Its probability is \(O(k^3 2^{-k})\). For any prescribed operation the letters are unbiased and independent except for at most one prescribed insertion. In an unbiased word, equalities of two distinct windows give \(k\) edges of one nonzero displacement. They form disjoint chains and cost exactly \(k\) bits, even in overlap. Conditioning on one letter costs at most a factor two. There are \(O(k)\) changes and \(O(k^2)\) start pairs.
* At \(u<v\) with \(v-u\ge k+1\), the sets \(W_u,W_v\) intersect. The two input intervals of length at most \(k+1\) are disjoint. Each prescribed output under a fixed script has maximum atom probability at most \(2^{1-k}\). A union bound gives \(O(k^2 2^{-k})\).

Mark the entire input intervals of all occurring events, one interval for the first type and two for the second. Consider two equal windows at distinct positions after a set of separated edits. Anchor each at the source of its first letter, or at the position of that insertion if its first letter is inserted. Every such window has a representation in \(W_u\) because it meets at most one edit. A deletion matters only inside the source segment. If the anchors differ by at least \(k+1\), the second event marks the source of any edit affecting either window. Otherwise both windows occur in the edited interval of length at most \(2k+1\) beginning at the lesser anchor, giving the first event. This interval sees at most one edit by separation. If neither window is affected, both are unchanged original substrings with distinct starts, excluded by goodness. Thus the marking suffices.

To bound the number of marks, work on an outcome in which \(x\) is good. Any prescribed word of length \(k-1\) occurs at most three times. The following letter gives at most two possibilities by goodness, with one possible terminal occurrence. Hence for each \(u\) there are only \(O(k^2)\) distinct \(v\) with \(W_u\cap W_v\ne\varnothing\). Indeed each of the \(O(k)\) outputs in \(W_u\) has \(O(k)\) possible source strings for the other window, and the length-\(k-1\) prefix of each occurs at most three times. An occurring event thus intersects the source intervals of at most \(O(k^3)\) other occurring events. Only \(O(k)\) anchors are close enough to either of its intervals.

More than \(\sqrt n\) marked positions require \(\Omega(\sqrt n/k)\) occurring events, hence by greedy selection at least \(w=\lfloor n^{1/3}\rfloor\) events with pairwise disjoint input intervals, for large \(n\). For any fixed such collection the events are independent under the original unbiased measure. The sum of all individual probabilities is \(O(k^3)\). A union bound over unordered disjoint collections therefore gives probability at most
\[
 \frac{(O(k^3))^w}{w!}=n^{-\omega(1)}.
\]
Goodness was used only to extract the disjoint collection. No independence conditioned on goodness is needed. This proves the lemma.

**Availability of deletion starts.** In every fixed positive-fraction interval of a good input there are \(\Omega(n)\) indices \(p\) with \(x_p\ne x_{p+1}\). Indeed the number of length-\(k\) binary words with at most \((k-1)/16\) transitions is at most \(2^{1+(k-1)H_2(1/16)}=o(n)\), by the binomial entropy bound and \(H_2(1/16)<1/2\). All the other length-\(k\) starts inside the interval each see \(\Omega(k)\) transitions, and every transition is counted at most \(k\) times. Removing the marked positions still leaves \(\Omega(n)\) choices. For insertion at \(p\) always use the bit \(1-x_p\), which is available at every unmarked start.

## 2. Independent differences before hashing

Work with one of the nonexceptional good payloads. For a permitted single edit at \(p\), let \(g_p\) be the parity spectrum difference between \(x\) and its edited version, with the operation specified for that region. Restrict to positions with large exterior margins. For deletions use only \(x_p\ne x_{p+1}\). Let \(s_p\) be the common suffix length of the edited word and the source. The common prefix has length exactly \(p\). Projected onto the original grams, the nonzero coordinates of \(g_p\) are precisely the original starts in
\[
 [p-L+1,N-s_p).
\]

Here is a direct verification. A common length-\(L\) gram from the two words must have an aligned length-\(k\) block of original letters in the compared windows. Removing the inserted or flipped position or splitting at the deleted position leaves at most two pieces totaling at least \(L-1\) unchanged letters. The length-\(k\) match fixes the source coordinates by goodness. If this block is before the edit, the two gram starts have identical coordinates. Since the block is before \(p\), any gram extending beyond the common prefix would include the first disagreement at \(p\). If the block is after the edit, the gram starts align with the length shift. A gram beginning before the common suffix would include the last disagreement, because its matched block is after the edit. This proves that the only common grams lie entirely within the common prefix or suffix, with the indicated alignment. Each of these occurs exactly once by goodness of the edited word. The one-letter operation leaves a common suffix reaching back no farther than \(k+1\) places before \(p\), since any longer retreat across an insertion or deletion would align distinct original length-\(k\) blocks at shift one. A flip has no such retreat. Thus the interval is nonempty and starts at \(p-L+1\).

Each region has just one operation type. The vectors at any collection of distinct such positions, even if positions from *different* trials are close, are linearly independent. The earliest start in any nonempty subcollection contributes its first lost original gram, which occurs in none of the later vectors. Within one trial we use separations of at least \(3L\), enough to make all changed windows disjoint. Their spectrum differences add by cancellation of the unchanged exterior. Performing the edits right to left keeps the recorded positions equal to the source positions.

## 3. Hash probabilities

In the main construction any independent vectors whose support union fits the Vandermonde width stay independent after projection. A uniform row matrix then kills all \(d\) vectors with probability \(Q^{-d}\). Below, \(d\le4\), and the unions involve at most \(6t\) single-edit vectors, each with fewer than \(2(L+1)\) coordinates. The paper's width \(4t(L+1)R_*\) suffices for \(R_*\ge3\).

Both R2 families obey
\[
 Q^{-d}\le \Pr[H_s f_1=\cdots=H_s f_d=0]\le Q^{-d}+\epsilon
 \qquad (1\le d\le 4)
\]
for the independent vectors in use. The polynomial family of *Short reversible seeds* has \(\epsilon\le p/2^a\), where \(p\) is its projected input width. The compact parameters note uses the direct polynomial family with \(\epsilon\le r2^L/2^a\). In either case \(\epsilon\le Q^{-R_*}\) by the field-degree choice. Here and below the uniform row matrix uses \(\epsilon=0\).

To verify the estimate, expand the zero indicator as the average of all binary characters on the \(dr\) output bits. The trivial character contributes \(Q^{-d}\). Each nontrivial character is the additive sign of a nonzero binary functional applied to \(\beta F(\alpha)\) for uniform independent field elements \(\alpha,\beta\) and a nonzero formal polynomial \(F\). Averaging over \(\beta\) gives one exactly at roots of \(F\) and zero elsewhere. The degree bound proves the estimate. In *Short reversible seeds*, \(F\) is a combination of \(u_jP_{f_i}\) with independent binary multipliers \(u_j\) in the extension field. A binary minor certifying independence of the projected \(f_i\) remains nonsingular in the extension, so all field coefficients would have to vanish for a zero combination. In the direct family the powers \(X^jP_{f_i}(X^r)\), \(0\le j<r\), lie in separate exponent residue classes. Again no nontrivial binary combination vanishes.

If \(Q<c_t n/\log n\) for a sufficiently small fixed \(c_t>0\), the deterministic arguments below force rejection. Otherwise \(R_*\ge1+6t\) implies \(Q^4\epsilon\le n^{-2t}\) for all sufficiently large \(n\). This also handles a constant block cap.

## 4. Irregular records

Choose \(2t-1\) interior intervals of lengths \(\Theta_t(n)\), with mutual and exterior distances \(\Theta_t(n)\). In the first choose two insertion starts \(p,p+g\) with \(3L\le g\le4L<D\). Use unmarked starts only. There are \(\Omega_t(nL)\) choices since each of the at most \(\sqrt n\) removed starts excludes only \(O(L)\) pairs. Choose one start in each other interval for \(t-2\) further insertions and \(t\) deletions. Thus there are
\[
 M=\Omega_t(n^{2t-1}\log n)
\]
trials. Each produces a different good word \(y\ne x\), sharing an \((N-t)\)-letter subsequence with \(x\). This follows from Sections 1 and 2. The resulting differences are distinct nonzero binary vectors, so any two are independent.

For small \(Q\), choose \(\Omega(n/L)\) unmarked interior flip sites with nonoverlapping neighborhoods at spacing at least \(3L\). Two equal single-flip labels \(H_sg_p\) give a good equal-label word obtained by flipping both sites. Each flip can be performed by a deletion and insertion at the same position, an irregular record for every \(t\ge2\). Thus every seed fails in this case.

Let \(Z\) count the trials killed by a uniform seed. Its mean is at least \(M/Q\), and
\[
 \mathbb E Z^2\le M/Q+M^2/Q^2+M^2\epsilon .
\]
Using \(\Pr[Z=0]\le \operatorname{Var}(Z)/(\mathbb E Z)^2\) gives
\[
 p_x\le Q/M+Q^2\epsilon .
\]
The exceptional fraction from Section 1 and the bias contribution are absorbed in the asserted bound. This proves Theorem 1.

## 5. Regular triples

Take \(t=2\). Choose six mutually distant intervals as above. Split them into three groups of two intervals each. A choice \(A\) specifies one permitted deletion in each interval of group one. A choice \(B\) or \(C\) specifies one permitted insertion in each interval of its respective group. Write the choice counts as \(M_A,M_B,M_C=\Theta(n^2)\) and put \(M=M_AM_BM_C\). For a choice let \(g_A\) denote the sum of its two single-edit vectors, and likewise for the other two groups.

For \((A,B,C)\), delete the \(A\) sites and insert at \(B\) or at \(C\) in original coordinates, obtaining \(y,z\). These words and \(x\) are distinct, good and share the same subsequence after two deletions from each. Each pair is joined by a regular record since bounded length shifts cannot use up the linear gaps. The equal-label event is
\[
 H_s g_A=H_s g_B=H_s g_C .
\]
The two defining differences are independent. If it occurs, the public closure at \(x\) contains both rules from \(x\) and the rule from \(y\) to \(z\). Indeed the first rule adds all missing grams of \(y\). The three reductions sum to zero. The equations prescribing odd parity are inconsistent. The compact catalogue admits these rules since both sides of every local change occur in good words. This argument still applies to a scheme that directly checks for actual odd cycles through the payload.

For \(Q<c_2 n/\log n\), use one region per group, retaining \(\Omega(n/L)\) allowed sites in each with mutual separation at least \(D+10\). By pigeonhole there are two sites with equal single-change labels inside each of the three regions, giving \(H_sg_A=H_sg_B=H_sg_C=0\) for a regular triple. This separate triple can use two sites from the same interval.

For the indexed trials in the six intervals, the two-dimensional equation spaces of distinct trials intersect nontrivially precisely when two groups' choices coincide. The only nonzero vectors of one space are \(g_A+g_B,g_A+g_C,g_B+g_C\). Equality of any two such vectors forces the same two groups and the same choices in both by Section 2. The intersection dimension is then one. The combined rank is three in this case, four otherwise. The fraction of ordered pairs of trials sharing at least two groups is at most
\[
 F=(M_AM_B)^{-1}+(M_AM_C)^{-1}+(M_BM_C)^{-1}=O(n^{-4}).
\]
If \(Z\) counts equal-label triples, then
\[
 \mathbb E Z\ge M/Q^2,\qquad
 \mathbb E Z^2\le M/Q^2+M^2/Q^4+FM^2/Q^3+M^2\epsilon .
\]
Consequently
\[
 p_x\le Q^2/M+FQ+Q^4\epsilon .
\]
This proves Theorem 2 after averaging over payloads.

## 6. Scope

These bounds quantify a failure mode of the **particular** architecture. A scheme assigning a seed to each word and sending no seed field need not satisfy the per-pair multiplicity bound. A two-coloring of a selected subset could retain some vertices from triples. A different rejection policy, a larger palette, a nonuniform collection of hash maps or a nonlinear representation would all require new arguments. In particular the estimates do not apply to every code with a systematic prefix or to expurgation under an arbitrarily chosen fixed hash. The separate R2 moving-zero obstruction addresses a different family, and its adversarial choice of payload is not used here.

## 7. Reproduction and limitations

Run `python3 -B threshold_check.py` with assertions enabled and compare standard output with `threshold_check.txt`. The deterministic length-8192 instance has 2,636 marked sites, **above** the asymptotic \(\sqrt n\) threshold. It nevertheless supplies enough unmarked sites in the chosen intervals to check the local statements. The script verifies independence of 12 actual single-edit differences, 64 triples of good words with explicit common deletion outputs, and 329 distinct irregular differences. It checks all 4,096 ordered pairs of triangle equation spaces and both moments over all 4,096 one-row assignments on the 12 independent inputs. The 336 assignments with zero counted triples concern only this list of 64 trials. They say nothing about acceptance by the complete test. Separate four-bit field experiments check the bias formula on 56 independent input sets for each family, each over all 256 seeds. These are finite tests of proof mechanisms. They do not measure the exceptional fraction at asymptotic lengths or run a full encoder.
