# Exact critical-window rare conditional mean return and duration-biased environment

Independent internal mathematical audits passed. Same-program companion, no extra named solve or external priority claim. Uses exact root-deletion and susceptibility companion [the preceding proof](ER-Critical-Mean.md). This proves a law of the graph-conditioned mean R=E[τ|G], crucially not the actual first-return time τ. At a randomly chosen time, the sampled graph's law is duration-biased by R, so this variable has an immediate self-switching interpretation.

Source Iacobelli–Ost–Takahashi arXiv2310.12355v2, Eq8 Kac and renewal reward occupation, qualitative critical λ=1 o(n) only; source Theorem2 coefficient corrected in prior parent note. Structural prior Janson–Spencer arXiv:math/0505529 Thms3.1,4.1, Lemma5.1 and Aldous 1997 supply all component sizes/surplus limits and moments. No claim first critical random graph point process. Exact source/direct return/susceptibility searches on prior companion found no overlapping rare conditional-mean law; priority provisional.

## Theorem

Let \(p_n=n^{-1}+t_n n^{-4/3}\), \(t_n\to t\in\mathbb R\), and R_n be quenched expected first return to fixed root 1 in G(n,p_n) (R_n=1 if isolated). Define \(Y_n=R_n/n^{2/3}\), \(a_d=e^{-1}/d!\), and Janson–Spencer intensity
\[
 \Lambda_t(x)=(2\pi)^{-1/2}x^{-5/2}\Psi(x^{3/2})
 e^{-x^3/6+tx^2/2-t^2x/2},\quad x>0,
\]
where Ψ Brownian excursion area mgf. Then the annealed scaled measures converge vaguely on (0,∞):
\[
 n^{1/3}\operatorname{Law}(Y_n)\ \overset{v}{\longrightarrow}\
 \mathcal N_t,\qquad
 \int\varphi\,d\mathcal N_t =
 \sum_{d=1}^\infty a_d d\int_0^\infty x\Lambda_t(x)\varphi(2x/d)dx.
\tag{1}
\]
Equivalently the density is \(\sum_{d\ge1} a_d (d^3 y/4)\Lambda_t(dy/2)\) at y>0. Here Λ_t(dy/2) means evaluation at the numerical argument d·y/2, not a differential measure. The limit has finite first moment
\[
 A_t:=\int y\,\mathcal N_t(dy)=2(1-e^{-1})\mathcal S(t),
 \quad \mathcal S(t)=\int x^2\Lambda_t(x)dx>0.
\tag{2}
\]
The root-degree d in the limiting measure has explicit joint measure \(a_d d\int x\Lambda_t(x)\delta_{2x/d}\,dx\) for each d≥1.

Moreover for a typical time in the self-switching process at this critical parameter, the marginal distribution of Y of its current sampled graph tends weakly, as time first ∞ then n→∞, to
\[
 \frac{y\mathcal N_t(dy)}{A_t}.
\tag{3}
\]
Its joint law with degree is especially simple: choose d with conditional Poi(1) given d≥1, independently choose x with density \(x^2\Lambda_t(x)/\mathcal S(t)\), then set Y=2x/d. For a compactly supported critical-window parameter prior ν, the joint typical-time parameter/graph law analogously first chooses t from \(\mathcal S(t)\nu(dt)/\int\mathcal S\,d\nu\) then the preceding conditional law. This latter statement concerns the graph and degree of the root used for the ongoing excursion (not current walker location or age), and no assertion about actual duration τ under time bias.

## Proof

Let N=n−1 and H=G(N,p_n) by removing root. Root degree D is independent Bin(N,p_n) and conditional D=d uniform distinct d neighbors in H. As in the preceding exact identity, write H components m_j vertices, e_j edges and I_j indicators of at least one sampled neighbor in component j. On d≥1,
\[
 R_n=2+(2/d)\sum e_j I_j,
\]
and on d=0 R_n=1. For each d≥1, \(P(I_j=1\mid H,D=d)/d\le m_j/N\). Consequently
\[
 E[R_n\mid D=d]\le2+(2/N)E\sum e_jm_j=O(n^{1/3})
\tag{5}
\]
uniform all d≥1, by preceding exact edge-union formula and χ_N=O(n^{1/3}). This upper controls large d contributions.

Fix d≥1 and φ compactly supported Lipschitz on (0,∞), extended by zero at0. For δ>0 define macro components \(m_j>\delta N^{2/3}\), and replace Y_n by \(Y_n^\delta=(2/(d n^{2/3}))\sum_{\mathrm{macro}}e_j I_j\), dropping also 2/n^{2/3}. The resulting scaled expectation discrepancy is bounded by
\[
 n^{1/3} E|\varphi(Y_n)-\varphi(Y_n^\delta)|\le
 C n^{-1/3}\left(1+N^{-1}E\sum_{m_j\le\delta N^{2/3}} e_jm_j\right)
 \le C(\sqrt\delta+\delta+o(1)).
\tag{6}
\]
For the last step use the same exact edge-union argument even with size cutoff: for a candidate edge uv, the union of its endpoint components is invariant under adding or removing just this edge, and \((|C(u)|+|C(v)|)1_{\{|C(u)\cup C(v)|\le L\}}\le |C(u)|1_{\{|C(u)|\le L\}}+|C(v)|1_{\{|C(v)|\le L\}}\). Thus
\[
 N^{-1}E\sum_{m_j\le L}e_jm_j\le (N-1)p_n E[M_N1_{\{M_N\le L\}}],
\]
with M_N uniform-root component size in H. Preceding companion proved the latter ≤C(√δ+δ)N^{1/3} by near-critical GW Dwass tail domination. No assumption of tree structure for small components.

Let \(U=\sum_{\mathrm{macro}}m_j\). For fixed δ, Janson–Spencer Lemma5.1 yields E U²=O(N^{4/3}); for varying t_n→t this bound extends by monotonicity of U under edge additions to fixed upper parameter. Conditional on H, probability that two or more of the d neighbor draws are in macro vertices ≤choose(d,2)U²/[N(N−1)]. Thus the probability is O_d(n^-2/3), negligible on scaling n^1/3. In the event of exactly one macro draw, the only hit macro component contributes its e_j. The expected number of draws in macro j is dm_j/N; replacing the one-hit-event probabilities by these means produces total error≤d P(two or more macro draws), because each draw contributes at most bounded ||φ|| and errors occur only when more than one draw is macro. Hence
\[
 n^{1/3}E[\varphi(Y_n^\delta)\mid D=d]
 =
 d\,\frac{n^{1/3}}N E\sum_{m_j>\delta N^{2/3}}m_j \varphi(2e_j/(d n^{2/3}))+o(1).
\tag{7}
\]

For fixed t and fixed δ, apply Janson–Spencer Thm3.1 marked point process (surplus label ℓ=e−m+1) and unmarked limit. On δ≤scaled size≤B, the number of macro components and maximum surplus labels are tight: the limiting marked process has finite number of points in that interval and finite integer labels almost surely. Thus replacing e_j by m_j changes the uniformly bounded Lipschitz summands times m_j/N^{2/3} by o_P(1) in their sum; the sum is bounded by 2||φ|| times total scaled macro mass and this mass is UI via Lemma5.1. Large size >B is handled by bounded second moment of total scaled macro mass: contribution in expectation≤C E[U/N^{2/3};U/N^{2/3}>B]→0 uniformly. Therefore (7) tends to
\[
 d\int_\delta^\infty x\Lambda_t(x)\varphi(2x/d)dx.
\tag{8}
\]

For clarity, the same marked limit holds for t_n→t. One can use the standard critical random graph process convergence in augmented multiplicative coalescent to handle triangular parameters, or avoid requiring such joint theorem as follows. Couple H at parameters t−η,t_n,t+η by nested edge uniforms. Total macro mass has uniform moments as above. Any component of size≥δ at lower time is included into one at upper time. The ranked mass vectors at fixed t±η converge in law to the Aldous sequence whose L² norm-square expectation \(\mathcal S(t±η)\) is continuous by the explicit intensity formula. Write \(S_2^\pm=N^{-4/3}\sum m_j^\pm{}^2\). They are monotone along coupling, and \(E(S_2^+-S_2^-)\to \mathcal S(t+\eta)-\mathcal S(t-\eta)\to0\). Merging two components of scaled size≥δ raises S₂ by at least 2δ²; growing a component initially size≥δ by ε raises it by≥2δε. Any component of upper-time size≥2δ formed solely from lower-time parts all <δ increases S₂ by ≥2δ² (since their square sum≤δ times total size). Hence small difference S₂^+−S₂^- forces one-to-one matching of macroscopic components between the fixed endpoints and all intermediate times, up to growth o(1) after η↓0. More precisely, when the S₂ difference <2δ², components with size ≥2δ above must contain a unique component of size≥δ below; distinct such components correspond to distinct lower parts, and any above/lower pair with lower size≥δ has mass increase ≤(S₂^+−S₂^-)/(2δ) by contribution of its merged parts larger than zero: if small parts sum b, their square sum≤b², so increase≥2δ b. Boundaries at a chosen cutoff can instead use a continuous cutoff equal zero below δ and one above 2δ, and eventually δ↓0; no discontinuous matching requirement. Surplus e−m+1 is nondecreasing under graph component inclusion (merging with at least one new edge adds the surplus of each component, and additional edges only increase). Thus on matched macro components, intermediate surplus ≤ upper surplus, whose maximum in fixed macro window is tight by marked limit at t+η and whose very large sizes are excluded with uniform small probability by large mass moments. This proves the requisite e_j−m_j=o_P(N^{2/3}) and convergence for continuous cutoff macro test to (8) with cutoff, as η↓0, since matching plus uniform mass moment controls summed continuous bounded tests. Alternatively use this comparison for total summed continuous compactly supported xφ(2x/d), which vanishes for all small x, and discard size>large B by UI. The explicit Λ_t integral depends continuously on t by cubic tail and small-x bounds; fixed endpoints therefore squeeze the limiting expectation through the matching argument. No path regularity of the marked graph process needed.

Now let δ↓0 and use (6), noting xφ(2x/d) vanishes near0 at fixed d. This proves conditional limit at every fixed d. For d large, |φ(y)|≤Lip(φ)y and (5) gives \(n^{1/3}E[|\varphi(Y_n)|;D>K]\le C P(D>K)\) bounded uniformly by a tail tending zero as K→∞ (D binomial bounded mean, in fact exponential tails). For d=0 contribution zero eventually since compact support away0. Average over D→Poi(1), giving (1). Same proof with a bounded indicator of d gives joint vague limit. The sum in (1) defines locally finite measure: if φ supported y≥ε, then |φ(2x/d)|≤2||φ|| x/(d ε), so sum≤C∫x²Λ. Smooth compact tests determine vague convergence; arbitrary continuous compact tests can be uniformly approximated by Lipschitz ones with support in common compact away0, whose scaled probability is bounded using (5) and Markov. Identity (2) follows by Tonelli. Note \(\int x^2\Lambda_t\) known finite by preceding susceptibility companion.

Finally (3): renewal reward law for a bounded test F on sampled environment gives time-first expectation \(E[\tau F(G)]/E\tau=E[R_n F(G)]/E R_n\), since graph and root-degree fixed during one excursion and F depends only on them. Therefore current graph's Y marginal is normalized measure \(y\, n^{1/3}P(Y_n\in dy)/[n^{1/3}EY_n]\). The numerator converges vaguely to y N_t and by preceding critical susceptibility asymptotics denominator→A_t, its total mass. Vague convergence with matching finite total mass and positive limit mass implies weak convergence of the normalized probability measures on (0,∞), hence no escaping mass at0 or infinity. Joint degree distribution follows from same arguments and (5); first moment of joint limit at d equals \(2a_d \mathcal S(t)\), so conditional Poi1≥1. Transforming the mean bias under y=2x/d leaves density x²Λ proportional, independent of d. For t prior compact, apply pointwise convergence of bounded graph tests continuous in Y (and fixed t), uniform bound on n^-1/3 E R_n from susceptibility companion, and dominated convergence with respect to prior. For joint weak convergence tests depending continuously on (t,Y,d), each fixed t works; t marginal remains tight by compact support. This proves stated time-biased law.

No external novelty or accepted erratum claims.
