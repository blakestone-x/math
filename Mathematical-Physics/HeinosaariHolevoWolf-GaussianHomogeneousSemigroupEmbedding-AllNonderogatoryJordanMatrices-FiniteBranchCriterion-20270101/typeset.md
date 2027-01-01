# Finite Gaussian homogeneous embedding criterion for every nonderogatory linear matrix, including defective reciprocal resonances

## Abstract

For finite bosonic Gaussian channels, the homogeneous semigroup embedding problem reduces to simultaneously choosing a real logarithm of the linear phase-space matrix and a positive Gaussian generator with the prescribed integrated noise. The simple-spectrum finite branch criterion extends to every nonderogatory linear matrix, meaning every complex eigenvalue has exactly one Jordan block. This encompasses defective matrices of arbitrarily large Jordan-block size, with no diagonalizability or reciprocal nonresonance assumption. We give the block-level integrated diffusion test at all resonances and explicitly bound all required branch differences from positive semidefinite generator data. A conjugation-compatible graph reduction gives a finite bounded set of exact real-matrix semidefinite tests. The result is scoped to nonderogatory matrices; it does not cover arbitrary nonprimary logarithm families or establish polynomial bit complexity.

## 1. The class and the criterion

Let \(d=2n\), \(\Omega=\bigoplus_{j=1}^n\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)\). A centered finite bosonic Gaussian channel has real \(d\times d\) matrices \(X,Y=Y^{\mathsf T}\) with
\[
Y+i(X\Omega X^{\mathsf T}-\Omega)\succeq0.
\]
The homogeneous Gaussian semigroup embedding conditions are [1, Proposition 4]
\[
e^A=X,\qquad
Y=\int_0^1 e^{sA}D e^{sA^{\mathsf T}}\,ds,\qquad
D+i(A\Omega+\Omega A^{\mathsf T})\succeq0,\qquad \text{(1)}
\]
with \(A,D\) real and \(D=D^{\mathsf T}\). The historical source [1, Sec. 10] explicitly leaves a useful general criterion for the prescribed pair open, suggesting logarithm-branch integer semidefinite methods. Our simpler companion [2] gives a finite bound for all simple-spectrum matrices, including reciprocal resonances, plus a complete treatment of scalar matrices and one-mode channels. Here we extend its generic spectral criterion to **every nonderogatory matrix**, also called a cyclic matrix: the minimal polynomial has degree \(d\), equivalently each distinct complex eigenvalue has precisely one Jordan block (possibly of size greater than one). We use "nonderogatory" rather than "diagonalizable"; this class explicitly includes high-order defective examples. Our criterion is finite in the exact-real-matrix model and is not a polynomial-time or exact rational-input bit-complexity claim. Prior finite-dimensional superoperator embedding integer SDP work [3,4] concerns a different channel representation and is explicitly credited.

**Theorem.** Suppose \(X\) is real and nonderogatory. If \(X\) has a zero or negative real eigenvalue, then the homogeneous embedding is impossible in this class. Otherwise there is a finite explicit bound, depending only on \(X,Y\) and a selected conjugation-compatible Jordan basis, on the integer branch indices of a feasible real logarithm in (1). Existence is exactly equivalent to at least one of the finitely many branch lists within this bound passing the block linear-equality and positive-semidefinite test below, including all exact reciprocal resonances. The same result holds with any prescribed output displacement.

## 2. Real logarithms and block data

Use a complex Jordan basis \(P\) with real Jordan chains for positive real eigenvalues and conjugate Jordan chains for every pair of nonreal eigenvalues. Write
\[
P^{-1}XP=\bigoplus_{i=1}^N X_i,\qquad
X_i=\lambda_i I_{d_i}+N_i,
\]
where \(N_i\) is the real canonical nilpotent Jordan shift (zero when \(d_i=1\)), the \(\lambda_i\) are distinct, and \(\sum_i d_i=d\). Index conjugation \(i\mapsto\bar i\) sends a block to its conjugate block, with identical block size and chain ordering. Thus \(X_{\bar i}=\overline{X_i}\). The realness identities involving block labels below are understood entrywise in this compatible ordering.

Every logarithm commutes with its exponential \(X\), so preserves each generalized eigenspace of \(X\). On a single Jordan block its commutant consists of polynomials in its nilpotent shift. This follows by direct calculation in the Jordan basis: the commuting matrix is determined by the image of a cyclic vector and therefore is the corresponding polynomial in the shift. Thus any block of any logarithm has the form \(a_i I+L_i\), with \(L_i\) a polynomial in \(N_i\) of zero constant term. Exponentiating, and using the unique finite logarithm of a unipotent matrix in the nilpotent polynomial algebra, gives exactly
\[
a_i=\log|\lambda_i|+i\arg\lambda_i+2\pi i k_i,\quad
L_i=\log(I+\lambda_i^{-1}N_i)
=\sum_{j=1}^{d_i-1}\frac{(-1)^{j+1}}{j}\lambda_i^{-j}N_i^j.
\]
Here \(-\pi<\arg\lambda_i<\pi\) excludes negative real \(\lambda_i\), and realness forces \(k_{\bar i}=-k_i\), \(k_i=0\) for positive real eigenvalues. A zero eigenvalue makes any logarithm impossible. A negative real eigenvalue here is a single real Jordan block: realness of its commuting logarithm would force the constant term of that block to be real, whose scalar exponential cannot be negative. This proves the asserted real-logarithm obstruction and exact branch family. We set
\[
A_i^0=(\log|\lambda_i|+i\arg\lambda_i)I_{d_i}+L_i,\qquad
A_i=A_i^0+2\pi i k_i I_{d_i},\qquad
A=P(\bigoplus_i A_i)P^{-1}.\qquad \text{(2)}
\]

Transform by congruence
\[
\widetilde Y=P^{-1}YP^{-*},\quad
\widetilde\Omega=P^{-1}\Omega P^{-*},\quad
\widetilde D=P^{-1}DP^{-*},
\]
where \(P^{-*}=(P^{-1})^*\). Realness and symmetry of \(D\) mean exactly that \(\widetilde D\) is Hermitian and
\[
\widetilde D_{\bar i,\bar j}=\overline{\widetilde D_{ij}}.\qquad \text{(3)}
\]
The given \(\widetilde Y\) is Hermitian, \(\widetilde\Omega\) anti-Hermitian, and they satisfy their analogous conjugation conditions.

On rectangular complex matrices of size \(d_i\times d_j\) define operators
\[
\mathcal L^0_{ij}(M)=A_i^0M+M(A_j^0)^*,\quad
\mathcal L_{ij}=\mathcal L^0_{ij}+2\pi i(k_i-k_j)\mathcal I,\quad
\mathcal X_{ij}(M)=X_i M X_j^*.\qquad \text{(4)}
\]
Here \(\mathcal I\) is the identity on that matrix space. Then \(e^{\mathcal L_{ij}}=\mathcal X_{ij}\), independent of branch. With the entire function \(f(w)=(e^w-1)/w,\ f(0)=1\), (1) is exactly
\[
f(\mathcal L_{ij})\widetilde D_{ij}=\widetilde Y_{ij},\quad
K_{ij}=\widetilde D_{ij}+i\mathcal L_{ij}(\widetilde\Omega_{ij}),\quad
K\succeq0,\qquad \text{(5)}
\]
together with (3) and Hermitian symmetry of \(\widetilde D\). This is a finite real-linear semidefinite feasibility problem for any specified branch vector. The equations use finite matrix-valued linear operators and may be evaluated by their Taylor series or ordinary matrix functions on their finite Jordan blocks.

## 3. Diagonal blocks and PSD bounds

The operator \(\mathcal L^0_{ij}\) has its sole eigenvalue \(\alpha_i+\overline{\alpha_j}\), where \(\alpha_i=\log|\lambda_i|+i\arg\lambda_i\); all other terms are nilpotent because left and right multiplication by the nilpotents \(L_i,L_j^*\) commute and their sum is nilpotent. In particular \(\mathcal L_{ii}=\mathcal L^0_{ii}\) has real eigenvalue \(2\log|\lambda_i|\). The function \(f\) does not vanish on the real line, so \(f(\mathcal L^0_{ii})\) is invertible. The entire diagonal block \(\widetilde D_{ii}\), and hence \(K_{ii}\), is fixed independently of branch.

If any of the latter diagonal blocks is not positive semidefinite, reject the channel. Otherwise define
\[
b_{ij}=\sqrt{\operatorname{tr}(K_{ii})\operatorname{tr}(K_{jj})}.
\]
For any feasible \(K\), its scalar \(2\times2\) principal minors give
\[
\|K_{ij}\|_F^2=\sum_{a=1}^{d_i}\sum_{b=1}^{d_j}|(K_{ij})_{ab}|^2
\le\operatorname{tr}(K_{ii})\operatorname{tr}(K_{jj}).
\qquad \text{(6)}
\]
We use Frobenius norms on block matrices and their induced operator norms on the block matrix spaces. This supplies branch-independent bounds even if some diagonal blocks are singular.

## 4. Nonresonant differences

For \(\lambda_i\overline{\lambda_j}\ne1\), the operator \(\mathcal X_{ij}-\mathcal I\) is invertible, as is \(\mathcal L_{ij}\). Therefore
\[
f(\mathcal L_{ij})^{-1}=\mathcal L_{ij}(\mathcal X_{ij}-\mathcal I)^{-1},
\]
where all functions of these commuting operators are well-defined. Thus the block is uniquely determined and
\[
K_{ij}=\mathcal L_{ij}(T_{ij}),\qquad
T_{ij}=(\mathcal X_{ij}-\mathcal I)^{-1}(\widetilde Y_{ij})+i\widetilde\Omega_{ij}.
\qquad \text{(7)}
\]
This includes arbitrary nonzero nilpotent parts of \(X_i,X_j\). If \(T_{ij}=0\), the generator block is zero for all branches. Otherwise (6) gives
\[
|k_i-k_j|\le
\frac{b_{ij}+\|\mathcal L_{ij}^0(T_{ij})\|_F}{2\pi\|T_{ij}\|_F}.
\qquad \text{(8)}
\]
Every nonzero phase-space generator coefficient therefore supplies a fixed branch-*difference* bound, with no assumption on diagonalizability.

## 5. Exact reciprocal resonances, including defective blocks

Suppose \(\lambda_i\overline{\lambda_j}=1\). The principal eigenvalue sum is zero: the eigenvalues have equal principal arguments and reciprocal moduli. Thus \(\mathcal L_{ij}^0\) is nilpotent and \(\mathcal X_{ij}=e^{\mathcal L_{ij}^0}\) is unipotent.

If \(k_i=k_j\), the first equation of (5) is uniquely solvable by
\[
\widetilde D_{ij}=f(\mathcal L^0_{ij})^{-1}(\widetilde Y_{ij}),
\qquad \text{(9)}
\]
since \(f(0)=1\) and its value on a nilpotent is invertible. In contrast if \(k_i\ne k_j\), \(\mathcal L_{ij}\) is invertible and the first equation of (5) is **exactly equivalent** to
\[
(\mathcal X_{ij}-\mathcal I)(\widetilde D_{ij})
=\mathcal L_{ij}(\widetilde Y_{ij}).
\qquad \text{(10)}
\]
This equivalence follows by multiplying by the invertible \(\mathcal L_{ij}\) and using \(e^{\mathcal L_{ij}}=\mathcal X_{ij}\). In particular (10) is a well-defined linear consistency condition with possible free variables in the kernel of the unipotent difference. It would be incorrect simply to invert \(\mathcal X_{ij}-\mathcal I\).

The following three cases exhaust all branch dependence.

1. **Nonzero skew block.** If \(\widetilde\Omega_{ij}\ne0\), the realness conditions (3) and conjugate-log property yield
\[
K_{ij}-\overline{K_{\bar i,\bar j}}
=2i\mathcal L_{ij}(\widetilde\Omega_{ij}).
\]
With (6) this gives the uniform difference bound
\[
|k_i-k_j|\le
\frac{(b_{ij}+b_{\bar i,\bar j})/2+
\|\mathcal L^0_{ij}(\widetilde\Omega_{ij})\|_F}
{2\pi\|\widetilde\Omega_{ij}\|_F}.
\qquad \text{(11)}
\]
This is valid for either zero or nonzero difference; in particular, possible free diffusion variables do not invalidate the bound.

2. **Zero skew but nonzero noise block.** If \(\widetilde\Omega_{ij}=0\) and \(\widetilde Y_{ij}\ne0\), then \(K_{ij}=\widetilde D_{ij}\). At nonzero difference (10) gives
\[
\|\mathcal L_{ij}(\widetilde Y_{ij})\|_F
\le\|\mathcal X_{ij}-\mathcal I\|_{F\to F}\,b_{ij}.
\]
Hence in all cases
\[
|k_i-k_j|\le
\frac{\|\mathcal X_{ij}-\mathcal I\|_{F\to F}b_{ij}+
\|\mathcal L^0_{ij}(\widetilde Y_{ij})\|_F}
{2\pi\|\widetilde Y_{ij}\|_F}.
\qquad \text{(12)}
\]
It is automatic when the difference is zero. In the simple scalar-block situation, this reduces to the fact that a nonzero resonant noise forces equality; for larger Jordan blocks (10) is the correct more general condition.

3. **Both blocks zero.** If \(\widetilde\Omega_{ij}=\widetilde Y_{ij}=0\), then at zero difference \(K_{ij}=\widetilde D_{ij}=0\) by (9). At nonzero difference the precise condition is
\[
K_{ij}=\widetilde D_{ij}\in\ker(\mathcal X_{ij}-\mathcal I),
\qquad \text{(13)}
\]
with (3), Hermitian symmetry and global positivity still to be imposed. This space does not depend on the size of the nonzero branch difference. Thus only the pattern of zero versus nonzero difference matters for such a resonant pair.

These formulas supply exact solvability of the integrated diffusion constraint, including when defective reciprocal Jordan blocks produce a nontrivial kernel. The final SDP can use (9) or (10) directly, without evaluating an inverse at a singular resonance.

## 6. Finite branch bound and its proof

Choose an integer \(M\ge1\) at least the ceilings of all applicable bounds in (8), (11), (12), and let
\[
B_N=NM+(3NM+1)(N+1).
\qquad \text{(14)}
\]
The finite decision criterion is to enumerate all integers satisfying \(k_{\bar i}=-k_i,\ k_i=0\) for real blocks, and \(|k_i|\le B_N\). For each such list use the exact block semidefinite test (3)–(5), evaluating nonresonant and resonant equalities by (7), (9), (10). If and only if some list passes, the channel embeds.

We prove completeness of the bound. Suppose some feasible (possibly unbounded) list \(k\) exists. Make a graph on the \(N\) distinct eigenvalue labels, adjoining every pair constrained by (8), (11), or (12) and its conjugate pair. For every pair of the third type in Section 5 for which the original feasible difference is zero, adjoin that pair and its conjugate. Each edge has difference at most \(M\) in absolute value. Every component has all internal differences bounded by \(NM\). Conjugation takes components to components. On a component invariant under conjugation, \(2|k_i|=|k_i-k_{\bar i}|\le NM\), so leave its values unchanged. On a pair of distinct conjugate components, shift the values on one by a common integer and the other by its negative. Choose a representative vertex of the first component and shift it to \((3NM+1)(j+1)\) for the \(j\)-th such pair. Each shifted component lies within \(NM\) of this assigned positive center, its conjugate within \(NM\) of the negative center. All these intervals are mutually disjoint and avoid the central interval \([-NM,NM]\). Thus the new list \(k'\) has absolute values at most (14), retains its conjugation rule and real-block zeros, and preserves every constrained edge difference. For the third-type resonant pairs it preserves whether the difference is zero: original zero differences were joined by an edge; original nonzero differences either stay unchanged within a component (or between two unchanged components), or remain nonzero by the disjoint intervals. This constructs the bounded list without any need for irrational branch-kernel analysis.

For nonresonant pairs with \(T_{ij}\ne0\), the full generator block in (7) is unchanged, while if \(T_{ij}=0\), it remains zero. Choose its uniquely determined diffusion using the new branch; these blocks satisfy Hermitian and real-conjugate symmetry automatically from the same symmetries of the original noise and the branch list, since the nonresonant integral is invertible and respects conjugate/transposed blocks. For resonant pairs of the first and second types, the branch difference is preserved, so reuse the original feasible diffusion block; (9) or (10) and \(K_{ij}\) are unchanged. For resonant pairs of the third type, preserve the original block as well, because (13) depends only on the zero/nonzero status. Resonant blocks form a set invariant under transposition and conjugation, so their reused entries retain both symmetries; no compatibility is lost at their boundary with the uniquely determined nonresonant entries. Thus the new entire generator matrix \(K\) equals the original positive semidefinite matrix. This proves existence of a bounded feasible branch and hence the theorem.

The number of independent integer branch indices is at most \(N/2\) and therefore at most \(n\), since only nonreal conjugate eigenvalue pairs have nonzero branch freedom. The finite box (14) is explicit and includes exact resonances. We make no claim that its size is polynomial in the input description; decisions on the exact real data may involve logarithms and algebraic eigenbasis computation. This is a finite reduction to exact real linear-algebra tests, not a resolution of every bit-model formulation of the source's efficient-decidability problem.

If a first-moment displacement \(d_0\) is prescribed, the chosen drift also permits it. The operator \(\int_0^1 e^{sA}\,ds=f(A)\) is invertible: its eigenvalues are \(f(a_i)\) from (2), which vanish only at nonzero integer multiples of \(2\pi i\), requiring \(\lambda_i=1\). A positive real block at eigenvalue \(1\) has branch zero and \(a_i=0\), where \(f=1\). The nilpotent parts do not change invertibility. Thus choose \(v=f(A)^{-1}d_0\) as the constant displacement generator.

## 7. Illustrative defective resonance

The nonresonance restriction is not a mere technicality. Consider two complex Jordan blocks \(X_i=\lambda I+N\), \(X_j=\overline\lambda^{-1}I+N'\) with nonzero nilpotent shifts. The eigenvalue of \(\mathcal X_{ij}\) is then \(1\), while the operator need not be the identity. Consequently its unipotent difference is singular but may have nonzero range. At zero branch difference, \(f(\mathcal L_{ij}^0)\) is invertible and specifies the entire diffusion entry. At a nonzero difference, (10) is a genuine range-membership equation for \(\mathcal L_{ij}(\widetilde Y_{ij})\) in that nilpotent range, and any solution has an affine kernel of permissible diffusion entries. The bound (12) applies even if this range is nontrivial; the simple-spectrum statement that a nonzero resonant noise forces branch equality need not be imported into this defective case. Thus the block criterion explicitly handles these previously excluded possibilities without a heuristic inverse.

## References and scope

[1] T. Heinosaari, A. S. Holevo, M. M. Wolf, *The semigroup structure of Gaussian channels*, Quantum Information & Computation **10**, 619–635 (2010), https://arxiv.org/abs/0909.0408. Proposition 4 gives the Gaussian generator representation; Sec. 10 asks for a homogeneous embedding criterion on prescribed channel data.

[2] *A finite branch criterion for homogeneous Gaussian semigroup embedding: general simple spectrum, all scalar matrices, and every one-mode channel* (2027), https://github.com/blakestone-x/math/blob/f64dbdd342db08cc25c5f88dc3361aed1b589e21/Mathematical-Physics/HeinosaariHolevoWolf-GaussianHomogeneousSemigroupEmbedding-FiniteBranchCriterion-SimpleSpectrum-CompleteOneModeScalar-20270101/paper.md. Gives the initial simple-spectrum graph method, scalar and one-mode classification.

[3] M. M. Wolf, J. Eisert, T. S. Cubitt, J. I. Cirac, *Assessing non-Markovian quantum dynamics*, Phys. Rev. Lett. **101**, 150402 (2008), https://doi.org/10.1103/PhysRevLett.101.150402. Logarithm-branch integer semidefinite methods for finite-dimensional channels.

[4] T. S. Cubitt, J. Eisert, M. M. Wolf, *Deciding whether a quantum channel is Markovian is NP-hard*, https://arxiv.org/abs/0908.2128. Related finite-dimensional complexity theory; no claim of complexity transfer to finite-mode Gaussian covariance representations.

The result extends the simple-spectrum criterion to nonderogatory matrices including defective high-order Jordan blocks and all exact reciprocal resonances. The finite branch proof relies on the unique block logarithm up to scalar branches afforded by nonderogatoriness. Arbitrary repeated eigenspaces with multiple Jordan blocks permit nonprimary log families and are expressly outside this theorem. Independent cold mathematical reviews reconstructed the cyclic-block logarithm classification, fixed diagonal generator blocks, exact unipotent resonance conditions, difference bounds and conjugate graph replacement, and displacement integral. Primary-source and fresh WRS/AIRR/recursive repository checks found no matching general cyclic-block finite branch criterion in the checked scope. The supplied `HHWGaussianNonderogatoryResonanceDiagnostic-20270101.py` and `.txt` give exact SymPy checks of defective reciprocal-resonance zero-branch inversion, a nonzero branch with nonzero noise and free kernel, and nonresonant defective inversion on three branches; all pass. The analytic proof is independent of these diagnostics.
