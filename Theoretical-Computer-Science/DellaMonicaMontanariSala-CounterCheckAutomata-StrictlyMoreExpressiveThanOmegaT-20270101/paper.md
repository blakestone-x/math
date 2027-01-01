# A strict expressiveness separation between counter-check automata and omega-T regular expressions

Blake Stone — January 1, 2027

## Abstract

Della Monica, Montanari and Sala (2017) prove that every omega-T regular language is accepted by a counter-check automaton, and ask whether the converse holds. We answer this question negatively, using only one deterministic counter with no epsilon moves. The separating language consists of blocks a^n b^m # with positive exponents, such that infinitely many distinct values of n+m each occur infinitely often. Its counter implementation counts both letters and checks at the separator. To exclude omega-T expressions, we prove a general finite-depth parse pumping lemma with protected recurrent exponent witnesses. In each sufficiently long block both runs provide a pumpable repetition child, but the two pumps cannot share the same repetition occurrence: exchanging the children would violate the prescribed letter order. We can protect infinitely many witnesses for every T-condition in pairwise block-disjoint locations, then pump an unprotected occurrence in each block to make all totals strictly increasing. The resulting word remains accepted by the expression but violates the total-recurrence condition. The same example proves failure of closure of omega-T regular languages under intersection with ordinary omega-regular languages.

## 1. Source question and exact theorem

Let \(\Sigma=\{a,b,\#\}\). A sequence \(n_1,n_2,\ldots\) in \(\mathbb N=\{0,1,\ldots\}\) has property \(\mathsf T\) if
\[
 \left|\{h\in\mathbb N:n_i=h\text{ for infinitely many }i\}\right|=\infty .
\tag{1}
\]
We use the omega-T regular-expression semantics in Sections 2 and 4 of Della Monica--Montanari--Sala [DMS], arXiv:1709.02104v1. Their word-sequence expressions are built using the empty language, alphabet letters, pointwise concatenation, pointwise choice, and the two grouping operators \(e^*\) and \(e^T\). Both grouping operators partition the infinite sequence of input words of \(e\) into consecutive finite groups, which may be empty, with unbounded cumulative group size; the latter additionally requires the sequence of group sizes to have property (1). The omega constructor concatenates an infinite sequence of finite words to form an infinite word. Ordinary omega expressions are finite unions of regular finite prefixes followed by such an omega construction (the source grammar \(E::=E+E\mid RE\mid e^\omega\)). We give a parse interpretation of the exact source semantics, including pointwise choice, in Section 3.

A counter-check automaton (CCA), as in [DMS], Definition 1, reads letters or epsilon moves on finite control with finitely many counters. Transitions increment one counter, check and reset one counter to zero, or do nothing; the finite controller does not test numerical counter values. Acceptance requires an infinite run reading the entire input, for which the sequence of values recorded at checks of each counter has property (1).

[DMS] proves the inclusion of omega-T regular languages in languages accepted by CCA (Section 4, Theorem 2), and explicitly asks whether the reverse inclusion holds (abstract and concluding Section 6). We exhibit a strict counterexample.

**Theorem A.** Write
\[
 {\cal R}=(a^+b^+\#)^\omega,\qquad
 {\cal L}=\{a^{n_1}b^{m_1}\#a^{n_2}b^{m_2}\#\cdots:
       n_i,m_i\ge1,\ (n_i+m_i)_{i\ge1}\text{ has property }\mathsf T\}.
\tag{2}
\]
Then \({\cal L}\) is accepted by a deterministic single-counter CCA with no epsilon moves, but is not omega-T regular.

Thus the expressiveness inclusion from [DMS] is strict. In particular the reverse translation is impossible, even without nondeterminism, epsilon transitions, or multiple counters.

**Theorem B.** The class of omega-T regular languages is not closed under intersection with ordinary omega-regular languages. Specifically, the omega-T regular language
\[
       {\cal L}_0=((a+b)^T\#)^\omega
\tag{3}
\]
satisfies \({\cal L}_0\cap{\cal R}={\cal L}\).

We prove a more general pumping principle for expressions below. No claim about complementation, arbitrary additional constructors, or decidability of other decision problems is required.

## 2. The counter-check construction

Use three finite control states \(s,A,B\). State \(s\) is initial. The nonempty transitions are:
- \(s\xrightarrow{a,\mathrm{inc}} A\);
- \(A\xrightarrow{a,\mathrm{inc}} A\);
- \(A\xrightarrow{b,\mathrm{inc}} B\);
- \(B\xrightarrow{b,\mathrm{inc}} B\);
- \(B\xrightarrow{\#,\mathrm{check}}s\).

Every transition acts on the sole counter. All other transitions are absent. There is at most one transition for any state and input letter. A run on an infinite word has infinitely many checks exactly when it reads infinitely many complete blocks \(a^n b^m\#\) with \(n,m\ge1\); if it gets stuck or eventually reads without further checks it cannot accept. For an infinite complete-block word, the recorded check values are precisely \(n_i+m_i\). Therefore property (1) of the check values is equivalent to membership in (2).

This proves the automaton assertion of Theorem A. The difficulty is showing that no expression generates exactly this language.

## 3. Parse records for the exact word-sequence semantics

We formalize two elementary features of the expression semantics before deriving the obstruction.

### 3.1 Sequence witnesses and finite records

A witness for membership of a sequence of finite words in a word-sequence expression is obtained recursively:
- at a letter, every sequence element is that letter;
- at pointwise concatenation, choose its two child sequences and concatenate their corresponding words;
- at pointwise choice, choose the full sequences allowed by the definition of \(+\), and for each index designate the selected child word;
- at a grouping node \(q^*\) or \(q^T\), choose the child sequence and divide it into consecutive finite groups. The group sizes are nonnegative integers, their cumulative sum tends to infinity, and for \(T\) the sequence of sizes satisfies (1).

The source's pointwise choice is literal: it is not just ordinary set union of two sequence languages. In particular the two witness sequences exist in their entirety, including positions where one of them is not selected. We retain both sequences as part of the witness, with a designated selection bit at each position. In the displayed version of the definition in [DMS] the two complete sequences are each chosen from the union of the operand languages. For each complete child sequence fix its actual operand and its membership witness. If instead one assigns one complete sequence to each operand, as in the usual pointwise-choice convention, the argument below is identical. The choice of operand is fixed for that stream, not changed from element to element; retaining the selection bit realizes the exact pointwise formula.

A *stream* in a witness means a particular occurrence of a word-sequence subexpression together with the entire sequence assigned to it by this recursive construction. There are finitely many streams in a witness. Indeed each recursive step descends in the finite expression syntax, using at most two child streams, and each grouping node uses one stream for its entire ordered sequence of children, not a new stream for each group. One complete choice witness per operand stream, including unselected branches if needed, suffices by the semantic definition.

A *record* for one element of a stream consists of its child record(s), namely the two records at a concatenation or choice, or the finite ordered list of records in its group at a repetition, together with the selection bit at a choice. The record includes hidden child records, even if their words do not contribute to the visible output. It is a finite rooted ordered tree of uniformly bounded depth, because the syntax depth strictly decreases at every edge and all groups are finite. The word yielded by a record is defined by the same operations, using only the selected child at a choice. The empty-language constructor cannot occur as a stream with an actual witness, so it supplies no exceptional record. The records of any one stream form an ordered infinite sequence. At a concatenation or choice, the child record sequences are aligned with the parent indices; at a repetition, concatenating the finite ordered lists of child records recovers the entire child stream, because the grouping function is nondecreasing and unbounded.

An omega-expression acceptance witness may be chosen from a single finite-prefix branch \(R e^\omega\), since word-language union is ordinary union and finite prefixes concatenate. Fix its actual finite prefix, and an infinite stream of records for \(e\) whose words concatenate to the infinite suffix. Adjoin an artificial omega root having those records as its infinitely many ordered children. This root itself has no numerical exponent restriction; it permits duplicating individual children or interchanging finitely many of them. Finite records can yield empty words, but there are only finitely many records preceding any given record and every finite output position is eventually reached since the concatenation is infinite.

A descendant record is called *visible* if it contributes to the concatenated output according to all choice bits above it. Visible records have contiguous (possibly empty) word intervals. Hidden records are retained in streams but have no interval in the visible word. A repetition occurrence is the record of a single element of a \(q^*\) or \(q^T\) stream, or the artificial root. Its children are the ordered records of the repeated operand. An occurrence of \(q^T\) has the exponent equal to its number of children, including children of empty yield. Thus the sequence of those exponents, over that stream, has property (1). Every visible letter in the omega suffix belongs to a finite chain of visible records of length at most a deterministic bound \(d\) depending on the expression syntax.

### 3.2 Two parse operations

The following operations are elementary consequences of the witness representation, but we give the justification because the global recurrence conditions matter.

**Finite interchange.** Interchanging two children of the same repetition occurrence, including their entire descendant records, gives another witness for the same expression. At the artificial root this is an interchange of two whole outer records. At an ordinary repetition it preserves that parent's group size. At all streams below it this is only a finite rearrangement of finite lists of complete records; the ranks and contiguity within each record remain unchanged, and at a concatenation or choice each aligned pair is moved together. The changed word is the word obtained by interchanging the visible child yields if both children are visible.

The rearranged streams still satisfy their grouping rules, because every group retains its complete children. There are infinitely many records in every stream as before, and each original repetition exponent appears with the same total multiplicity (or in any event differs at only finitely many positions). Consequently every T-condition survives. A child sequence under choice remains a valid witness in the fixed operand that was chosen for that entire stream. No assumption that the expression languages are closed under arbitrary changes of finitely many letters is made: the operation acts only by permitted complete records at one repetition.

**Record duplication.** At a repetition occurrence one may duplicate a specified child record any finite number of times, each copy including all descendants and selection bits. This changes that parent occurrence's exponent by the number of copies (unless the parent is the artificial root), and inserts complete finite records in descendant streams; the original records are never discarded. There is no change to the direct exponent of any other original repetition occurrence. Exponents of newly inserted repetitions are those copied from their original records.

For a finite collection of such operations the modified witness is valid, since a finite alteration/insertion of finite exponents preserves (1). We will also use a countably infinite collection. In that case validity follows when the following three conditions hold:
1. each original finite record receives only finitely many changes and insertions within its finite descendant tree, and only finitely many copies of any individual child are made;
2. the modified omega concatenation is infinite, and each stream of modified records is the ordered expansion of its original records by finite lists of copies, with every original record still present, so its infinite order type is that of the positive integers;
3. for each original T-stream, there exist infinitely many distinct recurrent exponent values of that stream, each having infinitely many original occurrences whose direct exponents are not modified.

Here “ordered expansion” in item 2 is understood recursively: duplicated parent records contribute copies of their whole descendant-record lists, with the corresponding aligned children moved together, preserving original order among the original records. If an original finite repetition record has changed group size, its original child records are still present, interspersed with copies; merging its child lists over all parent records gives exactly the expanded child stream. These observations verify all recursive semantic clauses, including nondecreasing unbounded grouping functions. In particular every such function remains unbounded since all its infinitely many original child records are retained. Item 3 implies (1) for every T-stream; adding any further values cannot destroy the infinitely recurring original witnesses. This proves validity without taking a topological closure of the expression language (which in general would be false). We will ensure all three conditions directly in our construction.

## 4. A finite-depth protected pumping lemma

Consider a fixed omega-T regular expression whose word language \(K\) is contained in \({\cal R}=(a^+b^+\#)^\omega\). Suppose an accepted word
\[
 w=a^{n_1}b^{m_1}\#a^{n_2}b^{m_2}\#\cdots
\]
has a suffix of complete blocks in which both \(n_i,m_i\) are larger than a sufficiently large constant depending only on the expression. We prove:

**Lemma 1.** There is another word \(w'\in K\) whose blocks agree with an initial finite prefix of \(w\), and whose successive block totals on its remaining suffix are strictly increasing. In each of the changed blocks only the count of one of its two letters has been increased.

The accepted parse of \(w\) is fixed as in Section 3, including its regular finite prefix and all hidden streams. Let \(d\) exceed the maximum depth of any record tree, counting the artificial omega root. A complete block means one disjoint from the finite prefix and its intersecting block. Discard finitely many initial blocks so this is true; all later changes occur in complete blocks of the suffix. We assume \(n_i,m_i>2^d\) there; if the accepted expression has a finite union of branches, take a common bound over their finite syntax depths.

### 4.1 A pump in each long single-letter run

Let \(I\) be the visible interval of a run of \(a\)'s or \(b\)'s in one of these blocks. If its length exceeds \(2^d\), there must exist a visible repetition occurrence, with a child of positive yield lying entirely inside \(I\). To prove this, suppose otherwise. At any visible repetition (including the artificial root), examine only the children contributing letters of \(I\). Since the children's visible intervals are consecutive and disjoint, at most two nonempty children can intersect \(I\) without being wholly contained in it: those crossing its two boundary cuts. If a repetition has no wholly contained nonempty child, it consequently has at most two children contributing letters of \(I\). At a concatenation there are at most two by definition; at a choice there is only one visible child. All leaves contribute at most one letter. Restricting the visible tree to ancestors of letters of \(I\) therefore leaves at most two children at each node and depth at most \(d\). Even the artificial root then has at most two relevant children. It follows that the tree has at most \(2^d\) relevant leaves, contradicting the length of \(I\). This proves the required pumpability.

Choose one such repetition occurrence and one wholly contained nonempty child for the \(a\)-run, and likewise for the \(b\)-run. Their child yields are respectively a positive pure power of \(a\) and a positive pure power of \(b\). The two chosen repetition occurrences must be *distinct*. Otherwise the two pure children belong to the same ordered list of children, and occur in the \(a\)-then-\(b\) order of this block. Interchange their entire records by Section 3.2. The new accepted word has the \(b\)-child earlier and the \(a\)-child later in the same block; the intervening word contains only \(a\)'s and \(b\)'s, since the original two pure child intervals lie within one block. No separator is introduced, removed, or moved by interchanging pure children. Consequently the word now has a \(b\) preceding an \(a\) between two consecutive separators (or before the first separator), violating \({\cal R}\). This contradicts \(K\subseteq{\cal R}\).

This distinctness argument applies also when one of the candidate parents is the artificial omega root. It does not assert that all repetitions are single-letter repetitions: only that they cannot furnish both pure children in the same block.

### 4.2 Protecting infinitely many T-witnesses in disjoint blocks

Each T-stream in the fixed parse has infinitely many distinct recurrent exponents. We wish to retain infinitely many occurrences of each of infinitely many such values in that stream. We can protect chosen visible occurrences while arranging that every complete later block meets the visible interval of at most one protected occurrence, even across all T-streams.

Here are the exact selection details. For each T-stream choose a countably infinite set of recurrent exponent values. For any such value \(h\), if infinitely many occurrences with exponent \(h\) are hidden or have empty visible yield, we declare it automatically safe: our construction modifies only the direct exponents of visible repetition occurrences having a nonempty pure child, so none of these hidden or empty occurrences will be directly modified. Otherwise there are infinitely many visible, nonempty occurrences with exponent \(h\).

For the latter value, each fixed finite initial portion of the output intersects the visible nonempty intervals of only finitely many occurrences of that stream (indeed, of all streams). Every visible letter has at most \(d\) visible record ancestors. A visible nonempty record intersecting a prefix must be an ancestor of a letter in that finite prefix, hence there are finitely many of them. Thus among infinitely many visible nonempty occurrences with the given exponent, arbitrarily many lie wholly beyond any specified finite block boundary. Each such occurrence has a finite visible yield and touches a nonempty finite consecutive set of block indices.

The set of pairs (T-stream, recurrent value not automatically safe) is finite or countable. Choose a schedule in which every one of these pairs appears infinitely often (for a countable enumeration use its successive finite initial segments). Successively choose an occurrence of the required pair so far to the right that the blocks touched by its interval all lie strictly after every block touched by the previously chosen occurrence and the discarded initial blocks. The preceding finiteness observation guarantees this is possible. Declare each so chosen occurrence protected. Each protected occurrence is an original T-record, not the artificial root. Their sets of touched blocks are pairwise disjoint. By construction each exponent that is not automatically safe now has infinitely many distinct protected occurrences in its original stream.

The schedule is just a countable selection from the fixed witnessing parse, not an effective algorithm required to decide recurrent values. No assumption of independence of T-streams is needed.

### 4.3 Pump the unprotected run in each block

For each complete later block, the two pump candidates from Section 4.1 have distinct repetition parents. Any protected parent with one of these pure children must meet the block in its visible yield; its interval contains that child's nonempty yield. Since at most one protected occurrence meets this block, at least one of its two pump candidates has an unprotected parent. Choose such a candidate, one per block, in the original parse. Denote its pure nonempty child length by \(\ell_i\ge1\).

Process the blocks in their original order. Insert sufficiently many copies of that chosen child immediately next to its original position in its parent's list. If \(L_{i-1}'\) is the already determined total length of the two runs in the previous block (initially the unchanged preceding block if needed), choose a nonnegative finite integer \(k_i\) so that
\[
              n_i+m_i+k_i\ell_i>L_{i-1}' .
\tag{4}
\]
Since \(\ell_i>0\), this is always possible. The modified block is still in \(a^+b^+\#\), because the copied child is a pure power of one letter of its own run. No separator is copied. The unchanged blocks and the copied pure children yield an infinite word \(w'\in{\cal R}\). Its modified totals \(L_i'\) satisfy (4).

We justify that these infinitely many operations together define a valid parse witness, rather than invoking any limiting closure property. Consider the chosen child records in the original parse. They are pairwise incomparable as ancestor--descendant records: a selected child has positive visible yield inside one block's single-letter run, so it cannot contain another selected child's nonempty visible yield in a different block; and there is only one chosen child for each block. Thus no chosen child's subtree contains another chosen child, nor is it contained in another chosen child's subtree. Every copy is of a finite original record subtree. For any original finite parent record, its descendant tree is finite and its yield is finite, hence only finitely many chosen child records lie in it. All copy counts \(k_i\) are finite. Consequently every original finite record expands to another finite record, and every modification is specified without any circular copying of altered descendants. The artificial omega root may have infinitely many child records copied, but each original child has a finite expansion, all remain ordered, and its list remains infinite of order type \(\mathbb N_{>0}\). The same ordered finite-expansion property of subordinate streams follows recursively, because there are finitely many copies of each finite complete record and no original child is discarded. All original occurrence records, including all hidden filler records, occur in the modified streams with their original nesting and alignment except for the described local insertions. This verifies conditions 1 and 2 of Section 3.2.

A protected occurrence's direct exponent has not been changed: none of our chosen pump parents was protected. Inserting children at a strict descendant of a protected occurrence may change its yielded word, but does not change the number of its direct operand records, which is the exponent relevant to its T-clause. Inserting copies of a proper ancestor may create new additional copies of the protected occurrence, but its original record remains. Similarly every hidden or empty occurrence remains unmodified in direct exponent, since no such occurrence was a chosen pump parent. All infinitely many promised witnesses of each selected recurrent exponent are therefore still present in their respective T-stream, and remain infinitely many distinct occurrences. Every original T-stream maintains property (1); this verifies condition 3 of Section 3.2. Extra records and changed other exponents cannot eliminate these witnesses.

By that section the complete modified witness is a witness for the same fixed omega-expression branch, so \(w'\in K\). Relation (4) shows its suffix totals are strictly increasing, as required. This proves Lemma 1.

## 5. Separating the classes and closure failure

Suppose for contradiction \({\cal L}=K\) is omega-T regular. Fix an expression defining it and a bound \(d\) as above. Choose an integer \(M>2^d\), and the sequence \(h_1,h_2,\ldots\) obtained by concatenating
\[
           (M),\quad(M,M+1),\quad(M,M+1,M+2),\ \dots .
\]
Each integer \(h\ge M\) occurs infinitely often in this sequence. The word
\[
                 w=\prod_{i=1}^\infty a^{h_i}b^{h_i}\#
\tag{5}
\]
belongs to \({\cal L}\), because infinitely many distinct totals \(2h\) each recur infinitely often. Every block has both runs longer than \(2^d\). Also \(K={\cal L}\subseteq{\cal R}\). Consequently Lemma 1 applied to the accepted parse of (5) yields another word \(w'\in K\) with strictly increasing block totals on its suffix. Every integer can occur at most once in that suffix, and the finite initial blocks cannot furnish infinitely many repetitions. Therefore the total sequence of \(w'\) does not have property (1), contradicting \(w'\in{\cal L}\).

This proves the non-expressibility assertion of Theorem A. With the deterministic one-counter construction of Section 2 it provides the claimed strict inclusion, answering [DMS]'s expressiveness-completeness question in the negative.

For Theorem B, the base word-sequence expression \(a+b\) generates all infinite sequences of individual letters from \(\{a,b\}\): use the complete constant \(a\)-stream and constant \(b\)-stream and the arbitrary pointwise choices. Grouping by the T constructor gives all sequences of finite \(a,b\)-words whose lengths satisfy (1). Pointwise concatenating a separator and then taking omega concatenation yields exactly the infinite words consisting of \(a,b\)-blocks separated by infinitely many separators, such that infinitely many distinct block lengths recur infinitely often. Empty groups are harmless. In particular intersecting this language with \({\cal R}\) forces precisely two positive runs in the prescribed order within each block; its condition on total lengths is exactly (2). Thus (3) is omega-T regular, \({\cal R}\) is ordinary omega-regular, and their intersection is not omega-T regular by Theorem A.

This also explains why translating a CCA into a T-expression by simply marking checked counter values and imposing regular control-state constraints on the resulting expression cannot work in general: even intersection with the simple regular block-order constraint loses expressive power.

## 6. Scope, explicit proof check and sources

The separating automaton has precisely one counter. The proof uses no numerical comparison or test, no epsilon move, and no nondeterministic branch. Its acceptance condition is the actual check recurrence condition of [DMS], not an auxiliary generalized language model. The ordinary regular prefix in the expression grammar is retained unchanged, and hidden pointwise-choice witness streams are retained rather than silently treated as independently discardable choices. The pumping lemma preserves explicit infinite witnesses for every T-stream and does not appeal to topological limits of accepted words.

For a finite check of the local combinatorics, note that any visible finite-depth record tree with a run of more than \(2^d\) letters either has a repetition child wholly in that run or a binary branching count contradiction. The separate disjoint-witness construction then makes the two necessary long-run pumps distinct and avoids modifying their protected counterpart. These are symbolic arguments for arbitrarily deep expressions, not a finite search over expression syntax. No finite experiment by itself could prove this inexpressibility.

[DMS] Dario Della Monica, Angelo Montanari and Pietro Sala, *Beyond omega-BS-regular Languages: omega-T-regular Expressions and Counter-Check Automata*, GANDALF 2017, arXiv:1709.02104v1, https://arxiv.org/html/1709.02104v1 . Actual Section 2 gives the word-sequence and T-constructor semantics, Definition 1 in Section 3 defines CCA, Section 4 gives the expression-to-automaton translation, and the abstract and Section 6 explicitly ask whether omega-T expressions are expressively complete with respect to CCA.

[B+] D. Barozzini et al., *Beyond omega-regular languages: omega-T-regular expressions and their automata and logic counterparts*, Theoretical Computer Science 813 (2020), 270–304, DOI 10.1016/j.tcs.2019.12.029, https://doi.org/10.1016/j.tcs.2019.12.029 . The expanded article additionally investigates a stronger variant of the T constructor and counter-queue automata. The theorem above concerns the ordinary T-constructor and CCA, not the stronger variant or the CQA expressiveness question. The expanded paper changes pointwise mixing to the order-preserving shuffle in its Definition 1 and Section 3.1, and explicitly still asks for CCA-to-omega-T completeness at p.303. The companion proof treats that revised semantics directly, as well as the stronger T_s constructor and CQA. The present standalone theorem concerns exactly the 2017 word-sequence semantics. Targeted historical/current primary searches and exact source/author terminology searches in WRS and AIRR located the two original source articles and adjacent extended omega-regular temporal logic, but no matching strict expressiveness separation.
