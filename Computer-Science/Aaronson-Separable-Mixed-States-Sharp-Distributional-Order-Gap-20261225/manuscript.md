# Indifference and order-independent hidden-variable dynamics are incompatible even on classically correlated mixed states: exact all-dimensional order gap

**Independently mathematically reviewed, prior-corrected v4, December 25, 2026.** Two separate internal independent mathematical audits passed the exact prior-corrected v3; this is not external peer review or formal verification. A strengthened negative answer, in the positive-probability distributional and fixed-bipartition sense, to the second explicit open problem in Scott Aaronson's 2004/2005 hidden-variable paper, using separable states diagonal in local product bases. The global literal axioms have an important prior obstruction by Malavolta–Nieuwboer–Ramachandran–Walter (2026), explicitly distinguished below. Exact sharp order-dependence in total variation in every common local dimension q>=2, tending to one as q grows, and full-rank classically correlated obstructions. Original two-qubit v1 remains immutable. No external acceptance, formal verification or absolute priority claim.

## 1. Named source, exact model, and scope

Scott Aaronson, *Quantum Computing and Hidden Variables I: Mapping Unitary to Stochastic Matrices*, arXiv:quant-ph/0408035, https://arxiv.org/pdf/quant-ph/0408035 , Sections 1.1 and 2, concluding Section 5 (physical PDF page 17), explicitly asks as its second open problem whether there exists a hidden-variable theory satisfying indifference and commutativity for all separable mixed states, not merely separable pure states. The published combined paper S. Aaronson, *Quantum Computing and Hidden Variables*, Phys. Rev. A 71 (2005), 032325, DOI 10.1103/PhysRevA.71.032325, directly accessible author copy https://www.scottaaronson.com/papers/qchvpra.pdf , Section X Discussion (physical PDF page 21), repeats exactly this question. Its Sections II and III contain the same definitions used here (the published indifference definition uses ordinary block-diagonal unitaries; our full local Hadamard blocks fit both editions).

We work exactly in this finite-dimensional, discrete-time, fixed-basis stochastic-matrix model. For each state rho and unitary U, the theory assigns a column-stochastic matrix S(rho,U) (nonnegative entries and unit column sums). For every basis label i, let

    p_rho(i)=<i|rho|i>.

The source's marginalization axiom requires

    S(rho,U) p_rho = p_{U rho U^*}.

Indifference says that if U acts only on subsystem A of a product basis A x B, S never changes the B label; similarly for U acting only on B. Its stronger formulation for arbitrary blocks also applies, but we need only this local-unitary consequence.

For commuting local unitaries U_A and U_B, commutativity on rho requires equality of the composed transition matrices

    T_AB = S(U_A rho U_A^*,U_B) S(rho,U_A),
    T_BA = S(U_B rho U_B^*,U_A) S(rho,U_B).                   (1)

Here AB means A then B, and products act on column vectors on the right. Equivalently on all positive initial basis labels, the conditional distribution of the final basis label must not depend on which of the two local unitaries is applied first. We will use the *joint* initial/final probability matrices J_AB and J_BA, obtained by multiplying each column of T_AB or T_BA by its initial probability p_rho(i). Thus (1) implies J_AB=J_BA; a positive gap between these joint laws disproves even the weaker positive-mass commutativity requirement.

The source already established impossibility for unrestricted states through an entangled two-qubit example (arXiv Theorem 1; published unrestricted impossibility theorem in Section IV). That conclusion and its conceptual link to Bell inequalities are prior. More recently, Malavolta–Nieuwboer–Ramachandran–Walter, *Robustness of Hidden-Variable Theories and Matrix Scaling*, arXiv:2609.14519v1 (September 13, 2026), Theorem 1.5 and Section 5.1, already disproves the literal matrix equality (1) for the global product-commutativity axiom, even on pure product states. Their construction uses a zero initial Born-probability column in two different tensor factorizations; they distinguish the weaker distributional axiom (1.3) and establish it on product states for their capped theory (Theorem 1.4, Lemma 4.2). Therefore we make no first impossibility claim for the global literal axioms, which that prior already addresses when pure states are included. The present candidate instead rules out even distributional commutativity for genuinely mixed classical-classical states, within a single fixed bipartition, using strictly positive initial probabilities. These are not product states, and our result does not challenge the prior's positive distributional commutativity result on product states. Our obstruction uses no entanglement: the state is a convex mixture of two **orthogonal product states** with orthogonal local alternatives on both sides, i.e. diagonal in the local basis {|+>,|->} x {|0>,|1>}. In particular it is a classically correlated (classical-classical) state, with zero quantum discord in both directions. Neither usual Bell nonlocality nor any additional stochastic-theory axiom is invoked. We do not assert a no-go for other hidden-variable frameworks with additional latent labels, memory, or a variable measurement basis. We do not assert physical superluminal signaling; all one-time Born marginals coincide exactly.

## 2. Main theorem

In the fixed computational two-qubit basis, put

    |+>=(|0>+|1>)/sqrt(2), |->=(|0>-|1>)/sqrt(2),
    rho_0=(|+,0><+,0|+|-,1><-,1|)/2,

and H the real Hadamard unitary, H|+>=|0>, H|->=|1>, H|0>=|+>, H|1>=|->. Let U_A=H tensor I, U_B=I tensor H.

**Theorem 1.** For every assignment of the four nonnegative column-stochastic transition matrices on the two local order paths, satisfying only indifference and Born marginalization at each step, the total variation distance between the two joint initial/final laws satisfies

    d_TV(J_AB,J_BA) >= sqrt(2)-1.                             (2)

Moreover equality is attained by a feasible assignment of the four local matrices. Hence no hidden-variable theory can satisfy both indifference and commutativity for every separable mixed state, even when restricted to two-qubit classical-classical states and two Hadamard gates. The bound is sharp for this particular instance, not asserted as a universal maximum over all instances.

**Theorem 2.** For rho_e=(1-e)rho_0+e I_4/4, 0<e<1, with the same gates, the analogous joint-law distance is at least

    sqrt(2)-1 - e/2 - e/[2(2-e)].                            (3)

In particular at e=1/4 it is at least sqrt(2)-67/56 >0. Thus incompatibility persists for a full-rank classical-classical state in the same two-qubit basis framework. We do not claim that (3) is sharp for nonzero e, or that it proves a gap for every e.

## 3. Exact Born probabilities and rigid A-before-B path

Write initial basis labels as (a,b) in {0,1}² and final labels as (a',j). The fixed basis is computational; do not confuse the diagonalizing local {|+>,|->} basis with this fixed observed basis. Each of the four initial probabilities of rho_0 is exactly 1/4: conditional on either classical b, the A factor has equal computational probabilities.

After U_A, the state is

    rho_A=(|0,0><0,0|+|1,1><1,1|)/2,

so its computational probabilities are 1/2 at 00 and 11, zero at 01 and 10. Since S(rho_0,U_A) preserves b by indifference, and both starting labels in each b-block have probability 1/4>0, nonnegativity and the two zero output probabilities force a'=b with probability one from each starting label. This uses the actual joint-state Born probabilities rather than attributing transitions to any unobserved ensemble decomposition.

Next apply U_B. The output quantum state is

    rho_AB=(|0,+><0,+|+|1,-><1,-|)/2

and has uniform computational probabilities 1/4. The B transition preserves a'. In each a' block after the first step there is just one positive-probability input label b=a', of weight 1/2. Thus this input label must be sent to j=0 and j=1 with probabilities 1/2 each. The unused zero-mass columns are unrestricted inside their blocks and do not contribute to these joint probabilities.

It follows that the whole joint initial/final law of the AB order is forced:

    J_AB((a,b),(a',j)) = (1/8) 1_{a'=b}, for every a,b,a',j.   (4)

The first coordinate in this notation is the starting label, the second is the final label. This is a probability law on sixteen pairs, with eight entries of mass 1/8.

For the BA order, after applying U_B first the quantum state is

    rho_B=(|+,+><+,+|+|-,-><-,-|)/2,

also uniform in computational probabilities. Its A/ B label dimensions are still the same; each local H block has all four nonzero entries. Finally U_A gives the same rho_AB as the AB order, with uniform probabilities. Thus in the BA order *all three* one-time computational laws are uniform.

## 4. Order B-before-A: exact optimal overlap

For two probability laws on the same finite space we use

    d_TV(P,Q)=(1/2) sum |P-Q|=1-sum min(P,Q).

Fix an initial A label a. In the BA path, indifference preserves a at the first B step. Both conditional initial b and intermediate j are uniform given a, by the just-computed Born laws. Hence the B transition within this block is a two-by-two doubly stochastic matrix. If t_a is its probability to leave b unchanged, its two diagonal probabilities are both t_a and its two off-diagonal probabilities are both 1-t_a.

For the purpose of a conditional upper bound on overlap, let t=max(t_a,1-t_a) in [1/2,1]. Relabel the two intermediate/final j labels if desired: (4) is uniform in j, so this can only relabel the same optimization. Given a and the selected column j where the more probable incoming b label is b=0, the conditional joint masses of (b,j) are t/2 and (1-t)/2. For the other j, exchange the two b labels. (These probabilities are conditional on a, before the A gate.)

In the second gate A, the Markov transition depends on the current label (a,j), not the previous b label. Write r in [0,1] for its probability to output the a' value equal to the more probable incoming b label at the selected j. The reference AB conditional joint masses in each of the two matching entries a'=b, one for each b, are both 1/4, since (4) is conditioned on a of probability 1/2. All mismatching entries have zero reference mass. Therefore the overlap at this j is at most

    F_t(r) = min(1/4,t r/2)
             + min(1/4,(1-t)(1-r)/2).                       (5)

Equality in (5) is just the overlap expression for that choice of r. We have not imposed the second gate Born constraint in optimizing this upper bound, so it applies to every admissible assignment regardless of the other A block.

Since (1-t)/2<=1/4, the second min in (5) is its second argument throughout. The first min is its second argument when r<=1/(2t), thereafter constant. The slope before this point is (2t-1)/2>=0; after it is -(1-t)/2<=0. Thus a maximum is attained at r=1/(2t), and substitution gives

    max_r F_t(r) = 1-t/2-1/(4t).

This is also valid at t=1/2 and t=1. Summing the two j contributions, for each fixed initial a,

    overlap(AB|a, BA|a) <= 2-t-1/(2t) <= 2-sqrt(2),          (6)

where the last inequality is AM-GM, with equality at t=1/sqrt(2) in the permitted interval. Both joint laws have initial a distribution uniform. Hence their unconditional overlap is the average of the two conditional overlaps and obeys (6). This immediately proves (2). All entries used are positive-mass initial columns; no convention for a zero-probability initial basis label can avoid the obstruction.

## 5. Feasible assignment attaining the exact gap

Let t=1/sqrt(2). The following four local transition definitions give equality, all requiring only the allowed current basis label and relevant fixed quantum-state/unitary input on this instance.

* A at initial rho_0: output a'=b deterministically, preserving b.
* B after A: retain a' and output j uniformly, from each b (including the unused columns).
* B at initial rho_0: from current (a,b), set j=b xor a with probability t and j=1-(b xor a) with probability 1-t, preserving a. For a=0 its B block leaves b unchanged with probability t; for a=1 it flips with probability t. Both blocks are doubly stochastic so the intermediate law stays uniform.
* A after B: from current (a,j), output a'=a xor j with probability t and its opposite otherwise, preserving j. For each j this A block is doubly stochastic, so the final law is uniform as required.

The two initial-state gates act in their own subsystems, and the two second-state gates likewise. These four inputs (state,unitary) are distinct: initial states same but unitaries differ, and rho_A and rho_B have different computational probabilities. No incompatible reuse of a matrix assignment is required. For each a and j, the more probable incoming b label in BA is a xor j and its probability is t; the A-second probability of this label is r=t=1/(2t). Therefore equality holds in (5) and (6), and in the unconditional bound (2). This sharpness means minimization over individual admissible four-matrix assignments; one can extend to other inputs with any indifferent choice of transition fulfilling the source axioms needed here, but no such extension can restore the proposed commutativity. We do not need an existence claim about any globally robust theory that realizes these assigned matrices.

## 6. Full-rank perturbation without a continuity axiom

For fixed e in (0,1), rho_e=(1-e)rho_0+e I_4/4 has eigenvalues (2-e)/4 (twice) and e/4 (twice) in the same orthogonal product basis, hence is full rank and classical-classical. The initial, B-first intermediate and final computational distributions remain uniform because unitaries preserve I_4/4. Thus for *any* admissible BA path at rho_e, the argument of Section 4 shows that its joint law has TV at least sqrt(2)-1 from the reference **rho_0 AB law** (4). Here the reference is simply a fixed uniform-b' joint probability law, not a continuity assertion.

Let J_AB^e be any admissible AB joint law at rho_e. Immediately after A, the marginal distribution has masses (2-e)/4 at (a'=b,b) and e/4 at each of the two (a'!=b,b) labels. The total probability of a'!=b after A is e/2. Because B preserves a', this is also the final probability of a'!=b. Modify the *joint experiment* temporarily: on every run replace the first-step a' by b and then apply the same B-after-A kernel from that modified input label (with fresh randomness coupled identically if the input was unmodified). This need not be a legal transition for the actual state; it is a comparison law. The initial label is preserved and the modified joint law differs in TV from J_AB^e by at most the probability e/2 of a modification.

For the B-after-A kernel at fixed a'=b (here b is the original initial B label), the dominant input in that block has mass (2-e)/4 and the other input has mass e/4, and each of the two final labels (a',j) must have mass 1/4. Therefore the dominant input sends a joint mass between (1-e)/4 and 1/4 to either final j. Its *conditional* probability of j lies in

    [(1-e)/(2-e), 1/(2-e)].

This differs from 1/2 by at most e/[2(2-e)]. In the just-modified joint experiment, the dominant input is always used (a'=b), so the resulting final distribution of j conditioned on each starting (a,b) differs in TV from uniform by at most e/[2(2-e)]. Averaging over the initial labels gives TV at most this number from reference law (4).

The triangle inequality therefore yields

    d_TV(J_AB^e,J_AB^0) <= e/2 + e/[2(2-e)],

where J_AB^0 is the fixed law (4). Applying the independent BA lower bound against the same reference and triangle inequality proves (3). For e=1/4 the sum of the two subtracted terms is 1/8+1/14=11/56. Since sqrt(2)>67/56 (squaring positive quantities: 2*56²>67²), the gap is strictly positive. This explicit full-rank no-go requires no continuity, robustness, symmetry, or decomposition invariance of the theory.

## 7. Exact all-dimensional order gap (v2 strengthening)

Let q>=2 be an integer, and index the two local q-dimensional basis labels by Z/qZ. Let F be the unitary discrete Fourier transform, whose entries have modulus 1/sqrt(q), and write psi_b=F|b>. Define

    rho_q = (1/q) sum_b |psi_b,b><psi_b,b|,
    U_A=F^* tensor I, U_B=I tensor F.

This is classical-classical because both sets of local alternatives are orthonormal. It is also a rank-q separable mixed state. For q=2 this is precisely the state and the gates of Theorem 1.

**Theorem 3.** In this instance, the exact minimum of the AB/BA joint-law TV distance over all four admissible local transition matrices is

    D_q=1 - k/q - (1-k/sqrt(q))^2,  k=floor(sqrt(q)).          (7)

In particular D_2=sqrt(2)-1, D_q=1-1/sqrt(q) when q is a square, and in every case D_q tends to 1 as q tends to infinity. This is exact for this state/gates in each dimension, not a claimed maximal gap over all possible states in that dimension. All labels are computed in the fixed basis; the Fourier basis diagonalizes the A factor but is not the observed basis.

### 7.1 Born probabilities and the unique AB joint law

The computational distribution at rho_q is uniform on q² labels, because each psi_b is flat. After A first, the state equals (1/q) sum_b |b,b><b,b|, with exactly the q diagonal probabilities 1/q. Indifference forces every positive-mass starting (a,b) to a'=b after A. After B second, each diagonal input (b,b) must send j uniformly because the final quantum state has computational distribution uniform on all q² labels (the B vectors F|b> are flat). By the same nonnegative marginal reasoning as Section 3,

    J_AB((a,b),(a',j))= q^(-3) 1_{a'=b}.                   (8)

After B first the state is (1/q) sum_b |psi_b,F b><psi_b,F b|, also computationally uniform on q² labels because both factors are flat. After A second it is the final uniform state from the other order, by commuting unitaries. Thus BA's three one-time computational distributions are uniform.

### 7.2 Sharp upper bound on all overlaps

Condition on initial a, of probability 1/q. The B-first transition is a doubly stochastic q-by-q matrix X^a because it preserves a and transforms the uniform conditional b into uniform j. For each fixed j let x_b=X^a(j,b) be its row (nonnegative sum 1). The A-second gate at the corresponding label (a,j) induces some probability vector r_h of output a'=h, and preserves j. Only h=b terms can overlap the reference (8), and conditional on a their masses before taking minima are (1/q)x_b r_b in BA and 1/q² in AB. Thus the total conditional overlap at this j is

    (1/q) sum_b min(1/q, x_b r_b).

No use of the second-gate Born constraints is needed for the next upper bound. Let z_b=min(1/q,x_b r_b). Then 0<=z_b<=1/q, and Cauchy-Schwarz gives

    sum_b sqrt(z_b) <= sum_b sqrt(x_b r_b)
                    <= (sum_b x_b)^1/2 (sum_b r_b)^1/2 =1.

With u_b=sqrt(z_b), the problem of maximizing sum z_b under these necessary bounds is to maximize sum u_b² subject to 0<=u_b<=1/sqrt(q) and sum u_b<=1. Its exact maximum is

    M_q = k/q + (1-k/sqrt(q))^2.

Indeed a maximizing vector exists by compactness. Its sum must equal 1, because otherwise one coordinate could be increased without violating its cap (q times the cap is sqrt(q)>1). At most one coordinate need be strictly between zero and its cap: if two such positive coordinates exist, transfer from the smaller to the larger until one reaches zero or its cap; the square sum strictly increases, unless no positive transfer is possible. Thus there are k full coordinates and at most one remainder, as asserted; for an integer square the remainder is zero. There are enough coordinates, k+1<=q whenever there is a nonzero remainder. For the specific q=2 case this is exactly the overlap maximum 2-sqrt(2) previously obtained.

Summing the (1/q) M_q bound over q columns j, and then averaging over the q initial a labels, gives unconditional overlap <=M_q. The TV lower bound is D_q=1-M_q.

### 7.3 Equality with valid local stochastic matrices

Choose a vector v indexed by the cyclic group with k entries equal 1/sqrt(q), one entry equal 1-k/sqrt(q) when this is nonzero, and all other entries zero. Its sum is 1. For each fixed A label a define B-first transition

    X^a(j,b)=v_(b-j-a mod q).

It is doubly stochastic because each row as b varies and each column as j varies is a cyclic reordering of v. Hence it obeys indifference and the intermediate uniform Born marginal. For each j define A-second transition

    R^j(h,a)=v_(h-j-a mod q).

Each row as a varies and each column as h varies is again a cyclic reordering of v, so these are likewise doubly stochastic and obey the final Born marginal and local indifference. Their product along the BA order has, conditional on a, probability (1/q) v_(b-j-a)^2 at the matching label a'=b. Since v_i²<=1/q by construction, the overlap at each j is exactly (1/q) sum_i v_i²=(1/q)M_q. The AB order can use its forced choices (A outputs a'=b, B resets j uniformly); all four quantum input pairs are distinct for q>=2 and have the required blocks, as in the qubit proof. Thus equality is feasible and the TV distance really has the exact minimum in (7).

Since k<=sqrt(q), k/q<=q^-1/2 and 0<=1-k/sqrt(q)<q^-1/2, we have M_q<=q^-1/2+q^-1→0. This proves convergence of D_q to the largest possible TV distance 1. Formula (7) is a property of two-step initial/final joint laws in the source's discrete Markov framework, not a claim about an experimentally observable disagreement of Born final distributions.

## 8. Full-rank all-dimensional extension

For e in (0,1), set rho_{q,e}=(1-e)rho_q+e I_(q²)/q². It is diagonal in the same product basis, with eigenvalues (1-e)/q+e/q² on the q correlated product labels and e/q² on the rest. It is full-rank classical-classical. The initial, BA-first intermediate and final computational distributions stay uniform. Therefore the reasoning of Section 7.2 shows that every BA joint law for rho_{q,e} has TV at least D_q from the fixed reference law (8), whether or not that is its actual AB law.

For any admissible actual AB order, after A the dominant inputs have a'=b with individual masses

    L/q²,  L=q-(q-1)e,

and the remaining q(q-1) inputs have mass e/q² each. The probability of a'!=b is exactly e(q-1)/q. Modify the AB experiment as in Section 6: set the first-step output to a'=b deterministically, using the same B-after-A kernel and coupling unchanged branches identically. This changes its joint law by TV at most e(q-1)/q. For each b, the B-after-A kernel from dominant input (b,b) must send no more than mass 1/q² to each j, as the target is uniform. Its conditional j-distribution p_j thus satisfies p_j<=1/L. In particular 1<=L<=q. For every j,

    min(p_j,1/q)>=(L/q)p_j,

since p_j<=1/L. Summing shows its TV distance from uniform <=1-L/q=e(q-1)/q. In the modified AB experiment only dominant inputs are used, so averaging over the uniform initial labels gives the same bound on distance to (8). By triangle inequality,

    TV(J_AB^e,J_BA^e) >= D_q - 2e(q-1)/q.                  (9)

For any fixed e in (0,1/2), the right-hand side tends to 1-2e>0 as q→∞. Thus even a fixed positive full-rank admixture cannot restore order independence in high dimension. For e=0 formula (7) is already exact. For q=2 the sharper bound (3) remains available; we do not claim (9) sharp for nonzero e.

## 9. Prior credits and limitations

The original unrestricted entangled-state indifference/commutativity impossibility is Aaronson's own earlier theorem, not claimed here as new. We have verified original arXiv and published author-copy wording for the separate mixed-state question; the source permits separable pure states in product commutativity and explicitly asks about separable mixed ones. The present family has no entanglement and is diagonal in a product basis, and the obstruction is caused by losing information about earlier discrete labels under the source's Markov transition description; it is not an ordinary Bell inequality for a Bell-local experiment.

The source's separate, much-studied main question of Schrödinger scaling robustness already has a recent counterexample: Giulio Malavolta, Harold Nieuwboer, Akshay Ramachandran and Michael Walter, *Robustness of Hidden-Variable Theories and Matrix Scaling*, arXiv:2609.14519v1, https://arxiv.org/abs/2609.14519 , Theorem 1.3 (primary result; no novelty claimed here for robustness). The same paper introduced the explicit distinction between matrix and distributional commutativity (Section 1.1, equations (1.2)–(1.3), physical PDF page 3). Its Theorem 1.5 (physical p6, proof §5.1 pp17–18) disproves literal product commutativity with indifference, by inspecting the arbitrary transition from an initially zero-mass basis label |6> in a 12-dimensional pure product-state example across two factorizations C² x C⁶ and C³ x C⁴. This is a substantive prior limit to the original global formulation (and it already implies impossibility whenever the requirement includes all pure product states and all factorizations). Their Theorem 1.4 and Lemma 4.2 explicitly establish distributional product commutativity for the capped theory on product states rho_A tensor rho_B. It neither proves nor contradicts our stronger obstruction: here the input is a genuinely mixed classical-classical state (correlated, not a product), the bipartition is fixed, every initial computational probability is strictly positive, and noncommutativity occurs in actual initial/final joint laws with an exact gap (7) tending to one; positive gaps persist even for full-rank states. The explicit distributional fixed-bipartition separable-mixed-state question thus has a distinct negative witness beyond the prior zero-column, multiple-factorization argument. We make no separate claim of a first unrestricted matrix-axiom impossibility or a new robustness result. 

Internal repository exact quant-ph/0408035 and phrase "separable mixed commutativity" queries returned no matches. Independent direct WRS catalogue search for exact quant-ph/0408035, "Aaronson separable mixed state commutativity hidden variables", and "Aaronson hidden variable indifference commutativity" each returned zero (catalogue approximately 12,447 works). Conventional indexed exact phrase/source/author queries located Aaronson's source and the above broader literal product-commutativity/robustness prior, but no matching quantitative, positive-mass distributional counterexample on a single fixed bipartition of classically correlated mixed states. Targeted indexed EulerSolve/Hexagon/EvidencePress/Zenodo author-and-phrase search found no matching result; catalogue/index coverage is limited, not a priority guarantee. This exact prior-corrected source has passed two separate internal independent mathematical audits (director-review.md and independent-audit.md); it is not externally accepted or formally verified.

Original v1 immutable source 16519 UTF-8 bytes, SHA256 8cd72380a74e4fc1e324b881e0f0c4572f698822f35fad96d1292da1a4e3802b. V2 keeps Sections 1–6 mathematical proof unchanged and adds Sections 7–8. The all-dimensional quantitative enhancement passed independent director and Predual3 mathematical reviews of the exact prior-corrected v3; it is one stronger version of the same strengthened named answer, not another source resolution. V3 changes only priority/scope metadata to credit Malavolta–Nieuwboer–Ramachandran–Walter's adjacent Theorem 1.5 and their distributional convention; Theorems 1–3 and all calculations unchanged from v2 (24534 bytes SHA256 90e3fa3ab07124742c3c9feaa68bbe5bf41e65c9e890e04ef4c351d3f352703b).

Reviewed v4 status-only note: exact v3 27536 bytes SHA256 1057573de5041256437fa0c370ed90131b930beee7de5d14c8a13be1eb0bc16d; director review 1906 bytes, independent Predual3 review 4864 bytes SHA256 5111c38e45b36eee12eaa393e6bc9daa8f6edfc5c86bbdffeafab649977f66a5. Mathematical content and prior distinctions unchanged. No external acceptance, Lean verification, or priority certainty.
