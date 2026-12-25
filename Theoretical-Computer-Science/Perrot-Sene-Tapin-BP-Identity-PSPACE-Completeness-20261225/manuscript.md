# The identity-recognition problem for reversible block-parallel Boolean automata networks is PSPACE-complete

Internally audited mathematical manuscript, 25 December 2026. Two independent mathematical audits passed the exact original proof. Priority provisional; no external review or formal verification. Exact resolution of the named decision-complexity problem, not a claim about general reversible computing complexity.

## Abstract

Perrot, Sené and Tapin (2025), Open Problem 8, ask for the complexity of recognizing identity dynamics of a Boolean automata network under a block-parallel schedule. They show coNP- and ModP-hardness and PSPACE membership, but explain the difficulty of PSPACE-hardness: a reversible computation and its reverse must cancel on *every* input, including arbitrary initial work configurations. We resolve this using a reversible commutator without clean ancillas. The whole-step map is the identity if and only if a prescribed PSPACE-hard reversible iterated computation fails a designated predicate. Every substep is a permutation on the entire configuration cube. A cyclic internal clock and prime-length inert schedule blocks ensure that arbitrary clock phases cannot create spurious nonidentity. This proves PSPACE-completeness, even under the promise that every substep is bijective and the whole-step map is either the identity or a nontrivial involution.

## 1. Source and exact input

Kévin Perrot, Sylvain Sené and Léah Tapin, *Foundations of block-parallel automata networks*, Theoretical Computer Science 1058 (2025), article 115572, DOI 10.1016/j.tcs.2025.115572, arXiv:2503.04591, §4.3, Open Problem 8, physical PDF p27, asks for the complete complexity class of BP-Identity. The earlier conference version *Complexity of Boolean Automata Networks Under Block-Parallel Update Modes*, SAND 2024, DOI 10.4230/LIPIcs.SAND.2024.19, Open Problem 11, poses the same question.

The input consists of n coordinate-update functions f_i:{0,1}^n→{0,1}, each given by a Boolean circuit, and a block-parallel update schedule μ. This schedule is a partition into ordered blocks; at substep t, simultaneously update the coordinate in each ordered block at position t modulo that block's length, leaving every other coordinate unchanged. The full schedule has L=lcm of the ordered block lengths substeps (source §2 and Lemma 6), and Φ is the composition of all these substep maps, starting at position zero. BP-Identity asks whether Φ(x)=x for every x∈{0,1}^n. All local update functions are fixed throughout the schedule; they have access to the current full configuration, not an external clock oracle. The source proves PSPACE membership and coNP-hardness, and its Theorem 9 additionally gives ModP-hardness. The source's Theorem 7 gives coNP-completeness for recognizing bijectivity, noting an obstacle to PSPACE-hardness of identity: any nonbijective substep already produces a NO identity instance. Open Problem 8 explicitly seeks the missing exact complexity class.

**Theorem.** BP-Identity is PSPACE-complete under deterministic polynomial-time many-one reductions. Furthermore it is PSPACE-hard even when every substep is a permutation on the *entire* configuration cube and the whole-step map Φ is promised to satisfy Φ²=id. Thus both identity and nonidentity instances may be entirely reversible, and the NO case has exact whole-step order two. The algorithmic result resolves the named open problem without assuming P≠PSPACE or treating uninitialized registers as zero.

PSPACE membership holds by source, or directly: the bit length of L is at most the sum of the bit lengths of all block lengths, polynomial in the explicit input. Enumerate each of the 2^n configurations using an n-bit counter; for each simulate L substeps using one polynomial-bit step counter and two n-bit configuration buffers, computing the updated coordinates simultaneously from the old state according to the ordered-block modular position. Circuit evaluations and modular arithmetic are polynomial-space. Verify each final configuration equals initial. The potentially exponential time is permitted. We prove the missing hardness.

## 2. PSPACE-hard reversible iteration as input

Use David Eppstein, *The Complexity of Iterated Reversible Computation*, TheoretiCS 2 (2023), article 10, DOI 10.46298/theoretics.23.10, arXiv:2112.11607. Direct published Theorem 4.3 establishes IB=FP^PSPACE; Observation 3.8 establishes completeness under polynomial-time functional many-one reductions for iterating a given reversible logic circuit an input number of times. Section 3 explicitly defines functional many-one reduction with polynomial-time preprocessing and polynomial-time output postprocessing. This distinction is important: we need not assume a specified output wire is itself PSPACE-hard.

Let K be any PSPACE decision language. Its complement characteristic function lies in FP^PSPACE. By the preceding theorem and observation, from an input w one constructs in polynomial time a reversible Boolean circuit F acting as a permutation of {0,1}^m, an input x∈{0,1}^m, a nonnegative binary integer T, and a polynomial-size Boolean predicate h:{0,1}^m→{0,1} such that

    w∈K if and only if h(F^T(x))=0.                                  (1)

Indeed the polynomial-time functional output postprocessor computes that characteristic function, and can be compiled to a circuit for these fixed parameters (hardwiring w wherever needed). The circuit F is built from reversible gates, so its inverse G=F^{-1} is also a polynomial-size circuit, by reversing gate order and inverting the gates. Both F and G are genuine permutations for *all* m-bit configurations, even those not encoding a meaningful computation. Forward and reverse circuits are ordinary Boolean circuits in each output coordinate, which is permitted by BP-Identity. The integer T may be exponential, but its binary representation has polynomial length by the reduction. This uses exactly Eppstein's established general reversible computation hardness, not a new claim of such hardness.

## 3. A clean-ancilla-free commutator

Work first on the finite data cube D={0,1}^m×{0,1}×{0,1}, with coordinates (z,a,b); neither bit a nor b is prescribed to be zero. Define permutations A,B,U on D:

    A(z,a,b)=(z, a XOR 1{z=x}, b);
    B(z,a,b)=(z, a, b XOR (a AND h(z)));
    U(z,a,b)=(F^T(z),a,b).

The first two maps are involutions on the entire cube and have polynomial-size coordinate circuits. The third has exponential iteration time but is a permutation. Let C=U^{-1} B U, also an involution. Explicitly

    C(z,a,b)=(z,a,b XOR (a AND h(F^T(z)))).

Consider the chronological operation A,C,A,C; its composed map is C A C A (composition rightmost first). Put δ=1{z=x} and q=h(F^T(z)). Neither z nor q changes between A and C operations. After the first A, a becomes a XOR δ. The first C flips b by (a XOR δ)q. The second A returns a to its initial value and the second C flips b by aq. In the Boolean field, ((a XOR δ)q) XOR aq=δq. Thus on all data configurations,

    P(z,a,b)=(z,a,b XOR (1{z=x} AND h(F^T(x)))).                       (2)

In particular P=id iff h(F^T(x))=0, and P²=id always. On the NO branch, this is exactly a product of two disjoint transpositions, one on each value of a, swapping b only above z=x. No clean ancillary bits, hidden work tape initialization or quantification over valid encodings is required: all other z are fixed, and all four a,b possibilities above x behave as formula (2). This is the key difference from simply recording an acceptance bit during a simulation, which might alter other initial configurations.

The operations can be realized as a program of length p=4T+4 elementary simultaneous updates, each a permutation with polynomial-size coordinate circuits. In chronological order:
    
    A; F repeated T times; B; G repeated T times;
    A; F repeated T times; B; G repeated T times.

Here F and G act on z only. The composition of the first three groups after A is U^{-1}BU=C. The second copy is identical. Thus this program realizes P. Its exponentially many steps are not written down: a polynomial-bit clock chooses the operation at each substep.

## 4. Embedding into a genuine block-parallel schedule

We now construct a polynomial-size BP instance whose whole-step map is identity exactly when P is. Choose r equal to the binary bit length of p (at least one), and let q_1,...,q_r be the first r primes. Their product L=∏q_i≥2^r>p. By standard polynomial bounds on nth primes (equivalently the source's explicit Lemmas 5–6 construction) the primes and their product in binary can be computed in polynomial time, their sum is polynomial in r, and so an ordered dummy block of q_i coordinates for each prime has polynomial total size. Each dummy coordinate has the identity local update regardless of other states. Therefore every substep leaves every dummy bit unchanged, and these blocks establish the full schedule length L by coprimality. An even simpler choice is to stop adding primes once product ≥p; the proof needs only L≥p.

Add m+2 data coordinates corresponding to z,a,b, and k=ceil(log_2 L) clock coordinates, with each data and clock coordinate in its own singleton ordered block. Hence all these non-dummy coordinates are simultaneously updated at every substep. The schedule length remains L. Interpret the k-bit clock value c as an integer.

For c≥L, define every data and clock update to be identity. For c<L define the clock update simultaneously as c←(c+1) modulo L, and the data update as the gate g_c indexed by the *old* clock value c, using the following piecewise definition on integer intervals (a range with lower endpoint above upper is empty; this handles T=0):

| clock c | data permutation g_c |
|---|---|
| 0 | A |
| 1,…,T | F |
| T+1 | B |
| T+2,…,2T+1 | G |
| 2T+2 | A |
| 2T+3,…,3T+2 | F |
| 3T+3 | B |
| 3T+4,…,4T+3 | G |
| 4T+4,…,L−1 | identity |

The values T,p,L and the interval endpoints are all hardwired binary constants of polynomial bit length. Binary comparisons and increment modulo L have polynomial-size Boolean circuits, as do A, B, F, G and identity. For each coordinate, select the corresponding output of g_c by polynomial-size multiplexing on the old clock; for each clock coordinate, output the corresponding modular increment bit. These are fixed local functions f_i on the current full configuration. In particular there is no external time-dependent update rule or assumption of a special clock initialization. Duplicating the gate-selection circuitry for every data coordinate preserves polynomial total description length.

Each actual substep is the *same map* S on non-dummy data and clock coordinates, regardless of which dummy ordered-block coordinates are scheduled, because dummy updates are identity. On valid phase c, S(z,a,b,c)=(g_c(z,a,b),c+1 mod L); on invalid phases S is identity. This is a bijection of the entire cube. Indeed on valid phases the preceding phase is uniquely determined by c−1 mod L and the preceding data by g_{c−1}^{-1}; invalid states are fixed, with no mixing between the two sets. Every dummy bit is independently fixed, so actual substeps on the whole cube are bijective.

For initial phase c=0, the data transform of S^L is P (g_0 first, g_{L−1} last) and the clock returns to zero. For arbitrary valid starting phase r, the operation list is the cyclic rotation g_r,...,g_{L−1},g_0,...,g_{r−1}. Let H_r=g_{r−1}⋯g_0 (H_0=id) and J_r=g_{L−1}⋯g_r. Then P=J_r H_r; at phase r the whole-step data map is H_r J_r=H_r P H_r^{-1}. Thus all valid phases produce conjugates of P, and invalid phases produce identity. All clocks return to their own initial state and dummy coordinates remain fixed. This proves

    Φ=id  iff P=id  iff h(F^T(x))=0  iff w∈K,
    Φ²=id for all w.

There is no reliance on first substep of a particular computation being clock phase zero; cyclic conjugation handles all configurations. If w∉K, phase zero already has a nontrivial transposition witness, so Φ has order exactly two. In fact each valid phase has two transpositions on the data cube, independently of every dummy bit assignment; this follows from conjugacy and formula (2). If d is the number of dummy bits, there are exactly 2L·2^d transpositions in this construction's NO case. This count is not needed for hardness but illustrates exact NO-case separation.

Every stage of construction is polynomial time in w: reversible iteration reduction, F/G and h circuit compilation, binary constants, primes and explicit ordered blocks, and local coordinate circuits. The schedule uses many singleton blocks and inert prime-length blocks, exactly the source update-mode model. The PSPACE-hardness holds within both promises stated above; decidability and PSPACE membership were already established. Since K arbitrary PSPACE language, this proves the named complete complexity classification.

## 5. Verification, prior and scope

Independent internal mathematical reviews of the original 15,626-byte exact manuscript SHA256 `e852362797192747722c54a48ef84750df023450aa11e2c5b8e3a60adc4ff8c6` both PASS: director receipt 1,809 bytes SHA256 `8cbe87bb3872ce955acd2582f823a0dfe71a330cabe36a27c1c61c1bf14031fb`; independent cold reviewer receipt 7,404 bytes SHA256 `60cbf8fd958edf093103b19dc521a6ac165cf6eff1a72609dabc07dd2554ccf5`. Reviewer reconstructed source and proof, corroborated by independent exact checks across 3.79 million states. This version changes only audit status, the source section locator, and explicit prior Corollary2 credit.

Primary direct sources inspected:
- Perrot–Sené–Tapin arXiv:2503.04591, Open Problem8 and Table of complexity; their Lemma6 constructs prime-length padding for exponentially many substeps; Theorem7 establishes coNP-complete bijectivity; Theorem9 establishes ModP-hard identity; their discussion explicitly describes failure to control arbitrary initial tape and states. Their Theorem10 and Corollary2, immediately after Open Problem8, credit Eppstein's reversible cellular automata result and establish functional substep-computation completeness even when the whole-step map is bijective; this prior is distinct from global identity recognition. We credit these existing results. The older SAND2024 version DOI above gives Open Problem11.
- Eppstein TheoretiCS 2 Article10 DOI 10.46298/theoretics.23.10, Observation3.8 (reversible logic circuit iteration complete under functional many-one reductions), Theorem4.3 (IB=FP^PSPACE), §3 definition of functional many-one. This precisely supplies (1) with an arbitrary polynomial postprocessing predicate. No novel reversible iteration hardness claim.

Direct prior gate, December25, 2026: internal GitHub source-ID query 2503.04591 returned zero. Direct WRS 12,635-version full-text catalog exact source identifier 2503 04591 zero, author triple perrot sene tapin zero, reversible commutator identity six unrelated versions. Broad 'block parallel identity' and 'bp identity' stopwords stripped common terms and were too broad; not counted as evidence of absence. Direct Hexagon 'block-parallel identity' returned zero matching works. Direct EvidencePress catalog (454 records) exact source ID, phrase block-parallel, BP-Identity or Perrot+Tapin no match. Conventional searches for exact source question and BP-Identity PSPACE/commutator found the source papers and related ordinary reversible computation but not this full classification. This is provisional novelty screening, not a priority certificate.

Exact finite regression: 240 randomly selected toy instances (m=1…4, T=0…5, ten each) with arbitrary random permutations F, inverse by table, random fixed x and arbitrary predicate h. The test builds the gate program and genuine prime-product L, tests every data/auxiliary/clock state (including invalid phases), checks substep bijectivity, clock return, whole-step involution, and moved state count 4Lh(F^T(x)) on data+clock cube. Dummy bits omitted from enumeration only because their local rule is identity. All 201,600 configurations passed. Source checker separately frozen; finite tests are not the proof.

No promise of local bounded degree, bounded circuit arity, or small total schedule period: the PSPACE-hardness uses the exponential product of prime block sizes and polynomial-size circuits with full configuration access, as allowed by the source. No assertion for genuinely synchronous one-step identity recognition, which remains coNP-complete. No Lean or external expert acceptance.