# Adversarial review of the harmonic lower examples

28 December 2026. The proposed negative answers to Aleksandrov–Peller §§3.8 and 3.9 work. The simplest lower example has a \(C^1\) boundary function and a harmonic extension failing even scalar Lipschitzness. The bounded oscillation variant can make the harmonic extension Lipschitz, and the shrinking oscillation variant can make it \(C^1\) up to the whole boundary while still violating operator Lipschitzness. These are separate statements. Bounded oscillations of nonvanishing amplitude alone do not give a continuous normal derivative at the accumulation point.

I checked arXiv:1611.01593v1, pp. 69–72. Section 3.8 defines modified Cauchy transforms of complex Radon measures on the **entire complement** satisfying (3.8.1), with the extra linear term allowed in the space bearing subscript infinity. The harmonic question is immediately after Theorem 3.9.8. The definition of “upper halfplane” on p. 70 prints \(\mathrm{Re}\,\zeta>0\), while the later boundary is \(\mathbb R\). Use \(\mathrm{Im}\,\zeta>0\) explicitly. Rotation gives the corresponding right half-plane statement.

## Boundary estimates

Let \(\psi\ge0\) be smooth, even, nonzero and supported in \(1<|x|<7/5\). Put \(t_j=2^{-j}\), \(j\ge1\), and
\[
 g(x)=\sum_{j\ge1} b_j t_j\psi(x/t_j),\qquad
 |b_j|\le C/\log(j+2).
\]
The supports are disjoint. Thus \(g\) is smooth away from zero, \(g(0)=g'(0)=0\), and \(g\in C_c^1\) because \(b_j\to0\). It vanishes for \(|x|\ge7/10\).

Here are details checking the operator estimate. On \(A_i=\{t_i\le |x|<2t_i\}\), put \(d(x)=g(x)/x\). Then \(\sup_{A_i}|d|\lesssim1/\log(i+2)\). For \(|i-j|\le1\) use the divided difference of just the one or two contributing bumps. Each bump has Schur norm at most \(C_\psi |b_i|\) by the first Fourier moment after scaling, including its diagonal derivative. Blocks at a fixed offset have disjoint domains and ranges. Pairs involving zero are controlled by \(d\). For \(|x|\ge1\) and \(g(y)\ne0\), expand \(1/(x-y)\) using \(|y/x|\le7/10\). Restrict to the support before expanding. This avoids a potential endpoint issue near \(|y|=1\).

For \(j\ge i+2\),
\[
 \frac{g(x)-g(y)}{x-y}
 = d(x)+(d(x)-d(y))\sum_{\nu\ge1}(y/x)^\nu .
\]
For fixed offset \(j-i=l\ge2\), each power on a block is a separated product costing at most \(2^{-(l-1)\nu}\). Sum the powers and offsets absolutely, then use symmetry for the reverse orientation. The leading \(d(x)\) term is multiplied by the upper triangular mask. The omitted first offset is harmless. Split the indices into \(I_k=[2^k,2^{k+1})\cap\mathbb N\). On one \(I_k\), the mask costs \(O(k+1)\) by the one-sided Dirichlet kernel bound on \(2^k\) block labels, uniform in block dimensions. Its product with \(d(x)\) is bounded uniformly and these blocks form a direct sum. On \(i\in I_k,j\in I_l,k<l\), use the row vector \((k+1)d(x)e_k\) and column vector \(\sum_{q<l}e_q/(q+1)\). Both vector norms are uniformly bounded. This proves the required Schur bound on the line, in fact commutator Lipschitzness.

For the circle one can take \(g(\theta)\) in angular coordinates \(-\pi\le\theta<\pi\). Multiply its ordinary divided difference by
\[
 e^{-i\phi}\frac{\theta-\phi}{e^{i(\theta-\phi)}-1}.
\]
Where the numerator of the original quotient is nonzero, \(|\theta-\phi|\le\pi+7/10\). The apparent singularity of the scalar factor at zero is removable. Cut it off smoothly before \(\pm2\pi\) and use its absolutely integrable Fourier transform. This gives the circle Schur bound and avoids any branch problem at the antipode. The Fourier and factorization arguments can be read on finite spectral lists and passed to general bounded normal operators by spectral rounding in operator norm.

## Half-plane profile and regularity

Write \(U=P[\psi]\) for the upper-half-plane Poisson integral. Its derivatives are bounded on bounded closed half-disks, by the smooth Fourier transform formula. Its boundary is zero near the origin, so
\[
 U(w)=c_\psi\operatorname{Im}w+O(|w|^2),\qquad
 \nabla U(w)=(0,c_\psi)+O(|w|),\qquad
 c_\psi=\frac1\pi\int\frac{\psi(t)}{t^2}\,dt>0.
\]
At \(|w|\ge2\), \(U(w)=O(|w|^{-1})\), \(\nabla U(w)=O(|w|^{-2})\) by the Poisson kernel. Bounds with enlarged constants hold down to \(|w|=1\). For \(G=P[g]=\sum_j b_j t_j U(w/t_j)\), \(2^{-n-1}<|w|\le 2^{-n}\), put \(S_n=\sum_{j\le n} b_j\). The estimates give
\[
 \nabla G(w)=(0,c_\psi S_n)+O(R_n),\qquad
 G(w)=c_\psi S_n\operatorname{Im}w+O(|w|R_n),
\]
\[
 R_n=C_\psi\left(\sum_{j\le n}|b_j|2^{j-n}
           +\sum_{j>n}|b_j|4^{n-j}\right)
     \lesssim1/\log(n+2).
\]
These follow on the boundary away from zero too, by differentiating the convergent tails. At the dyadic points the sharper formula is
\[
 G(it_n)/t_n=c_\psi S_n+
 O\left(\sum_j |b_j|4^{-|j-n|}\right),
\]
by directly integrating \(\psi(u)/(u^2+4^{j-n})\). In particular bounded \(S_n\) gives bounded gradient and hence a Lipschitz extension. If \(S_n\to S\), the function is \(C^1\) up to the whole boundary with the stated limiting gradient, by both the gradient and value estimates. An actual \(C^1\) extension through the line can be obtained for \(y<0\) from \(3G(x,-y)-2G(x,-2y)\). At infinity the function is \(O(|w|^{-1})\).

For \(b_j=1/\log(j+2)\) the quotient is comparable to \(n/\log(n+2)\). This is already a negative answer to the harmonic question. In fact the value estimate gives the same order at every sufficiently small height, with \(n=\lfloor\log_2(1/h)\rfloor\).

## Disk transfer, with two options

The cleanest exact transfer uses the conformal variable \(w=i(1-z)/(1+z)\). Take \(G(w)\) inside the disk and \(g(\tan(\theta/2))\) on the boundary, with value zero at \(-1\). Harmonicity is preserved and continuity at the antipode follows from decay. Smoothness there follows from the Poisson representation: near infinity it is the imaginary part of \(\pi^{-1}\int g(t)/(t-w)\,dt\), analytic in \(1/w\) near zero for real \(g\). For boundary divided differences first use the finite real coordinates \(x=\tan(\theta/2)\), \(v=\tan(\phi/2)\) within \([-2,2]\). The ratio \((x-v)/(z(x)-z(v))\) factors into bounded one-variable factors there, since \(z(x)=(i-x)/(i+x)\). For mixed pairs with \(|x|\le7/10\), \(|v|>2\), expand \(1/(x-v)\) geometrically and absorb the factor \(i+v\) by \(v^{-1}\). This covers the antipode by a limit. Thus the boundary is commutator Lipschitz. The line points \(it_n\) correspond exactly to disk points \(z_n=(1-t_n)/(1+t_n)\), with inward distance \(d_n=2t_n/(1+t_n)\). There is no additive error of constant size in the profile.

If one keeps the angular function \(g(\theta)\) instead, compare the disk Poisson integral at \(r=1-y\) with the line integral. Its quotient by \(y\) is
\[
 \frac1\pi\int g(t)\frac{1-y/2}{y^2+4(1-y)\sin^2(t/2)}\,dt .
\]
The discrepancy from \(G(iy)/y\) equals
\[
 c_*+O(y\log(2/y)),\quad
 c_*=\frac1\pi\int g(t)\left(\frac1{4\sin^2(t/2)}-\frac1{t^2}\right)dt .
\]
Indeed replacing the \(1-y\) and \(1-y/2\) factors costs \(O(y)\int |g(t)|/(y^2+t^2)dt\), and \(|g(t)|\lesssim |t|\). For the sine correction without those factors, subtract its value at \(y=0\); the pointwise difference is \(O(\min(1,y^2/t^2))\) by \(4\sin^2(t/2)=t^2+O(t^4)\) on the support. The constant \(c_*\) is a harmless affine term, but an unspecified \(O(1)\) error alone would be insufficient for the shrinking variant. For full gradient regularity, use coordinates \(w=x+iy\), \(z=e^{iw}\). The periodic Poisson extension equals the line Poisson integral of the periodic continuation, whose discrepancy from \(G\) is a smooth harmonic function near zero coming from distant periods. Indeed the Poisson integrals on the distant translates and all their local derivatives sum absolutely by the \(O(k^{-2})\) tail after translating by \(2\pi k\).

## Bounded and shrinking oscillations

Use blocks of shell indices \(N\le j<2N\), \(N=2^k\) large, and set \(L=\lceil\log(N+2)\rceil\). Prescribe \(S_N=S_{2N}=0\). At regularly spaced peaks \(n_l=N+lL\) in \([5N/4,7N/4]\), prescribe \(S_{n_l}=(-1)^l e_k\) with \(0<e_k\le1\). Interpolate linearly at integer indices between prescribed values, including endpoints, and put \(b_j=S_j-S_{j-1}\). Equivalently use only the first and last zero and the indicated interior peaks. Then \(|b_j|\lesssim e_k/L\) on the block, which meets the boundary norm hypothesis. At the peaks the error in the line quotient is \(O(e_k/L+2^{-cN})\) because distant blocks are at least \(N/4\) indices away. The analogous disk quotients are as above. The choice \(e_k=1\) gives a scalar Lipschitz extension. Every \(e_k\to0\) gives \(C^1\) up to the boundary. If \(e_k\log N\to\infty\) along a subsequence then the operator Lipschitz norm diverges. For example \(e_k=k^{-1/2}\) gives a \(C^1\) example. One may prescribe any sufficiently slowly vanishing loss, e.g. \(e_k=1/\log(k+2)\). Merely assuming \(e_k\to0\) cannot force the lower bound to diverge.

There are \(r\asymp N/L\) peaks. For the line use the distance coordinate \(x_l=t_{n_l}\). For the conformal disk use \(x_l=2t_{n_l}/(1+t_{n_l})\), and for the angular disk use \(x_l=t_{n_l}\). The quotient of adjacent distances is at most \(2^{1-L}\). After subtracting an affine term if necessary, write the corresponding values as \(q_l=x_l(c(-1)^l e_k+o(e_k))\), uniformly on a subsequence with \(e_k\log N\to\infty\). Here \(c>0\). For \(l<m\) the divided difference equals \(c(-1)^l e_k+o(e_k)\), since \(x_m/x_l\le2^{1-L}\). Set \(D_{ll}=0\) and
\[
       D_{lm}=\frac{(-1)^l-(-1)^m}{2(m-l)},\qquad
       K_{lm}=D_{lm}/(x_l-x_m)\quad(l\ne m),\qquad K_{ll}=0.
\]
The real symmetric \(D\) has norm at most \(\pi\) by the discrete Hilbert matrix, and \(K\) is skew. The output commutator paired against the normalized constant vector is at least \(c' e_k\log r\) by summing over opposite parities. An affine term alters the norm by \(O(1)\), harmless here. Further \(\|K\|\lesssim 1/x_r\): in row \(l\), earlier indices cost \(O(1/x_l)\) by geometric decay, later indices \(O(\log(2+r-l)/x_l)=O(1/x_r)\). The same bound holds for column sums. For the actual radial normal matrix \(A\), the input commutator is \(iD\) or \(-D\).

To pass to a prescribed norm budget \(h\), take \(n=\lfloor\log_2(1/h)\rfloor\) and choose \(N\) dyadic with \(n/8<N\le n/4\). Thus \(x_r\gtrsim\sqrt h\). With \(U=\exp(c_0 h K)\) and \(c_0\) an absolute small constant, the input changes by at most \(h\). The error from linearizing the output is at most \((c_0 h)^2\|K\|\|[f(A),K]\|\), which can be absorbed. The resulting lower bound is \(c h e_k\log\log(1/h)\) for divergent profiles as above, on all large scales where the selected profile has this growth. For an arbitrary subsequence use the corresponding budgets \(h=2^{-4N}\).

## Why the measure question follows

For circle poles \(|\zeta|>1\) use the analytic extension \((\zeta-z)^{-1}\). For \(|\zeta|<1\) use \(-\bar z/(1-\zeta\bar z)\), whose boundary values are \((\zeta-z)^{-1}\). Pair differences of these functions factor as \(z-w\) or \(\bar w-\bar z\) times a pair of reciprocals. The absolute squares of each denominator reciprocal have values bounded by the Poisson integrals of their values on the circle by subharmonicity. On the circle the two denominator moduli equal \(|\zeta-z|\). Consequently each reciprocal family has uniformly bounded \(L^2(d|\mu|)\) norm on the closed disk, with square at most the measure constant in (3.8.1). This gives uniform operator Lipschitz control by Schur factorization on finite spectral lists, then rounding. For interchanging Poisson integration with \(\mu\), retain the modified kernel: the absolute integrated difference from the basepoint is bounded by the measure constant times the distance to that basepoint by Cauchy–Schwarz. This avoids any assumption of finite total variation at infinity. A linear summand is harmless.

For the line use basepoint zero and split at \(|\zeta|=2\). On the near part the measure has finite mass at most \(4\|\mu\|_M\), and the absolute first-order Cauchy potential is bounded uniformly on the real line by Cauchy–Schwarz. Its bounded Poisson extension is obtained by \((\zeta-z)^{-1}\) for lower poles and \((\zeta-\bar z)^{-1}\) for upper poles. The squared reciprocal families obey the same bound as on the real line by \(|\zeta-z|\ge|\zeta-\Re z|\) for lower poles and its reflected counterpart. Thus this part is operator Lipschitz on the upper half-plane. The remaining boundary function is bounded because the original examples are bounded and the near part is bounded. Near zero it is real analytic, by the subtracted Cauchy integral for \(|\zeta|>2\) and the allowed affine term, using \(\int|\zeta|^{-2}d|\mu|<\infty\). Its Poisson extension is smooth up to a neighborhood of zero. To see this split by a smooth boundary cutoff there. The remote part extends smoothly through that interval by the Poisson formula and absolute convergence of the differentiated kernels. The local smooth compactly supported data have a smooth one-sided extension by the Fourier formula, admitting a \(C^4\) extension across the boundary by a finite reflection matching four derivatives. A compact cutoff of this local \(C^4\) extension has integrable first Fourier moment in two variables and is operator Lipschitz. This establishes local operator Lipschitzness of the full extension. Neither an integral of the affine term alone against the half-plane Poisson kernel nor an unmodified far Cauchy integral is required.

The simplest positive-shell example already contradicts the scalar consequence of these bounds. The shrinking oscillation example shows the stronger failure even with a \(C^1\) harmonic extension. All counterexamples are real-valued and their boundary membership in \(\mathrm{CL}\) follows from the Schur calculation above.

## Stronger and simpler global line measure argument

The line cutoff can be entirely omitted. Split \(\mu\) by half-plane. In the closed upper half-plane put \(T_\zeta(z)=z\) for lower poles and \(T_\zeta(z)=\bar z\) for upper poles, and set
\[
 B(z)=\int\left(\frac1{\zeta-T_\zeta(z)}-\frac1\zeta\right)d\mu(\zeta).
\]
The squared reciprocal integrals remain bounded by \(M=\|\mu\|_M\) by projection onto the real axis. Cauchy–Schwarz yields absolute convergence and Lipschitz continuity. Harmonicity follows by the mean value formula, since absolute integrated differences on any compact disk are uniformly bounded by \(M|z|\). Moreover \(B(z)=o(|z|)\) uniformly as \(|z|\to\infty\). Indeed the part on \(|\zeta|\le R\) has finite mass at most \(R^2 M\), giving a uniform bound via Cauchy–Schwarz. The tail divided by \(|z|\) is bounded by \(M^{1/2}(\int_{|\zeta|>R}|\zeta|^{-2}d|\mu|)^{1/2}\), tending to zero as \(R\to\infty\). Thus any bounded boundary function \(g=c+ax+B(x)\) has \(a=0\). The difference \(P[g]-c-B\) vanishes on the line and has sublinear growth. Its odd harmonic reflection is entire and sublinear, hence zero by the gradient estimate. This identifies the global Poisson extension without interchanging a singular integral at infinity.

For finite spectral matrices \(A,D\), pair the difference of these integrals against unit vectors. For each pole the matrix integrand factors as \(R_\zeta(A) X_\zeta R_\zeta(D)\), where \(R_\zeta\) is the corresponding denominator reciprocal and \(X_\zeta=A-D\) or \(A^*-D^*\). On the circle the same proof uses \(X_\zeta=D^*-A^*\) for inner poles. Every \(X_\zeta\) has the same norm. Applying Cauchy–Schwarz to the two vector factors over the **whole** pole space gives \(M\|A-D\|\), with no factor two. For the circle the full squared reciprocal bound follows by integrating the same Poisson majorant for all poles at once. Spectral rounding gives the general result.

## Independent sharp scalar upper bound

Normalize the boundary operator Lipschitz seminorm to one and suppose the data are bounded by one on the line, or subtract a constant on the circle. At a fixed boundary point use addition in line or angular coordinates to make it the origin. Let \(t_i=u2^{-i}\), \(1\le i\le n\), \(1\le u\le2\), and
\[
 d_i^\pm=(g(\pm t_i)-g(0))/t_i,\qquad
 M_{ij}=\frac{g(t_i)-g(-t_j)}{t_i+t_j}.
\]
Then \(|d_i^\pm|\le1\), and \(M\) is a Schur multiplier of norm at most one. Indeed for line data use the skew block derivative on the two spectral lists, prescribing the upper right input commutator arbitrarily. For angular data apply the line argument to \(s\mapsto g(e^{is})\), since the unitary exponential is operator Lipschitz with constant one. Multiply the discrete Hilbert matrix \(H_{ij}=1/(j-i)\), with zero diagonal, by \(M\), then pair against the normalized constant vector. For \(i<j\), \(M_{ij}-M_{ji}=d_i^++d_i^-+O(2^{i-j})\). Thus
\[
 \left|\sum_{i=1}^n(d_i^++d_i^-)\mathcal H_{n-i}\right|\lesssim n,
 \qquad \mathcal H_q=\sum_{j=1}^q 1/j.
\]
Replacing all weights by \(\log(n+1)\) costs \(O(n)\), since the sum of \(\log((n+1)/(n-i+1))\) is \(O(n)\). Integrate the resulting bound on the unweighted sum against \(du/u\) on \([1,2]\). This yields
\[
 \left|\int_{2^{-n}}^1\frac{g(t)+g(-t)-2g(0)}{t^2}\,dt\right|
 \lesssim n/\log(n+1).
\]
At height \(h\asymp2^{-n}\) the radial Poisson difference divided by \(h\) is \(1/\pi\) times this last integral plus \(O(1)\), by ordinary Lipschitzness on the central interval and in the error from replacing \(t^2+h^2\) by \(t^2\), and boundedness on the tails. Use the same angular comparison as above on the circle. Uniform radial control gives the same full scalar modulus by translation in the tangential variable and the Poisson semigroup. On the disk use \(z=e^{i(x+iy)}\) for \(|z|\ge1/2\) and an interior gradient estimate on the rest. This recovers the sharp scalar rate \(h\log(1/h)/\log\log(1/h)\) under these normalizations.
