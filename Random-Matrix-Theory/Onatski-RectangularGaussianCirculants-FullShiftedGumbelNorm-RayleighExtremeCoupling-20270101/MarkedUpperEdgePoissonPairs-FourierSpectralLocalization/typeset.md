# The complete marked upper-edge process of Gaussian rectangular circulants

Blake Stone — January 1, 2027

## Abstract

We strengthen the preceding shifted-Gumbel norm theorem for real Gaussian rectangular circulants to an upper-edge point-process theorem and Fourier spectral-subspace localization. Each limiting atom occurs twice in the eigenvalue process, because the real Fourier coefficients have identical conjugate-pair squared amplitudes. The distinct limiting atoms form a Poisson point process with the shifted-Gumbel intensity. Their frequency labels are uniform on the positive half-circle; the Fourier fluctuations in every fixed neighboring window have independent exponentially tilted laws, with explicit sinc-squared rates. The spectral projection belonging to each of the highest finitely many eigenvalue pairs converges in probability, in operator norm, to the projection onto the corresponding two truncated Fourier vectors. The proof preserves the exact conjugation dependence and gives a basis-free interpretation even if the two eigenvalues within a pair are distinct or the eigenvectors rotate inside the limiting two-dimensional subspace.

## 1. Statement

Use the notation of the preceding paper [P]: even \(n\), \(p/n=c\in(0,1]\) fixed, real iid Gaussian generating entries, and
\[
 A=C_{p,n}C_{p,n}^*/p=\sum_{j=0}^{n-1}X_jv_jv_j^*,
 \qquad v_j=p^{-1/2}(e^{2\pi i rj/n})_{r=0}^{p-1}.
\]
The \(X_j\) are independent standard exponentials for \(1\le j<n/2\), \(X_{n-j}=X_j\), and independent \(\chi^2_1\) at \(0,n/2\). Put
\[
 K_{ij}=v_i^*v_j,\quad
 Y_j=v_j^*Av_j,\quad
 b_n=\log(n/2),\quad
 a_h=(\sin(\pi ch)/(\pi ch))^2\quad(h\in\mathbb Z\setminus\{0\}),
\]
\[
 \theta_c=-\sum_{h\ne0}\log(1-a_h).
\]
Let \(\lambda_1\ge\cdots\ge\lambda_p\) be the eigenvalues of \(A\), counted with multiplicity.

**Theorem 1 (marked Rayleigh process).** For every fixed integer \(m\ge0\), the point process
\[
 \sum_{j=1}^{n/2-1}\delta_{\left(2j/n,\;Y_j-b_n,\;
                         (X_{j+h})_{0<|h|\le m}\right)}
                                                               \tag{1}
\]
converges, on the region of heights bounded below, to a Poisson random measure with intensity
\[
 du\, e^{\theta_c-y}\,dy
       \prod_{0<|h|\le m}(1-a_h)e^{-(1-a_h)x_h}\,dx_h,
       \qquad 0<u<1,\quad y\in\mathbb R,\quad x_h>0.            \tag{2}
\]
One can equivalently interpret this on the usual space of locally finite measures, using weak convergence on height strips bounded below and avoiding their null-probability boundary heights. Thus frequency locations are uniform, and, independently of locations and heights, the neighboring variables have exponential laws of rates \(1-a_h\). These finite-window limits are consistent. If one also marks each atom with \(X_j-b_n\), the corresponding limit is \(y-\sum_{h\ne0}a_h E_h\), where \(E_h\) are the above independent exponential variables (a convergent nonnegative series almost surely). This describes all finite-window joint laws together with the central amplitude.

**Theorem 2 (spectral edge and pair localization).** The eigenvalue point process
\[
             \sum_{\ell=1}^p\delta_{\lambda_\ell-b_n}            \tag{3}
\]
converges on every region of heights bounded below to twice the unmarked Poisson random measure of intensity \(e^{\theta_c-y}dy\). In particular all limiting atoms have multiplicity two. Order the positive-half-circle Rayleigh values as
\(Y_{j_1}\ge Y_{j_2}\ge\cdots\), breaking any finite-size ties deterministically. For each fixed \(k\),
\[
 \max_{1\le r\le k}
 \max\{|\lambda_{2r-1}-Y_{j_r}|,\ |\lambda_{2r}-Y_{j_r}|\}
             \longrightarrow 0\quad\hbox{in probability}.       \tag{4}
\]
For \(p\ge2k\), with probability tending to one the spectral group of indices \(2r-1,2r\), \(1\le r\le k\), is separated from every other adjacent group by positive gaps (not necessarily uniform deterministic gaps). Write \(P_r\) for its orthogonal spectral projection on this event, and \(Q_r\) for the orthogonal projection onto \(\operatorname{span}\{v_{j_r},v_{n-j_r}\}\). Arbitrarily define \(P_r\) on failure. Then
\[
             \max_{1\le r\le k}\|P_r-Q_r\|
                   \longrightarrow0\quad\hbox{in probability}. \tag{5}
\]
The marks in (1)–(2) therefore describe the actual limiting spectral pair locations and their Fourier environment: the pair subspace is localized at the two conjugate frequencies. We make no assertion about the choice of individual real eigenvectors within that pair, nor about their much smaller splitting scale.

The case \(c=1\) reduces to Fourier diagonalization of the full circulant and the elementary exponential extreme process, with \(a_h=0\). For the main proof suppose \(0<c<1\). Our exact fixed-aspect assumptions are those of [O], Lemma 21 and open equation (46), answered for the norm in [P]. We use [P]'s deterministic frame estimates and sparse-block bounds directly, and explicitly prove the new process and subspace conclusions.

## 2. Marked Rayleigh Poisson limit: finite-window approximation

We first isolate the purely probabilistic part, independently of the spectral comparison. Uniformly for sufficiently large \(n\), recall [P] equations (3)–(4):
\[
 |K_{ij}|\le C_c/(1+d(i,j)),\quad \sup_{i\ne j}|K_{ij}|\le\rho_c<1,
 \quad\sum_i|K_{ij}|^2=1/c .                                  \tag{6}
\]
Here \(d(i,j)\) is circular distance. Put \(L=\log n\), \(D=\lceil L^8\rceil\), and call a positive-half index interior if its distance to both endpoints \(0,n/2\) is greater than \(D\). The \(O(D)\) other positive-half indices, including the two endpoints when needed, have negligible probability of any Rayleigh exceedance of \(b_n+x\) for fixed \(x\): in \(Y_j=\sum_i |K_{ij}|^2X_i\), a combined conjugate-pair coefficient is at most two, the endpoint coefficients at most one, and the sum of all combined coefficients is \(1/c\). Taking a fixed Chernoff parameter \(s=1/8\) and factoring the independent exponential and \(\chi_1^2\) moments gives \(\mathbb E e^{s Y_j}\le C_c\) uniformly. The logarithms of the factors are bounded by a constant times their coefficients. Hence the total probability over these \(O(D)\) sites is \(O_c(Dn^{-s})=o(1)\).

For interior \(j\), put
\[
 S_j=\sum_{i\ne j,n-j}|K_{ij}|^2X_i,\qquad
 T_j^{(q)}=\sum_{0<|h|\le q}|K_{j+h,j}|^2X_{j+h},
 \quad Z_j^{(q)}=X_j+T_j^{(q)}                             \tag{7}
\]
for an arbitrary fixed integer \(q\ge1\), with \(q<D\). These are independent of \(X_j\), except the last expression includes it. The total coefficient of \(S_j-T_j^{(q)}\) on the independent variables is \(O_c(1/q)\), by the squared decay and the tail of \(\sum h^{-2}\). This holds even though some variables from \(T_j^{(q)}\) appear again with very small reflected coefficients; they are simply combined as coefficients of the same independent variable. As in [P], Section 6, every combined coefficient of \(S_j\) is at most \(\rho'<1\) uniformly, since at least one of each conjugate pair is at distance \(D\) or more from \(j\); the two endpoint coefficients are \(O_c(D^{-2})\). Therefore there exists \(\xi>0\) such that
\[
 \mathbb E e^{(1+\xi)S_j}\le C_c,\qquad
 \mathbb E[X_i^r e^{S_j}]\le C_{c,r}\quad (r=1,2)
                                                               \tag{8}
\]
for all independent variables entering \(S_j\). To verify the second bound, multiply their moment-generating factors and differentiate the chosen exponential or \(\chi_1^2\) factor \(r\) times. Its ratio to the undifferentiated factor is uniformly bounded because every denominator stays bounded away from zero. The first bound uses the same coefficient-sum argument. Consequently
\[
 \mathbb E[e^{S_j}(S_j-T_j^{(q)})]\le C_c/q,\qquad
 \mathbb E(e^{S_j}-e^{T_j^{(q)}})\le C_c/q.                   \tag{9}
\]
The second inequality uses \(e^u-e^v\le e^u(u-v)\) for \(u\ge v\).

The omitted reflected self term in \(Y_j\) is \(X_j |K_{j,n-j}|^2\); on the event \(\max X_i\le2L\), of probability tending to one, it is uniformly \(O_c(L D^{-2})=o(1)\). Conditional on \(S_j,T_j^{(q)}\), the exponential tail of \(X_j\) then proves the following truncation comparison for every fixed lower height \(x\) and every \(\eta>0\):
\[
 \limsup_n\mathbb P\{\exists\hbox{ interior }j:
       Y_j>b_n+x,\quad Y_j-Z_j^{(q)}>\eta\}
                    \le C_{c,x}/(q\eta).                    \tag{10}
\]
Indeed after discarding the \(o(1)\) reflected term we require \(X_j+S_j>b_n+x-o(1)\) and \(S_j-T_j^{(q)}>\eta/2\). The conditional probability of the first is at most \(e^{-b_n-x+o(1)}e^{S_j}\). Apply weighted Markov and (9), and sum over at most \(n\) sites. In particular, comparisons of heights involving any finitely many thresholds can be made after a small shift \(\eta\), with probability loss controlled by (10). No truncation of the neighboring *marks* is needed when \(q\ge m\), since the original variables appear in both processes.

For fixed \(q\), the squared weights in \(T_j^{(q)}\) are independent of the position \(j\) and converge to \(a_h\), \(0<|h|\le q\). We prove a finite-window marked Poisson law, retaining at least the window \(m\le q\). Extend the independent positive-half sequence only if needed to define all windows; we have already discarded its boundary strips, so all actual windows are independent exponential inputs. Call the height of a site \(Z_j^{(q)}-b_n\). For each fixed lower bound \(x\), its exceedance probability is \(O_c(n^{-1})\) by independence of the central exponential and the bound \(\mathbb E e^{T_j^{(q)}}\le C_c\). Two sites separated by more than \(2q\) use disjoint windows and are independent. If their separation is between 1 and \(2q\), the sum of the two height-defining linear forms \(Z_i^{(q)}+Z_j^{(q)}\) has every coefficient bounded by \(1+\rho_c^2<2\), or by \(2\rho_c^2\le1+\rho_c^2\) if neither is a central index. Take \(s'>1/2\) such that \(s'(1+\rho_c^2)<1\). Factoring the finitely many independent exponential moments (the coefficient sum is uniformly at most \(2/c\)) gives
\[
 \mathbb P\{Z_i^{(q)},Z_j^{(q)}>b_n+x\}
                      \le C_{c,x} n^{-2s'} .                 \tag{11}
\]
In particular the expected number of nearby double exceedances among all \(n\) sites tends to zero for fixed \(q\).

For a precise Laplace-functional proof, split the interior half-circle into successive main intervals of length \(\lfloor n^{1/3}\rfloor\), separated by gaps of \(2q+1\) discarded sites, discarding a possible final short interval of length at most \(n^{1/3}+2q+1\). The total removed sites is \(o(n)\), whose chance of an exceedance tends to zero. Main intervals depend on disjoint sets of variables and are mutually independent. Over all main intervals the probability that any one contains two height exceedances tends to zero: near pairs use (11) summed over \(O(nq)\) pairs, far pairs use \(O(n^{-2})\) summed over \(O(n^{4/3})\) pairs. The same bounds control the sum of their expected unordered pair counts.

Let \(F(u,y,\mathbf x)\ge0\) be a bounded continuous test function, vanishing for \(y\le x\), with compact support in the other unbounded coordinates if desired. The expectation of \(1-e^{-F}\) at a single site may be computed exactly by changing its central exponential variable to \(y=Z_j^{(q)}-b_n\). With all \(2q\) neighboring variables \(z_h\), the joint density is
\[
 \frac{2}{n}e^{-y}
     \prod_{0<|h|\le q} e^{-(1-a_{h,n})z_h}
     \;1_{\{b_n+y\ge\sum_{0<|h|\le q}a_{h,n}z_h\}},
                       \quad a_{h,n}=|K_{j+h,j}|^2 .          \tag{12}
\]
This is simply the product exponential density with \(X_j=b_n+y-\sum a_{h,n}z_h\). The condition ensures \(X_j\ge0\). For fixed \(q\), dominated convergence holds on \(y>x\) and all positive \(z_h\): each \(a_{h,n}\le\rho_c^2<1\), so the integrable product of exponentials dominates uniformly. Integrating unmarked coordinates gives the limit as their exponential-normalization factors, and the Riemann sum over \(2j/n\) yields the integral of \(1-e^{-F}\) against
\[
 du\, e^{\theta_c^{(q)}-y}dy
       \prod_{0<|h|\le m}(1-a_h)e^{-(1-a_h)z_h}dz_h,\qquad
 \theta_c^{(q)}=-\sum_{0<|h|\le q}\log(1-a_h).                \tag{13}
\]
The passage from single-site expectations to the Laplace functional is elementary: a main interval's expected value of \(1-e^{-\sum F}\) differs from the sum of its individual expected values by at most its expected number of unordered exceedance pairs, since for \(t_i=1-e^{-F_i}\in[0,1]\) the difference between \(\sum t_i\) and \(1-\prod(1-t_i)\) lies between zero and \(\sum_{i<j}t_i t_j\). The sum of these errors tends to zero by the two-pair estimates. Each interval expectation is \(O(n^{-2/3})\). Taking the product over the independent intervals, its logarithm tends to minus the computed sum of single-site limits (the sum of squared interval expectations tends to zero). We obtain precisely the Poisson Laplace functional for (13).

Now let \(q\to\infty\). The finite intensity shifts increase to \(\theta_c\). By (10), for all sufficiently large \(q\) we may compare the original and truncated marked processes on any fixed height region bounded below, with height error at most \(\eta\) for all relevant atoms, apart from a probability \(O(1/(q\eta))\). Heights crossing the lower boundary are controlled by (13) applied to a strip of thickness \(2\eta\); its limiting expected count is \(O(\eta)\) uniformly in \(q\). Their total counts are tight by the same comparison and the finite Poisson law. For bounded uniformly continuous compact-support tests, the change in a Laplace functional tends to zero by first fixing \(\eta\), then taking \(q\to\infty\), then \(\eta\downarrow0\), since the common marks and tight counts make the test perturbation negligible. For weak convergence on a region of heights bounded below, tails of heights and finite marks are tight as well: uniform expectation bounds for upper heights follow from \(\mathbb E e^{S_j}\), and for a given finite mark the exponential moment argument (8) and the conditional exponential tail give uniform \(O(1/R)\) bounds for occurrence above height \(x\) with mark exceeding \(R\). The omitted reflected self term is handled on \(\max X_i\le2L\) as in (10). Locations lie in the compact interval \([0,1]\) and the limiting intensity has no endpoint atoms. Thus the process convergence asserted in (1)–(2) follows, not only Laplace convergence on compact subsets.

To retain the central amplitude mark, use the exact identity for interior sites
\[
 X_j-b_n=(Y_j-b_n)-S_j-X_j|K_{j,n-j}|^2 .
\]
Equation (10) proves that at all relevant atoms \(S_j\) is approximated by the finite neighboring weighted sum, with probability tending to one in the ordered limits. Under the tilted rate laws in (13), the infinite sum has finite expectation \(\sum_{h\ne0} a_h/(1-a_h)<\infty\), by square summability and the fixed uniform bound below one. Hence it converges almost surely and its tail has vanishing mean. This proves exactly the additional central-amplitude mark statement of Theorem 1.

## 3. Inertia comparison at each threshold

We turn to spectra. The details below strengthen [P]'s norm comparison from one eigenvalue to all counts. For a deterministic height \(x\), put \(b=b_n+x\), and retain the notation of [P]: fix small \(\varepsilon>0\), \(h=\varepsilon L\), \(R=\lceil L^5\rceil\), \(H=\{X_j\ge h\}\); join highs at circular distance at most \(R\) to form clusters. The high-probability event \(\mathcal E\) of [P], Section 3, ensures: no highs in the endpoint strips of radius \(D\); each cluster has at most \(k_0=k_0(\varepsilon)\) members and sum of \(X_j\) at most \(L+C_\varepsilon\log L\); \(\max_j X_j\le2L\). The sparse absolute row-sum bound [P] (8) and convolution bound [P] (9) hold on this event.

Let \(M=\operatorname{diag}(\sqrt X)K\operatorname{diag}(\sqrt X)\); its nonzero eigenvalues equal those of \(A\). The positive Schur complement criterion can be used with inertia, not just the maximum: since \(bI-M_{H^c,H^c}\) is positive definite for large \(n\) and \(\varepsilon<c/4\), Sylvester's law of inertia gives
\[
 N_A(b):=\#\{\ell:\lambda_\ell>b\}
 =\#\{\hbox{eigenvalues of }T^0\hbox{ greater than }b\},
\quad
 T^0=M_{HH}+M_{H,H^c}(bI-M_{H^c,H^c})^{-1}M_{H^c,H}.
\]
Indeed block triangular congruence diagonalizes \(bI-M\) into its low positive block and \(bI-T^0\). Zero eigenvalues of \(M\) are below the positive threshold. Spectral order gives
\[
 T^-\le T^0\le T^+,\qquad
 T^-=M_{HH}+b^{-1}M_{H,H^c}M_{H^c,H},\quad
 T^+=M_{HH}+(b-h/c)^{-1}M_{H,H^c}M_{H^c,H}.                 \tag{14}
\]
This follows from \(0\le M_{H^c,H^c}\le hI/c\). In both \(T^-\) and \(T^+\) deleting entries between different high clusters changes the operator norm by a deterministic \(r_n=O_{c,\varepsilon}(L^3/R)=o(1)\), as proved for \(T^+\) in [P], Section 4; the identical entrywise bound applies to \(T^-\) with its smaller scalar multiplier. By the min-max principle, their counts above \(b\) are sandwiched by block-diagonal counts at thresholds \(b\pm r_n\). Section 5 of [P] proves directly that with probability \(1-o(1)\) no cluster containing two or more highs has its \(T^+\) block above \(b-r_n\), for every fixed sufficiently small \(\varepsilon\). Thus the upper spectral count is at most the number of singleton high clusters with \(T^+_{\{j\}}>b-r_n\); the lower spectral count is at least the number of singleton high clusters with \(T^-_{\{j\}}>b+r_n\). No estimate on the subleading eigenvalues inside a multihigh block is needed.

Write \(N_Y(b)=\#\{0\le j<n:Y_j>b\}\). We claim
\[
              N_A(b)-N_Y(b)\longrightarrow 0
                    \quad\hbox{in probability}.             \tag{15}
\]
In particular equality of these integer counts holds with probability tending to one. For the upper bound on \(N_A\), each singleton upper block is bounded by \(X_j+t_\varepsilon S_j+o(1)\), where \(t_\varepsilon=1+4\varepsilon/c\), \(S_j\) is (7), and the reflected self term is \(o(1)\) on \(\mathcal E\). Section 6 of [P] (or (8) here) gives
\(\mathbb E(e^{t_\varepsilon S_j}-e^{S_j})\le C_c\varepsilon\).
The capped conditional exponential tail comparison used there, summed over all interior indices, implies probability at least \(1-C_{c,x}\varepsilon-o(1)\) that every such upper block above \(b-r_n\) has \(Y_j>b-\eta_n\) for a deterministic \(\eta_n=o(1)\). In particular \(N_A(b)\le N_Y(b-\eta_n)\) on this event.

For the reverse direction we first show that all Rayleigh exceeders at height \(b_n+x-1\), with high probability, are singleton highs with amplitudes at least \((1-\varepsilon/2)L\). Boundary sites are negligible by Section 2. For any interior \(j\), the event \(Y_j>b_n+x-1\), \(X_j\le(1-\varepsilon/2)L\), and \(\max X_i\le2L\) requires \(S_j\ge(\varepsilon/2)L-O(1)\) after excluding the reflected self term. Conditioning on \(S_j\), the probability is at most
\[
 C_x n^{-1}\mathbb E[e^{S_j}1_{\{S_j\ge(\varepsilon/2)L-O(1)\}}]
      \le C_{c,x,\varepsilon}n^{-1-\xi\varepsilon/2}
\]
by (8). Summing over all \(j\) gives \(o(1)\). These amplitudes are high. The probability of any interior \(j\) with \(X_j\ge(1-\varepsilon/2)L\) and another high \(l\ne j\) within distance \(R\) is \(O(n R n^{-(1-\varepsilon/2)-\varepsilon})=O(Rn^{-\varepsilon/2})=o(1)\). Indeed \(j\) is farther than \(D\) from the endpoints, so \(l\) lies in the same half-circle and their exponential variables are independent. This union bound covers both halves by reflection. The condition no other high within \(R\) makes the cluster singleton.

For each singleton \(j\), on \(\mathcal E\) the total of the other high contributions to its Rayleigh correction is uniformly
\[
 \sum_{l\in H,\ l\ne j} X_l |K_{lj}|^2
             =O_{c,\varepsilon}(L/R^2)=o(1),               \tag{16}
\]
by (6), \(\max X_i\le2L\), and at most \(k_0\) high indices in any distance interval of length \(R\). In particular if \(m_j=\sum_{i\in H^c}X_i|K_{ij}|^2\), then \(Y_j=X_j+m_j+o(1)\) on all singleton highs. For each Rayleigh exceeder considered above,
\[
 T^-_{\{j\}}=X_j+(X_j/b)m_j
          \ge X_j+(1-2\varepsilon)S_j-o(1)                 \tag{17}
\]
for sufficiently large \(n\), using \(X_j\ge(1-\varepsilon/2)L\) and (16) (the coefficient of the reflected self term is nonnegative and it is negligible). The error \(o(1)\) is deterministic on \(\mathcal E\). We need probability that some such \(j\) has \(Y_j>b+\eta_n'\) but the right side of (17) at most \(b+r_n\). Choose deterministic \(\eta'_n=o(1)\) absorbing both \(r_n\), the error in (17), and the reflected self error; enlarge it if needed so that \(Y_j>b+\eta'_n\) implies \(X_j+S_j>b+r_n+e_n\), with \(e_n\ge0\) the deterministic error in (17). The relevant event is then contained in
\[
 X_j+S_j>b+r_n+e_n,\qquad
 X_j+(1-2\varepsilon)S_j\le b+r_n+e_n.
\]
Conditional on \(S_j\), its probability is at most
\(e^{-b-r_n-e_n}(e^{S_j}-e^{(1-2\varepsilon)S_j})\).
By (8), its expectation is at most \(C_{c,x}\varepsilon/n\), since \(1-e^{-2\varepsilon S}\le 2\varepsilon S\). Summing over all interior \(j\) gives probability loss at most \(C_{c,x}\varepsilon\). Consequently \(N_A(b)\ge N_Y(b+\eta'_n)\) with probability at least \(1-C_{c,x}\varepsilon-o(1)\).

By Theorem 1 the probability of any \(Y_j\) in an \(o(1)\) window about \(b_n+x\) tends to zero: for the positive half use the limiting Poisson process and a fixed window of width \(\eta\) (continuous intensity), then send \(\eta\downarrow0\); its reflected half is identical, and endpoints were negligible. Combining the upper and lower comparison and first sending \(n\to\infty\) then \(\varepsilon\downarrow0\) proves (15). It holds jointly at any finitely many deterministic thresholds by the union bound.

The full \(Y_j\) count doubles its positive-half count, apart from the vanishing endpoint effect. Theorem 1 and (15) imply convergence of the eigenvalue counts at any finite family of thresholds to those of the doubled Poisson process. Tightness of total counts above every lower height follows from (15), and tightness of the largest eigenvalue follows either from [P] or from (15) and the vanishing large-height intensity. These facts give the process convergence in (3). For (4) an elementary threshold mesh suffices: for any fixed \(k\) choose a compact height interval containing at least the first \(k\) positive-half Rayleigh points with arbitrarily high probability (Theorem 1), and also the leading eigenvalue (tightness). On a finite mesh covering this interval, (15) holds at all points simultaneously with probability tending to one. Each ordered Rayleigh point repeated twice must then have its corresponding ordered eigenvalue in the same mesh cell, or at a boundary differing by at most the mesh width. This proves (4) after shrinking the mesh and removing the compactness error. The limiting Poisson points are simple and their ordered height spacings strictly positive almost surely. Thus the smallest gap between any distinct of the top \(k+1\) Rayleigh points can be bounded below by a small fixed \(g>0\) with arbitrarily high limiting probability. Equation (4) then separates the corresponding eigenvalue pairs by positive gaps, proving the claimed existence of \(P_r\).

## 4. Localization of the whole two-dimensional spectral pair

We prove (5) by constructing approximate eigenvectors. All estimates here use the same fixed-\(\varepsilon\) sparse high clusters, with \(\varepsilon\downarrow0\) only after \(n\to\infty\). The event \(\mathcal E\) from [P] and the singleton-event proof of Section 3 ensure that all sites \(j\) above a fixed lower height \(b_n+x\) are interior singleton highs with \(X_j\ge(1-\varepsilon/2)L\), with probability tending to one.

Write \(A_L=\sum_{i\in H^c}X_i v_i v_i^*\) and \(A'_H=\sum_{l\in H,\ l\ne j} X_l v_l v_l^*\), so \(A=X_j v_jv_j^*+A_L+A'_H\), and \(m_j=v_j^*A_Lv_j\). We need uniform tightness of the low-vector norm for all relevant sites:
\[
 \max_{j:Y_j>b_n+x}\|A_L v_j\|=O_{\mathbb P}(1).             \tag{18}
\]
We may restrict to the above good event and interior sites. By the tight-frame synthesis norm \(1/\sqrt c\),
\[
 \|A_Lv_j\|^2\le c^{-1}\sum_{i\in H^c}X_i^2 |K_{ij}|^2
 \le c^{-1}\sum_{i\ne j,n-j}X_i^2|K_{ij}|^2.
\]
The second inequality holds because \(j\) and its reflected index are both high. The last sum \(U_j\) is independent of \(X_j\). By (8) and (6), \(\mathbb E[e^{S_j}U_j]\le C_c\), using the second weighted moment of each independent variable and summing its coefficients. On \(\max X_i\le2L\) the reflected self term is \(o(1)\). The probability that \(Y_j>b_n+x\) and \(U_j>T\) on this good event is therefore at most
\[
 C_x n^{-1}\mathbb E[e^{S_j}1_{\{U_j>T\}}]
                    \le C_{c,x}/(nT)
\]
by conditioning on the independent central exponential, exactly as in (10). Summing over \(n\) sites proves (18), with tightness bound independent of \(\varepsilon\). In particular \(m_j\le\|A_Lv_j\|\) and \(Y_j-X_j=m_j+o(1)\) by (16) are uniformly tight over this set.

For every such site define the corrected vector
\[
 w_j=v_j+\frac{A_Lv_j-m_j v_j}{X_j}.                          \tag{19}
\]
The correction is orthogonal to \(v_j\). By (18) and the amplitude lower bound, its norm is \(O_{\mathbb P}(1/L)\), uniformly over relevant sites. In particular \(\|w_j-v_j\|\to0\) in probability.

We check its residual at the actual Rayleigh height \(Y_j\). First the high-tail contributions have deterministic bounds on \(\mathcal E\), uniform for singleton \(j\):
\[
 \|A'_H v_j\|\le\sum_{l\in H,l\ne j}X_l |K_{lj}|
              =O_{c,\varepsilon}(L^2/R),                    \tag{20}
\]
using the triangle inequality on unit \(v_l\) and [P] (8). Further, by (6) and [P] (9),
\[
 \begin{split}
 \|A'_H A_Lv_j\|
 &\le \sum_{l\in H,l\ne j} X_l
              \left|\sum_{i\in H^c}X_i K_{li}K_{ij}\right|\\
 &\le C_c L h L \sum_{l\in H,l\ne j}(1+d(l,j))^{-1}
   =O_{c,\varepsilon}(L^4/R).                               
 \end{split}\tag{21}
\]
We used \(X_l\le2L,\ X_i<h\); the missing \(j\) is a singleton so [P] (8) applies. Dividing by \(X_j\ge(1-\varepsilon/2)L\), (21) tends to zero as \(R=L^5+O(1)\). The low physical operator norm satisfies \(\|A_L\|\le h/c\).

For clarity, put \(r_j=A_Lv_j-m_jv_j\). Since \(v_j^* r_j=0\), direct expansion of (19) gives
\[
 (A-Y_j)w_j
 = A'_H v_j - (Y_j-X_j-m_j)v_j
   +\frac{(A'_H+A_L)r_j}{X_j}
   -\frac{(Y_j-X_j)r_j}{X_j}.                               \tag{22}
\]
The second term is \(o(1)\) uniformly by (16). The first is \(o(1)\) by (20). The high part of the fraction involving \(r_j\) is \(o_{\mathbb P}(1)\) by (21), (20), the lower bound on \(X_j\), and tightness of \(m_j\). The last term is \(o_{\mathbb P}(1)\) by (18) and the tightness of \(Y_j-X_j\). The remaining low part is bounded by \((h/cX_j)\|r_j\|\le C_c\varepsilon\|A_Lv_j\|\). Thus for each fixed \(x\), for every \(\tau>0\),
\[
 \lim_{\varepsilon\downarrow0}\limsup_n
 \mathbb P\left\{\max_{j:Y_j>b_n+x}
      \|(A-Y_j)w_j\|>\tau\right\}=0,                         \tag{23}
\]
where undefined corrected vectors on the bad event are excluded by assigning it probability separately. This is an ordered-limit statement: for each \(\varepsilon\) the construction (19) is made with its high-low threshold, and all estimates before sending \(\varepsilon\) to zero hold at that fixed threshold. The tightness bound in (18), independent of \(\varepsilon\), permits (23).

Fix now \(k\) and an arbitrarily small failure tolerance. By Theorem 1 choose a fixed lower height \(x\) so that the highest \(k+1\) positive-half points exceed it with large probability, and choose \(g>0\) small enough that their consecutive gaps all exceed \(4g\) with large probability. By (4), for sufficiently large \(n\) the \(r\)-th spectral pair, \(1\le r\le k\), lies in the interval \([Y_{j_r}-g,Y_{j_r}+g]\), and this interval contains no other eigenvalues: all adjacent spectral groups are at least \(3g\) away in height, after reducing the finite errors. Thus \(P_r\) is the projection onto this interval, with dimension exactly two.

Apply the spectral theorem to (22)–(23): for both \(j=j_r\) and \(j=n-j_r\), any eigenvalue outside the interval differs from \(Y_j=Y_{j_r}\) by at least \(g\). Therefore
\[
 \|(I-P_r)w_j\|\le g^{-1}\|(A-Y_j)w_j\| .
\]
Equations (19), (23) imply that both \(\|(I-P_r)v_j\|\) tend to zero in probability in the ordered limits, uniformly over \(1\le r\le k\), on the above gap event. The vectors \(v_{j_r},v_{n-j_r}\) have mutual overlap \(O_c(D^{-1})\) by (6), since \(j_r\) is interior; they are linearly independent for sufficiently large \(n\). Thus their span projection \(Q_r\) has rank two, and its two-vector basis Gram matrix has smallest eigenvalue tending to one uniformly. A unit vector in that span has coefficient norm bounded by, for example, two, so \(\|(I-P_r)Q_r\|\) tends to zero by the two estimates. Equal finite-rank orthogonal projections have \(\|P_r-Q_r\|=\|(I-P_r)Q_r\|\) (the largest principal-angle sine; alternatively decompose their two finite-dimensional ranges by the singular values of the overlap). This proves the desired norm bound. Choose \(\varepsilon\) sufficiently small for the fixed \(g,\tau\), then let \(n\to\infty\), then remove the arbitrarily small gap and lower-height failure tolerance. This yields the unconditional convergence in probability (5). Notice that the subspace projection is independent of \(\varepsilon\); only the approximating vectors were chosen in the ordered limits.

## 5. Consequences and scope

The largest-height distribution in (3) is the shifted Gumbel law already established in [P], since the multiplicity two does not alter the largest atom. The full process identifies all higher ordered eigenvalue pair statistics, and (5) addresses the eigenvector concentration issue highlighted directly after equation (46) of [O]. It shows precisely concentration on conjugate Fourier *pairs* rather than falsely assigning one independent random exponential to each real-matrix frequency. It is compatible with possible splitting or rotation inside a pair. The limiting normalized frequency positions \(2j_r/n\) and neighboring Fourier amplitudes can be recovered as the marks of these spectral groups using (4)–(5).

The conclusions in this companion are for real Gaussian entries, even \(n\), and fixed aspect ratio. We do not claim a joint small-aspect-ratio limit, exact rate of eigenvalue splitting, localization of each separate real eigenvector, or a Toeplitz (as opposed to circulant) edge-process theorem.

## References

[O] Alexei Onatski, *Precise asymptotics for the norm of large random rectangular Toeplitz matrices*, arXiv:2509.04349v1, https://arxiv.org/html/2509.04349v1 ; Cambridge Working Paper in Economics 2631, https://stage.econ.cam.ac.uk/sites/default/files/publication-cwpe-pdfs/cwpe2631.pdf . Section 6, equations (43)–(46), Lemma 21 and Corollary 22. Their moving-average Rayleigh lower bound and its largest-height Gumbel law are prior. Equation (46) explicitly leaves the matching norm limit open and mentions principal eigenvector concentration.

[P] Blake Stone, *The shifted Gumbel law for Gaussian rectangular circulants*, January 1, 2027, https://github.com/blakestone-x/math/blob/5a3186b816b0e1980e7ff1cdb3951b7f0ce9f8e9/Random-Matrix-Theory/Onatski-RectangularGaussianCirculants-FullShiftedGumbelNorm-RayleighExtremeCoupling-20270101/paper.md (companion paper; same model). The deterministic frame and fixed-cardinality Gram estimates, high cluster event, convolution and Schur block estimates, and exclusion of multihigh blocks are used directly and credited. New contributions here are the marked Rayleigh Poisson process, two-sided inertia comparison for all upper-edge counts, pair localization with corrected Fourier vectors, and the marked spectral interpretation.

[BHS] Arup Bose, Rajat Subhra Hazra and Koushik Saha, *Poisson convergence of eigenvalues of circulant type matrices*, Extremes 14 (2011), DOI 10.1007/s10687-010-0115-5, https://doi.org/10.1007/s10687-010-0115-5 . Actual Theorem 1 in Section 2.1 gives a frequency-marked Poisson process for the squares of positive reverse-circulant eigenvalues (the periodogram), with additional symmetric and k-circulant results. In particular the square ordinary-circulant singular-value process after squaring is already covered via the same periodogram. This is an important exact antecedent for the square case, which is not claimed new.

Existing non-Gaussian square-circulant norm and condition-number results are credited via [O], Remark 23. Current targeted primary searches surfaced [BHS], the recent Onatski–Kargin smallest-singular-value results, and distinct band random-graph edge localization, not the rectangular marked upper-edge or subspace theorem. The source ID, exact author, and rectangular-circulant semantic raw WRS/AIRR gates in [P] remain clear. The new claims here are for fixed strictly rectangular aspect ratios; ordinary square Fourier Poisson statistics are prior.
