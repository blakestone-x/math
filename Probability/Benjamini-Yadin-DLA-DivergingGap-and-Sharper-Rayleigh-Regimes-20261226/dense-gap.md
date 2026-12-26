# Dense Cartesian-cylinder DLA universality needs only a diverging combinatorial spectral gap

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [dense-gap-prior-audit.md](dense-gap-prior-audit.md), [dense-gap-formal-audit.md](dense-gap-formal-audit.md). Frozen pre-status SHA-256 cf97895cd42ac4060e11999bb457a2e106535ef5b5e1b811fe03adfc894d7ea3. Historical candidate wording describes pre-audit state. Research priority provisional; no external acceptance or full Lean proof claim. See [priority review](priority-screen.md). 

Private companion to Benjamini-Yadin-Cartesian-Cylinder-DLA-Exact-Complete-Renewal-All-Dense-Spectral-Quasirandom-Universal-Layer-Density-Review-20261226.md exact21849B SHAb2e698e82e7e6d664465cc42e26b43da31ab6cca93605076673857c91a41b244, independently cold mathematical/source PASS. Same program; not independent named question count. Reuses exact trace and density identities but removes spectral quasirandomness assumption and improves rate. Independent audit required.

## 1. Statement
For connected finite simple regular bases G_n of order n→∞ and degree d_n assume only
\[
 d_n/n\to p\in(0,1],\qquad \lambda_2(L_{G_n})\to\infty ,
\]
where L is combinatorial Laplacian. No requirement that λ_2 is linear in n or all other eigenvalues approach pn. Put
\[
 \epsilon_n=|d_n/n-p|+(1+\lambda_2)^{-1}+n^{-1}.
\]
Use actual Benjamini–Yadin Cartesian-cylinder cluster (arXiv:math/0701201, §2.1), T_h first arrival to height h, X_h=T_{h+1}−T_h, H_h history through T_h. Let L_p be positive integer law with P(L_p≥a)=∏_{j=1}^{a−1}(1+pj)^{-1}, μ_p,σ_p² its mean and variance. Then uniformly in h≥1 and every attained history through T_h,
\[
 d_{\rm TV}(\mathcal L(X_h\mid H_h),L_p)=O_p(\epsilon_n),\qquad
 |E(X_h^r\mid H_h)-E L_p^r|=O_{p,r}(\epsilon_n)
\]
for each fixed positive integer r, with constants independent of histories and h. Fixed-window joint TV and moment convergence to iid L_p, uniform expected first-arrival centering, and density limit nD(G_n)→μ_p follow exactly as in parent (indeed |nD−μ_p|=O_p(ε_n)). For m_n→∞, centered by sum of conditional means, the usual martingale CLT on scale √(m_n−1) holds with variance σ_p². Deterministic centering (m_n−1)μ_p valid if √m_n ε_n→0. No terminal-layer-load identification for noncomplete bases, or fixed-degree conjecture claim.

The new class includes balanced complete bipartite graphs (p=1/2, λ_2=n/2, largest Laplacian eigenvalue n, violating previous spectral concentration), and dense connected expanders with diverging but sublinear gap. No discrete-time aperiodicity assumption; continuous-time trace used. Diverging gap sufficient, not asserted necessary.

## 2. Exact trace and killed-hit formula
Recall from parent: highest occupied layer h has nonempty coordinate set A, load k=|A|. From uniform launch in layer h+1, first-stage advance occurs iff trace horizontal walk hits A before first downward descent. CT per-edge rate one; erased upward excursion transition K=q(L), q(s)=(s+2−sqrt(s²+4s))/2, symmetric stochastic. On retained local time at layer h+1, generator −M, M=L+I−K, and independent rate-one killing at descent. M has zero on constants, eigenvalues λ+1−q(λ)≥λ on orthogonal complement. Define full positive definite R=(I+M)^{-1}. Let g(x)=E_x e^{-τ_A}, τ_A first trace hit, allowing zero if x∈A. This is probability to hit A before independent Exp(1) killing. On A, g=1; on B=A^c, (I+M)g=0 by standard exponential race/Dirichlet equation. Thus q_A' := [(I+M)g]_A is supported on A, g=R q' (zero-extend q' outside A). Hence R_AA q_A'=1_A. Invertibility follows R positive definite. Since R1=1 and R symmetric, uniform first-stage success equals
\[
 h_G(A)=\frac1n\sum_x g(x)=\frac1n 1_A^T R_{AA}^{-1}1_A
 =1_A^T(nR_{AA})^{-1}1_A. \tag{1}
\]
This exact formula holds also A=V (then h=1). No sign of q' needed for this algebra. It is the equivalent success formula to parent's absorbing B resolvent.

## 3. Entrywise resolvent expansion without quasirandomness
Write d=d_n and T adjacency matrix of G. Then
\[
 I+M=(d+2)I-T-K.
\]
Let J=11^T/n, P=I−J, Q=T+K−(d+1)J; Q annihilates constants, is symmetric and commutes with J. On 1⊥, R_0=R−J is inverse of (d+2)I−Q. There its operator norm ≤1/(1+λ_2). Exact scalar resolvent expansion (or multiply through by d+2−Q) gives, extended by zero on constants,
\[
 R_0=\frac{P}{d+2}+\frac{Q}{(d+2)^2}
 +\frac{Q R_0 Q}{(d+2)^2}. \tag{2}
\]
Every entry of Q bounded by 2 in magnitude: T in {0,1}, K in [0,1], (d+1)/n≤1. Hence its columns have norm≤2√n, *without any operator smallness on Q*. Therefore uniformly for all indices x,y,
\[
 |(R_0-P/(d+2))_{xy}|
 \le \frac{2+4n/(1+\lambda_2)}{(d+2)^2}
 =O_p\left(n^{-2}+[n(1+\lambda_2)]^{-1}\right).
\]
This is the key extra fact. It permits dense nonspectrally-quasirandom graphs because only individual entries, not all eigenvalues, are needed.

For k-element A, put B_k=(1/p)I_k+11^T and α=n/(d+2). Restrict and scale:
\[
 nR_{AA}=11^T+\alpha I_k-\frac{\alpha}{n}11^T+E_A,
\quad \|E_A\|_{\rm op}\le C_p k[n^{-1}+(1+\lambda_2)^{-1}].
\]
Thus difference from B_k has norm≤C_p(k+1)ε_n, since |α−1/p|=O_p(|d/n−p|+1/n). Also λ_max(M)≤2d+1 (L≤2d I and I−K≤I because K=q(L) nonnegative definite), so R≥(2d+2)^−1 I. Consequently every principal nR_AA≥n/(2d+2) I≥(1/2)I. This uniform inverse bound needs no k or error smallness. For the ideal B_k, B_k^{-1}1=(k+1/p)^−1 1. The inverse difference identity and the preceding bounds give
\[
 |h_G(A)-1^TB_k^{-1}1|
 \le \|(nR_{AA})^{-1}1\|\,
 \|B_k-nR_{AA}\|\,
 \|B_k^{-1}1\|
 \le 2\frac{k}{k+1/p} C_p(k+1)\epsilon_n.
\]
Since 1^TB_k^{-1}1=pk/(1+pk), first-stage failure differs from 1/(1+pk) by at most C_p(k+1)ε_n. For large k the bound may exceed one (harmless); no uniform-in-load smallness is claimed. In particular k=1 gives first-stage success bounded below b_p>0 eventually, uniformly in singleton location. Hit probability increases upon enlarging A, so every nonempty load has actual conditional advance probability≥b_p regardless of history. The ideal advance similarly bounded. This crucially restores uniform geometric duration even when λ_2/n→0; the prior finite-gap geometric bound alone would be too weak.

## 4. Leakage without a log loss
As in parent, if downward descent from h+1 enters top h≥1 without stopping, coordinate outside C=A∪N_G(A), with |C|≥d+1≥pn/2. It suffices to bound the mean free horizontal rate-one-edge walk's first hit of C uniformly over starting points. From any vertex x run until its first horizontal jump (mean1/d), landing in its uniformly chosen neighbor (simple regular graph). That distribution, relative to uniform π, has normalized L² deviation
\[
 \left(\sum_y\pi(y)(P_x(y)/\pi(y)-1)^2\right)^{1/2}
 =\sqrt{n/d-1}\le C_p.
\]
Run then additional time t=c_p/\lambda_2; CT spectral contraction gives TV to uniform ≤(1/2)C_p e^{-c_p}≤p/4 with fixed c_p. Thus probability of being in C at that stopping time (hence hitting by then)≥p/4 for every x. This applies also to the original free walk even if it hits C before completion (only improves success). Restart from attained state at each first-jump-plus-time stopping time on failures, by strong Markov. Conditional mean cycle duration exactly1/d+t. The number of cycles needed has geometric tail at success probability p/4; summing expected durations with survival indicators gives
\[
 \sup_x E_x\tau_C\le 4(1/d+c_p/\lambda_2)/p
 =O_p((1+\lambda_2)^{-1}+n^{-1}).
\]
No independence between cycle duration and success is needed. Starting outside C, first horizontal hit C cannot be in A, and is therefore an external boundary site in the current layer. The independent rate2 vertical race before this hit has chance≤2Eτ_C=O_p(ε_n). Any earlier other boundary helps same-layer sticking; any actual subsequent process on the rare vertical-first event may be arbitrary. Thus conditional category law (advance, add top, add deeper) differs from ideal (advance, add top, zero deeper), at load k, by at most C_p(k+1)ε_n in TV, using (1)–(2). Initial h=0 top full, so irrelevant.

## 5. Uniform moments and consequences
At each first arrival h≥1 the top load equals1. Couple actual three-category trials to ideal two-category process starting1 (advance probability pk/(1+pk), else k→k+1); use conditional maximal couplings while matched. The ideal marginal is correct independent of initial H_h because every ideal transition depends only on its current load. Actual labels sampled from correct category-conditional distribution. At matched surviving trial j the common load is exactly j. Conditional discrepancy at that trial ≤C_p(j+1)ε_n; reach trial matched and alive with probability≤(1−b_p)^{j−1} by uniform actual advance bound. Thus total mismatch probability≤C_p ε_n∑_{j≥1}(j+1)(1−b_p)^{j−1}=O_p(ε_n). After discrepancy use fresh correct transition seeds; remaining durations of both conditionally geometrically bounded, including already-stopped zero. Conditional expectation of the sum of rth powers of full durations given mismatch at j ≤C_{p,r}(1+j^r). Sum against mismatch probabilities ≤C_p(j+1)ε_n(1−b_p)^{j−1} to obtain claimed O_{p,r}(ε_n) moment errors. This explicitly replaces the parent uniform per-trial error by a linear-load error with summable geometric weights; no truncation or log loss. All histories have uniform geometric duration tails.

Successively couple any fixed k-window of increments to independent fresh L_p marginals at layer stops; total TV≤O_{p,k}(ε_n), joint moment convergence by higher moment bound and uniform integrability. Summing conditional means: T_1=1, T_m=1+Σ_{h=1}^{m−1}X_h, so |(E T_m−1)/(m−1)−μ_p|≤C ε_n uniformly m≥2. Source Thm4.2 (fixed finite regular base) gives nD=lim_m E T_m/m; then |nD−μ_p|≤C ε_n and n→∞. Conditional mean-centered martingale differences have variance σ_p²+O(ε_n) uniformly, third absolute moments bounded, giving conditional quadratic variation and Lindeberg for standard triangular-array martingale CLT. Deterministic center error ≤C√m_n ε_n. No stronger path-space or fixed-n noncomplete CLT.

## 6. Prior and scope
Parent exact primary source and trace construction already credited; standard equilibrium resolvent identity, spectral contraction and conditional coupling not new techniques. The entrywise expansion plus strengthened dense theorem is the scope. No claim original fixed-degree Conjecture2.2, no arbitrary dense graphs with bounded spectral gap, nonregular graphs, or different deposition model. Exact source/title and ordinary prior searches at parent freeze no matching result; independent current gate required, specialized prior archive inaccessible earlier, no bypass. No external edits.