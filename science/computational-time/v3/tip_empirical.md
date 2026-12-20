# Finite samples near a tip

The experiment compares the cap in the proof of **tip.md** with the points selected by empirical successor counts. It finds a sizable finite selection bias. An analytic correction cancels its leading term under homogeneity. The rank test itself does not assume homogeneity.

## Experiment in four dimensions

The program **tip_sample.cpp** draws 96 independent orders per setting. The two windows are the unit cube with coordinate order and the Lorentz interval from \((0,0)\) to \((1,0)\) in one temporal and three spatial coordinates. In the latter, the smaller of \(t,1-t\) is \(U^{1/4}/2\) for uniform \(U\), the half is chosen by a fair coin, and the spatial point is uniform in the ball of that radius. This samples the volume law by slicing.

For each order, three selections use the same points.

- **Cap** uses \(\ell(y)\le s\), with \(s^4=(m/N)|W|/|C|\). The number of selected points is random with mean \(m=128\). In the cube \(\ell(y)=\sum y_i\) and \(|W|/|C|=24\). In the Lorentz case \(\ell(t,x)=4t\) and the ratio is 32.
- **Population** uses the \(m\) smallest exact deficits \(q\). In the cube, \(q(y)=1-\prod_i(1-y_i)\). In the Lorentz case, \(q(t,x)=1-((1-t)^2-\|x\|^2)^2\). This separates the effect of the shape of the selected region from noise in estimating ranks.
- **Rank** uses the \(m\) largest observed successor counts with ties broken by input index. This is the selection available from the finite order alone.

The tables report means with Monte Carlo standard errors in parentheses. Each replicate contributes one estimate, accounting for overlap among pairs or triples. The difference is paired within an order. The corrected column applies the formula in Section 3 to each order separately.

| Model | \(N\) | \(10^3 p\) cap | Population | Rank | Rank minus cap |
|---|---:|---:|---:|---:|---:|
| Lorentz | 4,096 | 14.95 (0.41) | 20.26 (0.49) | 20.39 (0.48) | 5.45 (0.18) |
| Orthant | 4,096 | 14.03 (0.37) | 19.09 (0.48) | 19.03 (0.49) | 5.00 (0.18) |
| Lorentz | 65,536 | 14.16 (0.39) | 16.44 (0.44) | 16.48 (0.44) | 2.32 (0.12) |
| Orthant | 65,536 | 14.06 (0.33) | 15.89 (0.33) | 15.92 (0.33) | 1.87 (0.12) |

| Model | \(N\) | \(10^6 b\) cap | Population | Rank | Rank minus cap | Corrected |
|---|---:|---:|---:|---:|---:|---:|
| Lorentz | 4,096 | 618.8 (33.9) | 1167.4 (52.2) | 1185.7 (51.6) | 566.9 (28.2) | 554.5 (10.3) |
| Orthant | 4,096 | 447.2 (24.3) | 847.3 (42.5) | 848.2 (43.6) | 401.0 (23.3) | 448.7 (7.1) |
| Lorentz | 65,536 | 586.8 (31.5) | 799.3 (41.7) | 801.6 (41.2) | 214.8 (15.3) | 574.9 (10.9) |
| Orthant | 65,536 | 433.3 (20.4) | 557.6 (21.6) | 564.1 (22.4) | 130.9 (11.9) | 441.3 (7.8) |

Exact cap targets are \(10^3 p=14.286\) rounded for both, and \(10^6 b=577.201\) for the Lorentz cone or \(461.760\) for the orthant. At \(N=4096\) even the mean orthant rank statistic exceeds the *limiting* Lorentz ceiling. A finite sample cannot be classified by applying that ceiling directly. The population and empirical rankings swap only 0.53% to 1.90% of the retained indices on average across settings. Most of the observed bias already occurs with perfect knowledge of the population deficits.

The correction brings the means substantially closer in this run, with residual error visible in the larger orthant setting. Standard errors here describe averages over 96 orders. They are smaller than the variation across individual orders by a factor of \(\sqrt{96}\). The experiment holds \(m\) fixed to isolate selection bias and does not test an asymptotic rate requiring \(m\to\infty\).

## 2. Uniform error bounds for arbitrary cones with uniform sampling

Use \(D,d,W,C,B,\ell,q\) as in **tip.md**. Extend \(q(y)\) to \(y\in K\) by the volume fraction lost from \(W\) on intersection with \(W-y\). Fix \(z\in B\). Project \(W\) along \(z\) onto a complementary hyperplane, use uniform probability on the projection, and denote the lengths of the parallel chords in units of \(z\) by \(L\). By slicing,
\[
 q(tz)=\frac{\mathbb E\min(t,L)}{\mathbb E L}\quad(t\ge0).
\]
Almost every chord is positive. The derivative at zero is \(\ell(z)=1\), so \(\mathbb E L=1\). By convexity the chord length is concave on the projection. Using the closure of the window, a longest chord has length at least one. Contracting the projection toward its location by a factor \(1-u\) gives a subset on which \(L\ge u\), of relative volume \((1-u)^d\). Consequently
\[
 t-\frac d2 t^2\ \le\ \int_0^t(1-u)^d\,du\ \le\ q(tz)\ \le\ t
 \qquad (0\le t\le1).
\]
Also \(q(tz)\ge1/D\) for \(t\ge1\). For \(t<1\), the overlap has positive volume, so \(tz\preceq e\). Since \(\ell(e)=D\) by homogeneity of volume, \(C\subset W\subset DC\) up to boundaries. Thus \(r\le s\le Dr\) for \(r=(m/N)^{1/D}\). These estimates supply dimension-only constants in the shell argument and therefore in the probabilistic rate of **tip.md** under uniform sampling. The assertion here does not cover unknown nonuniform densities.

## 3. Leading bias for homogeneous cones

Suppose the linear automorphism group of \(K\) acts transitively on its interior. With \(V(x)=|(0,x)|\), define \(\ell_x=\nabla\log V(x)\), \(\ell=\ell_e\), and \(A=-\nabla^2\log V(e)\). These derivatives exist and \(A\) is positive definite. Indeed
\[
 V(x)\int_{K^*}\exp(-a\cdot x)\,da
\]
is constant by transitivity and change of variables in the dual cone \(K^*\). The integral is analytic in the interior by exponential decay, and the Hessian of its logarithm is a positive definite covariance matrix.

For \(j=0,1,2\), let \(\mathbb E_j\) denote expectation on \(B\) tilted from uniform by \(V(z)^j\). We first compute
\[
 \mathbb E_j[z^\top A z]=\frac{j+2}{D(j+1)+1}. \tag{1}
\]
To prove this define \(L_j(a)=\int_K e^{-a\cdot y}V(y)^j\,dy\). A linear cone automorphism \(g\) satisfies \(V(gx)=|\det g|V(x)\) and \(\ell_{gx}=g^{-\top}\ell_x\). Consequently \(L_j(\ell_x)/V(x)^{j+1}\) is constant. Differentiate its logarithm, using \(\nabla^2\log V(x)x=-\ell_x\) and invertibility, to obtain \(\nabla\log L_j(\ell_x)=-(j+1)x\). Differentiate once more at \(e\). Under the probability law proportional to \(e^{-\ell(y)}V(y)^j\,dy\), the mean is \((j+1)e\) and covariance is \((j+1)A^{-1}\). Moreover \(y=h z\) with independent \(h\sim {\rm Gamma}(D(j+1),1)\) and \(z\) distributed according to \(\mathbb E_j\). Since \(e^\top A e=D\), dividing \(\mathbb E[y^\top A y]\) by \(\mathbb E[h^2]\) proves (1).

Consider the population sublevel \(U_s\) of \(q\) with volume \(s^D|C|\). Along each ray,
\[
 q(hz)=h-c(z)h^2+O(h^3),\qquad c(z)=\tfrac12(1-z^\top A z).
\]
The Taylor expansion is uniform by compactness. Inverting on each ray at threshold \(u\) gives \(u+c(z)u^2+O(u^3)\). Taking the \(D\)-th root of the mean of the \(D\)-th power yields \(s=u+\mathbb E_0[c]u^2+O(u^3)\). Hence the radial boundary is \(h_s(z)=s+(c(z)-\mathbb E_0[c])s^2+O(s^3)\).

A point below a point of \(U_s\) in \(W\) also belongs to \(U_s\), since its successor fraction is at least as large. Therefore the predecessor fraction of \(hz\) within \(U_s\) is \(h^D V(z)/(s^D|C|)\). Its \(j\)-th moment \(J_j(s)\), divided by the corresponding planar cap moment \(J_j(0)\), satisfies
\[
 \frac{J_j(s)}{J_j(0)}
 =\mathbb E_j\!\left[(h_s(z)/s)^{D(j+1)}\right]
 =1+\frac{D(j+1)j(D-1)}{2(D+1)(D(j+1)+1)}s+O(s^2)
\]
by (1). For \(D=4\) the two linear coefficients are \(4/15\) and \(36/65\). For all \(D\), their ratio yields the correction
\[
 \widetilde b_N=b_N\left(\frac{p_D}{p_N}\right)^{3(2D+1)/(3D+1)},\qquad
 p_D=\binom{2D}{D}^{-1}.
\]
Assign zero on the exceptional event \(p_N=0\). For fixed dimension this event has probability tending to zero. In the experiment the exponent is \(27/13\).

To give the rate, compare the empirical selection to the sample in \(U_s\) instead of the planar cap. Its expected size is exactly \(m\). The radial derivative of \(q\) stays between \(1/2\) and 2 near zero, uniformly on \(B\). The empirical rank proof of **tip.md** therefore uses a shell of width \(O(\sqrt{s\log N/N})\) around the true population boundary. Its expected relative size is \(O(\sqrt{\log N/(Ns)})\). Conditional on the count, the same bounded tuple variance argument applies. Thus for \(j=1,2\) the empirical moments differ from \(J_j(s)\) by \(O_{\mathbb P}(m^{-1/2}+\sqrt{\log N/(Ns)})\). The correction is smooth near the positive limiting moments and cancels the linear term, so
\[
 \widetilde b_N-b(K,e)
 =O_{\mathbb P}\left(s^2+m^{-1/2}+\sqrt{\frac{\log N}{Ns}}\right).
\]
Taking \(m\) of order \(N^{4/(D+4)}\) gives \(O_{\mathbb P}(N^{-2/(D+4)})\). This rate uses homogeneous cones and uniform sampling. For other cones where the original rank test is consistent, the same correction with the true dimension still tends to one as a multiplier, without the improved rate guarantee.

## 4. Reproduction

Run **verify.py** with the full option or build the program with the command in its header. The generator is **mt19937_64** with seed \(271828183+10^6N+10000\,{\bf1}_{\rm Lorentz}+i\) for replicate \(0\le i<96\). The program checks exact cap identities with integer arithmetic, verifies sanity bounds, and compares a complete count to the accelerated search for the first order of each model at \(N=4096\).

For speed, the exact rank search starts with a provisional set of \(m\) candidates. A point can be skipped only when a lower bound on the number of nonsuccessors exceeds the worst provisional count. In the orthant, group potential successors by their smallest coordinate and count failures on that coordinate. In the Lorentz case, any successor \((s,w)\) of \((t,x)\) obeys \(s-\|w\|>t-x\cdot w/\|w\|\) for \(w\ne0\). Within each spatial octant the dot product with the unit direction is at most the norm of the components of \(x\) agreeing in sign with that octant. Histograms count only bins lying fully below these thresholds, with numerical slack in the Lorentz comparison. All remaining candidates are scored using actual comparisons against the full sample. Thus the population ranking accelerates the search and cannot set the empirical answer.
