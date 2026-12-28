# A finite reversible counterexample to the literal normalization conclusion in Towsner's Theorem 3.4

Two independent mathematical/source audits passed. This corrects a specific normality assertion in a published theorem; it does NOT refute existence of an unnormalized measure-theoretic Markov limit, and the constructed limit is the simplest possible Feller process. No external acceptance or first-priority guarantee.

## 1. Exact primary source and scope

Henry Towsner, *Limits of sequences of Markov chains*, Electronic Journal of Probability 20 (2015), paper 77, 1–23, DOI 10.1214/EJP.v20-4188. Direct source arXiv:1404.3815v3 https://arxiv.org/html/1404.3815v3; current direct published-PDF index confirms Theorem 3.4 on journal p.10 and Lemma 5.6 on p.15, https://citeseerx.ist.psu.edu/document?doi=a00ba9aeb7a93296cbeb66bb6bc874cefba850ab&repid=rep1&type=pdf#page=10. The DOI redirect was unavailable through the particular web lookup; the indexed final PDF states the same theorem verbatim and identifies journal issue/DOI, and the arXiv v3 full text was read.

Definition 2.4 normalizes a finite reversible chain via ordinary heat trace G(1)=2, where G(t)=Σ_i P_t(i,i). Definition 2.5 requires irreducibility, reversibility, that normalization, plus sup_n G_n(t)<∞ at every t>0, with no common rate bound or uniform integrability assumption. Definition 2.6 sets the pseudofinite conditions, including diagonal Chapman–Kolmogorov and the literal Normality ∫ p_1(x,x)dπ(x)=2. Definition 2.13 samples iid stationary states, including diagonal entries, and Definition 2.15 normality is explicitly E X_{0,0}(1)=2. Convergence in distribution there is the usual weak convergence of finite subarrays of the function-valued variables. Theorem 3.4 states that any bounded sequence with converging density arrays has a pseudofinite Markov-chain representative of that array limit. The proof's Lemma 5.6 expressly attempts to establish the equality in normality, so this is not just a naming convention omitted from the conclusion.

The counterexample below satisfies even uniform convergence in probability of every sampled finite time-function array on all compact positive-time intervals. It also avoids the author's explicitly acknowledged degenerate trace pattern G_*(t)≡2: here the limiting finite-chain trace strictly decreases to 1 as t→∞, and the finite sequences have a positive limiting spectral gap. The failure is only of normalization under sampled law, not lack of an actual semigroup.

Related prior: David Aldous's 2018 compactification follow-up https://www.stat.berkeley.edu/~aldous/Research/OP/talk_towsner_2018.pdf concerns the topological upgrade; Zixuan He WRS-P007995-v1 (12 December 2026), https://worldresearchstate.com/research/papers/WRS-P007995/v/1/, proves the unconditional Polish C_b-Feller realization for existing Towsner density models; Jianrui Zhang arXiv:2612.34790v1 (21 December 2026), https://arxiv.org/html/2612.34790v1, proves Ray–Knight topology and locally compact C0-Feller obstructions, taking the Towsner extraction as an input (§1.1). Neither these source claims nor the accessible full discussion addresses loss of trace normalization from the finite sequence. Those exact topological results are prior; the phenomenon here is a different, earlier measure-theoretic issue. We do not claim a new topological counterexample.

Direct repository search by source ID/name/MCcompact gave no matching internal result. Conventional exact Towsner normality/diagonal rare-state/trace escape/orthonormality searches found the source and Zhang/He adjacent, not an explicit correction. WRS live full archive 13,937 PDF versions and 101,173 pages: “Towsner normality counterexample” zero, “Markov chains diagonal trace escape” zero; “Towsner Feller Markov chains” identifies He WRS-P007995, read directly, which assumes rather than repairs normalized extraction. Source ID search zero, despite He reference, indicating exact ID tokenization is not sufficient. Remaining registry and external priority screening needed before public release. No accepted erratum asserted.

## 2. Explicit normalized counterexample

For n≥4 take a complete graph on n vertices. Partition into a bulk B of n−2 vertices and two exceptional vertices R. Assign symmetric continuous-time jump rates as follows:
 ε_n=−log[(1−(n−3)e^{−n})/2],
 δ_n=ε_n/n,
 w_n=(n−2δ_n)/(n−2).
Every edge incident to an exceptional vertex (including between the two exceptional vertices) has rate δ_n. Every bulk–bulk edge has rate w_n. All rates are finite and strictly positive: (n−3)e^{−n}<1, ε_n→log 2 and indeed ε_n<n for n≥4. Diagonal generator entries are minus the finite total outgoing rates. Thus the chain is finite, irreducible, reversible with precisely uniform stationary distribution 1/n. No self loop is needed.

The negative generator has eigenvalues
 0 once, ε_n twice, n with multiplicity n−3.                          (1)
To check this directly, write the graph as the complete graph with rate δ_n on every edge plus the excess w_n−δ_n on bulk edges. On constants both Laplacians vanish. On vectors constant across B and with overall sum zero (dimension 2), the excess Laplacian vanishes and the complete Laplacian is nδ_n=ε_n. On vectors supported in B with zero B sum (dimension n−3), the extra Laplacian acts as (n−2)(w_n−δ_n), giving nδ_n+(n−2)(w_n−δ_n)=(n−2)w_n+2δ_n=n. These three mutually orthogonal spaces exhaust ℝ^n. Alternatively all assertions are immediate from the two equitable-group quotients and bulk contrasts.

Consequently
 G_n(t)=1+2e^{−ε_n t}+(n−3)e^{−nt}.                                  (2)
By definition of ε_n, G_n(1)=2 exactly. For each t>0,
 sup_n G_n(t) ≤3+sup_n n e^{−nt}<∞.
Moreover G_n(t)→1+2 e^{−(log2)t}=1+2·2^{−t}; this has value 2 at t=1 and tends to 1 at large t. In particular this sequence is exactly bounded and normalized per Definitions 2.4–2.5, with no L² cutoff (not even the degenerate constant trace allowed by the author), and its spectral gap converges to log 2.

Let p̂_{n,t}(x,y)=nP_{n,t}(x,y) be the sampled density, not the unscaled transition probability. For x,y∈B, the orthogonal projections calculated in (1) give
 p̂_{n,t}(x,y)=1+[2/(n−2)]e^{−ε_n t}
       +[n1_{x=y}−n/(n−2)]e^{−nt}.                                  (3)
Indeed the projection onto all vectors constant on B has bulk block entries 1/(n−2), the constant projection entries 1/n, and the fast bulk space is I_B−J_B/(n−2). Thus the slow two-dimensional projector on bulk entries is 1/(n−2)−1/n, and multiplying by n gives 2/(n−2). Formula (3) is valid also on the diagonal, and uniformly for x,y∈B, t in any compact interval [a,A]⊂(0,∞), p̂_{n,t}(x,y)→1 because n e^{−na}→0.

Select k iid uniform states U_1,…,U_k. The probability that any is exceptional is at most 2k/n. Hence for every fixed k and compact positive-time interval J,
 max_{i,j≤k} sup_{t∈J}|p̂_{n,t}(U_i,U_j)−1| →0 in probability.          (4)
This is stronger than the finite-dimensional weak-convergence assumption in the theorem and gives finite-time-function array convergence in the compact-open topology if desired (apply to countable exhausting intervals and the usual bounded sum metric). There is no qualification about repeated iid sampled indices or repeated actual vertices: (3) covers the diagonal and all bulk pairs. Thus the density array weak limit is deterministically identically 1.

If that array had a representative satisfying Towsner's Definition 2.6, its sampled diagonal entry at t=1 would equal 1 almost surely. Its expectation is therefore 1 and cannot equal the required 2. This contradiction disproves the literal conclusion of Theorem 3.4 with that normalization. The array DOES have a reversible unnormalized Markov representative, namely the one-point probability space with transition density 1 (or any probability space with instantaneous stationary resampling at every positive time, after quotient). It is not evidence against semigroup realizability. It identifies exactly a trace defect.

## 3. Mechanism and source proof location

At each n the two rare slow eigenmodes carry about unit trace at t=1, but almost all their L² energy lies in the exceptional set of mass 2/n. Their sampled eigenfeatures therefore vanish in distribution even though each is L²-normalized. In the proof of Theorem 3.4, arXiv §5 lines 552–564, the ultraproduct construction initially yields limiting eigenfunctions of L² norm at most 1, but then concludes they have norm exactly 1 and are orthogonal from the finite norm identities. That implication does not hold without uniform integrability: precisely this family loses the slow modes' norm. For the two exceptional vertices r, the scaled diagonal is 1+(n−1)e^{−ε_n t} (the fast bulk projector vanishes there); at t=1 these values grow linearly with n on mass 2/n. On bulk vertices (3) tends to 1. Consequently p̂_{n,1}(U,U) is not uniformly integrable: its mean equals 2 at every n but weak limit mean is 1. Lemma 5.6's valid eigenvalue trace tail estimates only control the sum of eigenvalues, not the surviving L² norms of their eigenfeatures. The missing hypothesis is substantive.

At any weak array limit with nonnegative diagonal, Fatou/Portmanteau gives E X_{0,0}(1)≤2, and equality is equivalent to uniform integrability of this sampled diagonal sequence since the means are exactly 2. This is an exact necessary and sufficient normality criterion for an existing weak limit, not by itself a proof that all other axioms always transfer. A separate candidate will give a full unnormalized analytic extraction and sufficient repair. This manuscript alone confines its main conclusion to the literal false normalization claim.

Internal audit required before publication. No external proof acceptance or assertion that the journal has issued an erratum.