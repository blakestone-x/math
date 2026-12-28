# Alternative direction recovery at trace norm

## Status

I have not proved the improved exponent. The following reductions separate the coherent longitudinal error in the current iteration from the genuinely dissipative component. They also identify why simply powering the one-step success observable does not work.

Write the column C in a fixed window as UR, with U_j R Hermitian and ∑ U_j* U_j=I. Let the polar of the final pinching be V, extended blockwise. Normalize Tr R=1. At p=1 one has exactly
\[
 \|(U-V)\sqrt R\|_2^2=2\epsilon.
\]
Writing F=VR−C gives FF*≤2εI, and more usefully Tr F R^+ F*≤2ε with the pseudoinverse. The same last inequality holds after every earlier pinching E in the window, replacing F,R by EF,ER. Indeed the two-by-two block with corners FF-weighted F R^+ F*, F, F*, R is positive. Apply E on each corner and take a Schur complement. The same bound up to factor 4 holds for D_i F with R replaced by E_i R, because E_{i-1} R≤2 E_i R. In particular for H_i=D_i R one has −E_i R≤H_i≤E_iR and the error V H_i−u_i⊗B_i has the right-weighted squared Hilbert–Schmidt bound O(ε). This is stronger information than an unweighted trace norm bound.

## Exact right-coordinate model

On the support of R let A_j=R^{-1/2} C_j R^{-1/2}. Then these are Hermitian contractions, as is each real unit linear combination. Indeed C_j=U_j R with U_j contractive and C_j Hermitian, so the support reduces each C_j and U_j maps it into itself. A_j is similar there to the restriction of U_j. The identities
\[
 U_j\sqrt R=\sqrt R A_j,\qquad \sum_j A_j R A_j=R
\]
hold on this support. Thus V_j√R−√R A_j is a common intertwining error with total squared Hilbert–Schmidt norm 2ε. For each prefix block P let R_P=√R P√R. Then
\[
 \sum_j A_j R_P A_j=\sqrt R\,U^*(I\otimes P)U\sqrt R .
\]
The family of these positive operators over a partition is approximately invariant under this selfadjoint completely positive transfer map, in the sense that the sum of squared Bures distances between inputs and outputs is ≤2ε. To see this, use the two factors (I⊗P)U√R and (I⊗P)V√R, whose Gram matrices are precisely the output and input. Their squared Hilbert–Schmidt distance upper bounds the squared Bures distance. For sibling projections P,Q at level i, every transverse direction v⊥u_i satisfies
\[
 R_P^{1/2} A_v R_Q^{1/2}=0,
\]
by the polar decompositions of P√R,Q√R and the exact zero cross block of C_v. The cross block norm for the parallel direction equals the trace norm of the same expression with A_{u_i}. The support of R_P leaks energy O(ε_P) under A_j applied to R_P^{1/2}, by projecting the above two factors off that support.

## Failure of one-step spectral concentration

For a d-leaf star choose central e_0 and leaves e_1,...,e_d. Put
\[
 V_j=e_0 e_j^*+d^{-1/2}e_j e_0^*,\quad
 D=\operatorname{diag}(1,d^{-1/2},\ldots,d^{-1/2}).
\]
Then ∑ V_j*V_j=I, V_jD is Hermitian and the channel fixes D². Yet for every unit real direction u the operator W_u=u·V satisfies W_u*W_u=uu*+d^{-1}e_0 e_0*. Hence the D-weighted trace of the sum of (W_u*W_u)^k over m directions is ≥m/√d for every k. Merely suppressing the perpendicular components without using selfadjointness of the cross block B_i cannot give the desired O(1) principal term.

A further obstruction to a direct square summation using only unweighted trace errors is the length-N truncated shift W, reversal H/N and Z the lost-coordinate projection. With H denoting normalized reversal one has WH=HW*, ZH of trace norm 1/N, but W^N H=0. This example alone lacks reversibility and is no counterexample to the target estimate. It indicates that the weighted polar identity or the selfadjoint transfer map is material.

The next promising target is a quantitative angular discrimination inequality for the paired states R_P,R_Q under the transfer map above, using both their common support leakage bound and the exact vanishing for every transverse direction. Pure powers of W lose a factor k in transporting the longitudinal commutator error. Even proving k^{1/2} instead of k with the weighted errors would substantially improve the planar upper exponent.
