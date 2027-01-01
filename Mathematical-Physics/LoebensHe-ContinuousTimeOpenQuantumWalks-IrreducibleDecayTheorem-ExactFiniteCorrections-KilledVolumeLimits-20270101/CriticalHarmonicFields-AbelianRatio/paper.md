# Critical harmonic fields and an Abelian ratio theorem for irreducible continuous-time open quantum walks

Blake Stone — 1 January 2027

## Abstract

We characterize the common logarithmic decay parameter of an irreducible bounded continuous-time open quantum walk on countably many finite-dimensional fibres by an attained Collatz–Wielandt formula over arbitrary strictly positive sitewise matrix fields. Global boundedness of the fields is not required. Generator inequalities are equivalent to extended semigroup inequalities; this distinction matters for infinite-volume Doob transforms. Critical recurrence is equivalent to uniqueness, up to positive scalar multiplication, of the right critical superharmonic field. In the recurrent case both left and right fields are harmonic for the extended semigroup, their Doob transforms are conservative, and the tilted resolvent blocks, divided by a common diverging scalar, have a rank-one Abelian limit. These conclusions are the quantum matrix-field analogues of classical decay-parameter positive-matrix theory. They require neither a finite invariant trace nor a bounded inverse field. In transient regimes we give exact positive Green fields, and in locally finite outgoing graphs an actual critical generator-harmonic field, without asserting that the latter yields a conservative transform.

## 1. Scope and antecedents

The historical starting point is Newton Loebens [1], who asks in §4 whether the finite existence of the logarithmic decay parameter extends to infinite continuous-time open quantum walks. He [2] disproves the unrestricted extension; his position graph is strongly connected but not irreducible on the full local positive-operator spaces. Our companion [3] proves the common logarithmic parameter and finite killed-volume recovery under genuine operator irreducibility, and gives exact limitations on the finite statements of [1]. We now study the critical positive fields for that setting.

Classical positive-matrix and countable Markov-chain theory of convergence parameters, excessive functions, and recurrence-normalized ratios is an antecedent, as are quantum recurrence theory and Doob transformations. In particular, Fagnola and Rebolledo [4], actual published pp. 293–297, establish the potential/excessive-operator connection and characterize transient irreducible quantum Markov semigroups through nontrivial superharmonic operators of a von Neumann algebra. Their bounded-operator inverse argument is closely related to our uniqueness step. Bardet, Bringuier, Pautrat and Pellegrini [5], Theorem 2.1 and Proposition 3.2, give operator irreducibility/positivity and unweighted recurrence comparisons. We credit these actual antecedents, not just generic quantum Markov theory. Our result concerns the *tilted* decay parameter, possibly positive and with no stationary finite trace, and arbitrary sitewise positive finite-dimensional matrix fields, possibly unbounded as global operators. It gives an attained generator Collatz–Wielandt formula, both field uniqueness and a common rank-one resolvent quotient at the critical tilt. We make no first-claim about bounded superharmonic operators or the general notion of a quantum Doob transform.

## 2. Setup and theorem

Let the nonempty site set V be countable, each internal space \(\mathcal H_i\) nonzero and finite-dimensional. On the direct sum of site trace-class spaces take the bounded conservative CTOQW generator
\[
(\mathcal L X)_j=G_jX_j+X_jG_j^*
+\sum_i R_i^jX_i(R_i^j)^*,
\qquad
G_i=-\mathrm i K_i-\frac12\sum_j(R_i^j)^*R_i^j ,
\tag{1}
\]
where \(K_i=K_i^*\), the Hamiltonian and total effect are bounded globally, and the block semigroup is \(T_{ji}(t)\). Self-jumps are allowed. Genuine irreducibility means that for every pair of sites \(i,j\), every nonzero \(X\succeq0\) at \(i\) and every nonzero \(Y\succeq0\) at \(j\), there exists \(t>0\) with
\[
\operatorname{Tr}(Y T_{ji}(t)X)>0.
\tag{2}
\]
Our previous theorem [3] supplies the common finite decay parameter
\[
\lambda=-\lim_{t\to\infty}t^{-1}\log \operatorname{Tr}(T_{ji}(t)\rho)\in[0,\infty)
\tag{3}
\]
for every \(i,j\) and density \(\rho\), and its recovery from decreasing killed-volume parameters. The inequality \(\lambda\ge0\) follows also directly from conservativity.

Here we use its elementary integrated bridge: for each \(i,j\) some \(b_{ji},L_{ji}>0\) satisfy
\[
B_{ji}(X):=\int_0^{L_{ji}}T_{ji}(t)X\,dt
\succeq b_{ji}\operatorname{Tr}(X) I_j.
\tag{4}
\]
Indeed, integrate until the continuous nonnegative scalar pairing is positive for every normalized positive \(X,Y\). An increasing family of such positive-open sets covers the compact product of the density spaces, so there is a finite common upper integration limit; the scalar pairing then has positive minimum on that compact set. The bilinear trace inequality is exactly (4). Its adjoint satisfies \(B_{ji}^*(Y)\succeq b_{ji}\operatorname{Tr}(Y)I_i\). Multiplying its integrand by \(e^{\eta t}\) preserves these inequalities with constants uniform when \(\eta\) ranges over a fixed compact interval.

A right field H is a family of finite positive-definite matrices \(H_i\); no bound on \(\sup_i\|H_i\|\) or on their inverses is imposed. Its extended dual semigroup action is
\[
(T_t^\dagger H)_i=\sum_j T_{ji}(t)^*(H_j).
\tag{5}
\]
The sum is understood monotonically in the positive cone. An inequality by a finite matrix asserts in particular that the sum converges to a finite matrix. A left field M is similarly positive-definite and has extended forward action \((T_tM)_j=\sum_iT_{ji}(t)M_i\). Both actions obey the semigroup identity on nonnegative fields in the extended sense, by the positive block composition and Tonelli on scalar pairings. All uses below with finite upper bounds involve ordinary finite matrices. Fix a reference site \(r\).

For real \(\eta\), call H right \(\eta\)-superharmonic if \(e^{\eta t}T_t^\dagger H\preceq H\) at every site and \(t\ge0\); define left \(\eta\)-superharmonic analogously and harmonic to mean equality. On right fields the formal generator inequality means
\[
G_i^*H_i+H_iG_i+\sum_j(R_i^j)^*H_jR_i^j+\eta H_i\preceq0,
\tag{6}
\]
with the positive jump sum finite at every site.

Write \(P_t=e^{\lambda t}T_t\). The word *critical recurrent* means
\[
\int_0^\infty e^{\lambda t}\operatorname{Tr}(T_{ji}(t)\rho)\,dt=\infty.
\tag{7}
\]
It is enough that this hold for one pair and one density; otherwise the walk is critical transient. The proof below establishes the common dichotomy even when pairing with any nonzero effect at the destination.

**Theorem.** Under (1)–(2):

(a) Right \(\eta\)-superharmonicity is equivalent to (6). The following maximum is attained:
\[
\boxed{\lambda=\max\{\eta\in\mathbb R:
\text{there exists a positive-definite site field satisfying (6)}\}.}
\tag{8}
\]
Positive left and right critical superharmonic fields always exist. For every \(\eta<\lambda\) and every nonzero single-site positive source or effect, the corresponding resolvent column or row is a strictly positive finite field. The same holds at \(\eta=\lambda\) if critical transient.

(b) In the critical recurrent case every positive critical superharmonic field, right or left, is harmonic for the extended semigroup, and on each side there is only one such ray. Conversely, if critical transient there are at least two different right critical superharmonic rays.

(c) Every positive critical right superharmonic field H gives a trace-nonincreasing completely positive semigroup
\[
\widetilde T_{ji}(t)X=e^{\lambda t}H_j^{1/2}T_{ji}(t)
(H_i^{-1/2}XH_i^{-1/2})H_j^{1/2}.
\tag{9}
\]
It is conservative exactly when H is semigroup harmonic; in particular it is conservative at critical recurrence. Its local logarithmic parameter is zero and its critical occupation behaviour is the original tilted one. No global bound on its generator is asserted. When the outgoing graph is locally finite there exists a strictly positive H satisfying the *equality* in (6) at \(\eta=\lambda\), whether recurrent or transient. This generator identity alone is not asserted to give conservativity.

(d) In the recurrent case normalize the respective unique critical fields by \(\operatorname{Tr}H_r=\operatorname{Tr}M_r=1\). Define
\[
\mathscr G_{ji}(\eta)=\int_0^\infty e^{\eta t}T_{ji}(t)\,dt,\qquad
A(\eta)=\operatorname{Tr}(\mathscr G_{rr}(\eta)I_r).
\]
Then \(A(\eta)\uparrow\infty\) as \(\eta\uparrow\lambda\), and for every fixed pair \(i,j\),
\[
\boxed{\frac{\mathscr G_{ji}(\eta)}{A(\eta)}
\longrightarrow [X\longmapsto \operatorname{Tr}(H_iX)M_j]}
\tag{10}
\]
in finite-dimensional operator norm. This is an Abelian ratio theorem, not a pointwise-in-time ratio limit or an assertion of a finite invariant density.

## 3. Extended positive fields, generator inequalities and Green fields

For finite \(F\subset V\) let \(T^F\) denote the dynamics killed upon leaving \(F\), retaining the original \(G_i\) at its vertices and only jumps between vertices of \(F\). Its positive Dyson expansion is the finite-volume restriction of that of \(T\); as \(F\uparrow V\) the block maps increase in completely positive order and converge to the original block maps. For clarity, the no-jump evolution is the conjugation by \(e^{tG_i}\); the jump part in (1) is a bounded positive map on trace class by the total-effect bound. The Dyson expansion is thus norm-convergent for the full dynamics and consists of positive path integrals. Every finite path is eventually admitted, and the positive convergence holds after any fixed positive block pairing.

If (6) holds, its restriction to \(F\) with the partial jump sum still holds. Finite-dimensional differentiation gives
\[
e^{\eta t}(T_t^F)^\dagger H|_F-H|_F
=\int_0^t e^{\eta s}(T_s^F)^\dagger
(\mathcal L_F^\dagger+\eta)H|_F\,ds\preceq0.
\]
Increasing \(F\) and using monotone sums gives the global semigroup inequality. Conversely that inequality bounds each killed-volume expression, so its right derivative at zero implies (6) with the finite partial jump sum. Exhaustion shows the partial sums are bounded above by the finite matrix \(-G_i^*H_i-H_iG_i-\eta H_i\); hence they converge and satisfy (6). This proves the claimed equivalence, including finiteness of the sums.

For fixed source \(o\) and nonzero \(Y\succeq0\), the right Green field is \(H_i^\eta=\mathscr G_{oi}(\eta)^*Y\). By (3), it is finite at every site for \(\eta<\lambda\): a finite positive trace bound on the columns, tested at \(I_i\), suffices in finite dimension. It is strictly positive by (4). For every \(s\ge0\), by positive Tonelli and the block semigroup property,
\[
e^{\eta s}(T_s^\dagger H^\eta)_i
=H_i^\eta-\int_0^s e^{\eta u}T_{oi}(u)^*Y\,du .
\tag{11}
\]
Likewise for a nonzero positive \(X\) at source \(o\), the forward field \(M_j^\eta=\mathscr G_{jo}(\eta)X\) is finite strictly positive and
\[
e^{\eta s}(T_s M^\eta)_j
=M_j^\eta-\int_0^s e^{\eta u}T_{jo}(u)X\,du .
\tag{12}
\]

Here is the precise comparison used at the endpoint. For every fixed \(\eta\), let \(Q_t=e^{\eta t}T_t\), not necessarily trace-nonincreasing. For any sites \(i,j,k,l\) and nonzero positive \(X\) at \(i\), \(Y\) at \(j\), (4) for the \(Q\)-blocks and composition imply, for suitable finite \(L_1,L_2,c>0\),
\[
\int_0^{L_1}\int_0^{L_2}
\operatorname{Tr}(Y Q_{ji}(s+t+u)X)\,du\,ds
\ge c\, \operatorname{Tr}(Q_{lk}(t)I_k).
\tag{13}
\]
Indeed the middle block goes \(k\to l\), the first integrated block \(i\to k\) dominates a positive multiple of \(I_k\), and the last integrated adjoint block \(j\to l\) acting on \(Y\) dominates a positive multiple of \(I_l\). Integrate \(t\ge0\); the left side is at most \(L_1L_2\int_0^\infty \operatorname{Tr}(YQ_{ji}(v)X)\,dv\). Source and destination are arbitrary; this proves the common finite/infinite dichotomy with every nonzero positive effect. At critical transience the Green constructions (11)–(12) are therefore still finite, and the same identities hold.

For later use there is also the exact local Green equation
\[
(\mathcal L^\dagger+\eta)H^\eta=-\delta_oY
\tag{14}
\]
for the strictly subcritical or critical-transient Green field (11). We prove it without differentiating an unbounded field by an unjustified global generator exchange. No-jump paths show
\[
\operatorname{Tr}(T_{ii}(t)I_i)\ge
\|e^{tG_i}\|_{\mathrm{HS}}^2\ge e^{2s(G_i)t},
\]
where \(s(G_i)=\max\Re\operatorname{spec}G_i\). By (3), \(\lambda+2s(G_i)\le0\), and in critical transience equality is impossible because its tilted integral would diverge. Thus \(\eta+2s(G_i)<0\) in all the cases under discussion. Split the positive Dyson expansion according to the first jump from \(i\); the integrated no-jump part has source \(\delta_{io}Y\), and Tonelli yields
\[
H_i^\eta=\int_0^\infty e^{\eta v}e^{vG_i^*}
\left[\delta_{io}Y+\sum_j(R_i^j)^*H_j^\eta R_i^j\right]
e^{vG_i}\,dv .
\tag{15}
\]
The jump sum is finite by the generator-superharmonic equivalence just proved and (11). The finite-matrix linear semigroup \(A\mapsto e^{\eta v}e^{vG_i^*}Ae^{vG_i}\) has strictly negative spectral bound, so its integral is the inverse of minus its generator. Equation (15) is exactly (14).

## 4. The attained formula and harmonic fields

Suppose H is \(\eta\)-superharmonic. For a local density \(\rho\),
\[
e^{\eta t}\lambda_{\min}(H_j)\operatorname{Tr}(T_{ji}(t)\rho)
\le \operatorname{Tr}(H_i\rho).
\]
Taking logarithmic rates proves \(\eta\le\lambda\). The Green fields realize every \(\eta<\lambda\).

To take the endpoint, we need a local compactness argument, not any global compactness. Let \(\eta\in[\lambda-1,\lambda]\). If H is right \(\eta\)-superharmonic, then integrating its defining inequality over the bridge interval (4) gives
\[
H_i\succeq c_{ji}\operatorname{Tr}(H_j)I_i ,
\tag{16}
\]
where \(c_{ji}>0\) is independent of the field and \(\eta\) in this interval. For a left field M, the same reasoning gives \(M_j\succeq c_{ji}\operatorname{Tr}(M_i)I_j\). Normalize the trace at r to one. Applying the two oriented comparisons from and to r bounds each local norm above and its least eigenvalue below, uniformly. Exhaustion of the countable set and diagonal compactness along \(\eta_n\uparrow\lambda\) applied to (11)–(12) therefore give finite, strictly positive local limits H and M. For each fixed time and site, restrict the semigroup inequality first to a finite partial sum, pass to the limit, then increase that finite set. This proves the endpoint semigroup inequalities at every time (no simultaneity issue: the local convergence is independent of time). It gives the attained critical formula (8) and left-field existence.

If V is finite, conservativity and the common rates imply \(\lambda=0\): a strictly positive common rate would make every term of a finite sum of occupation probabilities tend to zero. Then \(H_i=I_i\) has generator equality. If V is infinite with locally finite outgoing graph, choose distinct source sites \(o_n\) escaping every finite set, take \(Y_n=I_{o_n}\) in (11) with \(\eta_n\uparrow\lambda\), and normalize the trace at r to one. The same compactness argument yields a critical superharmonic field H. Its exact Green equation (14), scaled by the same normalizer, has zero source at each fixed site for all sufficiently large n. Since each such site has finitely many outgoing neighbours, the finite sum in its local equation passes to the limit. This gives (6) as an equality everywhere. This argument does not require or imply that the corresponding critical transform is conservative in the transient case.

## 5. Recurrence eliminates every defect

Assume critical recurrence. Let \(P_t=e^{\lambda t}T_t\). Take any right critical superharmonic field H and any \(s>0\). The finite nonnegative field \(D=H-P_s^\dagger H\) is defined sitewise. Positive summation and the semigroup identity give
\[
\sum_{n=0}^N P_{ns}^\dagger D
=H-P_{(N+1)s}^\dagger H\preceq H .
\]
Applying \(P_v^\dagger\) for \(0\le v\le s\) preserves the inequality, with upper bound \(P_v^\dagger H\preceq H\). Integrate over \(v\) and increase N to obtain
\[
\int_0^\infty P_t^\dagger D\,dt\preceq s H .
\tag{17}
\]
All cancellations are between finite local matrices, and positive Tonelli justifies the exhaustion. If \(D_j\) is nonzero at a site, pair (17) at any fixed site \(i\) with a nonzero finite positive \(X\). Its left side is bounded below by \(\int_0^\infty\operatorname{Tr}(D_j P_{ji}(t)X)dt=\infty\) by (13). This is impossible. Thus \(D=0\); s was arbitrary, giving harmonicity. The identical argument for the extended forward positive action proves harmonicity of every left critical superharmonic field.

This defect argument in fact needs only a positive block semigroup on finite fibres with all nonzero local positive pairings having divergent integrals. It does not require a bounded generator or conservativity. We will apply it in this more general form to a conjugated semigroup below.

## 6. The Doob semigroup and uniqueness of the right ray

Formula (9) gives completely positive blocks. The semigroup identity follows by cancellation of adjacent \(H_k^{1/2}\) and \(H_k^{-1/2}\) in the positive block composition. The total trace from each positive source is bounded above by its initial trace by the right critical inequality. Summation extends the maps to a completely positive trace-nonincreasing semigroup on the direct sum of trace-class spaces (the same bound applies after finite ancilla tensoring). It is strongly continuous: for a single-site positive input, its original-site block tends to the input in trace norm by finite-dimensional continuity and the other blocks have total trace bounded by the difference between the initial and this original-site trace. Finite linear combinations of positives with finite support are dense; the contraction bound then gives strong continuity on all trace class. Exact trace conservation is equivalent to equality in the field inequality, by testing every site and positive input.

The killed finite-volume similarities in (9) have local no-jump operators and jumps
\[
\widetilde G_i=H_i^{1/2}G_iH_i^{-1/2}+\frac{\lambda}{2}I_i,\qquad
\widetilde R_i^j=H_j^{1/2}R_i^jH_i^{-1/2}.
\tag{18}
\]
Their positive Dyson paths increase to (9), so this is the minimal transformed evolution. In particular, the original boundedness hypotheses need not persist. Formula (6) gives the local balance inequality \(\widetilde G_i^*+\widetilde G_i+\sum_j(\widetilde R_i^j)^*\widetilde R_i^j\preceq0\); equality here is not substituted for the global trace-conservation condition. For every fixed pair, local strictly positive conjugations show that (9) has logarithmic rate zero. All local positive pairings are finite-integral or divergent together according to the original critical tilt (13); irreducibility is preserved as well by invertible local congruences.

In the recurrent case H is harmonic, so \(\widetilde T\) is conservative and its dual is unital. Let K be any other right critical superharmonic field. It too is harmonic. Then \(Z_i=H_i^{-1/2}K_iH_i^{-1/2}\) is a positive harmonic field for \(\widetilde T^\dagger\), as follows by direct substitution into (9). Set \(U_i=I_i+Z_i\succ I_i\). We justify use of the inverse even though U may be unbounded. Let \(U_i^{(m)}\) be obtained by clipping its eigenvalues above m, \(m\ge1\). This is a bounded positive invertible field, increasing to U. By the operator convexity of \(x\mapsto x^{-1}\) on positive invertible operators and the unital completely positive map \(\widetilde T_t^\dagger\),
\[
\widetilde T_t^\dagger[(U^{(m)})^{-1}]
\succeq [\widetilde T_t^\dagger U^{(m)}]^{-1}.
\tag{19}
\]
The inverse fields are uniformly bounded and decrease to \(U^{-1}\); on each local finite matrix the expectation of their positive difference tends to zero by bounded convergence in the positive block sum. The right side tends to \(U^{-1}\), since the other expectation increases to U by its harmonicity and is bounded below by I. Thus \(U^{-1}\) is subharmonic. The bounded nonnegative field \(I-U^{-1}\) is superharmonic. Multiplying by \(H_i^{1/2}\) on both sides of each local matrix transfers it to a finite nonnegative critical superharmonic field for the original semigroup. The defect argument (17) applies even to nonnegative, rather than strictly positive, fields; it shows equality. Consequently \(U^{-1}\) is also harmonic for \(\widetilde T^\dagger\).

For completeness, this dual harmonicity of a positive field and its inverse forces exact intertwiners. Fix site \(i\) and time t. Each CP block of \(\widetilde T\) admits a finite Kraus representation with operators \(A_{ji,\ell}:\mathcal H_i\to\mathcal H_j\). Unitality says \(\sum_{j,\ell}A_{ji,\ell}^*A_{ji,\ell}=I_i\). Harmonicity of U and \(U^{-1}\) says
\[
\sum_{j,\ell}A_{ji,\ell}^*U_jA_{ji,\ell}=U_i,\qquad
\sum_{j,\ell}A_{ji,\ell}^*U_j^{-1}A_{ji,\ell}=U_i^{-1}.
\]
Define
\[
C_{ji,\ell}=U_j^{1/2}A_{ji,\ell}U_i^{-1/2}
-U_j^{-1/2}A_{ji,\ell}U_i^{1/2}.
\]
Summing \(C_{ji,\ell}^*C_{ji,\ell}\) gives \(I_i+I_i-I_i-I_i=0\). Indeed the two square sums are the first two displayed identities conjugated by \(U_i^{-1/2}\), \(U_i^{1/2}\), and both cross sums equal I by unitality. Finite partial sums converge to these expressions; both cross terms converge by the positive square sums (or directly by the unital sum). Every term is nonnegative, hence every C is zero. Equivalently, \(U_j A_{ji,\ell}=A_{ji,\ell}U_i\).

Choose a nonzero eigenvector v of some \(U_i\) at eigenvalue u. At every time t all Kraus images of v at site j lie in the u-eigenspace of \(U_j\). If that eigenspace were proper, a rank-one positive effect on its orthogonal complement would have zero pairing with the evolution of \(|v\rangle\langle v|\) for every t, violating (2) for the transformed walk. Thus \(U_j=uI_j\) at every site. Consequently K is a positive multiple of H. This proves right uniqueness without a bound on the field, its inverse, or on the transformed generator.

Conversely in critical transience, V cannot be finite by the argument following (16) and finite irreducible bridge comparability: if \(\lambda=0\) and all occupation integrals were finite, their sum would contradict the integral of total trace one. For two different source sites \(o_1,o_2\) their finite positive critical right Green fields satisfy (14), with nonzero effects on the respective distinct sites. They cannot be proportional, since applying the same finite local expression (6) to two proportional fields would yield proportional sources. This gives at least two distinct rays and proves the recurrence characterization.

## 7. Left uniqueness and the Abelian limit

Let M be a positive left critical harmonic field supplied by the preceding arguments. Reverse the blocks by
\[
\mathcal R_{ij}(t)X=e^{\lambda t}
M_i^{1/2}T_{ji}(t)^*(M_j^{-1/2} X M_j^{-1/2})M_i^{1/2}.
\tag{20}
\]
This is a trace-preserving CP semigroup from input at j to output at i. In fact the trace bound/equality is the left harmonicity of M; taking adjoints reverses the order of the block compositions and the adjacent congruences cancel. Summation and continuity on finitely supported positive inputs give the strong trace-class extension just as for (9). Local positive pairings in (20) are local positive pairings of the original critically tilted semigroup with exchanged positive test matrices. Thus it is irreducible and recurrent in the sense needed in §5. If N is any other positive left critical superharmonic field, the field \(M_i^{-1/2}N_iM_i^{-1/2}\) is right superharmonic for the reversed semigroup, by substitution. The right uniqueness argument of §6 applies with H identically I, using only the conservative CP semigroup, local positive-pair recurrence and operator irreducibility; all of these have just been proved. Hence N is a positive multiple of M.

Normalize the two fields at r as in part (d). Recurrence gives \(A(\eta)\uparrow\infty\) by monotone convergence. For every fixed source or effect and \(\eta<\lambda\), normalize its positive Green field by its trace at r. By (16) each site is confined to a compact subset of the positive-definite cone uniform for \(\eta\) near \(\lambda\). Along any sequence \(\eta_n\uparrow\lambda\), diagonal subsequences converge to a critical superharmonic field by the same finite-partial-sum argument as in §4. By recurrence and uniqueness the limit must be H or M according to side. Thus the full limit of these normalized fields exists, independent of the sequence or source. Applying this to a forward column from \(I_r\) gives
\[
\mathscr G_{jr}(\eta)I_r/A(\eta)\ \longrightarrow\ M_j .
\tag{21}
\]
For every fixed nonzero \(Y\succeq0\) at j, the backward row has
\[
\frac{\mathscr G_{ji}(\eta)^*Y}
{\operatorname{Tr}(\mathscr G_{jr}(\eta)^*Y)}\ \longrightarrow H_i,
\qquad
\frac{\operatorname{Tr}(\mathscr G_{jr}(\eta)^*Y)}{A(\eta)}
\longrightarrow \operatorname{Tr}(M_jY)>0
\tag{22}
\]
by (21) and the trace adjoint identity. Combining the two limits gives the adjoint of (10) on every nonzero positive matrix Y. A finite basis of Hermitian matrices is spanned by positive matrices, so linearity and finite-dimensional norm equivalence give (10) in operator norm. This proves all parts of the theorem.

## 8. Checks and boundaries

In the one-dimensional-fibre classical case, (8) is the positive-function convergence-parameter inequality, (9) is the ordinary Doob transform and (10) is the recurrent positive-matrix Abelian ratio. This supplies a consistency check, not a new classical theorem.

For a finite irreducible conservative walk, the critical rate is zero. The normalized right field is \(H_i=I_i/\dim\mathcal H_r\); the left field is proportional to a positive stationary density, normalized by its trace at r. Recurrence follows from (13) and total trace, and the resolvent ratio is consistent with the finite invariant projection. In infinite volume, H and M need not be trace-class or globally bounded, and the argument never normalizes either by its global trace.

In critical transience, (14) supplies distinct excessive fields. Even exact local generator equality at criticality is not used to conclude integrability of a transformed trajectory or conservation under the new rates. This is essential because (18) need not satisfy the original uniform boundedness assumptions. No finite-time or pointwise ratio theorem is inferred from the Abelian quotient, and no conclusion is made for merely positional communication in place of (2).

## References

[1] N. Loebens, *Decay parameter for continuous-time open quantum walks*, Brazilian Journal of Physics 56, 200 (2026), DOI https://doi.org/10.1007/s13538-026-02125-4.

[2] Z. He, *An infinite open quantum walk without a return decay parameter*, WRS-P000879-v1, https://worldresearchstate.com/research/papers/WRS-P000879/v/1/paper.pdf.

[3] B. Stone, *Decay parameters for irreducible continuous-time open quantum walks: existence, finite-volume recovery, and exact limitations*, 1 January 2027, [immutable companion manuscript](https://github.com/blakestone-x/math/blob/5d607c0293ad08f1de13ffcd887dfefa5a499b51/Mathematical-Physics/LoebensHe-ContinuousTimeOpenQuantumWalks-IrreducibleDecayTheorem-ExactFiniteCorrections-KilledVolumeLimits-20270101/paper.md).

[4] F. Fagnola and R. Rebolledo, *Transience and recurrence of quantum Markov semigroups*, Probability Theory and Related Fields 126 (2003), 289–306, https://doi.org/10.1007/s00440-003-0268-0. Especially pp. 293–297, bounded excessive operators and potentials.

[5] I. Bardet, H. Bringuier, Y. Pautrat and C. Pellegrini, *Recurrence and transience of continuous-time open quantum walks*, arXiv:1803.03436, https://arxiv.org/abs/1803.03436. Operator positive-pair criterion and Proposition 3.2.

[6] J. F. C. Kingman, *The exponential decay of Markov transition probabilities*, Proceedings of the London Mathematical Society (3) 13 (1963), 337–358. Classical convergence-parameter framework. See also E. Seneta, *Non-negative Matrices and Markov Chains*, Springer (1981), classical recurrence and positive matrix theory.
