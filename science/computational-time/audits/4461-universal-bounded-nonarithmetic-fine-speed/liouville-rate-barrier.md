# A Liouville law defeats every inverse-polylog uniform microscopic seam rate

Dec22. Rigorous obstruction to direct arbitrary-nonarithmetic quantitative transfer; NOT counterexample to exact selected speed formula itself. Construct legitimate bounded nonempty boundary family with affine irrational increments whose ladder overshoot and all-time terminal tip overshoot approach their nonarithmetic limits too slowly along subsequences, uniformly over every feasible seam height.

Fix β=2, choose irrational a∈(1/3,1/2) by continued fraction with convergents p_j/q_j and enormously large subsequent partial quotients. Set
 H_j=exp(exp(q_j)), n_j=ceil(H_j^4 q_j^4).
At stage j choose next partial quotient so |a−p_j/q_j|≤(q_j^3 n_j)^-1; standard convergent error <1/(A_{j+1} q_j²), possible recursively. Initial continued fraction choices keep interval (1/3,1/2). Tilted Q jump law δ=−a with prob1−a, δ=1−a with prob a, centered bounded variance a(1−a)>0. This is a valid branching boundary law: expected negative count d=(1−a)2^a<1, positive count b=a2^{a−1}<1, d+b>1 by strict Jensen. Choose families negative singleton with prob1−b, positive singleton with prob1−d, both one each with prob b+d−1. Nonnegative probs sum1, exact tilted p. All jumps in irrational affine shift −a+ℤ, bounded nonempty family. No finite-type Diophantine condition.

## Uniform ladder-overshoot rate obstruction

For every path of length n≤n_j, position S_n(a)=K_n−na where K_n integer count of positive steps. Its distance to q_j^-1ℤ is ≤ n|a−p_j/q_j|≤q_j^-3, deterministically (no probabilistic coupling needed). For any 0<h≤H_j, let τ_h first strict crossing >h (or nonstrict ≥h). Centered bounded walk upper survival ≤C(h+1)/√n by quadratic gambler strip (strict crossing survival bounded using wall h+1); hence
 P(τ_h>n_j)≤C(H_j+1)/(H_j² q_j²)=o(1)
uniform h≤H_j. On τ_h≤n_j, actual overshoot O_h=S_τ−h lies within q_j^-3 of shifted grid q_j^-1ℤ−h. Let f_{j,h}(x)=dist(x,q_j^-1ℤ−h), globally 1-Lipschitz, bounded 1/(2q_j). Then
 E f_{j,h}(O_h)≤q_j^-3 + (1/(2q_j))P(τ_h>n_j)=o(1/q_j)
uniform h≤H_j.

Equilibrium overshoot O of strict ascending ladder J has density P(J>y)/EJ by nonarithmetic Blackwell renewal. J≥1−a on first-positive-step event probability a≥1/3, J≤1. Thus density bounded below by c>0 on fixed y∈[0,1/4]. For any shifted grid q^-1ℤ−h and q large, integral of distance-to-grid on [0,1/4]≥c'/q uniformly shift: at least c q complete grid cells inside interval, each triangular area 1/(4q²). Therefore E f_{j,h}(O)≥c''/q_j. Kantorovich dual test gives
 W1(O_h,O)≥c/q_j   for every 0<h≤H_j, all sufficiently large j.
This is uniform over seam heights, not just one bad sequence. It does not contradict qualitative convergence for h→∞ with fixed law.

## Uniform threshold-tip overshoot obstruction (stronger direct rare-kernel barrier)

For unrestricted one-root branching walk at any generation n, every path position X=K−na, so maximum M_n same affine grid; for n≤n_j its distance to q_j^-1ℤ≤q_j^-3 deterministically. Define normalized all-time threshold success occupation P_h with weights β^h/U_h on Σ_n 1_{M_n≥h}, U_h=β^hΣ P(M_n≥h). For fixed law, U_h bounded below for all sufficiently large h by Mallein lower on n~A h² (or qualitative nonarithmetic U_h→D_*>0 from rate-free Poisson lemma). Under P_h, tip overshoot O_tip=M_n−h. Weighted occupation of n>n_j is
 ≤C(1+h+ln n_j)/(U_h √n_j)
 ≤C(1+H_j+ln n_j)/(H_j² q_j²)=o(1)
uniform h_large≤h≤H_j, by standard Mallein terminal upper. Thus same distance-to-shifted-grid test yields actual expectation o(1/q_j) uniformly these thresholds. Limiting tip overshoot law Exp(rate lnβ) from qualitative U_{h+x}/U_h→1 has density bounded below on [0,1/4], test expectation≥c/q_j. Hence
 W1(Law_{P_h}(O_tip), Exp(lnβ))≥c/q_j
uniformly h_large≤h≤H_j. This uses the actual unrestricted marked terminal occupation, not just ladder renewal coupling. Bounded test sup≈1/q_j; unbounded overshoot tails unnecessary.

## Consequence for seam strategy, not speed counterexample

Take N_j=floor(β^{H_j}), L_j=log_βN_j≤H_j, L_j∼H_j, l_j=log_βL_j∼exp(q_j)/lnβ. Then c/q_j≫l_j^-p for EVERY fixed p>0. Any adaptive seam residual threshold r_N ≤L_N (and in particular r=o(L) needed short marks/bulk starts) along N_j lies in the above obstructed range if r→∞. Thus no choice of seam growth scale below available front width can generally guarantee arbitrary inverse-polylog convergence in overshoot W1 or terminal marked overshoot metric for arbitrary irrational affine laws. This rigorously defeats the naive qualitative→quantitative diagonalization by choosing a sufficiently large seam.

It is NOT a counterexample to exact fine speed: these discrepancies oscillate on spatial mesh 1/q_j and may disappear when integrating smooth signed M/D tests or through arithmetic corrections. A rate-free transfer must exploit weak-test cancellation/effective arithmetic approximations with controlled error; cannot assume packet BL/W1 convergence at o(l^-p) from pure nonarithmetic. The same path construction can produce arbitrarily poor apparent renewal rates by growth of next partial quotient. 