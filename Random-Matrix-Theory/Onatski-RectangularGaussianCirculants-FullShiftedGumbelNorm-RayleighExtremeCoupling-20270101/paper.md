# The shifted Gumbel law for Gaussian rectangular circulants

Blake Stone — January 1, 2027

## Abstract

Onatski's 2025 paper on rectangular random Toeplitz and circulant matrices leaves open the shifted Gumbel limit for the Gaussian rectangular circulant norm (equation (46)). We prove that limit for every fixed positive aspect ratio, under precisely the even-size assumptions of the source's lower bound. In fact the largest eigenvalue of the normalized Gram matrix differs by \(o_{\mathbb P}(1)\) from the largest of Onatski's individual Fourier-column Rayleigh quotients. The matching upper bound uses a sparse high-frequency decomposition, a Schur complement retaining the low-frequency contributions, and a truncated exponential Chernoff estimate. The latter excludes all clusters containing two or more high Fourier coefficients at the extreme eigenvalue scale. The proof uses no assumption of independent conjugate Fourier coefficients.

## 1. Statement and source

For independent \(N(0,1)\) real variables \(g_0,\ldots,g_{n-1}\), let \(C_{p,n}\) be the real \(p\times n\) matrix with entries \(g_{(j-i)\bmod n}\), \(0\le i<p,0\le j<n\). Let \(n\) be even, \(p/n=c\in(0,1]\) fixed along the sequence, and define
\[
 L=\log n,\qquad
 \theta_c=-2\sum_{h=1}^\infty
 \log\left(1-\left(\frac{\sin(c\pi h)}{c\pi h}\right)^2\right).
\]
The series converges, since each nonzero-index sinc has absolute value strictly less than one and their squares are summable.

**Theorem.** Under these assumptions,
\[
 \frac{\|C_{p,n}\|^2}{p}-\log(n/2)
 \ \Longrightarrow\ \mathrm{Gumbel}(\theta_c,1).                 \tag{1}
\]
Moreover, with \(B_{p,n}\) precisely the Rayleigh lower bound of [1], equation (43),
\[
 \frac{\|C_{p,n}\|^2-B_{p,n}}p
             \ \longrightarrow 0\quad\hbox{in probability}.      \tag{2}
\]

Onatski [1], Lemma 21 p. 20 (Cambridge Working Paper 2631, equation (45)), proves the Gumbel limit for \(B_{p,n}/p-\log(n/2)\). Corollary 22 gives only the one-sided stochastic bound for the norm. Equation (46), p. 21, explicitly leaves the matching limit open. We use Lemma 21 directly and prove (2). For \(c=1\) the norm is exactly the maximum squared Fourier coefficient, so (2) is immediate and (1) is already known (source Remark 23, including non-Gaussian inputs under the cited conditions). The new case is fixed \(0<c<1\); no growing-aspect-ratio or non-Gaussian result is claimed.

## 2. Deterministic frame and Fourier independence

Put
\[
 d_j=n^{-1/2}\sum_{\ell=0}^{n-1}g_\ell e^{2\pi i j\ell/n},
 \quad X_j=|d_j|^2,\quad
 v_j=p^{-1/2}(e^{2\pi i rj/n})_{r=0}^{p-1}\in\mathbb C^p.
\]
Replacing all Fourier indices by their negatives would make no difference. The \(X_j\), \(1\le j<n/2\), are independent standard exponential variables, \(X_{n-j}=X_j\), and \(X_0,X_{n/2}\) are independent \(\chi^2_1\) variables independent of the interior ones. This follows by orthogonality of the real sine and cosine vectors in the discrete Fourier transform. The full circulant is unitarily diagonalized by Fourier characters, with eigenvalues \(\sqrt n\,d_j\); truncating its rows gives the representation
\[
 A=\frac{C_{p,n}C_{p,n}^{*}}p=\sum_{j=0}^{n-1} X_j v_j v_j^*.
\]
The frame obeys \(\sum_j v_jv_j^*=I/c\). Write \(K_{jl}=v_j^*v_l\) for its Gram matrix, and \(d(j,l)\) for circular distance on \(\mathbb Z/n\). We use the following deterministic bounds, with constants depending on \(c\):
\[
 K_{jj}=1,\qquad |K_{jl}|\le\frac{C_c}{1+d(j,l)},\qquad
 \sup_{j\ne l}|K_{jl}|\le\rho_c<1                              \tag{3}
\]
for all sufficiently large \(n\). The geometric sum formula gives
\[
 |K_{jl}|=\frac{|\sin(\pi p(j-l)/n)|}
                   {p|\sin(\pi(j-l)/n)|}\quad(j\ne l).
\]
The decay follows from \(|\sin(\pi h/n)|\ge 2h/n\) for \(0\le h\le n/2\). For any bounded nonzero circular displacement \(h\) the magnitude tends to the absolute sinc at \(\pi ch\), strictly less than one; the decay handles all larger displacements uniformly. In addition, for every unit \(u\in\mathbb C^p\),
\[
 \sum_j |\langle v_j,u\rangle|^2=1/c.                         \tag{4}
\]
There is a constant \(\delta>0\), depending only on \(c\), such that at most one index \(j\) can have
\[
 |\langle v_j,u\rangle|^2>1-\delta.                          \tag{5}
\]
Indeed if two did, after aligning their complex phases along \(u\), the reverse triangle inequality in their orthogonal decompositions gives mutual inner product magnitude at least \(1-2\delta\), contradicting (3) when \(1-2\delta>\rho_c\).

We also need the following fixed-cardinality frame estimate. For each fixed integer \(k_0\), all Gram submatrices on at most \(k_0\) distinct indices have smallest eigenvalue bounded below by some \(\kappa=\kappa(c,k_0)>0\) uniformly as \(n\to\infty\). To prove it, if this failed, pass to a subsequence with a fixed cardinality and a fixed labeling. Pass further to make every pair's circular difference either a fixed signed integer or have circular distance tending to infinity. The relation of bounded circular distance is an equivalence relation. In each equivalence class translate one label to zero; the remaining signed differences are fixed distinct integers \(h_i\). The Gram entries within it converge to
\[
 \frac1c\int_0^c e^{2\pi i (h_l-h_j)t}\,dt .
\]
This limit is strictly positive definite: a nonzero exponential polynomial with distinct integer frequencies cannot vanish on an interval, by the identity theorem and independence of its monomials. Between classes entries tend to zero by (3). The full limiting block-diagonal matrix is positive definite, a contradiction. Consequently, if \(J\) is any such set and \(u\) is a unit vector in its span of \(v_j\), its coefficient vector in this basis has squared norm at most \(1/\kappa\). Cauchy–Schwarz and (3) give
\[
 |\langle v_i,u\rangle|^2\le
    \frac{C_{c,k_0}}{(1+\min_{j\in J}d(i,j))^2}.              \tag{6}
\]
The constant is allowed to depend on \(k_0\).

The Rayleigh statistic in [1] is exactly
\[
 Y=\frac{B_{p,n}}p=\max_j Y_j,\qquad
 Y_j=v_j^*Av_j=X_j+\sum_{i\ne j}|K_{ij}|^2 X_i.             \tag{7}
\]
This follows either from the above representation or from the source's equation (44). We have \(Y\le \lambda_{\max}(A)\).

## 3. Sparse large entries and their clusters

Fix a small constant \(\varepsilon>0\); its choice will ultimately tend to zero after \(n\to\infty\). Set \(h=\varepsilon L\), \(R=\lceil L^5\rceil\), and \(D=\lceil L^8\rceil\). Call an index high if \(X_j\ge h\); let \(H\) denote all such indices and \(H^c\) its complement. Join two high indices when their circular distance is at most \(R\), and call the connected components clusters.

The following event has probability tending to one for every fixed \(\varepsilon>0\):
(i) no high index has distance at most \(D\) from \(0\) or \(n/2\);
(ii) every cluster has size at most \(k_0\), where \(k_0\) is any fixed integer with \((k_0+1)\varepsilon>2\);
(iii) every cluster \(J\) satisfies \(\sum_{j\in J}X_j\le L+C_\varepsilon\log L\);
(iv) \(\max_j X_j\le 2L\).
Here \(C_\varepsilon\) is a sufficiently large fixed constant. For (i) use a union bound over the \(O(D)\) interiors with tail \(e^{-h}\), plus the two endpoints with tails \(O(e^{-h/2})\). On (i), clusters cannot cross an endpoint, since \(R<D\); within either half-circle all the \(X_j\) are independent. A connected cluster with \(k_0+1\) or more indices contains an ordered consecutive run of \(k_0+1\) highs with gaps at most \(R\). The number of possible runs is at most \(n(2R+1)^{k_0}\), each with probability \(n^{-(k_0+1)\varepsilon}\), proving (ii). For (iii), possible sets of size \(1\le k\le k_0\) lie within one half-circle and in an interval of length \(k_0R\), hence their number is at most \(n\sum_{k=1}^{k_0}(2k_0R+1)^{k-1}\). For each such fixed set the sum of its independent exponential variables is Gamma\((k,1)\); its tail at \(L+C_\varepsilon\log L\) is bounded by \(O_{k_0}(e^{-L}L^{-C_\varepsilon+k_0})\). Choose \(C_\varepsilon>10k_0+10\). Finally (iv) follows by the union bound for the interiors and the two fixed endpoints.

We call this event \(\mathcal E\). Distinct clusters on it have pairwise distances greater than \(R\), and each cluster has circular diameter at most \(k_0R\). Every circular interval of length \(R\) contains at most \(k_0\) high sites, since any such sites are pairwise joined. Therefore
\[
 \sup_{j\in H}\ \sum_{l\in H:\ l\text{ outside }j\text{'s cluster}}
       \frac{1}{1+d(j,l)}
       =O_{k_0}(L/R).                                      \tag{8}
\]
This follows by partitioning the distances greater than \(R\) in intervals of length \(R\) on each side and summing the harmonic series.

We shall also use the elementary convolution bound, valid for any two circular indices,
\[
 \sum_i\frac1{(1+d(j,i))(1+d(i,l))}
     \le \frac{C L}{1+d(j,l)}.                             \tag{9}
\]
For each summand at least one of its two distances is at least \(d(j,l)/2\), by the triangle inequality; sum the reciprocal of the other distance over the circle. This bound also covers \(j=l\).

## 4. A Schur upper bound at the extreme scale

Fix \(x\in\mathbb R\), and let \(b=\log(n/2)+x\). The nonzero eigenvalues of \(A\) are those of the positive semidefinite weighted Gram matrix
\[
 M=\operatorname{diag}(\sqrt X) K\operatorname{diag}(\sqrt X).
\]
This is the standard equality of nonzero eigenvalues of \(VV^*\) and \(V^*V\), applied to the frame columns multiplied by \(\sqrt X_j\). On the low indices the corresponding Gram block satisfies
\[
 0\le M_{H^c,H^c}\le (h/c)I
\]
by the tight-frame identity. Take \(\varepsilon<c/4\). For large \(n\) this block has norm strictly less than \(b\). If \(\lambda_{\max}(A)>b\), then \(bI-M\) is not positive semidefinite, and the Schur complement criterion gives
\[
 \lambda_{\max}\!\left(
 M_{HH}+ M_{H,H^c}(bI-M_{H^c,H^c})^{-1}M_{H^c,H}
 \right)>b.
\]
This also shows there must be a high index. By spectral order the expression inside is bounded above by
\[
 T=M_{HH}+\frac1{b-h/c} M_{H,H^c}M_{H^c,H}.                \tag{10}
\]
For \(j,l\in H\), its second term has entry
\[
 \frac{\sqrt{X_j X_l}}{b-h/c}
          \sum_{i\in H^c}X_i K_{ji}K_{il}.                  \tag{11}
\]
By (3), (9), and \(\mathcal E\)(iv), its absolute value for distinct \(j,l\) is at most \(C_c h L/(1+d(j,l))\). The first term off the diagonal is bounded by \(C_c L/(1+d(j,l))\). Put \(T_J\) for the principal block of \(T\) indexed by cluster \(J\). Equations (8)–(11) bound the maximum absolute row sum of \(T-\bigoplus_J T_J\) by \(O_{c,k_0}(L^3/R)=o(1)\); the same holds for operator norm since the matrix is Hermitian. Write this deterministic error bound \(r_n=o(1)\).

Thus on \(\mathcal E\) the event \(\lambda_{\max}(A)>b\) implies that some cluster block \(T_J\) has largest eigenvalue exceeding \(b-r_n\). We next bound that block by a supremum on its (fixed-dimensional) frame span.

Let \(a=(a_j)_{j\in J}\) be unit and \(g=\sum_{j\in J}\sqrt{X_j}a_j v_j\), \(A_0=\|g\|^2\). If \(A_0=0\), its quadratic form in \(T_J\) is zero. Otherwise put \(u=g/\|g\|\), \(w_i=|\langle v_i,u\rangle|^2\). Cauchy–Schwarz from the identity \(\langle u,g\rangle=\sqrt{A_0}\) yields
\[
 A_0\le \sum_{j\in J} X_j w_j \le\sum_{j\in J}X_j.
\]
The exact quadratic form from (10)–(11) is
\[
 a^*T_J a=A_0+\frac{A_0}{b-h/c}\sum_{i\in H^c} X_i w_i.
\]
By \(\mathcal E\)(iii), for each fixed sufficiently small \(\varepsilon\), uniformly for large \(n\),
\[
 \frac{A_0}{b-h/c}\le 1+C_0\varepsilon=:t_\varepsilon,      \tag{12}
\]
with \(C_0=4/c\) for example; the \(\log L/L\) terms vanish for fixed \(\varepsilon\). Hence
\[
 \lambda_{\max}(T_J)
 \le\sup_{\substack{u\in\operatorname{span}\{v_j:j\in J\}\\\|u\|=1}}
 \left(\sum_{j\in J}X_jw_j+
       t_\varepsilon\sum_{i\notin J} X_i\,1_{\{X_i<h\}} w_i\right). \tag{13}
\]
The last expression can be used for any deterministic candidate set \(J\) in one half-circle, on the event that all its sites are high.

## 5. Exclusion of multi-high clusters

We show that for every sufficiently small fixed \(\varepsilon>0\), with probability \(1-o(1)\) no cluster of size at least two has \(\lambda_{\max}(T_J)>b-r_n\) on \(\mathcal E\). The crucial extra cost comes from one mandatory high variable with weight at most \(1-\delta\); the low-variable exponential moments can tolerate weights slightly greater than one because of their truncation at \(h=\varepsilon L\).

Consider a candidate set \(J\) of size \(2\le k\le k_0\), lying in one half-circle, at distance greater than \(D\) from either endpoint, and contained in an interval of length \(k_0R\). Take a deterministic \(L^{-3}\)-net of its complex unit sphere in Euclidean norm, with at most \((1+2L^3)^{2k}\) points (standard real-sphere volume packing). On \(\mathcal E\) the positive semidefinite quadratic form in (13) has norm at most \(2t_\varepsilon L/c\) by (4) and (iv), so its value changes by \(O_c(L^{-2})\) upon moving to a net point. It suffices to estimate probabilities for each fixed net point \(u\) and threshold \(b-r_n-O_c(L^{-2})=L+O(1)\).

We record the treatment of duplicated Fourier variables. For \(J\) as above and \(\|u\|=1\) in its span, for every conjugate pair \(\{i,n-i\}\) at least one member has circular distance at least \(D/2\) from \(J\), for all sufficiently large \(n\). In fact any index within \(D/2\) of a given member of \(J\) must be in the same open half-circle as that member; its conjugate is in the opposite half. Equation (6) then shows that its far member's weight is at most \(O_{c,k_0}(D^{-2})=o(1)\), uniformly over all candidates and their unit vectors. Each low interior pair not corresponding to a selected \(j\in J\) thus has combined weight
\[
 W_i=w_i+w_{n-i}\le 1+o(1),\qquad
 \sum_{\text{low pairs}}W_i\le 1/c                         \tag{14}
\]
where the sum here includes all independent interior-pair variables not selected by \(J\), whether or not their actual value is low. The two endpoint weights are \(o(1)\) by (6). A pair corresponding to \(j\in J\) contributes only \(X_j w_j\) in (13) on the event \(X_j\ge h\); its conjugate is high too, hence excluded by the low truncation. The selected \(X_j\) are mutually independent and independent of the remaining pair variables and the two endpoints. This proves the independence needed in the following estimate.

Choose the Chernoff parameter \(s=1-\zeta\) with \(\zeta=\delta\varepsilon/4\); take \(\delta<1\) and \(\varepsilon\) small. By (5), since \(k\ge2\), at least one selected \(j\) has \(w_j\le1-\delta\). For an exponential variable \(X\),
\[
 \mathbb E[e^{s w X}1_{\{X\ge h\}}]
       =\frac{e^{-(1-sw)h}}{1-sw}\qquad(0\le w\le1).
\]
Therefore the product over all selected variables is at most
\(\zeta^{-k}e^{-\delta h}\). We have retained only one such extra factor and bounded all other exponential numerators by one.

For an unselected independent interior pair its exponential moment in (13) is that of \(e^{a X1_{\{X<h\}}}\), where \(a=s t_\varepsilon W_i\). For sufficiently large \(n\), (14) implies \(a\le 1+C_1\varepsilon\), with \(C_1=2C_0+2\) independent of \(k_0\) (the required minimum \(n\) may depend on \(\varepsilon\)). Also \(\sum a\le 2/c\) for small \(\varepsilon\). Split these coefficients at \(a=1/2\). If \(a\le1/2\) then \(X1_{\{X<h\}}\le X\) gives a moment at most \((1-a)^{-1}\le e^{2a}\), with total product bounded by \(e^{4/c}\). There are at most \(4/c\) coefficients larger than \(1/2\). Each has moment
\[
 e^{-h}+\int_0^h e^{(a-1)y}\,dy
       \le (1+h)e^{(a-1)_+h}
       \le (1+h)e^{C_1\varepsilon^2 L}.
\]
The two independent endpoint \(\chi^2_1\) variables have coefficients \(o(1)\), so their ordinary (untruncated) exponential moments are bounded by two each. The total unselected product is consequently bounded by
\[
 C_c(1+h)^{4/c}\exp(C_2\varepsilon^2 L),                  \tag{15}
\]
for a constant \(C_2\) depending only on \(c\), not on \(k_0\) or \(\varepsilon\). It is this truncated estimate that prevents any loss of the linear-in-\(\varepsilon L\) high-site penalty.

Combining these independent integrals and exponential Markov, the probability that all \(X_j\ge h\) on \(J\) and that the fixed-net-point expression exceeds \(L+O(1)\) is at most
\[
 C_{c,x,\varepsilon}(1+L)^{4/c}
 \exp\big(-[1-\delta\varepsilon/4+\delta\varepsilon
                          -C_2\varepsilon^2]L\big).
\]
Choose \(\varepsilon>0\) sufficiently small that \(C_2\varepsilon^2\le\delta\varepsilon/4\). The bound is \(n^{-1-\delta\varepsilon/2}\) times a fixed power of \(L\). The number of candidates \(J\) is at most \(n\) times a fixed power of \(L\), as in Section 3, and each has a net with fixed polynomial cardinality in \(L\). The union bound tends to zero. The restriction to \(\mathcal E\) only served to provide deterministic block and net estimates; the independent integrations were made unconditionally, with the mandatory high restrictions on \(J\) imposed as indicators. This avoids any use of conditional independence given the random cluster configuration.

## 6. Singleton clusters and sharp comparison

If \(J=\{j\}\), the block (10) is a scalar. Equations (11)–(12) give on \(\mathcal E\)
\[
 T_J\le X_j+t_\varepsilon\sum_{i\ne j}X_i |K_{ij}|^2.
\]
Write \(S_j=\sum_{i\ne j,n-j}X_i|K_{ij}|^2\) for an interior site \(j\) at distance greater than \(D\) from the endpoints. Its reflected self contribution is \(X_j|K_{j,n-j}|^2=O_c(L/D^2)=o(1)\) on \(\mathcal E\), since \(d(j,n-j)>2D\). Thus the singleton can exceed \(b-r_n\) only if
\[
 X_j+t_\varepsilon S_j>b-\eta_n,\qquad \eta_n=o(1)         \tag{16}
\]
with deterministic \(\eta_n\) (depending on fixed \(\varepsilon,c,x\)). Crucially \(S_j\) is independent of \(X_j\).

We show that this slight inflation of the neighboring Rayleigh weights affects extreme exceedance probabilities by only \(O_c(\varepsilon)\) as \(n\to\infty\). There is a uniform \(\rho'<1\) for the combined coefficient of every other conjugate pair in \(S_j\): each member individually has \(|K_{ij}|^2\le \rho_c^2\) by (3), and one is \(O_c(D^{-2})\) by the same geometric reflection separation as in Section 5. Their combined sum is at most \(1/c\). The endpoint coefficients are \(O_c(D^{-2})\). Therefore for some fixed \(\xi>0\) depending only on \(c\),
\[
 \sup_{n,j}\mathbb E[e^{(1+\xi)S_j}]<\infty                \tag{17}
\]
over sufficiently large \(n\) and these interior \(j\). Indeed the exponential moment is a product of \((1-(1+\xi)W_i)^{-1}\) for independent pair variables and two factors of the form \((1-2(1+\xi)w_i)^{-1/2}\), with all denominators bounded away from zero by choosing \((1+\xi)\rho'<1\), and their logarithms bounded by a constant times the coefficients whose sum is bounded. In particular, reducing \(\varepsilon\) further to \(t_\varepsilon\le1+\xi/2\), we have \(\mathbb E[S_j e^{t_\varepsilon S_j}]\le C_c\) uniformly, using \(s e^{-\xi s/2}\le C_\xi\). It follows that
\[
 \mathbb E[e^{t_\varepsilon S_j}-e^{S_j}]
               \le C_c\varepsilon .                       \tag{18}
\]

For a threshold \(a\), conditional on \(S_j\), the probability of
\(X_j+t_\varepsilon S_j>a\) but \(X_j+S_j\le a\) is at most
\[
 e^{-a}\big(e^{t_\varepsilon S_j}-e^{S_j}\big).
\]
Indeed the conditional tail of a standard exponential shifted by \(z\ge0\) is \(\min(1,e^{z-a})\); the difference of the two tails is bounded by the difference before capping at one. By (18) and the union bound over at most \(n\) sites, taking \(a=b-\eta_n\), the probability of an exceedance (16) without a corresponding \(X_j+S_j>a\) is at most \(C_{c,x}\varepsilon+o(1)\). Any \(X_j+S_j>a\) implies \(Y>a\) by (7), since the omitted reflected self term is nonnegative.

Sections 3–6 now yield for every fixed \(x\), fixed sufficiently small \(\varepsilon>0\), and large \(n\),
\[
 \mathbb P\{\lambda_{\max}(A)>b,\ Y\le b-\eta_n\}
          \le C_{c,x}\varepsilon+o(1).                    \tag{19}
\]
The constant in front of \(\varepsilon\) is independent of \(\varepsilon\) by (17)–(18). The little-oh terms can depend on it: the order of limits is \(n\to\infty\) first, then \(\varepsilon\downarrow0\).

## 7. Completion of the limit and stronger coupling

Onatski's Lemma 21 gives the continuous Gumbel limit for \(Y-\log(n/2)\). Since \(\eta_n\to0\), (19) implies
\[
 \limsup_n\mathbb P\{\lambda_{\max}(A)>\log(n/2)+x\}
 \le \mathbb P\{G>x\}+C_{c,x}\varepsilon,
\]
where \(G\sim\mathrm{Gumbel}(\theta_c,1)\). Let \(\varepsilon\downarrow0\). The reverse liminf follows from \(\lambda_{\max}(A)\ge Y\), proving (1).

For completeness the same inequalities imply (2) on the original coupling, not merely convergence of the two marginals. Write \(Z_n=\lambda_{\max}(A)-\log(n/2)\) and \(W_n=Y-\log(n/2)\). We know \(Z_n\ge W_n\), and both are tight by the convergence just established. Fix \(a>0\). For any finite interval containing \(W_n\) with high probability choose a finite mesh of points with gaps less than \(a/3\), extended beyond both endpoints by \(a\). On \(Z_n-W_n>a\) and \(W_n\) in that interval, one of these mesh points \(x\) lies strictly between \(W_n+a/3\) and \(Z_n\). For each fixed such \(x\), eventually \(\eta_n<a/3\), so this event entails \(Z_n>x,\ W_n\le x-\eta_n\). Equation (19) and a finite union bound give a limsup at most \(C_{\rm mesh}\varepsilon\) plus the tightness error. Let \(\varepsilon\downarrow0\), then let the tightness error tend to zero. This proves \(Z_n-W_n\to0\) in probability. Equivalently one could use stochastic order and identical continuous marginal limits to obtain this stronger coupling.

The new spectral bound is therefore exactly at the scale of the previously computed moving-average extremes. In particular no unproved localization of a principal eigenvector is needed. The key distinction from the first-order sparse block analysis is the low-frequency correction retained in (10) and the suppression of all multihigh competitors by the truncated moment estimate (15).

## References and scope

[1] Alexei Onatski, *Precise asymptotics for the norm of large random rectangular Toeplitz matrices*, arXiv:2509.04349v1 (4 September 2025), https://arxiv.org/html/2509.04349v1 ; Cambridge Working Paper in Economics 2631, actual PDF https://stage.econ.cam.ac.uk/sites/default/files/publication-cwpe-pdfs/cwpe2631.pdf , §6 Lemma 21, Corollary 22, Remark 23, equations (43)–(46). The existing Fourier Rayleigh lower bound and its exact Gumbel law are credited. The source's first-order block analysis also motivates the use of sparse high indices. We supply the matching second-order upper bound and stronger difference-in-probability theorem.

[2] Gerardo Barrera and Paulo Manrique-Mirón, *The asymptotic distribution of the condition number for random circulant matrices*, Extremes 25 (2022), DOI 10.1007/s10687-022-00442-w, https://link.springer.com/article/10.1007/s10687-022-00442-w . The source [1] credits their square case of the norm limit. We claim no novelty there.

The Numerical Linear Algebra Open Problems catalogue SP-41 lists the rectangular circulant shifted Gumbel question. The exact original theorem is for even \(n\) and fixed positive ratio \(c\), as is the result here. The working-paper PDF (retrieved January 1, 2027) still explicitly describes equation (46) as open. Current targeted primary and author searches found no matching upper bound. Direct raw WRS (14,045 records) and AIRR (5,021 records) searches found no matching source ID, author, rectangular circulant, or circulant Gumbel result. Existing December 25 repository papers on Xiao–Wu sample autocovariance cite [1] for first-order localization but use a different zero-padded convolution model and explicitly do not claim a Gumbel limit. Thus the scoped priority claim is the matching second-order upper bound for the precise Gaussian circulant model.
