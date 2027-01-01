# Provably decidable Cayley presentations of the random graph with arbitrarily unprovable witness growth

## Abstract

Sam Tarzi and Peter Cameron asked in 2010 whether a computable presentation of the countable random graph can have extension witnesses not bounded by any provably computable function of Peano arithmetic. We answer affirmatively, even with a primitive-recursive adjacency predicate and the integers acting regularly by translations as graph automorphisms. The least possible witness on a fixed primitive-recursive family of finite positive-neighbor requirements eventually exceeds every PA-provably total numerical bound. The construction is a universal distance word whose long all-one blocks are delayed by a total diagonal computation, simulated only one bounded step per output position. We also prove an arbitrary prescribed witness-growth realization theorem with order-optimal \(4^n\) additive overhead on centered intervals of radius n, and \(\Pi^0_2\)-completeness of recognizing random graphs within primitive-recursive Cayley presentations of the integers. A direct stage construction realizes every \(\Pi^0_2\) sentence as the extension property of such a presentation, with equivalence provable in PA. The ordinary Cayley/universal-word construction is classical and explicitly credited; the new conclusions concern its controlled growth, primitive-recursive proof-theoretic obstruction, and index complexity.

## 1. Problem, definitions and precise statements

The countable random graph R (Rado graph) is characterized among countably infinite simple graphs by its extension property: for all finite disjoint vertex sets U,V there is a vertex z outside U∪V adjacent to every member of U and to no member of V. The usual back-and-forth argument shows that all countably infinite graphs with this property are isomorphic.

On his actual 2010 blog post about the random graph [1], Peter Cameron recorded a question suggested by Sam Tarzi: whether there is a computable construction of R such that the size of the extension witness is not bounded by any provably recursive function, and suggested this would obstruct a proof of isomorphism in Peano arithmetic. The question is explicitly H95 on his historical list [2]. The same blog thread gives the known construction of R as a translation-invariant graph on the integers and credits the observation that any universal binary distance word suffices. We use that observation, not claim it as new.

For a binary word w on the positive integers define the graph G_w on Z by
\[
 E_w(x,y)\quad\Longleftrightarrow\quad x\ne y\ \text{and}\ w(|x-y|)=1 .
\tag{1}
\]
Every integer translation is an automorphism and translation by one is a single infinite cycle. We call such a graph a Cayley presentation. When discussing numerical coding of its vertices use the usual primitive-recursive zigzag bijection β:Z→N, defined by β(z)=2z for z≥0 and β(z)=−2z−1 for z<0. Its inverse components and integer distance are primitive recursive, and β(z)≥|z|.

For a random graph presentation on Z define the centered extension modulus
\[
 W_G(n)=\min\{M:\text{ every disjoint }U,V\subseteq[-n,n]\cap\mathbb Z
 \text{ has an extension witness }z\text{ with }|z|\le M\}.
\tag{2}
\]
This minimum exists for R and is finite; n≥0 is an integer.

**Theorem 1 (Prescribed exact growth up to optimal-order overhead).** For any positive nondecreasing total computable function g on the positive integers, there is a computable Cayley presentation G of R with
\[
 g(2n+1)+n\le W_G(n)
 \le g(2n+1)+2^{2n+2}+(2n+1)(n+1)+n
 \qquad(n\ge0).
\tag{3}
\]
In particular any desired total computable nondecreasing scale whose ratio to 4^n tends to infinity can be realized asymptotically as the extension modulus (take g(2n+1) equal to that scale). Every presentation on Z must satisfy W_G(n)≥n+2^{2n}, so the universal exponential overhead in (3) is of optimal order. The theorem is about witness size, not runtime of computing it.

**Theorem 2 (Primitive-recursive adjacency and provability obstruction).** Let T be a computably axiomatized extension of PA that is sound for Σ_1 arithmetic sentences. There is a primitive-recursive binary word w_T, hence an adjacency predicate in (1) whose total decidability is provable already in PA, with G_{w_T} isomorphic to R and the following stronger property. For the explicit disjoint sets
\[
 U_s=\{0,1,\ldots,s-1\},\qquad V_s=\varnothing \quad(s\ge1),
\tag{4}
\]
the smallest absolute value of any extension witness is eventually larger than f(s) for every T-provably total computable function f:N→N. The same holds for any T-provably total bound expressed in terms of the usual primitive-recursive coding of (U_s,V_s), their vertex numbers β(U_s), or their size and largest label. Consequently T does not prove the extension property for this primitive-recursive presentation. Taking T=PA answers Tarzi–Cameron H95. The external soundness hypothesis is stated explicitly; mere consistency is not used as a substitute for Σ_1 soundness in the diagonal-totality argument.

**Theorem 3 (Exact index complexity and arithmetical realization).** In any standard effective enumeration of primitive-recursive binary predicates on positive integers (for example syntactic primitive-recursive program codes with output reduced modulo two), the set of indices e for which G_{w_e} is isomorphic to R is \(\Pi^0_2\)-complete under computable many-one reductions. More strongly, for each arithmetical sentence of the form ∀n∃m R(n,m), with a primitive-recursive predicate R given by its standard arithmetic definition, one can uniformly produce a primitive-recursive w such that PA proves
\[
 [G_w\text{ satisfies the extension property}]
 \quad\Longleftrightarrow\quad \forall n\exists m\ R(n,m),
\tag{5}
\]
where the left-hand property is expressed arithmetically using finite-set coding. This is an equivalence of explicit arithmetic statements, not an appeal to a second-order assertion quantifying over unspecified functions.

In particular a consistent PA cannot prove the extension property of a certain primitive-recursive Cayley presentation which is externally a copy of R, by taking the right side of (5) to be a standard consistency statement. That simpler consistency construction does not by itself force semantic witness growth beyond all PA-provably total functions; Theorem 2 is the stronger growth statement.

## 2. Distance words: universal patterns and exact growth

We recall the classical observation in [1]. If every finite binary word occurs in w at arbitrarily large positions, then G_w has the extension property. Indeed, given finite disjoint U,V, choose n with U∪V⊆[-n,n]. Define one binary word of length s=2n+1 by prescribing a one at the position corresponding to each u∈U and zero at each v∈V, with unused positions filled arbitrarily. The order of the positions is the *reverse* of the integers from −n to n, so the word represents distances from a positive witness to those vertices. If the word occurs in w starting at position a≥1, set z=a+n>n. Then
\[
 |z-x|=a+n-x\qquad(x\in[-n,n]).
\]
These are the consecutive positions a,...,a+2n in reverse order, so (1) gives exactly the required adjacencies. In fact a single occurrence with a≥1 suffices for this centered pattern; arbitrarily late occurrences are convenient and are supplied by our constructions.

Conversely, absence of a run of s ones implies that no outside vertex is adjacent to every member of any interval of s consecutive vertices. In particular for the set in (4), if z≥s then its distances are z−s+1,...,z, and if z<0 then the distances are |z|,...,|z|+s−1. A possible witness cannot belong to U_s. In either case the distances are a consecutive block of s positive integers. Thus if every run of s ones begins at a word position at least M, then every witness to (4) has |z|≥M. In the symmetric interval U=[−n,n] of length s=2n+1, an outside witness has minimum distance |z|−n, so it must satisfy |z|≥M+n. These elementary consequences use positive-neighbor tests only for the lower bounds; the upper construction realizes arbitrary positive and negative patterns.

### 2.1. A sharply economical universal stage word

Let D_s be a linearized binary de Bruijn cycle of order s. It has length 2^s+s−1 and contains each binary word of length s exactly once as a length-s subword. To recall the construction, use the directed graph of (s−1)-bit strings, with one directed edge per s-bit string from its length-(s−1) prefix to suffix. Every vertex has indegree and outdegree two, and the graph is strongly connected (append a desired target string bit by bit). An Euler circuit therefore gives the cyclic word; repeat its initial s−1 symbols to linearize it. For s=1 the graph has one empty-string vertex and its two loops give the same construction. This procedure is finite and computable. The linearized word contains no run of s+1 consecutive ones: such a run would contain the length-s all-one word twice at distinct starting positions, contradicting its exact uniqueness. The same statement holds for zero runs but is not needed.

Let g be as in Theorem 1. Start the word with index one. At stage s, begin at position
\[
 M_s=\max\{g(s),E_{s-1}+1\},\qquad E_0=0,
\]
where E_{s-1} is the final assigned position of the previous stage. Fill any gaps with zero, then append D_s followed by a single zero delimiter. Thus stage s has assigned length 2^s+s, and E_s=M_s+2^s+s−1. All stages finish computably, because g is total computable and the word enumeration is finite. Given any positive index d, simulate successive stages until it is assigned; this terminates since the assigned lengths tend to infinity. This defines a computable binary word.

No run of s ones occurs before stage s starts. Earlier stage j<s has no run of j+1 ones, hence no run of s ones internally; its final zero and any further zero padding prevent runs from joining different stages. Moreover a run of s ones beginning before stage s cannot continue into stage s because of the zero at the previous stage end (or the initial padding if s=1). Thus every such run begins at a position at least M_s≥g(s).

Every s-bit word occurs at stage s, and every shorter word also occurs as a subword in each later stage (by extending it to the later length). Consequently the word is universal with arbitrarily late occurrences and G_w is R. The preceding run argument with U=[−n,n] gives the lower bound in (3). For the upper bound all patterns on this interval occur in D_s for s=2n+1, so their positive witnesses are at most E_s+n. Monotonicity of g and the recursion for E_s give
\[
 E_s\le g(s)+\sum_{j=1}^s (2^j+j)
      =g(s)+2^{s+1}-2+\frac{s(s+1)}2 .
\]
(The harmless −2 can be dropped.) Substituting s=2n+1 proves the upper estimate in (3).

For every graph with the extension property, not necessarily Cayley, each full binary adjacency pattern on the 2n+1 vertices of [−n,n] requires an outside vertex. One vertex realizes precisely one such full pattern. There are at most 2(M−n) integers z outside that interval with |z|≤M. The required 2^{2n+1} distinct witnesses imply M≥n+2^{2n}. This proves the asserted general lower bound and hence the optimal *order* of the universal overhead in (3). We do not claim the additive constants are optimal.

## 3. Primitive-recursive delayed stage construction

For the proof-theoretic result it is important that adjacency itself remain primitive recursive even if the delays are not provably total in T. We use a different, explicitly bounded-simulation stage mechanism.

Let F be any partial computable unary numerical function given by a fixed Turing machine. At stage s≥1 attempt to compute F(s). As long as the computation has not halted, output zeros, simulating one machine step per newly assigned word position (or using an equivalent fixed primitive-recursive transition simulation). After it halts with a numerical value F(s), still output zeros until the current output position is at least F(s). Then output the finite block consisting of all binary words of length s in lexicographic order, each followed by a zero delimiter. After this block is complete, initialize the fixed machine on input s+1 and continue.

This defines a binary word on all positive positions, whether or not F is total. In fact its value at any specified positive position d is primitive recursive: keep a finite coded state containing current stage s, current output position, machine configuration during waiting or its stored output after halting, and the lexicographic word index and bit position during block output. A single output step changes the state by a fixed primitive-recursive operation: bounded machine transition, integer comparisons, ordinary binary digit extraction for the word index, and counter updates. Primordial initialization and the delimiter step are fixed. Iterating this single transition d times by primitive recursion and reading its output is a primitive-recursive definition. It never calls the unbounded function F as a subroutine that must finish before an output is assigned. The initialization of the Turing machine on the unary or binary encoded stage is itself primitive recursive. Thus PA proves totality and binary-valuedness of this word regardless of any theorem about the totality of F.

If F is total in the standard natural numbers, every stage finishes, every finite word occurs at arbitrarily late positions, and the resulting graph is R by §2. Furthermore every run of s ones begins at an output position at least F(s): earlier stages contain words shorter than s separated by zeros, and stage s does not start before its threshold. This includes s=1 and the case when preceding stages already pushed the output beyond F(s). All later stages also follow the same zero boundary convention. By §2 the absolute value of every witness for (4) is at least F(s).

If there is a least stage s at which the computation fails to halt, only finitely many finite blocks are output, and the word is eventually all zero. In fact the run of s ones never occurs at all (earlier stage words have length at most s−1 and are separated by zeros). The graph fails the extension requirement (4) for that s. This gives the other implication, without needing any undecidable check of whether a particular output stage will ultimately finish.

## 4. Diagonal delay against every provable numerical bound

Let T satisfy the hypothesis of Theorem 2. There is an effective enumeration f_1,f_2,... of all unary T-provably total machine computations, allowing repetitions. For example enumerate the proofs of T together with the indices of the machines they assert halt on all numerical inputs, in a standard arithmetization of the deterministic computation relation. The theorem instances are mechanically recognizable within that proof enumeration. Since T extends PA, this enumeration is infinite (there are infinitely many trivial constant programs with such proofs), and every usual T-provably computable unary numerical function has a representative in it. We use totality proofs for machine codes; this is the equivalent standard formulation of provably computable functions. T's Σ_1 soundness is sufficient to guarantee that every enumerated machine in fact halts on every standard input: instantiate its totality theorem at that numeral, obtaining a true Σ_1 halting assertion. We do not assume that T can prove correctness of the full enumeration or its diagonal evaluation.

Define, for s≥1,
\[
 F(s)=s+1+\max_{1\le e\le s} f_e(s).
\tag{6}
\]
This is a total computable function in the external standard model by the preceding soundness assumption; the computation can enumerate the first s proof-machine pairs, run their machines on s until they all halt, and form the maximum. Its totality need not and will not be used in the proof of adjacency decidability. Apply the bounded-simulation delayed stage construction of §3 to a machine for F. The resulting word is primitive recursive, its adjacent-edge predicate on coded vertices is primitive recursive, and externally its graph is R. Translation by one is the regular cyclic automorphism in (1).

For every enumerated f_e, whenever s≥e the bound (6) is strictly greater than f_e(s). The lower-run argument in §3 says that every witness to (4) has absolute value at least F(s), so the minimum witness magnitude eventually exceeds f_e(s). Since β(z)≥|z| the same assertion holds for the numerical vertex label.

This also proves the claimed robust interpretation for bound functions taking the actual encoded finite sets as inputs. Use any fixed usual primitive-recursive coding of finite lists or finite sets of numbers, e.g. binary characteristic-set codes with the two codes paired by a standard primitive-recursive pairing function. The map s↦code(β(U_s),β(V_s)) is primitive recursive, as are size and maximum vertex label; PA proves their totality. If a T-provably total bound b were given on those codes (or size/maximal label, or several numerical inputs), composition with the primitive-recursive parameter map would yield a unary T-provably total function of s, which is already included in our diagonal domination. Thus no such bound can bound the size of the least extension witness, even restricted to the explicit family (4). In particular the assertion is not achieved by encoding a slow witness algorithm that happens to choose poor witnesses: the actual smallest possible witness is too large.

Finally suppose T could prove, for this explicit primitive-recursive adjacency predicate, the full arithmetical extension property. Then T would prove totality of the following ordinary witness-search program: on a valid coded finite disjoint U,V, enumerate numerical vertex labels and test the primitive-recursive extension predicate until a witness is found (return zero immediately on invalid codes). The extension property asserts termination of this unbounded search, whose computation relation and elementary correctness by finite search are formalizable in PA. Hence the resulting least-label witness function would be T-provably total, contrary to the diagonal bound on (4). So T cannot prove the stated extension property. As the canonical Rado presentation on N has a primitive-recursive explicit witness and its extension property is provable in PA, no arithmetically formalized isomorphism statement between these presentations which entails the extension property can be proved in T either. This is the precise provability conclusion; we do not invoke a second-order enumeration of all infinite bijections inside first-order arithmetic. Theorem 2 and the positive solution of H95 for PA follow.

## 5. Index complexity and realization of arithmetic extension statements

We first show the upper arithmetical bound. Let w_e range over an effective syntactic enumeration of primitive-recursive binary-valued words. In such an enumeration their joint evaluation is total computable (it need not be primitive recursive jointly, and we do not assume it is). For finite-set codes u,v and a candidate label z, the extension predicate for disjoint U,V in the corresponding integer Cayley graph is decidable uniformly in e,u,v,z. Invalid or intersecting set codes can be ignored, for example by declaring their predicate true at z=0. The extension property is a sentence ∀u,v∃z with this computable predicate. Thus the index set is Π2 in the ordinary arithmetical hierarchy.

For hardness take any index e of a partial computable unary function in a standard machine enumeration. Build the delayed stage word of §3, taking F(s) to be the computation of that machine on input s−1 (its numerical output is used only as an additional wait threshold). The construction gives a primitive-recursive word uniformly in e: the fixed one-step machine simulator is a primitive-recursive function also when the machine description e is supplied as an additional numerical parameter, and the remaining counter operations are primitive recursive uniformly. Substituting the numerical parameter into a fixed primitive-recursive program template produces the code of a unary primitive-recursive predicate effectively. If the machine halts on every standard input, every stage finishes and the graph is R. If it fails on any input, the first failing stage stalls and the graph fails its extension property. Thus the classical Π2-complete totality problem for partial computable functions many-one reduces to our index set. The reduction works entirely inside Cayley adjacency predicates whose total decidability PA can prove.

For the stronger arithmetized (5), use any fixed primitive-recursive predicate R(n,m). Let stage s wait while it searches sequentially over m=0,1,2,... for R(s−1,m); the delayed word outputs zeros during this bounded-per-position computation. More explicitly one evaluation of the fixed primitive-recursive predicate may be performed per waiting output step, incrementing the counter m when it is false; this remains primitive recursive because the update uses only a fixed primitive-recursive evaluation, not an unbounded search. When the witness is found, append the usual finite lexicographic block and separator and advance the stage. The word is primitive recursive without any assumption about ∀n∃m R(n,m).

All steps of the equivalence can be formalized directly in PA. Under the right side of (5), induction on s proves that stage s completes at a finite integer output position: from the previous completion use the asserted witness m and finitely many bounded stage updates to finish the search and finite word block. For any particular coded finite disjoint sets choose a centered enclosing interval and its length s; completion inserts all length-s words, giving the extension witness by the explicit distance arithmetic of §2. Conversely if the right side fails, the least n with ∀m ¬R(n,m) exists by least-number induction in PA; all earlier stages complete and stage n+1 never emits its block. The transition rules themselves, by induction on output position, then show no run of n+1 ones occurs anywhere (earlier blocks have shorter words, with zero separators, and the search outputs zeros). The finite test U_{n+1} in (4) cannot have an outside common neighbor, contradicting the extension property. These are proofs about the primitive-recursive stage and counter definitions, with no unbounded computation asserted total in the absence of the right-hand statement. This establishes (5).

For example write Con(PA) as the Π1 assertion that no code n is a PA proof of contradiction. It is also of the form ∀n∃m R(n,m) for the primitive-recursive predicate saying n is not such a proof (m can be zero and is irrelevant). The resulting primitive-recursive Cayley graph is externally a copy of R if PA is consistent, but if PA is consistent it cannot prove its extension property by (5) and Gödel's second incompleteness theorem. This consistency example is distinct from the stronger diagonal growth result in §4, whose external totality argument assumes Σ_1 soundness. Theorem 3 is proved.

## 6. Bibliography, prior scope and exact contribution

[1] P. J. Cameron, *The random graph, 2*, 15 July 2010, actual page https://cameroncounts.wordpress.com/2010/07/15/the-random-graph-2/ . The author comment of 21 July attributes to Sam Tarzi the question about extension witnesses beyond provably recursive bounds and PA isomorphism. Neil Fitzgerald's 27 August comment gives the translation-invariant distance-word construction; Cameron's reply notes that a universal binary sequence suffices. We explicitly credit that observation.

[2] P. J. Cameron, historical problem H95, actual problem page https://cameroncounts.github.io/web/QM/oldprob.html , which asks this computable but not provably bounded witness question.

[3] The ordinary Rado graph extension characterization and computable bit construction are classical (Ackermann/Rado); a canonical bit construction has explicit primitive-recursive extension witnesses by choosing fresh larger bits. The binary de Bruijn sequence existence by the Euler circuit of its directed shift graph is also classical. The proof above includes each needed elementary argument and does not claim originality for these objects or for the standard totality index problem.

[4] Standard proof-theoretic facts used are the effectiveness of enumerating totality proofs, the formalization of primitive recursion and computations in PA, the Π2-completeness of the totality problem, and Gödel's second incompleteness theorem. See also the standard reference *Proof Theory*, appendix F *Provably Computable Functions*, Stanford Encyclopedia of Philosophy, https://plato.stanford.edu/archives/sum2026/entries/proof-theory/appendix-f.html . The new application is the explicit delayed distance-word encoding, not the diagonalization or incompleteness theorems themselves.

Current exact searches on Cameron–Tarzi, provably recursive random-graph witnesses, controlled growth in Rado Cayley presentations, and primitive-recursive Cayley index complexity returned [1]–[2], the classical bit presentation and general computable-structure index-set literature, not a matching theorem in this restricted class. Fresh raw WRS 14,045 and AIRR 5,241 whole-record scans for Tarzi, Rado/provability/computability/witness/Cayley and random-graph/Peano/extension-index aliases returned zero matches. Fresh own full tree 40fa8ba145a44c09c0e30c437376248383bdb135 (87,088 paths) exact broad Tarzi/RadoGraph/Cayley witness gate zero. Root and two independent internal mathematical cold reviews completed successfully. The December 2026 Khrulev monograph *Fourteen problems of Cameron and collaborators*, aixiv:2612.08528, actual Chapter 9 is a conjugacy-class Cayley Rado construction via HNN extension, not a primitive-recursive distance-word growth or PA provability theorem; credited as related work without priority claim. No first claim for computability of the random graph, for the universal distance-word observation, or for general unrestricted computable-structure index-set techniques is made.
