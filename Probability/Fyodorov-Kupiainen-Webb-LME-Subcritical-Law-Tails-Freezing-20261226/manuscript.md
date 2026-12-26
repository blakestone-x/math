# The LME recursion as a logarithmic-time fragmentation: full subcritical law, critical extinction, power tail and all negative moments

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [prior-audit.md](prior-audit.md), [geometry-audit.md](geometry-audit.md). Frozen pre-status SHA-256 a068bec8dc6b9a2d02fbadaa4c687f874abd84dd9bb8ffb6352e8334e400db36. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). 

Candidate 2026-12-26; independent mathematical/source and priority audits required. No claim for actual band-matrix eigenvectors or supercritical freezing normalization.

## 1. Exact source and results

Y. V. Fyodorov, A. Kupiainen, C. Webb, *Towards rigorous analysis of the Levitov–Mirlin–Evers recursion*, Nonlinearity 29 (2016), 3871–3899, DOI 10.1088/0951-7715/29/12/3871; https://arxiv.org/pdf/1509.01366 (v2), Definition 4 (18)–(19), §8.2–8.4. Source defines \(P_1(q)=1\) and
\[
P_{n+1}(q)\overset d=\cos^{2q}\theta_n P_n^{(1)}(q)+
\sin^{2q}\theta_n P_n^{(2)}(q),
\]
with independent copies and independent angle on \([-\pi/4,\pi/4]\), density \((b/n)\chi_{b/n}(\theta)(\sin2\theta)^{-2}\), for fixed \(b>0\). Here powers use squared sine and cosine; the permitted regularizers are precisely the nonnegative normalized ones obeying source (16),(17), with \(\beta=1\) as source Remark 3. We need only these bounds, not a particular physical density. Define \(T_j(q)=E(\cos^{2q}\theta_j+\sin^{2q}\theta_j)\), \(M_n=EP_n\), \(\Pi_n=P_n/M_n\). The source previously gives convergence of \(\Pi_n\) for \(.5<q<1\) (Theorem 31), moment characterization (Prop25), and degenerate supercritical normalized law; see exact source §8.2–8.4 for the outstanding questions.

Let
\[
\nu(d\theta)=2b(\sin 2\theta)^{-2}\,d\theta,\quad 0<\theta\le \pi/4,
\quad
\kappa(q)=\int[1-\cos^{2q}\theta-\sin^{2q}\theta]\,\nu(d\theta),\quad q>1/2.
\]
We use the integral normalization directly from (19); source \(T(q)\) in (47), not inconsistent printed prefactors in intermediate expressions, satisfies \(\kappa=b T\). The factor \(2\) is from combining the two signs; e.g. \(\kappa(2)=b\pi/4\). The phase boundary \(q_c\) is the unique root of \(q\kappa'(q)=\kappa(q)\) (source Lemma22), about 2.4056; the moment threshold \(p_*(q)\) is the endpoint of \(\{p>1:\kappa(pq)>p\kappa(q)\}\) for \(q<q_c\) (source Lemma23). For \(q\le1\) this threshold is infinite; for \(1<q<q_c\) it is finite and the unique second root of \(\kappa(pq)=p\kappa(q)\). These facts follow from strict concavity, sign change at \(q=1\), and \(\kappa(q)=O(\sqrt q)\) as \(q\to\infty\) (also source).

**Theorem.** For the full Definition 4 model and fixed \(b>0\):
1. For every \(1/2<q<q_c\), \(\Pi_n(q)\) converges in law to a mean-one variable \(W_q\), independent of \(b\) and of the regularizer. The limit is the terminal additive martingale of a homogeneous conservative binary fragmentation with dislocation measure \(\nu\) and mass fractions \((\cos^2\theta,\sin^2\theta)\). All positive moments of orders \(p<p_*(q)\) converge. This extends Theorem31 to the entire subcritical interval, addressing §8.2.
2. \(W_q>0\) a.s. and \(E W_q^{-r}<\infty\) for every \(r>0\) throughout this interval. For \(1<q<q_c\),
\[
\lim_{x\to\infty}x^{p_*(q)}P(W_q>x)=C_q\in(0,\infty).
\]
This addresses §8.3, including its Eq81 in the range where the exponent is finite. For \(q\le1\), the literal infinite exponent is not a real power; the correct statement is all positive moments (already source-known) and all negative moments, with \(W_1=1\). No claim of a finite power exponent there.
3. \(\Pi_n(q_c)\to0\) in probability. This answers the first critical-normalization question in §8.4. We do not establish a Seneta–Heyde or derivative-martingale normalization for the time-inhomogeneous recursion, nor the supercritical fluctuation problem.

## 2. Finite logarithmic windows

For fixed \(t>0\), put \(m=\lfloor ne^{-t}\rfloor\). Iterate the original binary recursion into a tree with levels \(j=n-1,n-2,\dots,m\), one independent angle of the indicated density at each node. Starting at mass 1, each split sends mass fractions \(c=\cos^2\theta_j,s=\sin^2\theta_j\). Denote the leaf masses \(X_{n,m,u}\) and their normalized \(q\)-sum
\[
B_{n,m}(q)=\frac{\sum_u X_{n,m,u}^q}{\prod_{j=m}^{n-1}T_j(q)}.
\]
The actual recursion gives
\[
\Pi_n(q)\overset d=\sum_u A_u\,\Pi_m^{(u)}(q),
\quad A_u=\frac{X_{n,m,u}^q}{\prod_{j=m}^{n-1}T_j(q)},
\tag{1}
\]
where the leaves are independent copies, independent of all masses. Also
\[
E\sum_u A_u^p=\prod_{j=m}^{n-1}\frac{T_j(pq)}{T_j(q)^p}.
\tag{2}
\]

For any \(\gamma>1\), (16),(17) imply \(\chi_{b/j}\le C\) everywhere (use (16) if \(|\theta|\le b/j\), else (17)), pointwise \(\chi_{b/j}\to1\) off zero, and therefore
\[
j E[h(|\theta_j|)]\longrightarrow\int h(\theta)\nu(d\theta)
\quad \text{for }|h(\theta)|\le C\theta^\gamma
\tag{3}
\]
by dominated convergence. Bounded tests supported away from zero also obey this. For fixed \(q>1/2\) take \(\gamma=\min(2q,2)>1\); \(1-c^q-s^q=O(\theta^\gamma)\). Thus \(T_j(q)=1-\kappa(q)/j+o(j^{-1})\), and as \(n\to\infty\),
\[
\prod_{j=m}^{n-1}T_j(q)\to e^{-t\kappa(q)},\qquad
E\sum A_u^p\to e^{-t[\kappa(pq)-p\kappa(q)]}.
\tag{4}
\]
The \(o(j^{-1})\) sums over this window vanish by taking the supremum of the coefficient past \(m\).

We now prove the essential bridge
\[
B_{n,m}(q)\Rightarrow W_q(t):=e^{t\kappa(q)}\sum_i X_i(t)^q,
\tag{5}
\]
where \(X(t)\) are the fragment masses of the homogeneous binary conservative fragmentation just specified.

**Cutoff.** Ignore angles smaller than \(\epsilon>0\), replacing the split by fractions \((1,0)\). For each fixed cutoff, the nonzero fragments form a finite-population branching process. A particle at level \(j\) splits with probability \(p_j^\epsilon=\lambda_\epsilon/j+o(j^{-1})\), where \(\lambda_\epsilon=\nu([\epsilon,\pi/4])\); its conditional mark law tends in total variation to \(\nu|_{[\epsilon,\pi/4]}/\lambda_\epsilon\) by the same dominated convergence. The clock for a layer is \(1/j\). On a bounded clock interval the discrete finite branching system converges to the continuous binary fragmentation with rate \(\lambda_\epsilon\) and this mark distribution: specifically per particle the probability of two or more Poisson events within a layer is \(O(j^{-2})\), and the TV mismatch for the one-event transition is \(o(j^{-1})\) uniformly past \(m\). With a population cutoff \(K\), a union bound over particles and layers gives \(K o(1)\) errors. Remove cutoff by population monotonicity and its expectation \(\prod(1+p_j^\epsilon)\le C_{t,\epsilon}\) (likewise continuous Yule mean \(e^{\lambda_\epsilon t}\)). This proves convergence of the cutoff mass powers sum (coupling angles on matched events and multiplying masses), since total population is tight.

**Removing cutoff uniformly in \(n\).** Compare the uncut and cutoff discrete \(q\)-mass sums by changing one layer at a time, with common angle draws up to that layer and common continuations on both children after it. At a changed small-angle node of input mass \(x\), the expected absolute change in its descendant \(q\)-sum is at most
\[
x^q\,E[(1-c^q+s^q)1_{\theta<\epsilon}]\,
\prod_{\text{remaining layers}} \widetilde T_j(q),
\]
where \(\widetilde T_j\) is the expectation multiplier for the common later choices. This uses the larger child's common subtree scaled by \(x^q c^q\) versus \(x^q\), and drops the smaller child. Conditioning on earlier masses and summing over nodes produces a product of remaining and earlier multipliers. All these products are bounded by \(C_t\) uniformly in \(n,\epsilon\), because \(|T_j-1|\), and their cutoff analogues, are at most \(C/j\) from (3) and the bounded density. The underlying density bound gives
\[
E[(1-c^q+s^q)1_{|\theta_j|<\epsilon}]
\le C j^{-1}\epsilon^{\gamma-1}.
\]
Summing layers therefore yields an \(L^1\) cutoff error at most \(C_t\epsilon^{\gamma-1}\).

For continuous fragmentation the same cutoff error follows by the common-mark construction: start with two finite cutoffs \(\epsilon'<\epsilon\). Track each matched branch, sharing its \(\theta\ge\epsilon\) Poisson clock and angle; at an extra split \(\epsilon'\le\theta<\epsilon\), pair the larger child with the coarse branch (coarse mass unchanged) and let the additional child run independently. Equivalently telescope the two branching constructions at these extra nodes; each costs at most its input \(q\)-mass times \(1-c^q+s^q\) times the expected future multiplier bounded by \(C_t\). The expected sum over times and particles is bounded by the Poisson compensation formula and \(\sup_{r\le t}E\sum X_i(r)^q\le C_t\). One can first stop after finitely many jumps and then take monotone limits of these nonnegative error bounds. Thus the \(L^1\) difference between the sums is at most \(C_t\int_0^\epsilon\theta^\gamma\nu(d\theta)\le C_t\epsilon^{\gamma-1}\). For clarity on the telescoping when masses are paired, the one-extra-split instantaneous discrepancy increases the absolute matched \(q\)-mass error by at most its existing matched error times the coarse branching multiplier plus \(x^q(1-c^q+s^q)\); unmatched fragments contribute their own \(q\)-masses and have the same expectation bound. Applying Gronwall to this expected error yields the stated constant. This is the usual conservative homogeneous fragmentation construction by removal of small dislocations. The dislocation measure satisfies \(\int(1-\cos^2\theta)\nu(d\theta)<\infty\), no erosion or dust, and \(\int \sin^{2q}\theta\,\nu(d\theta)<\infty\) for \(q>1/2\). The homogeneous fragmentation and independent descendants are standard; see Bertoin–Rouault, *Discretization methods for homogeneous fragmentations*, arXiv:math/0409545, §1–2. The tracked nonzero coarse masses converge to the standard process by this truncation (in particular the above \(q=1\) error controls matched \(\ell^1\) masses). The same \(q\)-sum bound identifies its \(q\)-sum limit, including \(q<1\) where \(\ell^1\) convergence alone would not suffice. These continuous and discrete cutoff estimates and (4) imply (5) by first fixing \(\epsilon\), then taking \(n\to\infty\), then \(\epsilon\downarrow0\).

The standard fragmentation first-moment formula (Bertoin–Rouault Eq7) gives \(E\sum X_i(t)^a=e^{-t\kappa(a)}\) for every \(a>1/2\), also directly from finite cutoff and the preceding error. Consequently \(W_q(t)\) is a nonnegative martingale of mean one by the branching property.

## 3. Full subcritical convergence and critical degeneration

For \(q<q_c\), select \(1<p\le2\) with \(\kappa(pq)>p\kappa(q)\). The source Prop25 supplies \(\sup_m E|\Pi_m-1|^p<\infty\). A direct check of the needed part: for \(1<p\le2\), \((x+y)^p\le x^p+y^p+p x^{p-1}y\), by integrating the concave derivative power; assign \(x\) to the larger cosine coefficient, \(y\) to sine. Jensen \(E\Pi_m^{p-1}\le1\), and the mixed expectation is \(O(1/m)\) by (3). The normalized \(p\)-moment recursion is bounded by \((1-c/m)\) times its previous value plus \(C/m\) for large \(m\), because of the strict moment inequality; it follows that the moments remain bounded. For general \(p<p_*\) the source Prop25 supplies the higher orders (they can also be obtained by induction on \(p-1\) using \((x+y)^p-x^p-y^p\le C_p(x^{p-1}y+xy^{p-1})\) for \(p\ge2\), with sine exponents at least \(2q>1\)).

Conditional on the weights in (1), the centered independent leaf errors obey the von Bahr–Esseen bound:
\[
E|\Pi_n-B_{n,m}|^p\le C E\sum A_u^p.
\tag{6}
\]
For every fixed \(t\), (2),(4) bound the limit superior by \(C e^{-t[\kappa(pq)-p\kappa(q)]}\). Also \(B_{n,m}\) is the conditional expectation of the actual tree \(\Pi_n\), so \(E B_{n,m}^p\le C\). Applying Fatou to (5) for each \(t\) gives \(\sup_t E W_q(t)^p\le C\). Hence its martingale limit \(W_q\) exists in \(L^1\) and a.s., with mean 1. The triangle inequality in bounded-Lipschitz distance, (5),(6), and \(t\to\infty\) give \(\Pi_n\Rightarrow W_q\). For every \(0<r<p_*(q)\) take an order \(r'>\max(1,r)\) strictly below the threshold and use source moment bounds for uniform integrability; moments converge. The limit law does not depend on the regularizer, and changing \(b\) only deterministically reparameterizes fragmentation time, so the terminal law is independent of \(b\).

For \(q=q_c\), \(W_q(t)\to0\) a.s. as \(t\to\infty\) by the critical Biggins martingale criterion applied to integer-time fragmentation skeletons. We specify assumptions: skeleton offspring weight \(e^{\kappa(q)}X_i(1)^q\), countably many allowed; expected sum one, log-weight derivative mean \(\kappa(q)-q\kappa'(q)=0\), finite absolute log-weight first and second moments from differentiating the first-moment formula in a neighborhood of \(q>1\), and bounded total weight by \(e^{\kappa(q)}\) (conservative masses and \(q>1\)). Nondegenerate offspring are guaranteed by a positive finite-intensity interval of nontrivial splits, and there is no extinction. The standard criterion is Biggins' martingale convergence theorem, including countably many offspring, as used in Bertoin–Rouault §2.2–2.3, Proposition1 aftermath and Theorem3; alternatively the size-biased spine construction gives a centered nonconstant finite-variance log-weight walk, whose limsup is infinity under the spine tilt, preventing UI. In any case the normalized nonnegative critical martingale has zero terminal limit; the continuous-time extension also follows from martingale convergence, but integer \(t\) suffices.

For any \(0<r<1\), Jensen conditionally on the weights in (1) gives \(E\Pi_n^r\le E B_{n,m}^r\). Since \(E B_{n,m}=1\), the powers are uniformly integrable (e.g. take \(r'\in(r,1)\)). By (5), \(\limsup_n E\Pi_n^r\le E W_q(t)^r\). The same mean-one UI for \(r\)-powers and the critical limit yield \(E W_q(t)^r\to0\). Let integer \(t\to\infty\), and Markov gives the claimed critical degeneration. This argument does not require subcritical moment bounds at the critical point.

## 4. Strict positivity and all negative moments

We give a proof exploiting the specific small-fragment dislocation law, rather than assuming a finite first branching time in the infinite-activity fragmentation.

Fix \(1/2<q<q_c\). Follow from time zero the lineage always choosing the larger child. Its log-mass loss before time \(t\) is a driftless subordinator formed by Poisson jumps \(L(\theta)=-\log(\cos^2\theta)\), because the fragmentation is homogeneous and the fresh child's future clock is independent; equivalently construct the lineage first from a marked PPP and attach independently evolving smaller side branches. The infinite small-jump total is finite on bounded times since \(L(\theta)=O(\theta^2)\) and \(\nu(d\theta)=O(\theta^{-2})d\theta\). For cutoff \(\epsilon>0\), the first event on this lineage with \(\theta\ge\epsilon\) has time \(T_\epsilon\sim\operatorname{Exp}(\lambda_\epsilon)\), independent of the subordinator \(L^{<\epsilon}\) built from smaller angles. Both children at that split have masses at least \(D e^{-L^{<\epsilon}_{T_\epsilon}}\), \(D=\sin^2\epsilon>0\). Their independent post-split terminal martingales \(W_1,W_2\) have law \(W_q\) and are independent of the past. By the branching property of the martingale and nonnegativity of the other descendants, on a coupled realization
\[
W_q\ge A_\epsilon(W_1+W_2),\qquad
A_\epsilon=D^q\exp[\kappa(q)T_\epsilon-qL^{<\epsilon}_{T_\epsilon}]>0.
\tag{7}
\]
This follows by passing to the limit on these two descendant subtrees, retaining only their contributions; the a.s. finite stopping time \(T_\epsilon\) causes no difficulty since each subtree martingale converges over its own real time. The Poisson construction explicitly gives the independent subtrees.

For every finite \(r>0\), choose \(\epsilon\) sufficiently small so that \(E A_\epsilon^{-r}<\infty\). Indeed the subordinator exponential moment rate is
\[
g_\epsilon(r)=\int_0^\epsilon (e^{rqL(\theta)}-1)\nu(d\theta)=O_{r,q}(\epsilon)
\]
as \(\epsilon\downarrow0\), while \(\lambda_\epsilon\asymp\epsilon^{-1}\). Independence gives
\[
E A_\epsilon^{-r}
=D^{-qr}\frac{\lambda_\epsilon}{\lambda_\epsilon+r\kappa(q)-g_\epsilon(r)}
\]
whenever the denominator is positive, which holds for the chosen \(\epsilon\). From (7), \(z=P(W_q=0)\le z^2\); mean one implies \(z<1\), hence \(z=0\).

To initialize negative moments, fix such a cutoff with \(E A_\epsilon^{-1}<\infty\), and write \(F(x)=P(W_q\le x)\). For \(u>0\), splitting on \(A_\epsilon< e^{-u/4}\) and using independence of its two descendant limits,
\[
F(e^{-u})\le C e^{-u/4}+[F(e^{-3u/4})]^2.
\tag{8}
\]
This implies \(F(e^{-u})=O(e^{-c u})\) for some \(c>0\). Here are details: choose \(U\) large enough that \(F(e^{-3U/4})\le1/4\) and \(Ce^{-U/8}\le1/4\). Choose \(0<c\le1/8\) small enough that \((1/2)e^{-4c U/3}\ge1/4\). On \(u\in[U,4U/3]\), \(F(e^{-u})\le1/4\le(1/2)e^{-cu}\). For \(u>4U/3\), use the same bound at \(3u/4\) by induction over successive intervals with endpoints \((4/3)^k U\). The first term in (8) is \(\le(1/4)e^{-cu}\) and the squared term is \(\le(1/4)e^{-3cu/2}\le(1/4)e^{-cu}\). Thus the bound propagates. Consequently \(EW_q^{-r_0}<\infty\) for any \(0<r_0<c\) by the tail integral. For arbitrary \(r>0\) such that \(E W_q^{-r/2}<\infty\), take the cutoff selected for \(E A_\epsilon^{-r}<\infty\) and use the arithmetic-geometric mean in (7):
\[
E W_q^{-r}\le 2^{-r}E A_\epsilon^{-r}(EW_q^{-r/2})^2<\infty.
\]
Iterate from \(r_0\) and use monotonicity/interpolation of moment finiteness. This proves all negative moments, for the full subcritical range.

## 5. Exact upper power tail whenever \(p_*\) is finite

Take \(1<q<q_c\), \(p=p_*(q)>1\). The unit-time fragmentation skeleton gives the smoothing equation
\[
W_q\overset d=\sum_i C_i W_i,\qquad C_i=e^{\kappa(q)}X_i(1)^q.
\tag{9}
\]
Derive equality by the finite-time branching property and \(L^1\) convergence of \(W_q(t)\): the descendants' weighted infinite sum of errors has \(L^1\) norm at most \(E\sum_i C_i\,E|W_q(t)-W_q|\), tending to zero. All \(W_i\) iid and independent of the coefficient vector. Also \(\sum C_i\le e^{\kappa(q)}\) deterministically, and
\[
E\sum_i C_i^a=e^{a\kappa(q)-\kappa(aq)},\quad a>1/(2q).
\]
Thus the values at \(a=1,p\) equal 1, and \(E\sum C_i^p\log C_i=\kappa(q)-q\kappa'(pq)>0\) by strict concavity and the second root property. It is finite: weights are bounded above, and negative log-weight part is controlled by a power \(p-\delta\) within the moment domain. Also \(E(\sum C_i)^p<\infty\).

Nonarithmetic individual coefficient required by implicit renewal is checked by ordering the fragments with the distinguished larger-child lineage of Section 4 first, and all the others in any measurable order. The log of that first coefficient is \(\kappa(q)-qL_1\) for the full marked subordinator \(L\); its law is nonarithmetic. Indeed with positive probability exactly one split in any interior angle interval occurs during \([0,1]\), and conditional on this event its size has a positive continuous density, independent of all outside-interval marks. The resulting convolution has an absolutely continuous component. At least two coefficients are positive with positive probability by the same interior event; child masses remain positive along their large-child lineages for finite times (finite subordinator losses).

Apply P. R. Jelenković and M. Olvera-Cravioto, *Implicit renewal theory and power tails on trees*, Adv. Appl. Probab.44 (2012), arXiv:1006.3295, Theorem4.2 (PDF p19), which explicitly permits infinitely many offspring. Its conditions are exactly the two equal moments, finite \(p\)-moment of total weight, the log positive-part expectation and one nonarithmetic coefficient just checked. It gives a mean-positive solution with positive finite tail constant when two coefficients are positive with positive probability, and its proof applies to the mean-one martingale solution with moments below \(p\). For explicit uniqueness in this case: an arbitrary mean-one solution possessing some \(r\in(1,\min(2,p))\) moment can be iterated down the skeleton and compared to the additive martingale by the same conditional centered bound (6), now with \(E\sum C_i^r=e^{r\kappa(q)-\kappa(rq)}<1\). The solution constructed in Theorem4.2 has these moments (its proof explicitly supplies them), and rescaling to mean one preserves the power tail with positive coefficient. Hence it is our \(W_q\). The theorem yields
\[
C_q=\frac{E[(\sum C_iW_i)^p-\sum (C_iW_i)^p]}{p[\kappa(q)-q\kappa'(pq)]}
\quad\in(0,\infty),
\]
with the expectation of the pointwise difference, not subtraction of two possibly infinite expectations. This completes the Eq81 answer for finite exponent.

## 6. Prior and scope

The connections to multiplicative cascades and BRW are explicit in the original paper. We do not claim independent discovery of fragmentation theory, Biggins' criterion or smoothing-transform tail theory. The proof identifies the actual time-inhomogeneous Definition4 recursion with the **terminal law of a particular homogeneous fragmentation** by a finite logarithmic-window approximation plus an independent-boundary moment comparison; this is the bridge permitting use of those older results. The source §8.2–8.4 describes its corresponding convergence, tail and critical questions as unresolved in 2016. Theorem31 and Prop25 already settle lower-q convergence/positive moments and are credited. The direct source density gives the integral \(\kappa(q)\) consistent with source (47),(70) and (73); phase thresholds depend only on ratios so no printed intermediate scalar discrepancy changes them. No claim made of a formal erratum.

Direct conventional source-title/author/recursion/tail/fragmentation searches retrieved the original and related random band matrix work, not an exact settled theorem. Public aiXiv search (normal curl, https://aixiv.online/search?q=Levitov-Mirlin-Evers) yielded top30 largely unrelated Gaussian random band matrix localization and other semantic matches; no exact result observed. Live GitHub exact source search 1509.01366 returned zero before analysis; repeat immediately before freezing. Comprehensive priority is provisional. No public edits or external communication.
