# Finite tests and the trace norm on arbitrary bounded normal operators

28 December 2026. I found no gap in the proposed Fourier cutoff argument. It gives equivalence up to an absolute factor between the finite-matrix and all-bounded-operator seminorms. I would not assert equality of their best constants by this argument.

## Precise statement

Let $F\subset\mathbb C$ be closed. Suppose $\|f(N)-f(M)\|_1\le L\|N-M\|_1$ for all finite matrices normal with spectra in $F$. Scalar tests give a global $L$-Lipschitz bound on $F$, so no extra regularity is needed. For arbitrary bounded normal $N,M$ on possibly different spaces and bounded $R$ from the second space to the first, write $N=X_1+iX_2$, $M=Y_1+iY_2$, $D_j(R)=X_jR-RY_j$. If both $D_j(R)$ are trace class then
\[
 \|f(N)R-Rf(M)\|_1\le C L(\|D_1(R)\|_1+\|D_2(R)\|_1).
\]
In particular $R=I$ proves the desired assertion, since each real or imaginary part of $N-M$ has trace norm at most $\|N-M\|_1$. The reverse implication for finite tests is immediate. One can run the proof on any fixed compact subset of $F$ containing the two spectra.

## Audit

1. In finite dimension differentiate the unitary orbit of $N\oplus M$ with skew generator having off-diagonal blocks $R,-R^*$. The trace norm is the sum of the two off-diagonal block norms. Dropping one output gives upper bound $L(\|NR-RM\|_1+\|N^*R-RM^*\|_1)\le2L\sum_j\|D_j(R)\|_1$. This works for complex $f$ without claiming a factor of two on its output.
2. If $R$ is finite rank and the spectra finite, reduce on the left to the span of all spectral projections applied to $\operatorname{ran}R$ and on the right to their analogues for $\operatorname{ran}R^*$. Both spaces are finite-dimensional reducing spaces. For bounded normal operators use nearest spectral rounding with values in the original spectra. For a fixed trace class $R$ the ideal property controls each change in trace norm. Approximate $R$ by finite-rank operators to justify the estimate for every trace class $R$. This step alone does not apply to $R=I$ in infinite dimension.
3. Choose $\chi\in C_c^\infty(\mathbb R^2)$ equal to one near zero. Put $a_j(z)=(\chi(z/2)-\chi(z))z_j/|z|^2$, with zero at zero. Then $b_j(z)=\sum_{k\ge0}2^{-k}a_j(2^{-k}z)=(1-\chi(z))z_j/|z|^2$. The Fourier density of each dilate has the same $L^1$ norm as that of $a_j$. The weighted series therefore converges in Fourier $L^1$ as well as uniformly. No spatial integrability of $b_j$ is needed.
4. For a function $m$ with integrable Fourier density define $M_{m,\epsilon}(T)$ by integrating $e^{i\xi\cdot X/\epsilon}T e^{-i\xi\cdot Y/\epsilon}$ against that density. Its norm on both bounded operators and trace class is at most the density's $L^1$ norm, independently of $\epsilon$. These are norm Bochner integrals since the coordinates are bounded. For fixed $\epsilon$, rounding $X,Y$ in operator norm gives convergence by dominated convergence. On finite spectra this acts by $m((x-y)/\epsilon)$ on each block. Hence for bounded $R$,
\[
 R_\epsilon=\sum_j\epsilon^{-1}M_{b_j,\epsilon}D_j(R)
            =(I-M_{\chi,\epsilon})R.
\]
The pointwise identity used here is $\epsilon^{-1}\sum_j b_j((x-y)/\epsilon)(x_j-y_j)=1-\chi((x-y)/\epsilon)$, also at $x=y$. Pass from finite spectra in **operator norm at fixed $\epsilon$**. In particular the rounded $D_j(R)$ may have infinite trace norm during this identity proof. Trace membership of $R_\epsilon$ follows from the first formula on the actual pair. Coordinate multiplication commutes through the Fourier integrals. Thus $D_j(R_\epsilon)=(I-M_{\chi,\epsilon})D_j(R)$, with trace norm at most $(1+\|\widehat\chi\|_1)\|D_j(R)\|_1$ in a normalized Fourier convention. There is no need for a uniform trace bound on $R_\epsilon$ itself.
5. For the cutoff error a direct finite-spectrum argument avoids any issue about infinite spectral support. First round the pair using points in the original compact spectra. Partition the plane into half-open squares of side $\epsilon$ and put $Z=M_{\chi,\epsilon}(R)$ for this rounded pair. A nonzero block $P_a Z Q_b$ requires $b-a$ in a fixed finite set depending only on the support of $\chi$. On each such pair of nonempty squares choose a spectral point in the first one and subtract its $f$-value from both functions. The block of $f(N)Z-Zf(M)$ has norm at most $2\omega_f(C\epsilon)\|Z\|$, using the modulus on the union of the original spectra. For each fixed displacement $b-a$ the blocks have pairwise orthogonal domains and ranges, so the norm of their sum is bounded by the supremum. Sum over the bounded number of displacements and use $\|Z\|\le\|\widehat\chi\|_1\|R\|$. Passing to the actual pair at fixed $\epsilon$ by operator norm continuity gives
\[
 \|f(N)M_{\chi,\epsilon}(R)-M_{\chi,\epsilon}(R)f(M)\|
 \le C_\chi\,\omega_f(C_\chi\epsilon)\|R\|.
\]
No assumption that $M_{\chi,\epsilon}(R)$ vanishes in operator norm is valid or needed. At the spectral diagonal it may equal $R$.
6. Apply step 2 to $R_\epsilon$. Step 4 bounds the trace norms of the inputs uniformly, and step 5 gives operator norm convergence of the outputs as $\epsilon\downarrow0$. Trace norm lower semicontinuity follows by testing against arbitrary finite-rank contractions, valid also on nonseparable spaces. This finishes the proof.

## Consequences and limits

This fills the continuous-spectrum caveat in the compact-normal characterization. A continuous plane function preserves trace class for all compact normal pairs exactly when it belongs to ordinary $OL_{S_1}$ on some closed disk about zero, tested on all bounded normals there. The compact direct sum argument is still needed for necessity. The proof above uses no regularity stronger than continuity once a finite bound is known, and handles every closed planar set. With the analogous finite tests it also works for $1\le p<\infty$ by Schatten norm lower semicontinuity, and for higher-dimensional commuting tuples, with dimensional constants.

For ordinary operator norm the finite testing implication is even shorter. With finite spectra and arbitrary unit vectors $u,v$ take the left reducing span of the left spectral projections of $u$ and the right reducing span of the right spectral projections of $v$. Compress $R$ between those two spans. Every block commutator there is the compression of its original, and the $u,v$ pairing of the output is unchanged. The finite-dimensional skew-generator argument now uses the maximum of the two block norms. Taking the supremum over $u,v$ and rounding spectra in operator norm proves the bounded-operator statement, even with the optimal constant for ordinary differences.
