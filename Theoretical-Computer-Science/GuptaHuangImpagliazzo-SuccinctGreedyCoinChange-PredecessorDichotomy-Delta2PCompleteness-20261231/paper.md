# Succinct greedy coin change: polynomial language representations versus Delta_2^P-complete additive representations

## Abstract

Gupta, Huang and Impagliazzo proved P-completeness of the decision problem asking whether a specified denomination is used by the ordinary greedy coin-change algorithm, and asked about succinct representations of the coin set. We give exact complexity classifications for several natural forms of succinctness. A general predecessor-oracle principle shows that the greedy solution has only logarithmically many distinct denominations, even when the coin set is exponentially large; context-free or union/concatenation language descriptions therefore remain in P. In contrast, a particularly simple additive representation—one translate of all subset sums of explicitly listed positive binary integers, together with the coins 1 and 2—makes the decision problem complete for P^NP=Delta_2^P. This hardness holds even with just one large coin chosen in the entire greedy run, with query coin 1. It follows by an exact digit-separated reduction from the last bit of a lexicographically greatest satisfying assignment. We also give the same classification for circuit and intersected-DFA descriptions. Thus the increase in complexity comes from predecessor selection itself, not from having exponentially many sequential greedy decisions.

## 1. Source and exact models

Primary source: S. Gupta, B. Huang and R. Impagliazzo, *The Greedy Coin Change Problem*, arXiv:2411.18137, November 2024, https://arxiv.org/abs/2411.18137, actual PDF https://arxiv.org/pdf/2411.18137. Theorem 1.1 proves explicit-input P-completeness under log-space reductions. Definitions 2.1–2.3 (printed p. 3) assume coin denomination 1 and unlimited copies; their greedy set contains each distinct denomination used by repeatedly subtracting the largest feasible coin, not the set of optimal coin-change solutions. Section 4 (printed pp. 12–13) explicitly asks if succinct coin representations can be developed and what complexity changes result, mentioning factored problems on bit strings and possible tensor/other representations of the matrix of coin encodings. We give exact results for fully specified language and additive representations; no claim is made for every possible tensor-circuit or arbitrary matrix model. In particular the input amount W is always an explicitly written binary integer, not an exponentially long implicitly represented amount.

Definitions used throughout:

* A coin system C is a finite or infinite set of positive integers with 1 in C. On a given finite W only C intersect [1,W] matters. If an encoding lacks 1, it can be adjoined explicitly to satisfy the source convention; our promised hard instances contain 1 and 2 from the start.
* Given W>=0 and an explicit positive integer c*, GCC asks whether the standard largest-feasible-denomination greedy algorithm uses c* at least once. Our reductions query a coin actually present in C; if a general representation permits absent c*, the answer is simply no when absent.
* A binary language description of C uses the canonical base-2 encodings of the integers (no leading zeros). We treat noncanonical words and the word for zero as not denoting coins. Equivalently intersect the language with 1{0,1}* and adjoin coin 1. The descriptions below are an explicit context-free grammar, or a formula consisting of union and concatenation of explicitly listed finite sets of binary strings, or a Boolean circuit accepting words of a specified bit-length (allow fixed-width zero padding for this model), or an intersection of input deterministic finite automata. The union/concatenation language model is a factored string description, not a binary numerical addition operation.
* An additive factored coin system in the narrow hard form is
  C={1,2} union {M+sum_{i in I} a_i : I subseteq [s]},
  where M and all a_i are positive integers written in binary. The family is a translate of the Minkowski sum {0,a_1}+...+{0,a_s}; repeated numerical values are collapsed as denominations. This representation has size polynomial in s and the input bit-lengths. It is not an explicit enumeration of its possibly exponentially many coins.

**Theorem 1.** For explicitly supplied W and c*, GCC has the following classifications.

(a) With an explicit context-free grammar or union/concatenation factored binary language description of C (in particular regular automata descriptions), GCC is in P. The complete list of distinct greedy denominations and their multiplicities is computable in polynomial time. In the usual models containing an explicit finite language as a special case, decision GCC is P-complete under log-space reductions by the source's Theorem 1.1.

(b) With an additive factored description in the narrow form above, GCC is Delta_2^P=P^NP-complete under polynomial-time mapping reductions. Hardness holds even when M>2, every large denomination lies in [M,2M), the amount satisfies M<=W<2M, and c*=1. Then the greedy algorithm uses exactly one large denomination, followed by zero or more 2s and possibly a single 1.

(c) The same Delta_2^P-completeness holds for Boolean-circuit coin descriptions on a specified bit length, and for the intersection of arbitrarily many explicitly supplied deterministic finite automata over the binary alphabet. The hardness has a single large coin and queries 1 as in (b). Even under these representations, as in (a) and (b), only O(log(W+1)) distinct denominations can ever be selected.

This is a complexity boundary between the specified forms of succinctness, not a dichotomy for all conceivable representations nor a lower bound for optimal coin change.

## 2. Greedy is a short sequence of predecessor computations

For a positive remaining amount r, define
p_C(r)=max(C intersect [1,r]).
This is well-defined because 1 is available. Suppose c=p_C(r). The greedy algorithm selects c repeatedly until the remaining amount r' is smaller than c. Indeed no larger denomination can become feasible as the amount decreases, and no smaller denomination is preferred while c fits. Thus the entire run's first batch chooses c exactly floor(r/c) times and moves to r' = r mod c.

Crucially r'<r/2 for every r>0. If c>r/2 then r'=r-c<r/2. If c<=r/2 then r'<c<=r/2. The remainder strictly decreases and every nonzero batch halves it. Therefore there are at most 1+floor(log_2 W) batches for W>=1 (zero batches for W=0). This establishes the number of distinct chosen denominations; a later batch cannot repeat a denomination, since the remainder is then strictly below it. Ordinary binary division and multiplication suffice to list every denomination and its multiplicity, without expanding repeated selections into a massive explicit multiset.

This proves the following general oracle principle. If p_C(r) is computable in time polynomial in the description and the bit-length of r, the full batched greedy solution and GCC are computable in polynomial time. If existence of a denomination in [l,r] is decidable by an NP predicate from the representation and l,r, then binary search finds p_C(r) using at most O(log(r+1)) NP queries. Indeed the predicate 'there exists c in C with l<=c<=r' is monotone in l, and its greatest true l is p_C(r). Since there are O(log W) batches, GCC and the full batched solution are in P^NP and FP^NP respectively. This is a representation-independent reduction and does not assume the representation's membership problem alone is easy.

The batching operation is already part of standard greedy algorithms and the explicit P-time implementation; the observation here applies it to implicit predecessor access. We do not claim that ordinary repeated division is a new algorithm.

## 3. Polynomial language representations

Let a context-free grammar G generate a binary language. Restrict it to canonical positive encodings and, if necessary, adjoin the word 1. For explicit l,r, the language of canonical binary strings representing some integer between l and r is regular and has a deterministic finite automaton of size polynomial in the bit-lengths of l,r. One explicit construction stores length up to the maximum bound length and the less/equal/greater comparison status to each of the bounds while reading bit strings of their respective lengths; words shorter or longer than a boundary length are decided immediately by length. Alternatively enumerate the O(log(r+1)) possible lengths and apply fixed-length prefix comparisons. The resulting automata, including the restriction to nonempty words starting in 1, have polynomial size, and no incoming coin words longer than r need be generated.

Intersection of a context-free grammar with a regular language has a context-free grammar of polynomial size, constructed by nonterminals annotated with pairs of automaton states and the usual binary-production (Chomsky-normal-form) product. Its emptiness is decidable by the elementary productive-nonterminal fixed point. This decides whether any denomination lies in [l,r] in deterministic polynomial time. Binary search and Section 2 give the polynomial-time decision and full batched solution. Grammars may be ambiguous or recursive; only language membership of some word is relevant, and no enumeration of the finite/infinite generated language occurs.

A union/concatenation formula of explicit finite sets of binary strings has an equivalent grammar of size polynomial in the formula size: one nonterminal for each node, terminal-word productions for leaf elements, a production A -> BC for a binary concatenation node, and productions A -> B or A -> C at union. Longer finite strings contribute their actual explicitly written length. The same construction works for DAG expressions with shared subexpressions by using one nonterminal per shared node, even if the longest generated word has exponential length. The interval intersection restricts feasible denominations to the explicit bit-length of W. Thus no exponent depending on the number of concatenation factors is needed. An explicit finite set or ordinary NFA/DFA is a special case of the grammar model, and the explicit coin list can be converted to a union of singleton words or to a grammar in log space. Consequently the source's Theorem 1.1 supplies P-hardness under log-space reductions for each usual representation containing this finite-set encoding. This hardness is a transfer of the known source theorem, not a new proof of explicit P-completeness.

## 4. Additive factored denominations: upper bound

In the narrow additive representation, existence of a denomination in an explicit interval [l,r] is an NP predicate. The verifier first checks whether 1 or 2 lies in the interval; otherwise it guesses an s-bit subset indicator, computes the binary sum M+sum_{i in I}a_i, and compares to l,r. All arithmetic uses a bit length at most the total input length plus O(log s). The fact that numerical values can collide across subsets does not matter because we only ask for existence. Consequently Section 2 puts GCC in Delta_2^P even without the special restrictions M<=W<2M and all large coins below 2M. For the full batch output it gives FP^NP.

We next show that this upper bound is already sharp in a single large-coin step, with the remaining steps involving only 1 and 2.

## 5. Classical lexicographic satisfiability antecedent, including satisfiable promise

We use the following standard Delta_2^P-complete problem: given a satisfiable Boolean formula F in 3-CNF on ordered variables x_1,...,x_m, decide whether x_m=1 in the lexicographically greatest satisfying assignment (0<1). The lexicographic optimization antecedent is Mark W. Krentel, *The Complexity of Optimization Problems*, J. Comput. System Sci. 36(3) (1988), 490–509, DOI 10.1016/0022-0000(88)90039-6. The lexicographically maximum satisfying assignment is a canonical OptP-complete function and the last-bit question a classical Delta_2^P-complete decision problem. We explicitly justify that the satisfiable restriction remains hard, for use in our reduction.

Take any deterministic polynomial-time machine with a SAT oracle deciding a language in P^NP. Pad its oracle transcript to a polynomial fixed length t on a given input x, by harmless additional dummy unsatisfiable queries if the machine finishes earlier; preserve the final decision bit. Introduce guessed answer bits u_1,...,u_t in chronological order. Given these bits, ordinary deterministic polynomial-time simulation determines every adaptive query formula and the final output bit z. For each i with u_i=1, impose the existence of a correctly encoded satisfying assignment witnessing that the i-th query formula is satisfiable. For u_i=0 no witness constraint is imposed. The claim verification and simulation constitute a polynomial-size Boolean circuit on u, the witnessing bits and z, enforcing z equal to the simulated decision. Use standard Boolean circuit-to-3-CNF gate constraints with auxiliary variables, preserving all assignments to these primary bits and witnesses exactly. The resulting formula is always satisfiable: take all u_i=0, so no yes witnesses are required, and let z encode the simulated output and the gate variables encode the actual deterministic circuit computation. All required circuit/witness sizes are polynomial because all queries have polynomial length.

Order the variables with u_1,...,u_t first, the witness and auxiliary variables next in any fixed order, and z last. In the lexicographically greatest satisfying assignment each u_i is the true SAT oracle answer: this follows inductively for the current query determined by the already-correct earlier answers. If it is unsatisfiable, u_i=1 is impossible; if it is satisfiable, u_i=1 is extendable by its witness, choosing all later bits zero to impose no further yes obligations, so lexicographic maximization sets it to one. The remaining variables cannot alter the uniquely determined z for that answer transcript. Thus the last bit z is one precisely when the original oracle machine accepts. If needed add dummy variables so m>=1; the final output bit already provides one. This gives a satisfiable 3-CNF reduction for every P^NP language. Membership follows by standard bit-by-bit SAT queries. This proof reproduces the known lex-optimization mechanism, and we attribute the classical result rather than claiming novelty for it.

## 6. Digit-separated subset sums and one large coin

Let F be any satisfiable 3-CNF on m>=1 ordered variables x_1,...,x_m, with q clauses, each of at most three literal occurrences. Repeated occurrences and tautologies are permitted and will cause no carry. Construct the usual SAT-to-subset-sum high-digit gadget in base 10 using one digit for each variable and one for each clause (all m+q distinct positions, in any fixed order). Denote the integer with variable digits all 1 and clause digits all 4 by T.

There are two high integers A_i^0,A_i^1 for each variable. Both have variable digit i equal to 1 and every other variable digit 0. In clause digit j, A_i^b contributes the number of literal occurrences in clause j involving x_i that become true when x_i=b; all other contributions are zero. Thus digits here can be 0,1,2,3. Each of the q clauses has two additional slack integers S_j^1,S_j^2 with only its clause digit equal to 1 or 2 respectively, all other digits zero.

For any subset of these high integers, each variable digit sum is at most 2; each clause digit sum from variable choices is at most 3 because every literal occurrence contributes to exactly one of the two integers for its variable, even if both numbers for a variable were selected. Including both slack numbers increases this sum by at most 3, giving at most 6. Consequently ordinary base-10 additions never carry, even on malformed subsets. A subset has total high integer T if and only if it chooses exactly one truth value for each variable and that truth assignment satisfies every clause, with slack choices filling the required difference to 4. Indeed the variable digits force exactly one selection, and if a clause has a positive number r of true occurrences (1<=r<=3) its deficit 4-r is among 1,2,3, uniquely obtainable from slack 1 and 2; if it has no true occurrence its deficit 4 cannot be filled. Empty clauses make the formula unsatisfiable, which the promise excludes. This is the standard exact high-digit subset-sum constraint construction.

To preserve the lexicographic objective, set H=2^{m+1}. Define positive binary integers a_i^0,a_i^1 and b_j^1,b_j^2 by

a_i^0=H A_i^0,
a_i^1=H A_i^1 + 2^{m-i},
b_j^1=H S_j^1,
b_j^2=H S_j^2.

Let a_1,...,a_s be the complete list of these 2m+2q integers in any fixed order. (There is no conflict between the variable-indexed symbols a_i^b and the single flattened list notation.) For every subset I its sum equals H U(I)+v(I), where U(I) is the high digit sum and v(I) is the low weight from selected true-variable numbers. Even on malformed subsets, v(I)<=2^m-1, since each variable contributes its low weight at most once (its true-number either included or not). Thus no low digit can carry to the high integer. Whenever U(I)=T, the exact satisfying assignment described above has binary numerical code v(I)=sum_i x_i 2^{m-i}; its least significant bit is x_m, and numeric comparison of these codes is precisely the prescribed lexicographic comparison.

Let A_total=sum_{i=1}^s a_i. Choose the positive offset

M = 2(A_total + H T + 2^m + 3).

This is bigger than 2, bigger than the maximum possible subset sum A_total, and bigger than H T+2^m. Use the narrow additive coin description

C={1,2} union (M+{sum_{i in I} a_i : I subseteq [s]}),
W=M+H T+2^m,
c*=1.

All large denominations lie in [M,M+A_total] subset [M,2M), and M<=W<2M. The empty subset gives denomination M, so at least one large coin is feasible regardless of other subsets. The first greedy selection is some large coin M+H U(I)+v(I). Since W-M=H T+2^m, any subset with U(I)>=T+1 is infeasible, and every subset with U(I)=T is feasible (v(I)<=2^m-1). Any subset with U(I)<T gives a strictly smaller denomination than every U=T subset: the high digit H dominates the entire low range. Since F is satisfiable, at least one exact U=T subset exists. Hence the largest feasible coin is exactly

M+H T+v_max,

where v_max is the full numerical code of the lexicographically greatest satisfying assignment. Collisions of different subsets cause no problem because the numerical maximum is what is needed.

Only one large coin can be used because W<2M and every large coin is at least M. The remaining amount is exactly

R=2^m-v_max,

a positive integer less than M. No large coin fits after this first selection. Coin 2 is used floor(R/2) times, then coin 1 is used exactly when R is odd. Since m>=1, 2^m is even, so R is odd if and only if v_max is odd, equivalently if and only if the last variable in the lexicographically greatest satisfying assignment has value one. This is the required answer to GCC with c*=1.

All integers have polynomial binary length: the high digits use m+q decimal positions, the low factor H has m+2 binary bits, and the offset and sums add at most polynomially many bits. The list of integer factors and all target values are computed in polynomial time. This reduction always produces instances satisfying every asserted restriction, and together with Section 4 proves Delta_2^P-completeness in part (b).

In fact the full batched solution reveals v_max directly from its first denomination (subtract M+HT), so this reduction transfers the known lexicographic optimization function hardness as well. No separate new claim about the general FP^NP function-reduction taxonomy is required.

## 7. Circuit and intersection-of-DFA descriptions

For a Boolean circuit on a specified explicit bit length L, each bit string denotes the usual nonnegative binary integer (leading zeros allowed, zero ignored). We adjoin 1 to the represented system if not already present by the input convention. Existence of an accepted denomination between l and r is an NP predicate: guess its L bits and evaluate the circuit, check positivity and the two binary comparisons (or check the adjoined 1). The circuit has one explicit input per bit, so L is bounded by its ordinary explicit encoding size; we do not use succinct width. Thus the predecessor principle gives exact Delta_2^P membership.

For an intersection of k arbitrary explicit DFAs generating canonical encodings, existence of a denomination in [l,r] is also an NP predicate: guess a canonical binary word of length at most the explicit bit-length of r, and check acceptance by every automaton. This upper bound holds for a variable number k of automata; it is not an NP-hardness claim for a fixed pair of DFAs.

We give a direct reduction for both representations, simpler than the high-digit additive gadget. For the same satisfiable formula F on m>=1 variables, let M=2^{m+2} and

C={1,2} union {M+v : v is the m-bit binary code of an assignment satisfying F},
W=M+2^m, c*=1.

All large denominations are between M and M+2^m-1, and M<=W<2M. The largest feasible denomination is M+v_max, leaving precisely 2^m-v_max, so the query1 answer is again the last bit of the lexicographically greatest satisfying assignment.

This C has a polynomial-size Boolean circuit on L=m+3 bits: it accepts the fixed padded encodings of 1 or 2, or the strings with prefix 100 followed by m assignment bits (M=2^{m+2}) satisfying F. The circuit is the OR of these endpoint branches; no implicit length or hidden exponential expansion is used.

The same coin set has a polynomial description as an intersection of explicit DFAs on canonical binary words. For each clause j of F build a DFA accepting the two short words 1 and 10, or words exactly of form 100 followed by m bits whose assignment satisfies that clause. It tracks the position up to m+3, whether a clause literal has been satisfied so far, and the constant prefix branch; at the end it accepts if the proper length and satisfaction flag hold. Such a DFA has O(m) states (and ordinary deterministic 0/1 transitions), even with repeated literal occurrences, since each variable's contribution at its indexed position is fixed by the clause. The short words can be accepted separately in the same DFA while still allowing longer words sharing their prefix; for instance using the standard union product with a constant-state automaton for {1,10}. The intersection over clauses gives exactly the described C, since each DFA accepts both 1 and 2 and otherwise imposes its own clause on the same m-bit assignment. If F has no clauses, one additional format DFA enforces the exact word shape; it can always be included. No product of these automata is explicitly constructed in the reduction. The number of automata is allowed to grow with q. Thus both representation families are Delta_2^P-hard under polynomial-time mapping reductions, completing part (c).

## 8. Scope and prior

The source's open direction does not fix a single succinct encoding. Our result explicitly differentiates binary language union/concatenation from numerical Minkowski sum, intersected automata and Boolean circuits, and requires explicitly written binary W. The source Theorem 1.1 supplies all explicit P-hardness claims. Krentel's classical OptP and lexicographic optimization, the standard no-carry SAT-to-subset-sum construction, NP-oracle binary search, and ordinary CFG intersection/emptiness are cited antecedents. The new part is their exact transfer to the succinct greedy denomination query, including the especially narrow additive subset-sum offset representation, single-large-coin hardness, and polynomial predecessor access for context-free or concatenation-factor languages. We do not claim to solve arbitrary compressed matrix circuits or an implicitly exponential-bit target amount. This is different from canonical coin-system recognition and from optimal minimum-coin change.

Direct actual original arXiv PDF was examined, including Defs2.1–2.3 and Section4 printed pp12–13. Own exact ID 2411.18137 returned zero; raw WRS/AIRR metadata exact title/ID, greedy coin change, succinct coin, factored coin and lexicographic subset sum returned no relevant entries. Current/historical exact searches for succinct greedy coin change, factored subset-sum coin systems, and Delta_2^P greedy coin query found the source/open direction and ordinary greedy algorithms, but no corresponding exact result. Classical primary Krentel article JCSS36(3) directly verified (including OptP antecedent). Independent direct source, current and historical searches found no corresponding exact representation-specific classification; the cited antecedents remain credited.

## References

1. S. Gupta, B. Huang, R. Impagliazzo. The Greedy Coin Change Problem. arXiv:2411.18137 (2024). https://arxiv.org/pdf/2411.18137.
2. M. W. Krentel. The Complexity of Optimization Problems. J. Comput. System Sci. 36(3), 490–509 (1988). DOI 10.1016/0022-0000(88)90039-6. Publisher https://www.sciencedirect.com/science/article/pii/0022000088900396.
3. Standard SAT-to-subset-sum reduction (no-carry digit gadget) and standard context-free grammar closure under regular intersection, with the explicit constructions above.
