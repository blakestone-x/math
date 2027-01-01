# Equality, inclusion, and infinite-fiber tests for automatic rational sets in every base

Blake Stone — January 1, 2027

## Abstract

Fix any integer base \(k\ge2\). We classify four decision questions posed in Section 7 of Rowland–Shallit's *Automatic Sets of Rational Numbers* (2015). For regular synchronous languages of pairs of base-\(k\) digit words with positive denominator, equality and inclusion of the sets of represented nonnegative rationals are co-recursively enumerable complete, nonempty intersection is recursively enumerable complete, and the test whether every represented rational has infinitely many distinct accepted representations is co-recursively enumerable complete. For inclusion and intersection the second language can be fixed, depending only on the base; the same is true for equality. Nonempty intersection follows directly from the known 2017 Endrullis–Shallit–Smith ACCEPTS-POWER theorem, which is credited explicitly. The base-2 complement of integral powers also follows from Rowland–Shallit's own Example 8. We give an elementary all-base digit-sum argument, including composite bases, and a deterministic computation-history construction with exactly one accepted representation per successful power. The latter distinguishes finite from infinite fibers, not merely the represented sets. We also prove exact universality and cofinite-complement tests, and characterize the arithmetical complexity of counting finitely represented quotients as finite or infinite. We do not settle ACCEPTS-INTEGER or the remaining questions in Section 7.

## 1. Model and statements

Write \(\Sigma_k=\{0,\ldots,k-1\}\). For a word \(w\) over \(\Sigma_k^2\), let \(a(w),b(w)\) be the integers encoded by its two coordinates, most significant digit first. We require \(b(w)>0\), an effectively regular condition. Set
\[
 \operatorname{quo}_k(L)=\{a(w)/b(w):w\in L\}.
\]
Padded, unreduced representations are permitted, as in [RS, Section 2, Definition 4]. In fact, our lower bounds also hold if no word begins with the pair \((0,0)\), and the infinite-fiber construction works even if the counted representations must be distinct integer pairs rather than merely distinct words.

The following tests are over DFA inputs, with fixed \(k\):

1. EQ: \(\operatorname{quo}_k(L_1)=\operatorname{quo}_k(L_2)\).
2. INC: \(\operatorname{quo}_k(L_1)\subseteq\operatorname{quo}_k(L_2)\).
3. INT: \(\operatorname{quo}_k(L_1)\cap\operatorname{quo}_k(L_2)\ne\varnothing\).
4. INF-ALL: each \(r\in\operatorname{quo}_k(L)\) has infinitely many representations in \(L\).

**Theorem 1.** EQ, INC, and INF-ALL are co-r.e.-complete, and INT is r.e.-complete, under computable many-one reductions, for every fixed integer base \(k\ge2\). For the first three problems, one comparator language can be held fixed. All lower bounds hold with no leading zero pair in any accepted word. For INF-ALL the reduction has the stronger promise that every represented rational has either a unique or infinitely many representations; whenever a finite fiber exists it is a singleton.

Here r.e. (recursively enumerable) means semidecidable, and co-r.e. means the complement is semidecidable. We use the usual undecidability and r.e.-completeness of halting for deterministic machines started on a blank tape.

The literal source is [RS, Section 7, printed p. 20], which lists EQ/INC/INT as three unresolved tests, after the nine single-language questions; INF-ALL is its question 6. We give proofs for these four questions only. The earlier results [RS, Theorem 33 and Corollary 34] concerning comparisons with automatic sets of integers are not contradicted, since the fixed comparator for inclusion/equality here contains nonintegers.

## 2. The digit lemma

Let \(s_k(x)\) denote the sum of the base-\(k\) digits of a nonnegative integer \(x\). For positive integers \(p,q\) and \(m\ge2\), consider the residues
\[
 D_{p,q;m}=\{s_k(pn)-s_k(qn)\pmod m:n\ge0\}.
\]

**Lemma 2.** If \(p/q\in k^{\mathbb Z}\) then \(D_{p,q;m}=\{0\}\). Otherwise
\[
 D_{p,q;m}=\gcd(m,k-1,p-q)\,\mathbb Z/m\mathbb Z. \tag{1}
\]
In particular, for \(m=k\) and \(p/q\notin k^{\mathbb Z}\), every difference residue is attained.

The binary separation used in [RS, Example 8] is attributed there to Schmid. Solinas [So] gave much earlier distribution theorems on simultaneous digital sums of multiplicative dilates. His directly available abstract states a joint uniformity result when the modulus is coprime to the base minus one. We do not claim priority for such digital-sum separation or equidistribution. The elementary argument below is self-contained and suffices for (1), including the noncoprime modulus and composite base cases.

**Proof.** Define \(v_k(x)=\max\{a\ge0:k^a\mid x\}\) for positive integers \(x\). The elementary carrying formula is
\[
 s_k(x+1)-s_k(x)=1-(k-1)v_k(x+1),\qquad x\ge0. \tag{2}
\]
Suppose first that the digit-sum differences vanish modulo \(m\) for every \(n\). If \(m\mid k-1\), the usual digit-sum congruence implies this is equivalent to \(m\mid p-q\). Hence suppose \(M=m/\gcd(m,k-1)\ge2\). Subtract the assumed congruence at \(n\) from that at \(n+1\) and apply (2). This shows
\[
 B(n):=\sum_{i=1}^p v_k(pn+i)-\sum_{j=1}^q v_k(qn+j)
\]
is constant modulo \(M\): indeed \(p-q-(k-1)B(n)\equiv0\pmod m\) for all \(n\), and comparison of two such equations gives the assertion.

Factor \(k=\prod_{\ell\mid k}\ell^{e_\ell}\), over its distinct prime divisors. We have
\[
 v_k(x)=\min_{\ell\mid k}\left\lfloor v_\ell(x)/e_\ell\right\rfloor. \tag{3}
\]
Write \(p=p_s p_c\), \(q=q_s q_c\), where \(p_s,q_s\) have only prime factors dividing \(k\), and \(p_c,q_c\) are coprime to \(k\). If \(p_c\ne q_c\), interchange \(p,q\) if necessary so that \(p_c\nmid q_c\). Then \(p_c>1\) and \(p_c\nmid q\). For every positive integer \(a\) choose a nonnegative solution \(n_a\) of
\[
 p_c n_a+1\equiv k^a\pmod {k^{a+1}}.
\]
A solution exists since \(p_c\) is invertible modulo \(k^{a+1}\); choose a sufficiently large representative if needed. Put \(t_a=p_c n_a+1\). Then \(v_\ell(t_a)=a e_\ell\) exactly for every prime dividing \(k\), even for composite \(k\). At \(i=p_s\) we obtain \(pn_a+i=p_s t_a\), whose \(v_k\) value is \(a+v_k(p_s)\). At every \(i\ne p_s\) in the first sum, we have \(pn_a+i=p_s t_a+(i-p_s)\); all base-prime valuations stabilize to the fixed valuations of \(|i-p_s|\) as \(a\to\infty\). In the second sum,
\[
 p_c(qn_a+j)=q t_a+(p_cj-q).
\]
The second summand on the right is nonzero, since \(p_c\nmid q\). Each base-prime valuation thus stabilizes to that of \(|p_cj-q|\), unchanged by division by \(p_c\). Consequently \(B(n_a)=a+\text{constant}\) for all sufficiently large \(a\), contradicting its constancy modulo \(M\). Thus the two prime-to-\(k\) parts must coincide.

Write the common prime-to-\(k\) part as \(c=p_c=q_c\). Put \(\alpha_\ell=v_\ell(p_s)\), \(\beta_\ell=v_\ell(q_s)\). Choose \(t=cn+1>1\) with each \(v_\ell(t)=u_\ell\), where the integers \(u_\ell\) can vary independently above a sufficiently large fixed \(N\). This is possible by the Chinese remainder theorem: impose \(t\equiv1\pmod c\) and \(t\equiv\ell^{u_\ell}\pmod{\ell^{u_\ell+1}}\) for every base prime, and take a sufficiently large positive representative. Then \(pn+i=p_st+(i-p_s)\) and \(qn+j=q_st+(j-q_s)\). In the first sum for \(B(n)\), all terms except \(i=p_s\) have stabilized base-prime valuations, and in the second sum all except \(j=q_s\) have stabilized. Therefore
\[
 F(u)=\min_{\ell\mid k}\left\lfloor\frac{u_\ell+\alpha_\ell}{e_\ell}\right\rfloor
      -\min_{\ell\mid k}\left\lfloor\frac{u_\ell+\beta_\ell}{e_\ell}\right\rfloor \tag{4}
\]
is constant modulo \(M\) on this whole integer grid. Increasing any single \(u_\ell\) by one changes each minimum by either zero or one. The change in \(F\) is thus in \(\{-1,0,1\}\), and must vanish because \(M\ge2\). The grid is connected by such moves, so \(F\) is an exact constant integer, say \(h\). Fix a prime \(\ell\) and any \(u\ge N\); choose all other coordinates large enough that \(\ell\) realizes both minima. We obtain
\[
 \left\lfloor\frac{u+\alpha_\ell}{e_\ell}\right\rfloor-
 \left\lfloor\frac{u+\beta_\ell}{e_\ell}\right\rfloor=h
 \qquad(u\ge N).
\]
Summing over any \(e_\ell\) consecutive integers \(u\) proves \(\alpha_\ell-\beta_\ell=h e_\ell\), since the sum of \(e\) consecutive shifted floors increases by exactly \(c\) when the shift is increased by integer \(c\). This gives \(p/q=k^h\). Conversely, if \(p/q=k^h\), multiplication by a power of \(k\) just appends zero digits on one side, so the digit sums are equal for every \(n\). This proves the vanishing criterion.

For the full residue assertion, choose \(n_1,n_2\ge0\) and \(L\) so large that \(pn_1,qn_1<k^L\). At \(n=n_1+k^L n_2\) the two products concatenate without carry, and their difference of digit sums is the sum of the differences at \(n_1,n_2\). Therefore \(D_{p,q;m}\) contains zero and is closed under addition; as a finite subset of a cyclic group it is a subgroup. Write it as \(d\mathbb Z/m\mathbb Z\) for some \(d\mid m\). If \(p/q\notin k^{\mathbb Z}\), the vanishing criterion applied modulo \(d\) implies \(d\mid k-1\) and \(d\mid p-q\) (trivial if \(d=1\)). Conversely every difference is divisible by \(g=\gcd(m,k-1,p-q)\), by the digit-sum congruence. Thus \(g\mid d\), and the reverse divisibility was just proved. This is (1). \(\square\)

The proof even constructs a separation witness by elementary finite residue search, without any asymptotic distribution theorem. Alternatively, an independent finite-carry test reads the digits of \(n\) least significant first: its state consists of the two multiplication carries in \(0,\ldots,p-1\) and \(0,\ldots,q-1\), and the digit-sum difference modulo \(m\). At the end, add the digit sums of the carries. Every reachable state has a shortest path of length at most \(pqm-1\). Thus every attained residue has a witness \(n<k^{pqm}\). The accompanying standalone JavaScript checker exhaustively computes all reachable states, not just a sampled list of \(n\)'s, for 50,544 parameter choices (bases 2 through 14, \(p,q=1,\ldots,18\), moduli 2 through 13). It matches (1) in every case, including 18,876 noncoprime pairs and 27,216 composite-base cases. This finite diagnostic is supplementary, not the proof of the lemma. We will only use the particularly clean modulus \(m=k\).

## 3. Fixed complement of the nonnegative power set

Define
\[
 P_k=\{k^j:j\in\mathbb Z_{\ge0}\},\qquad C_k=\mathbb Q_{\ge0}\setminus P_k .
\]
There is a fixed regular language \(R_D\) of words with positive denominator and distinct coordinate digit sums modulo \(k\). It is recognized by storing the difference residue in \(\mathbb Z/k\mathbb Z\) and whether a positive denominator digit has occurred. We may exclude leading \((0,0)\).

**Proposition 3.**
\[
 \operatorname{quo}_k(R_D)=\mathbb Q_{\ge0}\setminus k^{\mathbb Z}. \tag{5}
\]
If \(r>0\) is not a power, write \(r=p/q\) in lowest terms. Lemma 2 gives \(n\ge1\) with unequal digit sums of \(pn,qn\). The canonical synchronized pair belongs to \(R_D\) and represents \(r\). If \(r\) is a power, every positive integer pair representing it has equal digit sums, by digit shifting (in one direction or the other). Lastly \(0\) is represented by \((0,1)\) and belongs to the set on the right. This proves (5).

Adjoin the fixed regular language
\[
 R_-=(0,1)(0,0)^*(1,0)
\]
representing all strictly negative powers \(k^{-j}\), \(j\ge1\). Thus \(R_C=R_D\cup R_-\) has quotient set exactly \(C_k\). The fixed regular language
\[
 R_P=\{(1,1)\}\cup(1,0)(0,0)^*(0,1)
\]
has quotient set \(P_k\). These words are canonical. Neither construction requires the complement of an arbitrary automatic rational set to be automatic. The specific fixed complement is essential.

For the fiber reduction, let \(\widehat R_C=R_C(0,0)^*\). Every \(r\in C_k\) is represented by infinitely many distinct integer pairs in \(\widehat R_C\): end padding by \(t\) pairs multiplies both numbers by \(k^t\), with the denominator strictly increasing. No new quotient is introduced, and every resulting word still begins with a nonzero pair.

## 4. A deterministic history language with singleton power fibers

We now give the separate strengthening necessary for INF-ALL. Endrullis–Shallit–Smith [ESS, Theorem 6] prove undecidability of ACCEPTS-POWER in every fixed base. Their reduction from halting also gives r.e.-hardness, and membership is r.e. The following direct deterministic history version proves the additional exact fiber promise. The use of a shifted synchronous two-track history is a known method, not claimed as new; see [ESS, Theorem 2 and Theorem 6].

Let \(T\) be a deterministic one-tape machine on a tape with leftmost cell, started blank with its head at that cell. This class has an r.e.-complete halting problem. We may require that its initial state is nonhalting and at least one step occurs before any halt, by adding a new starting state. Treat any halt other than the designated accepting halt as a rejection; for reduction from halting we convert all halts to that accepting halt. No transition is available at the accepting state.

Choose a finite cell alphabet of plain tape symbols and marked symbols \((q,a)\) for the single head and machine state, plus distinct boundary symbols \(\lhd,\rhd\). A width-\(N\) configuration is the word
\[
 \lhd\, x_1x_2\cdots x_N\,\rhd,\qquad N\ge1,
\]
with exactly one marked cell. The initial word has the head in the first cell, blank symbols elsewhere, and prescribed initial state. The halting words have the accepting state in the unique marked cell. These two configuration languages \(I,H\) are regular. The finite-width transition is the original machine transition unless it would cross the upper tape boundary; such a transition is forbidden. Thus it is a partial deterministic function on each width. The left boundary obeys the original machine's fixed left-end convention, which is local and can be included in its finite transition table. If the actual machine accepts, then for all sufficiently large widths its accepting computation is exactly the finite-width accepting computation. Conversely a finite-width accepting computation is a genuine computation of the unbounded-tape machine.

The synchronous relation \(U\) over pair symbols whose second coordinate is a well-formed configuration and whose first is its immediate successor is regular, with equal width. To see this explicitly, for a fixed right-moving transition \((q,a)\mapsto(q',a',R)\), all cells before and after a two-cell window are unchanged plain cells. In that window the old head cell becomes the written plain symbol and the next plain cell becomes marked with \(q'\). The next plain cell has any tape symbol, a finite union. For a left-moving rule use the reversed two-cell window. Stay transitions use a one-cell window. Both ends are synchronized boundary pairs; the allowed left-end rule is another finite window pattern. The unchanged prefix and suffix consist only of equal plain-cell pairs, so the regular pattern contains exactly one head in each coordinate. Finite union over the transition table gives \(U\); it has no transition out of the accepting state or over a forbidden boundary.

Introduce a new padding symbol \(\square\), distinct from the blank cell symbol. At the symbol level consider
\[
 W_T=(I\times\square^{|I|})\, U^*\,(\square^{|H|}\times H). \tag{6}
\]
The notation \(I\times\square^{|I|}\) denotes the regular language obtained by replacing every symbol \(a\) of a word in \(I\) by the pair \((a,\square)\); similarly for the last block. Both coordinates of each \(U\)-block are nonpadding configurations. This is a regular concatenation, computably constructed from \(T\).

Encode every configuration symbol by a distinct base-\(k\) word of common length \(l\) beginning and ending with digit 1; take \(l\) sufficiently large that there are at least as many such words as symbols. Encode \(\square\) by \(0^l\). Applying this fixed-length code synchronously to each paired symbol gives a regular digit language \(L_T\), which we determinize. Its denominator is always positive due to the final \(H\)-block. Its first coordinate begins with 1, its second ends with 1, and no word begins with a zero pair. The code is injective and uniquely decodable at symbol boundaries.

**Lemma 4.** For each integer \(j\ge0\), there is at most one word in \(L_T\) of quotient \(k^j\). Such a word exists for some \(j\) if and only if \(T\) halts. In the halting case it exists for infinitely many \(j\).

**Proof.** Suppose a word in \(L_T\) has quotient \(k^j\). Let \(u,v\) be its digit projections, of common total length \(D\). The first projection begins with 1. The second begins with exactly as many zero digits as the initial padding block, say \(j_0=l(N+2)\), because the next block begins with a nonpadding configuration symbol coded starting with 1. There is always a next block: at least the final \(H\)-block. The unique base-\(k\) expansions without leading zeros, together with \(a=k^j b\), imply \(j=j_0\), and
\[
 u=V0^j,\qquad v=0^j V \tag{7}
\]
for the same digit word \(V\) beginning and ending in 1. In particular \(j>0\). The terminal padding length of \(u\) is exactly \(j\); there are no extra trailing zeros from the final nonpadding symbol because its code ends in 1. Thus the initial and final configurations have the same width.

After decoding (7), the initial top configuration \(C_0\) is exactly the first bottom configuration after padding. Configuration boundaries are identified unambiguously by the distinct boundary symbols and unique symbol code. If no \(U\)-block occurs, the initial top configuration must equal the final bottom halting configuration, which is impossible because the initial state is nonhalting. Otherwise the first \(U\)-block is \((C_1,C_0)\), with \(C_1\) its unique successor and of the same length. The second bottom configuration, if present, must be \(C_1\) by (7) and the boundary markers, so the next \(U\)-block must be \((C_2,C_1)\). Iterating shows that the successive paired blocks are exactly
\[
 (C_0,\square^{|C_0|}),\
 (C_1,C_0),\ldots,(C_t,C_{t-1}),\
 (\square^{|C_t|},C_t)
\]
where \(C_t\) is halting and all configurations have width \(N\). This also proves all boundaries align, even though (6) itself permits differently sized consecutive blocks. Width \(N=j/l-2\) is uniquely determined by \(j\), and the initial configuration, its successive transitions, and the first halt are deterministic. Since no successor exists out of the accepting state, the finite accepting history, if any, is unique. Hence the entire digit word is unique. If \(j\) does not correspond to an integral positive width, it gives no word.

Conversely, any finite-width accepting history has exactly the paired-block form above, and its code satisfies (7) with \(j=l(N+2)\). If \(T\) halts, every sufficiently large \(N\) supports that accepting computation; if it never halts, none does. This proves all statements. \(\square\)

There is no assumption here that the automaton can examine \(k^j\) or recover the power exponent. The automaton recognizes the regular history syntax (6). Only the quotient relation externally forces the cross-block consistency. This distinction is the reason the reduction remains a finite-state construction.

## 5. Completeness

For every fixed rational \(r=p/q\) in lowest terms with \(p\ge0,q>0\), the language of all representations of \(r\) is effectively regular, intersected with the positive denominator condition. For completeness, the cross equality \(q a(w)-p b(w)=0\) can be recognized reading most significant digits first by updating a signed integer carry \(c\mapsto k c+q d_1-p d_2\) from \(c=0\). If \(|c|>p+q\), no suffix can return it to zero because the magnitude of each digit contribution is at most \((k-1)(p+q)\). Such a value may be replaced by a rejecting sink, giving finitely many states. This proves effective regularity, also established in [RS, Lemmas 14 and 28]. Intersect with the given DFA to decide fixed-rational membership or infinitude of its representation language. Existence of infinitely many accepted words in a regular language is decidable by the usual reachable and coaccessible directed cycle test.

Nonempty intersection is r.e.: enumerate nonnegative rationals, testing membership in both sets. Inclusion failure and equality failure are r.e. by the same enumeration, so these tests are co-r.e. INF-ALL failure is r.e.: enumerate nonnegative rationals and decide whether their representation language is nonempty and finite. If representations are required to be distinct integer pairs instead of words, first remove leading \((0,0)\)-padding by a regular left quotient and intersection with canonical forms; infinitude is then the same cycle test. In our hardness instances every word is already canonical.

For hardness let \(T\mapsto L_T\) be the computable construction of Lemma 4. Then
\[
 \operatorname{quo}_k(L_T)\cap P_k\ne\varnothing
 \quad\Longleftrightarrow\quad T\text{ halts}.
\]
This proves INT r.e.-hard with the second DFA fixed as \(R_P\). It is the immediate intersection consequence of the known ACCEPTS-POWER theorem [ESS, Theorem 6], for which no priority is claimed. The same equivalence supplies the complement tests
\[
 \operatorname{quo}_k(L_T)\subseteq C_k
 \quad\Longleftrightarrow\quad T\text{ never halts},
\]
and
\[
 \operatorname{quo}_k(L_T\cup R_C)=\operatorname{quo}_k(R_C)
 \quad\Longleftrightarrow\quad T\text{ never halts}.
\]
The second comparator is fixed as \(R_C\) throughout. Union and determinization are effective. Thus INC and EQ are co-r.e.-hard. The base-2 instances of these reductions are already immediate by combining [RS, Example 8] with [ESS, Theorem 6]; the all-base digit lemma makes the same fixed-comparator results uniform in the base.

Finally form \(L'_T=L_T\cup\widehat R_C\). Each represented quotient outside \(P_k\) has infinitely many representations in \(\widehat R_C\), and no word in \(\widehat R_C\) represents a member of \(P_k\). Each represented member of \(P_k\) has exactly one representation, by Lemma 4. Consequently
\[
 L'_T\text{ satisfies INF-ALL}
 \quad\Longleftrightarrow\quad T\text{ never halts}.
\]
This supplies the co-r.e.-hardness and the singleton-or-infinite promise. The promise holds even in canonical representations and when counting distinct integer pairs. In the halting case in fact infinitely many singleton fibers exist. Together with the upper bounds this proves Theorem 1.

The same construction immediately gives a further promise refinement: on the language \(L'_T\), there are either no represented rationals with finite nonzero fiber or infinitely many distinct such rationals, with every finite fiber of size one. Deciding whether the number of represented rationals with finite nonzero fiber is finite is co-r.e.-hard even under this promise. Its exact arithmetical complexity is proved in Section 6.

## 6. Exact universality and higher arithmetical complexity

The deterministic history construction also gives complete tests for several natural stronger properties. These are additional results, not further verbatim questions from [RS, Section 7].

**Theorem 5.** For every fixed base \(k\ge2\), the following decision problems, on regular synchronous quotient languages, have the indicated many-one completeness:
- \(\operatorname{quo}_k(L)=\mathbb Q_{\ge0}\): co-r.e.-complete.
- \(P_k\subseteq\operatorname{quo}_k(L)\): co-r.e.-complete.
- \(\mathbb Q_{\ge0}\setminus\operatorname{quo}_k(L)\) finite: \(\Sigma^0_2\)-complete; its infinitude: \(\Pi^0_2\)-complete.
- Only finitely many represented rationals have finite nonzero representation fiber: \(\Sigma^0_2\)-complete; infinitely many: \(\Pi^0_2\)-complete.

All statements hold for canonical words and positive denominators; fiber complexity also holds when counting distinct integer pairs, under the promise that every nonzero fiber is a singleton or infinite. For the first three lines the missing quotients can be restricted to the fixed power set \(P_k\). The last line strengthens the co-r.e.-hardness observation at the end of Section 5.

Recall that \(\Sigma^0_2\) denotes existential-universal quantification of a decidable predicate, and \(\Pi^0_2\) its complement class.

### 6.1. Bounded simulation by a finite-width deterministic machine

We describe a uniform modification of the history automaton that implements a time-limited computation. Fix any deterministic one-way-infinite-tape machine \(M\) with finite alphabet and blank initial tape. Its first tape cell is fixed, and its head moves by at most one cell each step. Add a finite output flag to its state, for use in the enumeration reduction below. For a width \(N\ge1\), use a finite-tape simulator with \(N\) cells, several constant tracks per cell, and explicit left/right end flags on the first and last cell (both flags on the single cell when \(N=1\)). These immutable flags may be part of the cell alphabet. The initial configuration language remains regular: first/last flags at the specified positions, other flags empty, all work and clock tracks blank, a simulated head initially at the first cell, and the actual simulator head in the first cell in its nonhalting initial state.

A simulation cycle scans the unary clock track for its first unused cell and scans for the simulated head marker. It performs one virtual transition of \(M\), moving that marker to the adjacent cell if required, and marks one previously unused clock cell. Repeated sweeps from the left end, with a fixed finite state recording the virtual transition and its output flag, implement these operations. Stop the simulation after exactly \(N-1\) virtual steps: before another cycle, inspect whether at least two unused clock cells remain, a finite-state test by a sweep. The simulator may separately remember whether \(M\) halted, and can replace a halted virtual process by idle transitions for the remaining cycles, with output flag false. The virtual machine's first \(N-1\) steps never require a cell beyond \(N\) since the initial head is at cell 1. The actual simulator head obeys the immutable boundary flags and can always sweep without crossing them. For \(N=1\), execute zero virtual steps, with a non-output default last-step flag. Thus for every width \(N\) the finite simulator terminates deterministically. It can be programmed to accept precisely when any specified finite Boolean condition of the final halt flag or the last virtual transition's output flag holds; if not, enter a distinct rejecting halt. Initial state is nonhalting, the actual simulator performs at least one step, and neither terminal state has outgoing transitions.

This is a genuine fixed machine for each input \(M\), not a different machine per width. Its well-formed configurations use the marked simulator head, rather than the virtual head, as the unique actual head in Section 4. The virtual head marker is merely part of a cell's plain tape data. The immutable left/right flags can be checked by intersecting the configuration and transition languages with their corresponding fixed regular patterns. Its local transitions still have the one- or two-cell form used for (6); sweeps are sequences of such transitions. The regular coding construction and proof of Lemma 4 therefore apply unchanged to this variant. In particular for each \(N\) there is exactly one accepted digit word of quotient \(k^{l(N+2)}\) if the width-\(N\) simulator accepts, and no accepted word of that quotient otherwise. No power outside
\[
 P_{k,l}^{\rm prog}=\{k^{l(N+2)}:N\ge1\} \tag{8}
\]
occurs in the history language. The constant code length \(l\), computable from the simulator alphabet and \(k\), does not depend on width.

Let \(R_{\rm fill}\) be the canonical power language for \(P_k\setminus P_{k,l}^{\rm prog}\). It is regular effectively: use the syntax of \(R_P\), keeping the exponent \(0,1,\ldots,3l-1\) and thereafter its residue modulo \(l\), and reject precisely the multiples of \(l\) at least \(3l\). Form
\[
 L_{\rm cov}=L_T\cup R_C\cup R_{\rm fill}. \tag{9}
\]
The only possible omitted quotient values of (9) are \(k^{l(N+2)}\) at rejected widths. Their absence is exact: the fixed complement covers all nonpowers, the fill language covers exactly the other nonnegative powers, and the history language meets the progression exactly as in (8). There is no assertion that the individual nonpower words of the history language encode consistent computations.

### 6.2. Universality and cofinite quotient sets

First let the bounded simulator accept if \(M\) has not halted during the first \(N-1\) steps, and reject otherwise. At every width it accepts exactly this decidable finite-time condition. If \(M\) never halts, (9) is universal. If \(M\) halts, all sufficiently large widths reject and infinitely many powers in (8) are missing. Thus both universality and containment of \(P_k\) are co-r.e.-hard, even under the promise the quotient complement is contained in \(P_k\). Their upper bounds follow by enumerating all nonnegative rationals or just the powers and applying the fixed-rational membership test of Section 5. This proves the first two lines of Theorem 5. Notice the orientation of the latter inclusion: the ordinary automatic integer set \(P_k\) is on the left, unlike the decidable inclusion of [RS, Corollary 34(a)].

Now let \(M\) be an effective enumerator that emits distinct output events, at most one per step. For an arbitrary c.e. set \(W\), such a machine can enumerate it without repetition: retain a list of outputs already emitted and suppress repeats, or enumerate via a dovetailed membership search with a finite previously emitted list. Each genuinely emitted element can be signaled by its own distinguished transition, and the machine can be arranged to run forever even if the set is finite. The number of positive times at which an event occurs is exactly \(|W|\). Let the finite-width simulator reject if the last virtual step (time \(N-1\)) was an event, and accept otherwise. In particular \(N=1\) accepts. Then (9) omits exactly one power per event time. Its complement is finite if and only if \(W\) is finite.

The index set of finite c.e. sets is \(\Sigma^0_2\)-complete. For clarity, its upper description is eventual absence of new outputs, with existential cutoff and universal later steps. For hardness, for any decidable predicate \(R(e,u,v)\) and a \(\Sigma^0_2\) condition \(\exists u\,\forall v\,R(e,u,v)\), at stage \(s\) let \(u_s\) be the least \(u\le s\) passing all tests \(v\le s\), or \(s+1\) if none does. If a true witness exists, this candidate eventually stabilizes at the least true witness. Otherwise it eventually exceeds every fixed bound. Emit one fresh element at each change of candidate. This is a computable enumeration with finite output iff the original condition holds, and its complement gives the \(\Pi^0_2\) completeness of infinitude. The emission times can of course be later than their stage numbers; only the finiteness of the set of times matters.

Finally for any DFA \(L\) the predicate that the \(j\)-th rational in a fixed effective nonrepeating enumeration is omitted is decidable. Finitely many omissions can be written as an existential index cutoff followed by a universal test of membership, proving the \(\Sigma^0_2\) upper bound. Its complement has the dual upper bound. This proves the third line.

### 6.3. Number of finite nonzero fibers

Use the same distinct-output enumerator but let the bounded simulator accept if and only if its last virtual step was an output event. In particular \(N=1\) rejects. Form \(L_T\cup\widehat R_C\) with no fill language. All nonpower ratios have infinite fibers in the padded complement, and a power has a nonzero fiber iff its exponent is \(l(N+2)\) at one of the output-event widths; in that case its fiber is a singleton. Thus the number of distinct rationals with finite nonzero fiber is exactly the number of enumerator output events. It is finite iff \(W\) is finite. For any given input DFA, the predicate that a fixed rational has finite nonzero fiber is decidable as in Section 5. The finite and infinite cardinality tests therefore have the corresponding \(\Sigma^0_2\) and \(\Pi^0_2\) upper bounds, while the reductions give completeness. This proves Theorem 5.

The result is specifically about quotient universality, not regular-language universality. Its complement can be as sparse as an arithmetic subprogression of power exponents, yet the exact universal coverage is undecidable. It does not settle [RS, Conjecture 38], which instead assumes full quotient universality and asks about the multiplicity structure of some fibers. A targeted search for quotient universality and rational-automatic inclusion in the current primary indexed literature located the original [RS] and [ESS] results but no matching universality or arithmetical hierarchy classification. No exhaustive priority claim is made.

## 7. Scope and sources

[RS] Eric Rowland and Jeffrey Shallit, *Automatic Sets of Rational Numbers*, International Journal of Foundations of Computer Science **26** (2015). Direct author manuscript dated 24 February 2014, https://ericrowland.github.io/papers/Automatic_sets_of_rational_numbers.pdf ; arXiv:1110.2382. Model Section 2, Example 8 (binary complement), Lemmas 14 and 28 (fixed-rational tests), Theorem 33/Corollary 34 (comparisons with automatic integer sets), Section 7 p.20 (the four questions here). Their Conjecture 38 concerns all rational numbers represented and a different infinitude quantifier. It is not proved or disproved here.

[ESS] Jörg Endrullis, Jeffrey Shallit, Tim Smith, *Undecidability and Finite Automata*, DLT 2017, LNCS 10396, pp.160–172, DOI https://doi.org/10.1007/978-3-319-62809-7_11 ; direct arXiv:1702.01394, https://arxiv.org/pdf/1702.01394 . Lemma 1 reduces blank computation to rewriting, Theorem 2 to shift acceptance, and Theorem 6 to ACCEPTS-POWER for each fixed base. We reuse the underlying shift-history principle, but require deterministic unique successful histories at fixed width to derive the finite-fiber decision result. Their integer-quotient question is also explicitly retained by the first author's current research page, https://joerg.endrullis.de/research/finite-state-transducers/ .

[So] Jerome A. Solinas, *On the joint distribution of digital sums*, Journal of Number Theory **33** (1989), 132–151, DOI https://doi.org/10.1016/0022-314X(89)90002-4 . Direct publisher abstract inspected; the full article was not retrieved in this source gate, so no claim is made that the elementary digit identity above is a first result. It is used only as a self-contained proof of the particular residue separation needed here.

These results do not establish undecidability of accepting any integer quotient, testing coprimality of all accepted numerator-denominator pairs, or the other representation questions in [RS]. In particular, integer quotients comprise many ratios other than powers, and the shifted history language may represent nonpower integers even for a nonhalting machine. The fixed comparator \(R_C\) is not a language of only nonnegative integers. No assumption of global Boolean closure for automatic rational sets is made.

An own-repository broad source/author/semantic search and raw WRS/AIRR source/semantic checks found no exact matching finite-fiber theorem; the direct current literature search located the source and the known [ESS] power result, the author's remaining ACCEPTS-INTEGER question, and [So]. This is a scoped novelty check, not a guarantee of exhaustive priority. The elementary all-base comparator and deterministic singleton-fiber refinement make the proofs independent of a full joint digit-sum theorem.
