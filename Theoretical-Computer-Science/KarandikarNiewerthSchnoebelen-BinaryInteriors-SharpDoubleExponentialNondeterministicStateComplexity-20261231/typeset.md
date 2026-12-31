# Sharp doubly exponential state complexity of both binary subword interiors

Blake Stone — December 31, 2026

## Abstract

Let \(L\) be a regular language and let its downward (respectively upward) interior consist of words all of whose scattered subwords (respectively superwords) belong to \(L\). Karandikar, Niewerth and Schnoebelen proved doubly exponential nondeterministic state complexity for both interiors over growing alphabets, and asked whether this still holds over a fixed alphabet. We answer both questions affirmatively with a binary alphabet. An \(O(\ell)\)-state NFA accepts the complement of a language encoding two complete binary counter lists, with one exceptional address singled out in each list and the two exceptional addresses required to coincide. On a fixed family of test words, taking a subword or superword respectively becomes the set-disjointness or set-union test on an address universe of size \(2^\ell\). The resulting fooling set has size \(2^{2^\ell}\). A constant-size binary run encoding preserves the required subword tests on these words. In conjunction with the classical double subset construction upper bound, both binary interior operations have nondeterministic state complexity \(2^{2^{\Theta(n)}}\). By duality the corresponding binary alternating-automaton closure operations have exponential worst-case state complexity.

## 1. Source question and theorem

For words \(u,v\) over an alphabet \(A\), write \(u\preceq v\) if \(u\) is a scattered subword of \(v\), i.e. a subsequence obtained by deleting zero or more letters. Define
\[
\begin{aligned}
\downarrow K&=\{u:\exists v\in K,\ u\preceq v\},\\
\uparrow K&=\{v:\exists u\in K,\ u\preceq v\},\\
\operatorname{Int}_{\downarrow}(L)&=\{v:\forall u\preceq v,\ u\in L\},\\
\operatorname{Int}_{\uparrow}(L)&=\{u:\forall v\succeq u,\ v\in L\}.
\end{aligned}
\]
Writing complements relative to \(A^*\), the two identities are
\[
\operatorname{Int}_{\downarrow}(L)=\overline{\uparrow\overline L},
\qquad
\operatorname{Int}_{\uparrow}(L)=\overline{\downarrow\overline L}.
\tag{1}
\]

Let \(\operatorname{nsc}(L)\) be the minimum number of states of an NFA recognizing \(L\). Nondeterministic automata may be incomplete; allowing or removing epsilon transitions does not change the arguments. The input and output alphabet in the main theorem is exactly the fixed two-letter alphabet \(A=\{a,b\}\).

The primary source is P. Karandikar, M. Niewerth and Ph. Schnoebelen, *On the state complexity of closures and interiors of regular languages with subwords and superwords*, Theoretical Computer Science **610** (2016), 91–107, [DOI](https://doi.org/10.1016/j.tcs.2015.09.028), [arXiv:1406.0690](https://arxiv.org/pdf/1406.0690). Proposition 5.3 gives a doubly exponential lower bound for the downward interior and Proposition 5.4 gives one for the upward interior; both use an alphabet whose size grows exponentially in the number of NFA states. Section 5.2, immediately after Proposition 5.4, explicitly leaves the fixed-alphabet question open (journal p. 102). Karandikar's [2015 doctoral thesis](https://lsv.ens-paris-saclay.fr/Publis/PAPERS/PDF/karandikar-phd15.pdf), Section 3.4.4, discusses this same problem and explains why a direct short forbidden-word/coded-letter approach has limited power over a fixed alphabet.

**Theorem.** There is an absolute constant \(C>0\) such that for each integer \(\ell\ge1\) there exist binary regular languages \(L_\ell^-,L_\ell^+\) with
\[
\operatorname{nsc}(L_\ell^-),\operatorname{nsc}(L_\ell^+)\le C(\ell+1),
\]
and
\[
\operatorname{nsc}\bigl(\operatorname{Int}_{\downarrow}(L_\ell^-)\bigr),
\operatorname{nsc}\bigl(\operatorname{Int}_{\uparrow}(L_\ell^+)\bigr)
\ge 2^{2^\ell}.
\tag{2}
\]
Consequently for both interior operations the worst-case binary NFA-to-NFA state complexity on inputs of at most \(n\) states is \(2^{2^{\Theta(n)}}\).

The source's two general lower bounds inspire the set-theoretic obstruction here; the counter-list construction and binary alignment are different from simply replacing a growing alphabet by short codewords. In particular the counter lists have exponentially many addresses but their *invalidity* is recognizable by a linear-state NFA. Section 3 proves this explicitly.

## 2. Two exceptional-address languages over a constant auxiliary alphabet

Fix \(\ell\ge1\), set \(M=2^\ell\), and define the address universe \(U=\{0,1,\ldots,M-1\}\). For \(i\in U\), let \(c(i)\in\{0,1\}^{\ell}\) be the length-\(\ell\) binary representation of \(i\), written least significant bit first, with leading zero bits in the usual most-significant-first representation retained.

Use a six-letter auxiliary alphabet
\[
\Sigma=\{\mathtt0,\mathtt1,\mathtt D,\mathtt H,\mathtt U,\mathtt M\},
\]
where \(\mathtt D\) is a block delimiter, \(\mathtt H\) separates the two lists, and \(\mathtt U,\mathtt M\) denote the unmarked and marked flags. These symbols are distinct; in particular the symbol \(\mathtt U\) is not the address set \(U\).

For a subset \(S\subseteq U\), write
\[
B(S)=\prod_{i=0}^{M-1}\mathtt D\,f_S(i)\,c(i),
\qquad
f_S(i)=
\begin{cases}
\mathtt M&i\in S,\\
\mathtt U&i\notin S.
\end{cases}
\tag{3}
\]
The product means concatenation in increasing address order. Each block has exactly \(\ell+2\) letters. Every \(B(S)\) therefore has length \(M(\ell+2)\), independently of \(S\).

Define
\[
F_\ell^-=\{B(\{i\})\mathtt H B(\{i\}):i\in U\},
\tag{4}
\]
and
\[
F_\ell^+=\{B(U\setminus\{i\})\mathtt H B(U\setminus\{i\}):i\in U\}.
\tag{5}
\]
A word of either language has two complete consecutive address lists separated by \(\mathtt H\). In (4) there is exactly one marked flag in each list, at the same address. In (5) there is exactly one unmarked flag in each list, at the same address. We call the singled-out flag the exceptional flag: \(\mathtt M\) for (4) and \(\mathtt U\) for (5).

Every word in either language, and every word \(B(S)\mathtt H B(T)\) with arbitrary subsets \(S,T\subseteq U\), has the same auxiliary length
\[
N=2M(\ell+2)+1.
\tag{6}
\]
Outside the \(2M\) flag positions all these words have the identical letter at each position.

## 3. The complements have linear-state NFAs

For either fixed choice of exceptional flag, we show that \(\Sigma^*\setminus F_\ell^\pm\) is recognizable by \(O(\ell)\) states, with an absolute constant independent of the choice. This is the central complexity observation: the complete counter itself is exponentially long, but one can nondeterministically detect a local violation with only linearly many states, or detect unequal exceptional addresses at a guessed bit.

Consider first words written in the syntax
\[
(\mathtt D\,f\,w)^+\ \mathtt H\ 
(\mathtt D\,f\,w)^+,
\tag{7}
\]
where in this notation \(f\in\{\mathtt U,\mathtt M\}\) and \(w\in\{\mathtt0,\mathtt1\}^\ell\). Thus (7) means two nonempty lists of well-formed blocks, with exactly one middle separator and no other occurrence of it. Impose the following additional conditions, *not yet* imposing adjacent-counter increments or equality of exceptional addresses:
- in each list the first address is the all-zero word;
- in each list the last address is the all-one word, and no nonfinal block has the all-one address;
- in each list exactly one flag is exceptional.

Let \(E_\ell\subseteq\Sigma^*\) be the set of words satisfying (7) and these three conditions. There is a complete deterministic automaton with \(O(\ell)\) states recognizing \(E_\ell\). Explicitly it uses a counter with \(\ell+O(1)\) values for the phase within a block (delimiter, flag, bit position, or boundary). There is a constant number of flags for which of the two lists is active, whether the current block is its first, whether all bits read in the current block are ones (initially true), and whether zero, one or at least two exceptional flags have appeared in that list. On the first block any nonzero bit is rejected. After a completed block the automaton inspects the next token: a further block delimiter is allowed only if the address was not all ones, while a list-ending separator or end of input is allowed only if it was all ones and the exceptional-flag count is one. End of input is allowed only after the second list, and a separator is allowed only after the first. A dedicated sink handles malformed tokens. The product of the one \(O(\ell)\)-size phase counter and a fixed number of flags has \(O(\ell)\) states. Acceptance at the end of the second list is implemented by the set of final boundary states. Complementing this complete DFA recognizes \(\Sigma^*\setminus E_\ell\) with the same state count.

On words in \(E_\ell\), it remains to detect either a failure of counter increment at any pair of successive blocks in one list, or a difference in their two exceptional addresses. We describe separate nondeterministic checkers for these two defects. Each checker may behave arbitrarily on \(\Sigma^*\setminus E_\ell\), since that set is already accepted by the first component.

**Increment checker.** Nondeterministically select a block by scanning to a delimiter \(\mathtt D\). Read its flag and then scan its bit symbols, least significant first, retaining one carry bit \(q\) initialized to \(1\). Before reading a current bit \(d\in\{0,1\}\), the carry is \(1\) exactly when all previously read lower bits in this block are \(1\). The correct corresponding bit in the next block is \(d\oplus q\), and the carry for the next position is \(q d\). At any current bit \(d\), the checker may nondeterministically choose this position for comparison. It then remembers the predicted bit \(d\oplus q\) and starts a counter of \(\ell\) subsequent bit tokens. It ignores delimiters and flags during this count, but no transition on the middle separator \(\mathtt H\) is allowed. On reading the \(\ell\)-th subsequent bit token it accepts if and only if it differs from the predicted bit; after detecting that discrepancy it can consume the remainder of the word in an accepting sink. If the count ends prematurely because of \(\mathtt H\) or end of input, this branch fails.

On a well-formed word in \(E_\ell\), if the selected bit is the \(j\)-th one of a block that has a successor within the same list, the next \(\ell\) bit tokens consist of the remaining \(\ell-j\) bits in the current block and the first \(j\) bits in the successor. Thus the checked bit is exactly the \(j\)-th bit of the immediately following address, regardless of flags. If there is no successor in the same list the branch fails before the \(\ell\)-th bit. The carry calculation is precisely binary addition of one, reduced modulo \(2^\ell\). Hence on \(E_\ell\) this checker accepts exactly when some adjacent block pair fails that increment. Its states consist of a constant number of states for prefix scanning and carry tracking, at most \(2\ell+O(1)\) states for the prediction and counter, and an accepting sink. No copy for every choice of input block or bit is needed.

If all increments in a word of \(E_\ell\) are correct, each list starts at zero, counts upward without overflow (the all-one address cannot have a successor in \(E_\ell\)), and stops at \(2^\ell-1\). Thus it contains precisely the addresses \(0,1,\ldots,M-1\) in order, each once. Conversely such a list satisfies all these tests.

**Exceptional-address checker.** On a word in \(E_\ell\), there is exactly one exceptional flag before \(\mathtt H\) and exactly one afterwards. Scan to the exceptional flag before \(\mathtt H\), and while reading its following bit string nondeterministically select one position \(j\in\{1,\ldots,\ell\}\). This uses a counter of at most \(\ell\) scanning states. Remember the pair \((j,d)\) of the selected index and its bit value. For each of the \(2\ell\) possible pairs there is a waiting state that scans the remainder of the first list until \(\mathtt H\), followed by a waiting state that scans the second list until its exceptional flag. At that flag start a countdown of \(j\) bit tokens, with the same remembered bit \(d\), and accept if and only if the \(j\)-th bit is \(1-d\); after finding a discrepancy consume any remaining letters in an accepting sink. The countdown is shared across different \(j\) as a sequence of states indexed by the remaining count and bit value, not a separate chain of length \(j\) for each choice. Thus its size is \(O(\ell)\), including the scan and waiting states. On \(E_\ell\) each flag precedes its complete \(\ell\)-bit address, and the required two exceptional flags are unique, so this checker accepts exactly when their address bit strings are unequal.

Take the nondeterministic union of the DFA for \(\Sigma^*\setminus E_\ell\) and the two checkers. A new initial state with epsilon transitions to their initial states, if desired, changes the total by one. Epsilon transitions may be eliminated without increasing the number of states. For a word outside \(E_\ell\) the first component accepts. For a word inside it, acceptance is equivalent to at least one defective increment or unequal exceptional addresses. If neither defect is present, both lists consist of every address exactly once in the correct order and the exceptional address is the same in both. This is precisely the language \(F_\ell^-\) or \(F_\ell^+\), as appropriate. The resulting union recognizes the complement of the chosen \(F_\ell^\pm\), and its number of states is at most \(C_0(\ell+1)\) for some absolute constant \(C_0\).

## 4. Binary run encoding and exact alignment

Define the morphism \(h:\Sigma^*\to \{a,b\}^*\) on letters by
\[
\begin{array}{c|rrrrrr}
s &\mathtt0&\mathtt1&\mathtt D&\mathtt H&\mathtt U&\mathtt M\\ \hline
j(s)&1&2&3&4&5&6
\end{array}
\qquad h(s)=a^{j(s)}b.
\tag{8}
\]
The code is uniquely decipherable: each coded letter ends in the next \(b\) and begins with between one and six \(a\)'s. Its range on all auxiliary strings is the regular binary language \((a^{1}b\mid a^{2}b\mid\cdots\mid a^{6}b)^*\), with a constant-size complete DFA.

For either sign the language of interest is
\[
L_\ell^\pm=\{a,b\}^*\setminus h(F_\ell^\pm).
\tag{9}
\]
It is recognized by an \(O(\ell)\)-state binary NFA. To see this, accept all malformed code strings using a constant-size DFA for the complement of \(h(\Sigma^*)\). In a second nondeterministic component, take the auxiliary NFA from Section 3 for \(\Sigma^*\setminus F_\ell^\pm\), eliminating epsilon transitions first if necessary. Simulate it on well-formed binary code strings: a state is an auxiliary NFA state together with the number \(0,\ldots,6\) of \(a\)'s read since the preceding \(b\) (or since the start). An \(a\) increments this count if possible. A \(b\) with current count \(j\in\{1,\ldots,6\}\) effects the auxiliary transition for the unique symbol \(s\) with \(j(s)=j\), and resets the count to zero. Only states with count zero and auxiliary final state are final. A \(b\) at count zero or more than six consecutive \(a\)'s has no transition. This simulates exactly the auxiliary NFA on \(h(\Sigma^*)\) with at most seven times as many states. Unique decipherability gives
\[
\bigl(\{a,b\}^*\setminus h(\Sigma^*)\bigr)
\ \cup\ h(\Sigma^*\setminus F_\ell^\pm)
=\{a,b\}^*\setminus h(F_\ell^\pm),
\]
so the union is (9). There is an absolute \(C\) bounding its state count by \(C(\ell+1)\).

We do not assert that \(h\) preserves the general subword order on arbitrary auxiliary strings. The following alignment fact is sufficient and exact.

**Alignment lemma.** If auxiliary strings \(v,w\in\Sigma^*\) have the same length \(N\), then
\[
h(v)\preceq h(w)
\quad\Longleftrightarrow\quad
j(v_k)\le j(w_k)\ \text{for every }k=1,\ldots,N.
\tag{10}
\]
Both binary words contain exactly \(N\) occurrences of \(b\). In a subword embedding every \(b\) in the shorter (in the order sense) string must be mapped to a distinct \(b\) in the second string. Since both counts equal \(N\), the \(k\)-th \(b\) must map to the \(k\)-th \(b\). The intervening \(a\)-runs, including the initial run, therefore must map into their corresponding runs; comparison of run lengths is necessary. Conversely if all run lengths permit this, embed corresponding \(b\)'s and select the requisite number of \(a\)'s in each run. This proves (10).

For the strings in Section 2 of common length (6), their nonflag positions coincide, and \(j(\mathtt U)=5<6=j(\mathtt M)\). Thus order in (10) reduces exactly to containment of marked-flag sets in the two lists.

## 5. Fooling sets for both interiors

For \(S,T\subseteq U\) let
\[
x_S=h(B(S)\mathtt H),\qquad y_T=h(B(T)).
\tag{11}
\]
Their concatenation is \(h(B(S)\mathtt H B(T))\), whose auxiliary preimage has length \(N\) from (6).

**Downward interior.** A word in \(h(F_\ell^-)\) embeds into \(x_S y_T\) exactly when there is an \(i\in U\) with \(\{i\}\subseteq S\) and \(\{i\}\subseteq T\). Indeed (4) selects the same single marked address in each list, and the alignment lemma applies to the two complete strings. So, using (1) and (9),
\[
x_S y_T\in \operatorname{Int}_{\downarrow}(L_\ell^-)
\quad\Longleftrightarrow\quad S\cap T=\varnothing .
\tag{12}
\]
This is a statement about all scattered subwords in the binary alphabet: their only way to violate membership in \(L_\ell^-\) is to be an actual coded word from \(F_\ell^-\), to which (10) applies. Malformed code strings cannot cause a violation because they belong to \(L_\ell^-\).

**Upward interior.** A word \(x_S y_T\) embeds into a word in \(h(F_\ell^+)\) exactly when there is an \(i\in U\) with \(S\subseteq U\setminus\{i\}\) and \(T\subseteq U\setminus\{i\}\). This uses (5) and (10) in the reverse direction. Therefore
\[
x_S y_T\in \operatorname{Int}_{\uparrow}(L_\ell^+)
\quad\Longleftrightarrow\quad S\cup T=U.
\tag{13}
\]
Again no other binary superword may violate the condition, because precisely \(h(F_\ell^+)\) is excluded by (9). In particular arbitrary insertions of \(b\)'s do not create any additional rejected superwords.

We recall and prove the standard NFA fooling-set lower bound (also used in the source, Section 2). Suppose a language \(K\) has pairs \((u_i,v_i)\), \(i\in I\), such that all \(u_iv_i\) belong to \(K\), but for every distinct \(i,j\), at least one of \(u_iv_j,u_jv_i\) does not. Any NFA for \(K\) has at least \(|I|\) states. For each \(i\), choose one accepting run of \(u_i v_i\) and one state at the position separating the two words. If two chosen states coincided, concatenating each selected prefix-run with the other's suffix-run would accept both crossed words, a contradiction. Epsilon transitions, if present, can simply be included before or after the chosen separating state, with the same splicing argument.

For either (12) or (13) take the pairs
\[
(x_S,y_{U\setminus S}) \qquad (S\subseteq U).
\tag{14}
\]
Each diagonal concatenation belongs to the corresponding interior: the two sets are disjoint and cover \(U\). For distinct \(S,T\), in the downward case the crossed words would both belong only if \(S\cap(U\setminus T)=\varnothing\) and \(T\cap(U\setminus S)=\varnothing\), i.e. \(S\subseteq T\) and \(T\subseteq S\), impossible. In the upward case both crosses would belong only if \(S\cup(U\setminus T)=U\) and \(T\cup(U\setminus S)=U\), i.e. \(T\subseteq S\) and \(S\subseteq T\), also impossible. Thus (14) is a fooling set for each interior, of size \(2^{|U|}=2^{2^\ell}\). The lower bounds (2) follow.

## 6. Matching upper bound and alternating-automaton consequence

For completeness the classical general upper bound is independent of the input alphabet size. Starting from an \(n\)-state NFA, determinize and complement to obtain a complete DFA with at most \(2^n\) states recognizing the complement. Both subword and superword closure of a language recognized by an NFA with \(m\) states have an NFA with at most \(m\) states, with epsilon transitions allowed. For downward closure, add an epsilon transition parallel to each ordinary letter transition to skip any selected original letter. For upward closure, add each possible letter as a self-loop at each state to consume arbitrary extra superword symbols. These constructions recognize exactly the stated closures, since a run on a superword or subword may be reduced or extended by the added transitions. Determinizing and complementing again gives a DFA with at most \(2^{2^n}\) states for either interior via (1), hence also an NFA of that size. Karandikar, Niewerth and Schnoebelen Proposition 5.1 gives the stronger Dedekind-number upper bound, likewise of double exponential scale.

Define the worst-case state complexity for inputs of state count at most \(n\). Choose \(\ell\) proportional to \(n\), small enough that \(C(\ell+1)\le n\), for example \(\ell=\lfloor n/(2C)\rfloor\) for all sufficiently large integers \(n\). Then (2) and the upper bound imply the asserted \(2^{2^{\Theta(n)}}\) scale for both binary interior operations. No dependence on a growing input alphabet remains.

Finally, an alternating finite automaton (AFA) can be complemented by dualizing its positive Boolean transition formulas and final-state set without increasing the number of states (up to a constant initial-state convention), and an \(m\)-state AFA has an equivalent NFA with at most \(2^m\) states. These are the standard constructions used in source Section 5.3. The complements of the small NFAs \(L_\ell^\pm\) consequently have AFAs with \(O(\ell)\) states. If the upward closure of \(\overline{L_\ell^-}\) had an AFA with \(m\) states, dualizing it would give an AFA for \(\operatorname{Int}_{\downarrow}(L_\ell^-)\) and therefore an NFA with at most \(2^{m+O(1)}\) states. By (2), \(m\ge 2^\ell-O(1)\). The same argument for the downward closure of \(\overline{L_\ell^+}\) uses \(\operatorname{Int}_{\uparrow}(L_\ell^+)\). Conversely an \(n\)-state AFA can be converted into an NFA of at most \(2^n\) states, followed by either closure construction without a state-count increase. Hence both binary AFA-to-AFA closure operations have state complexity \(2^{\Theta(n)}\). This is a direct corollary of the new binary NFA lower bounds, not a new generic complementation construction.

## 7. Relation to prior work and exact scope

The source explicitly proved the analogous doubly exponential bounds with exponential alphabets and left fixed alphabets open, while the 2015 thesis Section 3.4.4 investigated short two-block forbidden words and noted that fixed-alphabet subword profiles of bounded height cannot alone give the hoped-for lower bound. Our forbidden language intentionally has exponential-length mandatory counter lists, with violations detectable by a linear-state NFA. The unequal-bit checker, nondeterministic fooling set, double determinization and alternating duality are classical techniques; the new combination is the counter-format enforcement and constant run-length binary alignment.

Primary sources:
- Karandikar–Niewerth–Schnoebelen (2016), DOI 10.1016/j.tcs.2015.09.028, arXiv:1406.0690, Sections 5.2–5.3 and Propositions 5.1, 5.3, 5.4.
- Karandikar (2015), doctoral thesis, Section 3.4.4, LSV ENS Paris-Saclay PDF linked in Section 1.

Direct current and historical exact-title/fixed-alphabet interior searches found these original sources and the thesis discussion, not a matching binary double exponential construction. The method is restricted to nondeterministic state count, not a claim about transition-label description complexity beyond the explicit fixed-alphabet implementation, exact constants in the double exponent, unary alphabets, or improved general determinization bounds. The two different languages \(L_\ell^-\) and \(L_\ell^+\) witness the two respective operations.
