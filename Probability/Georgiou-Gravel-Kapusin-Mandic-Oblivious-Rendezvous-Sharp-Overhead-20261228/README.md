# The universal quadratic oblivious rendezvous question has a negative answer: full recurrence and sharp overhead classification

Independently internally audited mathematical manuscript, 28 December 2026. External priority provisional. Source: Konstantinos Georgiou, Claude Gravel, Joey Kapusin, Lazar Mandic, *Oblivious Self-Distance Symmetric Rendezvous on the Integer Line*, ISAAC 2026, LIPIcs 399, 29:1–29:15, DOI 10.4230/LIPIcs.ISAAC.2026.29, https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ISAAC.2026.29 ; full arXiv version https://arxiv.org/abs/2609.13632 (current v2), https://arxiv.org/pdf/2609.13632.

## 1. Exact question and results

Full source §2.1, pp. 5–6 of PDF, defines independent synchronous unit-step walks X,Y starting at 0, with symmetric probabilities a_i of stepping away from individual origins when at nonzero radius i, probability 1−a_i toward, unbiased sign at the origin. Both use exactly the same fixed a=(a_i), with a_0=1/2 convention, a_i∈[0,1]. Agents start physically at −d,+d, d positive integer; their actual meeting time is

T_d=inf{t≥0:X_t−Y_t=2d}.

No dependence on history, absolute direction, time, or known distance is permitted in the unknown-distance version. §5 PDF p. 27, lines 2094–2097 of rendered current PDF, explicitly asks whether a single strategy independent of d can have expected rendezvous time Θ(d²). Source Theorems 2 and 3 establish the universal lower bound Ω(d²) and existence, for every fixed η>0, of a single strategy with O(d^{2+η}); Theorem 4 gives quadratic with d-dependent finite support. We use the actual synchronous convention. The result below is not about the classical full-memory model or the source numerical optimal constants at known distance.

**Theorem A.** For every admissible fixed strategy, E T_d/d²→∞ as d→∞ in the extended sense. More precisely:

(a) If all a_i are strictly between zero and one (infinite irreducible support), finite E T_d for any d≥1 is equivalent to positive recurrence of the one-agent displacement chain, and then E T_d is finite for every d≥1.

(b) If an accessible radius has a_i=0, support is bounded and T_d=∞ a.s. for all sufficiently large d. If the first accessible extremal a_i is one, T_d=∞ with positive probability for every d. If no extremal a_i exists, the transient case also has positive probability of T_d=∞ for each d, and the null-recurrent case has E T_d=∞ for every d (without needing any claim as to whether T_d is a.s. finite).

(c) In the positive recurrent case, define the symmetric one-agent edge conductance w_k>0 for {k,k+1}, k≥0, with reflection w_{−k−1}=w_k. Then, for a fixed strategy, there exist fixed positive constants c,C such that for every d≥1,

c Σ_{k=0}^{d−1}1/w_k ≤ E T_d ≤ C Σ_{k=0}^{2d−2}1/w_k.    (1)

In particular, for d≥2,
E T_d ≥ c' d²/(Σ_{k=ceil(d/2)}^{d−1}w_k)
with a fixed c'>0 (use floor or adjust constant for small d). The summable conductance tail tends to zero.

**Theorem B (exact universal overhead).** Given any positive nondecreasing function g:N→(0,∞), there exists an admissible universal strategy satisfying

E T_d=O(d² g(d)) as d→∞

if and only if

Σ_{j≥1}1/g(2^j)<∞.    (2)

Equivalently, Σ_{d≥1}1/[d g(d)]<∞. No regular variation, smoothness, or doubling requirement on g is needed. For every all-finite-expectation strategy (without any g assumption), the intrinsic dyadic summability Σ_{j≥1} 2^{2j}/E T_{2^j}<∞ holds. For example O(d²(log(d+2))^b) is possible exactly when b>1; for the marginal log overhead, a second factor (log log(d+e^e))^b is possible exactly when b>1; iterating gives the integral criterion at every logarithmic scale. Universal O(d²) is impossible. There is no implication that a pointwise smallest divergent multiplicative overhead exists.

## 2. One-agent conductances and boundary cases

For all 0<a_i<1, define a reversible measure π on Z with π(0)=1, π(−i)=π(i), via detailed balance

π(k)a_k=π(k+1)(1−a_{k+1})=:w_k, k≥0,

where a_0=1/2. The weights are strictly positive; π(k)=w_{k−1}+w_k for k≥1, π(0)=2w_0. Conversely arbitrary positive edge weights w_k determine a strategy a_i=w_i/(w_{i−1}+w_i) for i≥1. Reflection extends to negative edges. Total signed mass M=Σ_{x∈Z}π(x)=4Σ_{k≥0}w_k (with the chosen arbitrary common normalization). Thus positive recurrence is exactly Σw_k<∞: standard irreducible countable-state Markov-chain theorem, since a reversible measure is invariant and the invariant measure of an irreducible recurrent chain is unique up to scale. Alternatively derive positive recurrence directly from the expected return formula. The signed chain is periodic of period two.

If there is a first extremal index i≥1 with a_i=0, then both displacements remain in [−i,i], so no meeting for d>i. If the first extremal index has a_i=1, both can reach their wrong-way positions −i,+i at time i with positive probability, following all outward steps. No prior meeting occurs on this event. From those states each remains in its own outward half-line forever (cannot cross the edge between radii i and i−1), so cannot rendezvous. This covers even strategies with inaccessible later extremal values.

When all a_i are strict and the signed displacement chain is transient, P_0(first positive-time return to 0 never occurs)>0 by irreducibility and transience. Reflection gives the same positive probability conditional on either sign of the first step. Taking the two independent displacements to have opposite wrong signs and never return to 0 gives an event of positive probability on which X_t<0<Y_t for all positive times. T_d=∞ there, for any d.

## 3. Null recurrence: the essential nonintegrable collision obstruction

Let P denote the signed one-step transition matrix. Assume all probabilities strict and P is null recurrent. On the odd sites O=2Z+1, the two-step matrix Q=P²|_O is an irreducible recurrent birth-death chain with possible holding, jumps of size at most two, strictly positive nearest odd-site transitions, symmetric under reflection about zero and reversible with the restriction of π.

We first show the mean of the unshifted collision time of independent copies of P begun at −1,+1 is infinite:

H=inf{t≥0:U_t=V_t},   U_0=−1,V_0=1.

After the actual first collision, change the joint construction to use the same random moves for both chains. The one-coordinate marginals at every time are unchanged; the pre-collision joint law is independent, so H has precisely its original distribution. The coupling inequality yields for every n≥0,

P(H>2n) ≥ TV(Q^n(−1,·),Q^n(1,·))=:D_n.

This argument does NOT replace H by collision sampled only at even times. Collisions at odd steps are included in the coupling. It also needs no determinant formula and makes no assumption about whether H is a.s. finite.

For 0<z<1 write the Abel resolvent
R_z(i,j)=Σ_{n≥0} z^n Q^n(i,j),
and F_z=E_{−1}[z^{σ_1}], where σ_1 is the hitting time of odd site 1 by Q. All resolvent entries finite for z<1. Since Q cannot pass from −1 to any j≥1 without hitting 1, the strong Markov property gives

R_z(−1,j)=F_z R_z(1,j), j∈O∩[1,∞).
h_z(j):=R_z(1,j)−R_z(−1,j)=(1−F_z)R_z(1,j)≥0.    (3)

By reflection, E_1 z^{σ_{−1}}=F_z and R_z(−1,−1)=R_z(1,1). Define G_z^kill(1,1)=E_1 Σ_{0≤n<σ_{−1}}z^n 1_{Q_n=1}. Decomposing R_z(1,1) at σ_{−1}, then using (3), gives

G_z^kill(1,1)=(1−F_z²)R_z(1,1),
h_z(1)=G_z^kill(1,1)/(1+F_z).    (4)

The killed Green function is at least one by the initial visit and at most 1/Q(1,−1) by the geometric bound from the immediate chance to hit −1 after each visit to 1. In particular it has a strictly positive finite increasing limit. Recurrence gives F_z→1. For every fixed j≥1, reversibility and strong Markov at 1 from j give

R_z(1,j)=π(j)/π(1) R_z(j,1)
        =π(j)/π(1) E_j[z^{σ_1}] R_z(1,1).

Therefore h_z(j)→G_1^kill(1,1) π(j)/(2π(1)), a positive constant multiple of π(j). The positive odd half-line has infinite π mass: by invariance and parity, Σ_even π=Σ_odd π (including infinity, since no one-step holds); total mass infinite in the null recurrent case; reflection splits odd sites into equal positive/negative masses. Fatou for nonnegative h_z(j) proves

liminf_{z↑1} Σ_{j≥1, j odd} h_z(j)=∞.

On the other hand, for every z<1 this sum is
Σ_{n≥0} z^n [Q^n(1,O_+)−Q^n(−1,O_+)] ≤ Σ_{n≥0} z^n D_n
(the interchange is absolutely convergent, even if individual differences have mixed signs). It follows that ΣD_n=∞ and hence EH=∞.

Now take actual rendezvous from 0,0. The first wrong-way simultaneous move to (−1,+1) has probability 1/4 regardless of d. Thereafter the difference begins at −2 and changes in {−2,0,2}; before ever attaining +2d it must pass through zero. The remaining rendezvous time thus dominates H on this event. Independence and the Markov property prove E T_d=∞ for each d≥1 whenever the one-agent chain is null recurrent.

## 4. Positive recurrence: sharp lower bound and dyadic obstruction

Assume Σw_k<∞. Reflect one walker to its radius R_t=|X_t|, a birth-death chain on N_0 with R_0=0, deterministic move 0→1 and the same up probabilities at positive radii. Reversible mass ν(0)=π(0), ν(i)=2π(i) for i≥1, edge conductance C_k=2w_k (also at 0, since π(0)=2w_0). Define τ_d=inf{t:R_t=d}. This is the hitting time of the absorbing endpoint on the finite state set {0,...,d}, hence all its moments finite. First-step equations give exactly

M_d:=E_0 τ_d=Σ_{k=0}^{d−1} (Σ_{i=0}^k ν(i))/C_k.

For completeness, with t_i=E_i τ_d (t_d=0), multiply the first-step equation by ν(i) and write it in divergence form C_i(t_i−t_{i+1})−C_{i−1}(t_{i−1}−t_i)=ν(i); at i=0 omit the second term. Summation in i and then k proves the expression. Thus M_d≥(ν(0)/2)Σ_{k<d}1/w_k.

The first-hit mean from any i<d is at most M_d, because a path from 0 to d must visit i and by strong Markov M_d=E_0 τ_i+E_i τ_d. In discrete time,
E_0 τ_d²=E_0 Σ_{s=0}^{τ_d−1}(2(τ_d−s)−1) ≤2 M_d E_0 τ_d=2 M_d²,
where condition on the history through s and use E_{R_s} τ_d≤M_d on τ_d>s. Therefore Paley–Zygmund gives P(τ_d≥M_d/2)≥1/8. No moment claim about a full infinite excursion is used. The two radial walks have independent first hits τ_d^(1),τ_d^(2). On rendezvous, |X|+|Y|≥2d, so at least one walker has already hit radius d. Consequently

E T_d≥E min(τ_d^(1),τ_d^(2))≥(M_d/2)(1/8)^2=M_d/128.

This proves the lower half of (1). Cauchy–Schwarz on k=ceil(d/2),...,d−1 (length floor(d/2)) gives

Σ_{k<d}1/w_k ≥ floor(d/2)^2 / Σ_{k=ceil(d/2)}^{d−1}w_k.

Since conductances are summable the ratio E T_d/d² tends to infinity. In particular at d=2^j, the intervals k=2^{j−1},...,2^j−1 are disjoint, so

Σ_{j≥1} 2^{2j}/E T_{2^j} ≤ C_0 Σ_{k≥1}w_k<∞.    (5)

If E T_d≤C_1 d²g(d) for all large d, (5) implies (2), even without monotonicity of g. Together with Sections 2–3 this proves the obstruction for every admissible strategy, not just a chosen inward-drift family.

## 5. Positive recurrence: finite expectation and explicit matching upper bound

Use the unstopped pair chain on the equal-parity class {(x,y):x−y even}, transition matrix P⊗P restricted to this class. Every allowed synchronous edge with coordinate increments ±1 has positive probability. The class is connected: after the integer coordinate transformation ((x+y)/2,(x−y)/2), its edges are exactly the horizontal/vertical nearest-neighbor edges on Z². Its reversible measure is Π(x,y)=π(x)π(y), with total mass ≤M². It is therefore irreducible positive recurrent, in particular hits any fixed state in finite expected time from each fixed state. More quantitatively use the same finite-total-conductance commute/resistance inequality as source Lemma 9, applied to this actual communicating class (or wire finite exhaustion and pass monotonically in the stopped Green formula). For any fixed endpoints u,v and path joining them,

E_u τ_v≤(ΣΠ) R_eff(u,v) ≤ M² Σ_{edges e in path}1/C(e),

where C(e)=Π(u)P⊗P(u,v) is the symmetric edge conductance. The one-sided inequality is all that is needed. This is source's own electrical prior; we do not claim a new commute-time formula. The source's Theorem 3 pp. 23–24 uses the same path below for its particular polynomial invariant measure.

Indeed take
(0,0),(1,−1),(2,0),(3,−1),...,(2d−1,−1).
The endpoint has difference 2d; each step alternates the second coordinate between 0 and −1 while increasing the first by one. Exact pair conductance factorizes:

C(e_k)= [π(k)P(k,k+1)] [π(y_k)P(y_k,y_{k+1})]=w_k w_0,   k=0,...,2d−2.

Thus E T_d≤M²/w_0 Σ_{k=0}^{2d−2}1/w_k. No ellipticity bound on the a_i is needed. This proves (1) and all-finite-expectation equivalence. Note the one-agent transient/non-positive-recurrent converse in Sections 2–3 is not supplied by this electrical upper bound.

For sufficiency in Theorem B, suppose g positive nondecreasing and (2) holds. Standard dyadic grouping gives equivalence with Σ_{n≥1}1/[n g(n)]<∞: each group 2^j,...,2^{j+1}−1 has sum bounded above by 1/g(2^j), and below by 1/[2g(2^{j+1})]. Prescribe edge weights for all k≥0 by

w_k=1/{(k+1) g(ceil((k+1)/2))}.

The index is at least one; the sequence is positive and summable by pairing k+1=2n−1,2n, since their sum is at most 2/[n g(n)]. Define the symmetric displacement chain via a_i=w_i/(w_{i−1}+w_i), i≥1, with unbiased sign at the origin. All probabilities are strict and the chain is positive recurrent. This is a single strategy depending on g only, not d. For all k≤2d−2, ceil((k+1)/2)≤d, thus

Σ_{k=0}^{2d−2}1/w_k ≤g(d) Σ_{r=1}^{2d−1}r = d(2d−1)g(d).

The previous pair-path estimate yields E T_d≤2M²/w_0 d²g(d). No smoothness or comparison of g(d) and g(2d) was used, so abrupt jumps in the overhead do not cause a gap. Necessity already proved by (5), completing the exact classification.

## 6. Provenance, priority, and publication cautions

The source is recent and its full current arXiv v2 §5 explicitly leaves universal quadratic expectation open. Exact location above. The known-distance lower and upper and polynomial-overhead construction, electrical network approach, product-chain and alternating path are the authors' prior, explicitly credited. The source's Lemmas 13–15 already prove a second-moment estimate for finite reflected chains by geometric-excursion analysis; our elementary residual argument is an alternate justification for the exact exit time needed here, not a new general hitting-time result.

Classical relevant literature: Samuel Karlin and James McGregor, *Coincidence properties of birth and death processes*, Pacific J. Math. 9 (1959), 1109–1140, https://msp.org/pjm/1959/9-4/pjm-v9-n4-p12-p.pdf, studies meeting of continuous-time independent birth-death chains on the nonnegative integers via determinant kernels and recurrence criteria. David J. Aldous, *Meeting times for independent Markov chains*, Stochastic Process. Appl. 38 (1991), 185–193, DOI 10.1016/0304-4149(91)90090-Y, addresses finite reversible chain upper bounds. These are classical background to the collision argument; no claim of first consideration of such questions. Our argument explicitly handles the signed, synchronous periodic chain of the source, and derives the exact universal norm-envelope threshold, not a general claim about every birth-death collision model.

Current priority gate (28 Dec 2026): source abstract and current full PDF direct, publisher December ISAAC page direct; Georgiou research page https://www.torontomu.ca/konstantinos-georgiou/research/ lists the original conference and arXiv versions. GitHub blakestone-x/math default-branch content search exact arXiv ID 2609.13632 and exact title gave zero. Direct find of current https://projectdiderot.com/ homepage for ID and rendezvous, and https://lefttosolve.com/ for rendezvous, gave no hit; indexed exact title/ID searches across WRS, AIProofWatch, Hexagon, TrueTuring, certXiv, GitHub, Zenodo and general arXiv gave the source and classical background only. This is provisional and not a comprehensive guarantee; verify live registry coverage again at release. No external submission/contact or claim of human acceptance.

Audit focal points: null recurrence does not itself imply infinite mean for arbitrary chain collisions, hence the explicit odd-parity resolvent construction is indispensable. In particular do not silently replace actual collision by its even-time sampling. Distinguish source strategy from history-dependent or randomized mixtures of entire fixed strategies (not the source's fixed distance-only transition rule). Verify g monotonicity only used for sufficiency and condensation. The result settles only the first §5 unknown-distance quadratic question, with a stronger complete overhead classification. It does not settle known-distance optimal constant, finite-support optimality or full-memory rendezvous. All statements refer to expectation, not a.s. scaling.
