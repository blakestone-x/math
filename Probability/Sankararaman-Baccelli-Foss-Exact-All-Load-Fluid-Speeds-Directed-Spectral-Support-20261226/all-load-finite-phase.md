# All-load fluid rates: the complete finite spectral-support phase diagram

26 December 2026. Mathematical addendum to the exact supercritical speed theorem. This is an extension of the same research program, not a new named-problem count. It determines all linear-scale growth rates, including the cases where the rate is zero. Critically, a zero linear growth rate **does not imply stability**. No classification of critical recurrence or sublinear divergence is claimed. Independent mathematical audit requested.

## 1. Homogeneous lattice, all arrival intensities

Under the Sankararaman–Baccelli–Foss source queue model with symmetric finitely supported nonnegative a, a_0>0, and A=Σ a_z, let λ>0 be arbitrary. From every finite-coordinate initial state for which the source graphical dynamics is defined, almost surely simultaneously for every lattice site,
\[
\boxed{\lim_{t\to\infty}\frac{X_i(t)}t=(\lambda-1/A)_+.}
\tag{1}
\]
At λA>1 this is the exact supercritical speed theorem from the preceding companion. At λA≤1 the following short upper-envelope proof closes the linear-scale statement.

The compensated counting martingales M_i(t) satisfy M_i(t)=o(t) almost surely simultaneously at all sites, as proved in the speed companion. In particular the arrival bound gives limsup X_i(t)/t≤λ. If every site's limsup is at most a common deterministic U>0, then finite support and nonnegative weights imply \(\limsup (WX(t))_i/t\le AU\) for each fixed i. For every δ>0, eventually
\[
\mu_i(X(t))\ge X_i(t)/[(AU+\delta)t].
\]
Multiply the queue equation by the deterministic integrating factor \(t^{1/(AU+\delta)}\), integrate from any sufficiently large integer T and divide by \(t^{1+1/(AU+\delta)}\). The compensated term is o(1) by integration by parts from M_i=o(t), exactly as in the previous companion's equations (10)–(11). The service inequality gives
\[
\limsup X_i(t)/t\le\frac{\lambda(AU+\delta)}{1+AU+\delta}.
\]
Let δ↓0. Thus \(U'=\lambda A U/(1+A U)\) is another valid common upper envelope. Starting U_0=λ, define U_{k+1}=λ A U_k/(1+A U_k). As λA≤1 and every U_k>0, one has U_{k+1}<U_k. Thus they decrease to a nonnegative fixed point of this continuous map. Its only nonnegative fixed point when λA≤1 is zero. Since every site has nonnegative queues, countable iteration gives its limit ratio zero. This remains true for the source's specially constructed finite-coordinate but spatially unbounded initial conditions that can cause divergence even when λA<1: any such divergence is sublinear in time. It is deliberately not a claim of stochastic stability at λA=1 or from arbitrary starting states.

The same proof holds for random finite-coordinate initial states independent of future clocks. There is no uniform-in-site convergence assertion. The source stability theorem for λA<1 concerns the minimal backward regime, and is prior; equation (1) is a distinct linear-scale statement.

## 2. General finite network: exact vector in every phase

Let N≥1; W be an arbitrary N×N nonnegative interference matrix with positive diagonal (reducibility and nonsymmetry allowed); λ_i>0 all coordinates; D=diag(λ_i). As in the main companion, queues have Poisson arrivals λ_i and rate x_i/(Wx)_i departures when x_i>0, zero otherwise. Put λ=(λ_1,…,λ_N) and
\[
F_i(z)=\frac{\lambda_i(Wz)_i}{1+(Wz)_i},\qquad z\in[0,\infty)^N .
\tag{2}
\]
Draw the directed arrow j→i iff w_ij>0. Define a strongly connected component C to be spectrally supercritical when \(\rho(D_CW_C)>1\), and let R be the union of all components reachable from any such C (including C itself). If none exist, R=∅.

**Theorem.** There is a deterministic vector u∈[0,λ) (strictly below λ in every coordinate) such that from every finite initial state,
\[
\boxed{X(t)/t\longrightarrow u\quad\text{almost surely}.}
\tag{3}
\]
The vector u is the greatest nonnegative fixed point of F (greatest in coordinatewise order), obtained as the decreasing limit
\[
U^{(0)}=\lambda,\qquad U^{(k+1)}=F(U^{(k)}),\qquad u=\lim_{k\to\infty}U^{(k)}.
\tag{4}
\]
Its support is exactly R. In particular, an irreducible finite network has positive exact speed vector in all coordinates iff \(\rho(DW)>1\), and otherwise all its linear growth rates are zero. For a general finite network the zero-rate sites are exactly those not reachable from a supercritical SCC. This classification is of linear growth, not recurrence at the critical spectral radius.

**Proof.**

Step 1: Greatest fixed point and upper envelope. The map F is continuous and nondecreasing, and 0≤F(λ)<λ componentwise. The sequence (4) therefore decreases to a fixed point u≥0. Every nonnegative fixed point z satisfies \(z_i=\lambda_i(Wz)_i/(1+(Wz)_i)<\lambda_i\) because finite z gives finite Wz; as z≤λ, monotonicity yields z≤U^{(k)} for every k, hence z≤u. Thus u is the greatest fixed point.

The bounded-rate martingale strong law and arrival upper bound give \(\limsup X_i(t)/t\le U^{(0)}_i\) simultaneously. If U^{(k)} is an upper envelope, then \(\limsup (WX)_i/t\le(WU^{(k)})_i\) by finite sums. For each δ>0 use the service lower bound with denominator \(((WU^{(k)})_i+\delta)t\) and the integrating-factor argument of §1 (or previous companion speed-envelope equation (12)) to derive
\[
\limsup_{t\to\infty}X_i(t)/t\le
\frac{\lambda_i((WU^{(k)})_i+\delta)}{1+(WU^{(k)})_i+\delta}.
\]
Let δ↓0. This argument applies even if \((WU^{(k)})_i=0\), because δ>0 suffices before taking the limit. Thus every U^{(k)} is an upper envelope and eventually \(\limsup X_i(t)/t\le u_i\).

Step 2: The support of a fixed point has a supercritical ancestor. For any nonnegative fixed z, its positive support S is forward-closed under arrows: if z_j>0 and w_ij>0, then (Wz)_i>0, λ_i>0 and thus F_i(z)>0, giving z_i>0. Consequently S consists of whole SCCs of the complete directed support graph; any directed path starting in S remains there. If S is nonempty, take a source SCC C of the finite condensation DAG induced by S, meaning no incoming arrow from another SCC within S. Contributions from outside S are zero and from other SCCs of S do not enter C. Thus for every i∈C, \(z_i=F_i(z)>0\) and
\[
z_i=\frac{\lambda_i(W_Cz_C)_i}{1+(W_Cz_C)_i}
<\lambda_i(W_Cz_C)_i .
\]
Multiply the componentwise strict inequality \(z_C<D_C W_C z_C\) by a positive left Perron eigenvector of the irreducible nonnegative D_CW_C. This gives
\(w^Tz_C<\rho(D_CW_C)w^Tz_C\), so ρ>1. In a finite acyclic condensation graph every SCC is reachable from some source SCC, hence every vertex of S is reachable from one of these spectrally supercritical SCCs. Thus S⊆R. This applies in particular to u. If R=∅, u=0 and the upper envelope alone proves (3).

Step 3: Every site of R has a deterministic positive lower speed. Suppose R≠∅. For each supercritical SCC C, the main finite exponential supermartingale theorem gives positive-probability simultaneous linear escape in that block with exterior zero. The directed propagation companion gives positive-probability linear lower speeds, with deterministic constants, at all sites reachable from C, using the bounded-rate martingale and integrating-factor service inequality along each arrow. The monotone Markov tail-event upgrade in the exact-speed companion makes this simultaneous event probability one. This applies to any finite-coordinate initial state of the full network. Since finitely many supercritical SCCs and finitely many sites are involved, intersect these probability-one events. For each i∈R there is a deterministic c_i>0 with liminf X_i(t)/t≥c_i. By Step 1, u_i≥c_i>0 there. Together with Step 2, the support of u is exactly R.

Step 4: Lower envelope reaches the same fixed point. Set c_i=0 off R. Choose θ∈(0,1) sufficiently small that \(L^{(0)}=\theta u\le c\) componentwise; possible since R finite and u_i,c_i>0 on R. This is a valid lower envelope. It is a subsolution: for i∈R, \((Wu)_i>0\) and
\[
F_i(\theta u)=\frac{\lambda_i\theta(Wu)_i}{1+\theta(Wu)_i}
>\theta F_i(u)=\theta u_i ;
\]
for i off R, \(u_i=0\) implies \((Wu)_i=0\) (fixed-point equality and λ_i>0), hence equality zero. The sequence \(L^{(k+1)}=F(L^{(k)})\) increases and remains ≤u, by monotonicity and fixedness of u. Its support is R throughout (positive on R from the initial vector and bounded by u elsewhere). Every term remains a lower-speed envelope: for i∈R the local lower denominator \((WL^{(k)})_i>0\) holds by positive diagonal; the integrating-factor lower-bound argument (previous companion (12)) gives \(\liminf X_i(t)/t\ge F_i(L^{(k)})\). At i off R, the desired lower bound is zero, already true. The increasing sequence tends to a fixed point v≤u, with support R.

There is at most one fixed point with exactly this nonempty support. Indeed if v,u have support R and \(v≤u\), choose \(\alpha=\max_{i\in R} u_i/v_i\ge1\). If α>1, then u≤αv in all coordinates, with equality in the ratio at some index i∈R. But monotonicity and \((Wv)_i>0\) for i∈R give
\[
u_i=F_i(u)\le F_i(\alpha v)
=\frac{\lambda_i\alpha(Wv)_i}{1+\alpha(Wv)_i}
<\alpha F_i(v)=\alpha v_i
\quad(i\in R),
\]
contradiction. Hence α=1 and v=u. The lower envelopes then give \(\liminf X_i(t)/t\ge u_i\) everywhere, which with Step 1 proves (3). All bounds hold on a single probability-one event because there are finitely many sites and countably many iterations. This completes the proof. ∎

## Scope and prior

The source is Sankararaman–Baccelli–Foss arXiv:1710.09797 (Conjecture 1.17 strict λΣa>1 instability), with known stable minimal construction below threshold. These fluid-scale conclusions are consequences of the independently reviewed strict-supercritical finite spectral escape mechanism and standard monotone map iteration. The finite criterion and fixed-point formula should be interpreted as a deterministic scaling phase diagram, not an assertion of invariant-law existence or nonexistence at every zero-speed coordinate. Related attempted prior Popineau–Shneer arXiv:2304.08853v1 is withdrawn in current v2, 30 July 2023, with stated incorrect assumption in Theorem 3; it is not relied upon. Shneer–Stolyar arXiv:1812.01435 is prior finite/infinite stability and moment theory. General Perron and monotone fixed-point methods are standard. Full specialist priority search remains provisional. No result about critical recurrence, rate of sublinear growth, fluctuations, or all-site uniform convergence is asserted.