# Setwise asymptotic stationarity: exact coupling to a canonical stationary tail tilt, spectral characterization and universal target criteria

**Post-audit status (December 26, 2026):** Independent mathematical/source cold checks PASSED: [prior-audit.md](prior-audit.md), [independent-audit.md](independent-audit.md). Frozen pre-status SHA-256 5c84599ba805e42a5e3171dbdd01f7f2b62700eedb1a11798df33a8d7713dee7. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). Editorial recognition of classical Gray–Kieffer and Gray textbook AMS tail absolute continuity, as both audits required; proof unchanged.

Candidate 2026-12-26; independent mathematical/source and priority audit requested.

Source: Hermann Thorisson, *Open problems in renewal, coupling and Palm theory*, Queueing Systems 68 (2011), 313–319, DOI 10.1007/s11134-011-9241-2; author preprint *Some Open Probability Problems*, https://cms.dm.uba.ar/depto/public/Some%20Open%20Problems-preprint.pdf, Section3 (PDF pp3–5). Theorem3.1 states the exact-coupling/tail and shift-coupling/invariant equivalences; Corollary3.1 covers setwise Cesàro convergence. Problem3.1 asks whether setwise shifted-path convergence upgrades to total variation (author guesses no). Problem3.2 explicitly asks for a coupling characterization if no. Problem3.3 asks a different weak-convergence problem and will not be claimed here.

Prior: Zeraoulia, *Setwise asymptotic stationarity does not imply total variation asymptotic stationarity: an explicit counterexample*, SSRN 6361341, 6 March 2026, https://papers.ssrn.com/sol3/papers.cfm?abstract_id=6361341, claims the negative answer to Problem3.1. We credit this claim and do not assert a first counterexample or opine on the correctness of its full paper without reading it. We-Solve 2026, *A sharp obstruction to two-process asymptotic coupling*, https://we-solve.github.io/contributions/two-process-coupling-characterization-of-weak-convergence/attempt-1/r1/, gives a stronger counterexample relevant to Problem3.3, also not claimed here. Our new candidate is the full canonical tail-density factorization, one-coupling and spectral criterion for Problem3.2, and sharp universal target characterizations. It uses source's exact-coupling theorem, reverse martingales, and standard unitary spectral theory. Conventional exact-title/author/Problem3.2 and setwise/shift-coupling searches found source, known counterexamples and general background but no exact canonical classification; public aiXiv normal search https://aixiv.online/search?q=Thorisson%20setwise%20asymptotic%20stationarity%20coupling returned unrelated semantic top30 (no Thorisson or exact matches). Live Github exact title/author search returned none. Priority remains provisional.

## 1. Definitions and theorem

Let \(E\) be a nonempty standard Borel space, \(\Omega=E^{\mathbb N_0}\) with path sigma-algebra \(\mathcal F\), and \(S\) the left shift. Let \(\nu\) be a stationary probability on \(\Omega\), \(\mu\) any initial path law, and \(\mu_n=S_*^n\mu\). Let
\[
\mathcal F_n=S^{-n}\mathcal F,\qquad \mathcal T=\bigcap_{n\ge0}\mathcal F_n
\]
be the exact future tail sigma-algebra, and \(\mathcal I\) the invariant sigma-algebra (up to \(\nu\)-completion when working in \(L^p\)). Denote by \(U\) the Koopman operator \(Ug=g\circ S\) on \(L^p(\nu|_{\mathcal T})\). It is an invertible isometry on this *tail factor*, even if the original one-sided shift is noninvertible. Define
\[
\mathcal W=\{g\in L^1(\nu|_\mathcal T): U^{-n}g\rightharpoonup0\text{ in }L^1 \text{ as } n\to\infty\},
\]
where weak convergence means testing every bounded tail-measurable function.

**Theorem.**
(a) Whenever \(\mu_n\to\nu\) setwise, or its Cesàro averages do, \(\mu|_\mathcal T\ll\nu|_\mathcal T\). More generally if this absolute continuity holds, define its unique tail probability density \(h=d\mu|_\mathcal T/d\nu|_\mathcal T\). Then there is a single successful exact coupling of \(X\sim\mu\) with \(Y\sim h\nu\), where \(h\nu\) is the stationary law tilted only on its tail (not necessarily itself stationary); their paths agree from the same a.s. finite random time onward. Moreover
\[
\boxed{\|\mu_n-(U^{-n}h)\nu\|_{\rm TV}\to0.}
\tag{1}
\]
The density h is canonical: it is independent of the construction, and any stationary-law absolutely continuous tilted process eventually exactly coupled to X has this same conditional tail density. In fact (1) and the coupling statement are valid without assuming a setwise limit, as soon as tail absolute continuity holds.

(b) The requested characterization of setwise convergence is
\[
\boxed{\mu_n\to\nu\text{ setwise}
\iff \mu|_{\mathcal T}\ll\nu|_{\mathcal T}\ \text{and }h-1\in\mathcal W.}
\tag{2}
\]
Equivalently: X admits one successful exact coupling to a stationary-law tail tilt Y whose initial density defect is weakly stable under the invertible tail transformation. If \(h\in L^2(\nu)\), this weak stability is equivalent to the **single scalar autocorrelation condition**
\[
\int (h-1)\cdot U^n(h-1)\,d\nu\longrightarrow0;
\tag{3}
\]
equivalently, the spectral measure of \(h-1\) for the unitary tail Koopman operator is Rajchman, i.e. its integer Fourier coefficients tend to zero. This criterion does not require constructing a family of shifted versions or testing convergence of all original process path sets. The scalar test is for the square-integrable subclass; the full L1 statement (2) holds without a moment assumption on the density.

(c) For the same canonical h the three modes of asymptotic stationarity have distinct exact tests:
\[
\begin{array}{ll}
\text{total variation:}&h=1,\\
\text{setwise:}&h-1\in\mathcal W,\\
\text{Cesàro total variation (equivalently setwise Cesàro):}&E_\nu[h\mid\mathcal I]=1.
\end{array}
\tag{4}
\]
In fact \(\lim_n\|\mu_n-\nu\|_{\rm TV}=\frac12\|h-1\|_1\) under the convention \(\|\mu-\nu\|_{\rm TV}=\sup_A|\mu(A)-\nu(A)|\).

(d) Target-level classification: for a fixed stationary \(\nu\), **every** shift-coupled initial law (equivalently, every law with invariant-set probabilities equal to those of \(\nu\)) is setwise asymptotic to \(\nu\) iff the tail transformation is mixing modulo its invariant factor in the ordinary correlation sense,
\[
\langle f,U^n g\rangle
\longrightarrow
\langle E[f\mid\mathcal I],E[g\mid\mathcal I]\rangle
\quad \text{for all }f,g\in L^2(\nu|_\mathcal T).
\tag{5}
\]
The phrase “mixing modulo the invariant factor” refers exactly to (5), not a stronger conditional mixing norm. Also every setwise asymptotic initial law is actually TV-asymptotic iff there is no nonzero admissible weakly stable defect \(g\in\mathcal W\) with \(1+g\ge0\) a.e. and \(\int g\,d\nu=0\). This condition is required only on admissible probability defects; no assertion about arbitrary signed unbounded stable vectors. In particular a pure-point tail unitary has the upgrade property, whereas a nontrivial mixing tail with trivial invariants fails it (even with bounded densities). Trivial exact tail also gives the upgrade. These are target-specific distinctions beyond the general negative answer to Problem3.1.

## 2. Direct proof of the classical tail absolute continuity necessity and half of the coupling

Prior credit: Gray and Kieffer, *Asymptotically mean stationary measures*, Ann. Probab. 8 (1980), 962–973, DOI10.1214/aop/1176994624, and Gray, *Entropy and Information Theory*, Theorem 1.7.2; *Probability, Random Processes, and Ergodic Properties*, Corollaries 6.3.3–4. Tail absolute continuity in AMS theory is classical, and this elementary argument is not a new necessity theorem. The distinct contribution is the canonical tail-tilt reduction and spectral/target classification in the stated setting.

The necessity of tail absolute continuity in (a) has a short direct proof not requiring a coupling theorem. Let \(A\in\mathcal T\) with \(\nu(A)=0\). For every \(n\ge0\), choose measurable \(A_n\in\mathcal F\) such that \(A=S^{-n} A_n\). Stationarity gives \(\nu(A_n)=\nu(A)=0\). Define the single fixed measurable set \(B=\bigcup_{n\ge0}A_n\). Then \(\nu(B)=0\), but \(\mu_n(B)\ge\mu_n(A_n)=\mu(A)\) for every n. Setwise convergence of the shifts or even of their Cesàro averages forces \(\mu(A)=0\). Thus \(\mu|_\mathcal T\ll\nu|_\mathcal T\). This avoids any interchange of tests depending on n.

Conversely assume this tail absolute continuity. Its Radon–Nikodym density h may be chosen exactly \(\mathcal T\)-measurable; \(\int h\,d\nu=1\). On the original path space let \(\lambda=h\nu\). By definition \(\lambda|_\mathcal T=\mu|_\mathcal T\). The source Theorem3.1(a) gives a distributional exact coupling (and hence in standard Borel path spaces a successful exact coupling on one probability space). To spell out the latter: the theorem supplies common law of \((S^T X,T)\) and \((S^{T'}Y,T')\) with finite random times. Disintegrate the two pairs \((X,T)\), \((Y,T')\) over this common random tail-time object, and sample both conditionally on one copy of it. Then \(T=T'\) and \(S^T X=S^T Y\) a.s., so there is a single exact coupling of the two processes. This uses regular conditional distributions on standard Borel spaces.

The TV approximation also has a direct measure proof independent of this coupling construction, useful for the exact scope. Let \(\eta=\mu+\lambda\) be a finite dominating measure, and \(d=d(\mu-\lambda)/d\eta\). For each n,
\[
\|\mu_n-S_*^n\lambda\|_{\rm TV}
=\sup_{A\in\mathcal F_n}|\mu(A)-\lambda(A)|
=\tfrac12\int|E_\eta[d\mid\mathcal F_n]|\,d\eta.
\tag{6}
\]
Conditional expectation here can be taken with respect to the normalized finite measure. The decreasing sigma-algebra theorem gives \(E_\eta[d\mid\mathcal F_n]\to E_\eta[d\mid\mathcal T]=0\) in L1 because the signed measure vanishes on the exact tail. Completion does not change this conclusion: if a set lies in the \(\eta\)-completion of every \(\mathcal F_n\), choose representatives \(A_n\in\mathcal F_n\) equal to it modulo \(\eta\); \(\limsup A_n\) lies in the exact intersection and equals it modulo \(\eta\). Thus intersection completion agrees with completed intersection modulo \(\eta\). Hence (6) tends to zero. This is the classical reverse-martingale proof underlying source Theorem3.1(a), credited accordingly.

## 3. Tail shift really is invertible and gives the exact reduced dynamics

The original shift S is surjective on \(E^\mathbb N\) since E nonempty. It sends the tail sigma-algebra to itself by preimages. More precisely \(S^{-1}\mathcal T=\mathcal T\) as collections of sets. One inclusion is immediate. For the other, if \(A\in\mathcal T\), write \(A=S^{-1}B\) using \(A\in\mathcal F_1\). For every \(m\ge0\), also write \(A=S^{-(m+1)}C_m=S^{-1}(S^{-m}C_m)\). Surjectivity makes equality of preimages imply equality of the sets; hence \(B=S^{-m}C_m\in\mathcal F_m\) for every m, so \(B\in\mathcal T\). This proves onto action at the level of measurable tail functions (first simple functions, then general ones). Stationarity makes U an isometry on every \(L^p(\nu)\), injective modulo null sets, and onto on tail by the preceding argument. The same statements hold for the completed tail as functions modulo \(\nu\). Thus \(U^{-1}\) is well-defined on the tail spaces.

For a nonnegative tail density h, \(S_*^n(h\nu)=(U^{-n}h)\nu\) on the entire path sigma-algebra: indeed \(h=U^n(U^{-n}h)\), so for bounded \(\mathcal F\)-measurable \(\varphi\),
\[
\int \varphi\,dS_*^n(h\nu)=\int h\,(\varphi\circ S^n)d\nu
=\int [(U^{-n}h)\varphi]\circ S^n d\nu
=\int(U^{-n}h)\varphi\,d\nu.
\tag{7}
\]
Does not require \(\varphi\) itself to be tail measurable. Combining (6),(7) proves (1). Testing a tail density against an arbitrary bounded path function depends only on its conditional expectation onto \(\mathcal T\); hence weak L1 convergence on the tail is equivalent to setwise convergence in the full space for these tilted laws. (Set indicators imply bounded tests by uniform sup-norm simple approximation.) This proves sufficiency of (2) and, with Section2, necessity.

Canonical uniqueness is exact: if X admits eventual exact coupling to a process with law \(f\nu\) for any probability density f, equality of tail events holds under the coupling. Therefore \(E_\nu[f\mid\mathcal T]=h\) a.e. Conversely this conditional density equality suffices for the exact coupling by the source theorem. Thus choosing a different tilted coupling cannot change h. Moreover if two tail densities give an o(1) TV approximation to \(\mu_n\), their images under the invertible U have constant TV difference equal to half their L1 difference; they must be equal. No arbitrary selection of a coupling enters the test.

## 4. Scalar spectral criterion for square-integrable tail densities

Let \(g=h-1\in L^2(\nu|_\mathcal T)\). The weak L1 criterion \(U^{-n}g\rightharpoonup0\) is equivalent to weak L2 convergence to zero, because bounded tests are dense in L2 and \(\|U^{-n}g\|_2=\|g\|_2\). Certainly weak L2 implies \(\langle g,U^n g\rangle\to0\) (real density; complex inner-product conjugation does not affect the zero limit). Conversely, if these autocorrelations tend to zero, for each fixed integer k, \(\langle U^{-n}g,U^k g\rangle=\langle g,U^{n+k}g\rangle\to0\). Therefore the inner products tend to zero for every finite linear combination of the \(U^k g\); by uniform norm bound, for every member of their closed cyclic span. The orthogonal complement has inner product zero with every \(U^{-n}g\). This proves weak L2 convergence, hence (3). The unitary spectral theorem gives the finite positive spectral measure \(\sigma_g\) on the unit circle with \(\langle g,U^n g\rangle=\int z^n\,d\sigma_g(z)\); (3) is precisely the Rajchman property. This is a one-function test on the canonical stationary tail, not a restatement requiring all events of the original shifted laws.

## 5. The three modes, and target classification

By (1), the TV distance from \(\nu\) differs by o(1) from that of \((U^{-n}h)\nu\). Since U is invertible and isometric on L1, the latter distance is the constant \(\frac12\|h-1\|_1\). This proves the TV part of (4) and the asserted limit.

For Cesàro averages, the sequence of errors in (1) has Cesàro mean o(1). The mean ergodic theorem for the unitary tail shift gives
\[
\frac1n\sum_{j=0}^{n-1}U^{-j}h\longrightarrow E_\nu[h\mid\mathcal I]\quad\text{in }L^1(\nu).
\]
For \(h\in L^2\) this is the Hilbert mean ergodic theorem; arbitrary \(h\in L^1\) follows by truncating and using the L1 contractions of the averages and the conditional expectation. Invariant functions modulo \(\nu\) on the tail are the invariant sigma-algebra, which agrees modulo \(\nu\) with the exact invariant sets of the full path: an a.e. invariant set \(A=S^{-1}A\) modulo \(\nu\) has exactly invariant representative \(\limsup_{n\to\infty} S^{-n}A\), equal to A modulo \(\nu\), and every invariant set belongs to the tail. Thus use of \(\mathcal I\) is unambiguous. The Cesàro average converges in TV to the displayed invariant density times \(\nu\). If there were only a setwise Cesàro limit to \(\nu\), tail AC already holds by Section2, and uniqueness of the limit forces this invariant density to be 1. This proves all of (4).

By the original source Theorem3.1(b), equality of invariant probabilities means existence of shift-coupling and equivalently TV-Cesàro convergence. Thus for every such \(\mu\), h is defined and \(E[h\mid\mathcal I]=1\). Suppose (5) holds. For bounded h with invariant projection 1 it follows that \(h-1\) is weakly stable in L2 and L1. For arbitrary \(h\in L^1\) with that invariant projection, write \(h_M=\min(h,M)\) and \(g_M=h_M-E[h_M\mid\mathcal I]\), bounded and mean-zero on invariant components. Then \(\|g_M-(h-1)\|_1\le2\|h_M-h\|_1\to0\). U is an L1 isometry, so weak stability of all \(g_M\) gives weak stability of \(h-1\) by taking \(M\to\infty\) after the shift limit. By (2) every such \(\mu\) converges setwise.

Conversely suppose all shift-coupled initial laws approach \(\nu\) setwise. For any bounded real \(g\in L^2(\mathcal T)\) with \(E[g\mid\mathcal I]=0\), choose sufficiently small \(\varepsilon>0\) so \(1+\varepsilon g\ge0\); \(\mu=(1+\varepsilon g)\nu\) has the same invariant probabilities as \(\nu\) and is shift-coupled by source. Now (2) gives weak stability of g. Such bounded invariant-orthogonal functions are L2-dense in the invariant-orthogonal subspace, by truncation then subtracting invariant conditional expectation. Unit norm control of U extends their weak convergence to all such L2 vectors. Splitting any test into invariant component (fixed by U) and its orthogonal complement proves (5) for all L2. This proves the first target classification without requiring strong conditional mixing.

For the upgrade classification, (2) and the TV limit imply necessity and sufficiency of excluding every nonzero admissible weakly stable \(g\). The necessity can be witnessed by the concrete initial tilt \(\mu=(1+g)\nu\) for such g. For pure-point tail spectrum, a weakly stable \(g\in L^1\) annihilates every bounded unitary eigenfunction: its pairing has constant modulus raised only by a unit-modulus eigenvalue. Bounded eigenfunctions span a dense subspace of L2 when the spectrum is pure point: if an L2 eigenfunction is unbounded, truncate its modulus (which is invariant) to obtain bounded eigenfunctions. To see these bounded tests separate L1 as needed, the sigma-algebra they generate is the full tail modulo \(\nu\) by L2 density; finite products and conjugates of bounded eigenfunctions are again bounded eigenfunctions (including constants). Thus the linear span is a unital bounded function algebra generating the tail. The functional \(f\mapsto\int gf\,d\nu\) vanishes on the algebra; the bounded monotone-class theorem (or uniqueness of finite measures from their generated algebra) gives zero on all bounded tail tests, hence \(g=0\). So every setwise law upgrades for such a target. On a nontrivial mixing tail with trivial invariants, any nonzero bounded centered g has weak stability by (5); small multiples yield admissible counterexamples. The exact-tail special case is immediate.

## 6. Explicit valid negative example (credited prior question)

For illustration choose iid fair bits \((B_j)_{j\in\mathbb Z}\) and stationary process \(Y_n=(B_{n+j})_{j\in\mathbb Z}\), \(n\ge0\), with standard Borel compact Cantor state \(E=\{0,1\}^{\mathbb Z}\). Its entire first state is recoverable from every later state by inverse shift, hence on stationary support the tail sigma-algebra is the whole state sigma-algebra. Its tail transformation is the two-sided Bernoulli shift, mixing. Tilt the law by \(h=2\,1_{\{B_0=1\}}\), a nontrivial bounded probability density. The shifted law is the stationary law tilted by conditioning the coordinate \(-n\) of its current state to be 1. For any fixed measurable full-path event, regard its indicator as a measurable function of the initial bi-infinite bit configuration; approximate it in L1 by finite cylinder functions. Conditioning on a bit at \(-n\) is eventually independent of every fixed finite cylinder. The conditioning densities bounded by 2 ensure the approximation error is uniform in n; thus setwise convergence holds for all measurable events. Yet the TV distance is exactly \(1/2\) at every n, since the tilt remains deterministic restriction to a stationary event of measure \(1/2\). This is not an independent-coordinate one-sided oscillatory-product construction; it is a valid stationary orbit example illustrating the classification. The recent Zeraoulia negative-answer claim is credited, no novelty claim for a first counterexample.

## 7. Why this is a coupling characterization rather than an event restatement

Problem3.2 asked for a coupling characterization once total variation fails. The construction gives one actual successful exact coupling to a single stationary-law tilt, determined solely by a canonical density on the stationary tail factor, together with a tail-dynamics test (single autocorrelation / spectral Rajchman measure if L²). The eventual coupling error is small in total variation independently of the weakness of the target convergence; what remains is *exactly* the evolution of the canonical initial tail tilt under an invertible measure-preserving transformation. It also proves which stationary targets make all shift-coupled laws setwise and which make setwise equivalent to TV, with a necessary-and-sufficient (rather than only sufficient) target criterion. This separates the stochastic coupling part from a familiar ergodic/spectral problem; no two-process weak-convergence characterization from Problem3.3 is asserted.

The theorem is stated for standard Borel state spaces to give actual joint exact couplings; the measure-only portion (tail factor and norm convergence) holds for ordinary measurable nonempty state spaces under the stated product setup, using the source distributional equivalences for the corresponding coupling formulation. No external edits, priority provisional.
