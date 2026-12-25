# Similarity-sensitive entropy under tensor powers: exact stable kernels and Gaussian cube thresholds

Private research candidate, December 25, 2026. Prior corrected. The original GAIT concavity disproof, exact vertex test, five-point minimum, and SDDM inverse sufficient condition are explicitly prior, not accomplishments claimed here. The additional results are tensor-power stability, an exact binary tensor criterion, and explicit Gaussian/Hamming cube failures.

## 1. Result and source

For a finite similarity matrix K (real symmetric, entries in [0,1], diagonal1), define the order-one similarity-sensitive entropy
\[
 H_K(p)=-\sum_i p_i\log((Kp)_i),\quad p\in\Delta_n
\]
with zero-mass terms zero. This entropy is due to Leinster and Cobbold, 2012. Gallego-Posada, Vani, Schwarzer and Lacoste-Julien (GAIT: A Geometric Approach to Information Theory, AISTATS2020, PMLR108, arXiv1906.08325) study this entropy, its product kernel and information measures; they explicitly conjectured strict concavity for positive definite similarity matrices satisfying multiplicative triangle inequalities (Conjecture1). They also use Gaussian kernels in §4.1 and §4.2.

Miller, Similarity-Sensitive Entropy under Representation Change and Inference, arXiv2601.03064v3 (Jan7,2026) already disproves the GAIT conjecture and studies conditional inequalities. Anonymous, *When mixing lowers similarity-sensitive entropy: exact concavity criteria and sharp bounds on entropy gain*, Evidence Press v0.1.0-candidate, November24,2026, DOI10.5281/zenodo.24514480, exact full manuscript https://raw.githubusercontent.com/ipitchford/similarity-entropy-concavity/main/manuscript.tex, independently already establishes the finite vertex concavity characterization (Theorem1), SDDM inverse sufficient class (Cor2), the five-state minimum with K_{2,3} example (Thm4), and exact product *subadditivity* classification (Thm13), among other results. The latter is distinct from concavity of the product entropy in its joint probability law. We discovered these sources before any publication of our independently rediscovered vertex criterion/five-state witness, and expressly disclaim novelty in those results. The argument below uses their vertex test as a credited theorem, rederiving only the specific algebra for clarity.

**Theorem A (complete tensor-stability classification).** For a finite similarity K, H_{K^{\otimes d}} is concave on its simplex for every positive integer d if and only if K is a partition similarity matrix (entries1 within classes of a partition and0 between classes). Equivalently, within positive definite matrices the only all-power-safe kernel is I. In particular every nontrivial two-point similarity K_s=[[1,s],[s,1]], 0<s<1, eventually loses concavity under tensor powers, although its one-coordinate entropy is strictly concave by prior work.

**Theorem B (exact binary cube threshold).** For each 0<s<1, put
\[
 b^2=\frac{s(1-s)}{s^2+3s+4},\quad R=\sqrt{1+b^2},\quad \theta=\arctan b.
\]
Here b>0. Let K_{s,d}=K_s^{\otimes d}. The entropy H_{K_{s,d}} is strictly concave exactly when
\[
 d\theta<\pi/2,\qquad
 \frac{R^d}{2}\,\mathbb E\Big[\sec((d-2J)\theta)\Big]\le1,\qquad
 J\sim{\rm Binomial}(d,1/2).
\tag{1}
\]
If either condition fails it is not concave. The criterion is an exact scalar finite calculation, and for rational s can be evaluated purely rationally without trigonometric approximations. Write d_*(s) for its first failing dimension. Then
\[
 d_*(s)\theta\longrightarrow\pi/2
 \quad\text{as }s\to0^+\text{ or }s\to1^-.
\tag{2}
\]
For s=1/2, d_*=8 exactly. Thus the Gaussian RBF similarity exp(-log2 ||x-y||_2²) on the 256 vertices of the binary eight-cube fails (strict) concavity, while the analogous kernels on dimensions1–7 are strictly concave. This disproves a natural tensor-stability expectation even for Gaussian kernels that satisfy the source's multiplicative triangle hypothesis on the actual sample set. For any Gaussian bandwidth t>0, some finite binary cube fails by Theorem A with s=e^{-t}; no assertion of failure on every fixed dimension or every finite Gaussian dataset is made.

## 2. Vertex criterion (credited to Evidence Press Thm1)

For positive definite similarity K, let k_i=K e_i and D_i=diag(k_i). The previously established vertex criterion states that H_K is concave exactly when each symmetric matrix
\[
 C_i=D_i K+K D_i-k_i k_i^T
\tag{3}
\]
is PSD (this is the congruence by K of their matrix T_i=K^{-1}D_i+D_i K^{-1}-e_ie_i^T). It then implies strict concavity on the simplex, because K has distinct rows. The full prior theorem covers singular/indefinite matrices as well by collapsing identical rows; concavity implies K PSD.

For clarity, the exact relation at an interior p is as follows. Write u=Kp, D_p=diag(u), C(p)=Σ_i p_i C_i, B(p)=K^{-1}D_p+D_p K^{-1}-diag(p). Then C(p)=K B(p)K. For F=-H_K, its Hessian T_F(p) has radial identity T_F(p)p=1, obtained by differentiating F directly, so
\[
 T_F(p)[w,w]=T_F(p)[w-(1^Tw)p,w-(1^Tw)p]+(1^Tw)^2 .
\tag{4}
\]
The invertible substitution w=K^{-1}D_p y gives T_F(p)[w,w]=y^T B(p)y. Thus all-interior convexity iff all C(p) PSD iff the n vertex C_i PSD by continuity/linearity. Boundary extension and strictness are part of the credited theorem. These facts are only recalled to convert the negative vertex certificates into actual real tangent violations; no novelty for criterion (3).

## 3. Orientation of the product vertex

For binary K_s=[[1,s],[s,1]], root 0 and column k=(1,s)^T, set D=diag(1,s) and
\[
 A=K_sD^{-1}=\begin{pmatrix}1&1\\s&1/s\end{pmatrix}.
\]
At root 0^d of K_{s,d}, D_d=D^{\otimes d}, invertible. Congruence of (3) by D_d^{-1} gives exactly
\[
 S_d=D_d^{-1}C_{0^d}D_d^{-1}
 =A^{\otimes d}+(A^T)^{\otimes d}-{\bf1}{\bf1}^T.
\tag{5}
\]
Indeed D_d^{-1}D_d K_{s,d} D_d^{-1}=K_{s,d}D_d^{-1}=A^{\otimes d}, the second term transposes, and D_d^{-1}k_{0^d}={\bf1}. All vertices of the binary cube are related by coordinate bit-flips, which preserve K_{s,d}, so each C_i is permutation-congruent to C_{0^d}. One root test suffices. K_{s,d} is SPD since K_s eigenvalues1±s are positive and tensor eigenvalues are products.

The entries K_{s,d}(x,y)=s^{dist_H(x,y)} are strictly positive and obey multiplicative triangle because Hamming distance is a metric. On binary Euclidean vectors, dist_H(x,y)=||x-y||_2², so these are exactly Gaussian RBF similarities exp(-(-log s)||x-y||²). This does not claim squared Euclidean distance is a metric for arbitrary points; equality with Hamming holds on these specific cubes.

## 4. Proof of exact scalar test

Write A=E+G, where E=(A+A^T)/2 and G=(A-A^T)/2. Explicitly
\[
 E=\begin{pmatrix}1&(1+s)/2\\(1+s)/2&1/s\end{pmatrix},\quad
 G=\frac{1-s}{2}\begin{pmatrix}0&1\\-1&0\end{pmatrix}.
\]
Its determinant
\[
 \det E=\frac{(1-s)(s^2+3s+4)}{4s}>0,
\]
so E SPD. Congruence via E^-1/2 yields A'=I+B where B=E^-1/2 G E^-1/2 is real skew-symmetric. Its eigenvalues are ±ib with positive b=(1-s)/(2√det E), giving b² as in Theorem B. To see this directly, any real skew 2×2 is [0,g;-g,0], and congruence by real nonsingular R multiplies g by det R, here 1/√det E. Let q=E^-1/2 1, a real nonzero two-vector. Direct inversion gives
\[
 \|q\|^2=1^T E^{-1}1=\frac{1/s-s}{\det E}=\frac{4(1+s)}{s^2+3s+4}=1+b^2=R^2.
\tag{6}
\]
Congruence of (5) by (E^-1/2)^{⊗d} yields
\[
 S'_d=P_d-Q_dQ_d^T,\quad
 P_d=(I+B)^{\otimes d}+(I-B)^{\otimes d},\quad Q_d=q^{\otimes d}.
\tag{7}
\]

The real skew matrix B is normal and has orthonormal complex eigenvectors u_+,u_-=conj u_+ with eigenvalues +ib,-ib. In a tensor eigenbasis, selecting j negative factors and d-j positive factors gives eigenvalue of P_d
\[
 \lambda_j=(1+ib)^{d-j}(1-ib)^j+(1-ib)^{d-j}(1+ib)^j
 =2R^d\cos((d-2j)\theta)
\]
with multiplicity binom(d,j). Because q real, squared absolute projections onto u_+,u_- are both ||q||²/2=R²/2. Thus squared absolute projection of Q_d onto each individual tensor eigenvector is (R²/2)^d, strictly positive. All matrix PSD statements are over real symmetric forms; complex eigenbasis computation gives same eigenvalues and nonnegative Hermitian quadratic form equivalence.

If any lambda_j<0, (7) is not PSD. If some lambda_j=0, the nonzero projection of Q_d onto that eigenvector likewise makes the quadratic form of (7) strictly negative there. Thus all cosines must be positive. Since 0<b²<1/16 (numerator≤1/4, denominator>4), 0<theta<π/4. All cosines positive precisely when d theta<π/2: suff immediate; if d theta≥π/2 choose a nonnegative lattice angle (d-2j)theta in [π/2, π/2+2theta), available by descending from d theta in steps2theta toward0 or theta. This angle lies in [π/2,π), so its cosine≤0. This includes the equality case, which fails because of the subtraction in (7).

When d theta<π/2, P_d SPD. Congruence by P_d^-1/2 proves
\[
 P_d-Q_dQ_d^T\succeq0
 \quad\Longleftrightarrow\quad Q_d^T P_d^{-1}Q_d\le1.
\]
Evaluation in the tensor eigenbasis gives
\[
 Q_d^T P_d^{-1}Q_d
 =\sum_{j=0}^d\binom dj \frac{(R^2/2)^d}{2R^d\cos((d-2j)\theta)}
 =\frac{R^d}{2}\mathbb E\sec((d-2J)\theta).
\]
This proves (1) by the credited vertex criterion. An equality at this rank-one threshold still passes PSD at the vertex and gives strict concavity in the interior via the prior strictness theorem.

## 5. Rational test and exact first dimension at s=1/2

For integer k≥0 let
\[
 P_k=\Re(1+ib)^k=\sum_{h=0}^{\lfloor k/2\rfloor}(-1)^h\binom k{2h}(b^2)^h.
\]
Each P_k real polynomial in b². At k=|d-2j| we have cos(k theta)=P_k/R^k. The first condition in (1) is equivalent to all P_{|d-2j|}>0; the second then equals the rational expression
\[
 \sum_{j=0}^d \frac{\binom dj (R^2)^{(d+|d-2j|)/2}}{2^{d+1} P_{|d-2j|}}\le1.
\tag{8}
\]
The exponents are integers. For rational s, b² and R² rational. Thus (8) and all cosine sign checks use only integer/rational arithmetic, needing d+1 terms rather than matrices of order2^d. Also the safe dimensions form an initial segment, since K_{s,d} is a principal submatrix (fix last bit0) of K_{s,d+1}; concavity on the latter would restrict to concavity on that face.

For s=1/2, b²=1/23, R²=24/23. Evaluating (8) gives the following exact values; all its P denominators are positive in dimensions1–7:
\[
\begin{array}{c|c}
d&\text{left side of (8)}\\
1&12/23\\
2&6/11\\
3&1512/2645\\
4&324/539\\
5&146880/231173\\
6&432/637\\
7&577785312/770961955
\end{array}
\]
All strictly less than1. At dimension8, P_8<0: its numerator over23^4 is 23^4-28·23^3+70·23²-28·23+1 <0 (exact value in companion checker). Consequently P_d in (7) has a negative eigenvalue. Therefore d_*(1/2)=8, not just an upper bound. The table and sign can be checked in milliseconds with the accompanying BigInt script.

## 6. Explicit negative real certificate and interior law in dimension8

There is also a short independent certificate of failure for s=1/2 which bypasses the scalar diagonalization. Here A=[[1,1],[1/2,2]] and set complex column x=(1,(-1+i)/2)^T. Direct multiplication gives
\[
 x^*Ax=(5+i)/4,\quad x^T A x=(1-i)/4,\quad \sum x=(1+i)/2.
\]
Set z=x^{\otimes8}. Using (5), the mixed Hermitian quadratic form is
\[
 z^*S_8 z=2\Re((5+i)^8/4^8)-|(1+i)/2|^{16}
 =-247/2048
\]
because Re(5+i)^8=-3824. The bilinear complex quadratic form is
\[
 z^T S_8 z=2((1-i)/4)^8-((1+i)/2)^{16}=-7/2048.
\]
For real symmetric S and z=a+ib, real a,b, one has z*Sz=a^TSa+b^TSb and Re(z^TSz)=a^TSa-b^TSb. Therefore
\[
 (\Re z)^T S_8(\Re z)=-127/2048<0.
\]
Set y=D_8^{-1}\Re z, a real rational vector, so y^T C_{0^8} y=-127/2048 by (5). Its coordinate with h ones has |y_i|≤s^{-h}|(-1+i)/2|^h=2^{h/2}≤16. Hence ||y||_1≤4096. For every C_i from (3), its entries have absolute value ≤3, so |y^T C_i y|≤3·4096². Let U be uniform on the 256 cube vertices, eps=10^-12 and p=(1-eps)e_{0^8}+eps U, an explicit interior rational law. By the affine identity,
\[
 y^T C(p)y\le -(1-eps)\,127/2048+3eps\,4096^2<0.
\]
The inequality is rational; e.g. first magnitude exceeds .06, second term below .000051. Define rational vector w=K_{s,8}^{-1} diag(K_{s,8}p)K_{s,8} y. From the Hessian congruence recalled in §2,
\[
 T_F(p)[w,w]=y^T C(p)y<0.
\]
Project to tangent h=w-(1^Tw)p; (4) gives T_F(p)[h,h]=T_F(p)[w,w]-(1^Tw)^2<0. Thus h≠0, a real rational tangent direction with strictly negative Hessian of the negative entropy at the explicitly given interior p. This makes a genuine violation for sufficiently small real line perturbations. No complex-valued law probability or numerical eigenvalue estimate is involved.

## 7. Critical-dimension asymptotics
By exact criterion, d_*(s)≤ceil(π/(2theta)); and theta→0 as s→0 or1. Fix η∈(0,π/2), and let d=floor((π/2−η)/theta). Then d theta≤π/2−η, d→∞. For J~Binom(d,1/2), random angle X=(d-2J)theta has mean0 and variance d theta²→0. Since sec X≤1/sin η and sec X→1 in probability, expectation tends to1 by bounded convergence in probability. Also log R=−log cos theta=O(theta²), so R^d→1. The left side of (1) tends to1/2, hence passes eventually. By monotonicity of safe dimensions, d_*≥d+1. Taking limits and then η↓0 gives d_* theta→π/2. Explicitly,
\[
 d_*(s)\sim \pi/\sqrt{s}\quad(s\downarrow0),\qquad
 d_*(s)\sim \pi\sqrt{2/(1-s)}\quad(s\uparrow1)
\]
using b² ∼ s/4 or (1-s)/8 and arctan b∼b. No claim of exact ceiling equality for arbitrary fixed s.

## 8. Complete tensor stability for all finite similarity matrices

If H_{K^{⊗d}} concave for all d, in particular H_K concave, so K PSD by prior Evidence Press Thm1 proof. If an entry s=K_ij lies strictly between0 and1, its two-index principal matrix is K_s. In each tensor power, restricting coordinates to sequences using only i,j gives principal submatrix K_s^{⊗d}. Entropy restricted to the associated probability face is exactly that principal entropy (all outside masses zero). Convexity/concavity on the full simplex would therefore imply concavity of every K_s^{⊗d}. But Theorem B proves failure by d≥ceil(π/(2theta)), contradiction. No strict positive-entry assumption is made globally; only the binary principal submatrix has nonzero s.

Thus all entries of K belong to {0,1}. A PSD unit-diagonal K is Gram matrix of unit vectors; if K_ij=1 the corresponding vectors coincide by equality in Cauchy–Schwarz, so the relation K_ij=1 is an equivalence relation. Otherwise similarity zero. Hence K is a partition kernel. Conversely, every partition kernel has entropy exactly Shannon entropy of class masses; in each tensor power its classes are the coordinatewise products of original classes, so concavity holds in every tensor power. Among SPD matrices only singleton classes permitted (otherwise identical rows singular), giving K=I. This proves Theorem A, including singular or zero-entry kernels under the actual similarity assumptions.

## 9. Prior distinction, scope and gate

Evidence Press prior Anonymous DOI10.5281/zenodo.24514480 (Nov24,2026) full TeX directly read at https://raw.githubusercontent.com/ipitchford/similarity-entropy-concavity/main/manuscript.tex (533 lines). Its exact Theorem1 is the full vertex classifier including singular quotient reduction, and Thm4 already gives maximum safe four states and failing K2,3 at five. Cor2 already gives SDDM inverse sufficient. We give no first claim for those. Its Thm13 concerns subadditivity H_{K⊗L}(P)≤H_K(marginal)+H_L(marginal), not concavity of H_{K⊗L} as a function of P, and full-text searches of this exact manuscript for 'tensor power', 'Gaussian', 'hypercube' returned no occurrences. Miller arXiv2601.03064v3 exact primary HTML (648 lines) likewise contains no 'tensor', 'Gaussian', 'hypercube'; his original counterexample uses 18 states and prior one-dimensional Laplace concavity. These authors' main prior results must be cited in any public version. Indexed searches 'similarity-sensitive entropy Gaussian concavity tensor power', 'similarity-sensitive entropy tensor powers concavity', 'GAIT entropy hypercube concavity Gaussian counterexample', 'reduced entropy Bavaud tensor concavity Gaussian hypercube' returned related kernels and primary sources but no exact tensor stability theorem. Direct WRS targeted title/summary 'Gaussian similarity entropy concavity tensor product', and fulltext 'GAIT entropy tensor Gaussian hypercube concavity' all zero Dec25,2026. This is provisional screening, not proven priority.

This note is a distinct consequence and refinement of the prior exact classifier. It specifically characterizes *all-power concavity*, gives the full binary cube threshold and first failure at s=.5, and explicit Gaussian cube counterexamples. It does not claim a first disproof of GAIT main Conjecture1, a new minimum cardinality result, universal Gaussian failure in every dimension or a tensor-subadditivity result. No formal proof assistant or expert review.
