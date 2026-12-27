# One extra rank suffices for arbitrarily anisotropic diagonal Gram-matrix sensing

Internally audited theorem, research label 2026-12-28; two independent mathematical audits passed. A partial answer for a structured family of Criscitiello's measurement operators, not a new solution to complete-graph squared stress or general structured-inverse family.

## 1 Source and result

Christopher Criscitiello, *Doubling the dimension yields a benign landscape for the squared-stress*, arXiv2608.16799v1 https://arxiv.org/html/2608.16799v1 §4 Theorem4.6 proves a sufficient rank condition for inverse operators L^{-1}=I−Γ with Γ(X)=Σ_i a_i a_i^T(a_i^T X a_i), upper-frame Σ_i a_i a_i^T≤I and ||a_i||²≤1−η. Remark4.8 lines405–408 asks whether that rank condition is tight over the full structured family, noting codimension1 is better. The original complete-graph one-extra-dimension conjecture has already been solved, precisely by Lilin Yan and Hongwei Zhao, *One Extra Dimension Suffices for the Complete-Graph Squared-Stress*, arXiv2610.06531v1 https://arxiv.org/pdf/2610.06531 Theorem2.1, Lemmas4.1–4.4,5.1,6.1 (Oct5 2026; Lean verified). This proof explicitly adopts their polar rank-nullity insight for a DIFFERENT structured-inverse subclass, replacing row Hessian propagation by strict diagonal contraction. Criscitiello Lemma5.1 already proves positive-semidefinite stress in full structured family; credited and reproduced in simplified case. Standard rank-deficient stationary point result (source Lemma4.4), gauge symmetries, and low-rank matrix sensing RIP theory prior, including Zhang–Sojoudi–Lavaei JMLR20(2019)114 https://www.jmlr.org/papers/v20/19-020.html sharp rankone threshold δ<1/2 and explicit counterexample at endpoint; our low-rank equal-dimension witness consistent with that and not a first rankone counterexample. Direct exact source/live repo search 2608.16799 no matching path, conventional diagonal weighted Frobenius benign landscape/one-rank relaxation found general RIP theory but no exact arbitrary-heavy diagonal weighting theorem. Prior search provisional. No new named problem count.

Let G be arbitrary positive semidefinite p×p target of rank ℓ≥0. Equip symmetric matrices with quadratic discrepancy
 g(Z)=||ZZ^T−G||_F²+Σ_{i=1}^p (w_i−1)((ZZ^T)_{ii}−G_{ii})²,
 w_i≥1 finite arbitrary.
Here Z∈R^(p×k), k≥1. Equivalently all off-diagonal entries receive unit Frobenius weight and each diagonal independent weight w_i. We prove:

- Whenever k>ℓ, every second-order critical Z satisfies ZZ^T=G, hence is a global minimum. Every positive-loss stationary point has a negative Hessian direction. This holds with no upper bound on diagonal weight ratios/condition number and all p, no distinctness assumptions.
- This extra rank is sharp uniformly over this family: for every ℓ≥1, at k=ℓ there is a p=ℓ+1 instance using w_1=w_2=w>3 and all other w_i=1 admitting a spurious local minimum strict modulo orthogonal right-action.
- More broadly this answers the same subclass for mutually orthogonal frame directions in Criscitiello F1–F3 (atoms each parallel to a vector of one common orthonormal basis, potentially multiple atoms per direction; arbitrary ambient subspace by symmetry reduction), since such Γ is diagonal in that basis. No assertion for general nonorthogonal frames or arbitrary off-diagonal weights.

## 2 Stress and all-rank theorem

Write Y=ZZ^T, L(X)=X+diag((w_i−1)X_ii) and c_i=1−1/w_i∈[0,1). Thus L^{-1}(X)=X−Γ(X), Γ(X)=diag(c_i X_ii). Define stress S=L(G−Y). Exact stationarity and second-order conditions (as source Eqs1-/2-criticality) are
 SZ=0,
 0≤Q(H):=−<HH^T,S>+1/2 <D(H),L(D(H))>,  D(H)=ZH^T+HZ^T
for every H∈R^(p×k), since actual Hessian quadratic is 4Q(H). Indeed expand g(Z+tH) with Gram residual Y−G+tD+t²HH^T; linear term 2<Y−G,L D>=−4 tr(H^TSZ), second derivative 2<D,LD>−4<HH^T,S>. Also
 G=Y+S−Γ(S).                                                    (1)

First S≥0 already follows from stationarity. If S has least eigenvalue a<0 with unit vector v, then Z^Tv=0 because SZ=0, so v^TYv=0. For every i, S_ii≥a, hence c_i S_ii≥c_i a>a (since c_i<1). Consequently v^TΓ(S)v>a, and (1) gives v^TGv=a−v^TΓ(S)v<0, contradiction. This is the diagonal specialization of source Lemma5.1.

If Z not full column rank and S≠0, choose nonzero h∈ker Z and v positive-stress eigenvector. H=v h^T gives D(H)=0 and Q(H)=−||h||²v^TSv<0, contradiction. Thus at any nonglobal second-order point S≠0 and C=Z^T Z positive definite, with k≤p. Write V=Z C^{-1/2} orthonormal columns, VV^T support projection of Y, SV=0. Let μ=λmax S>0, v associated unit eigenvector orthogonal to V. Set t=max_i c_i S_ii≥0. Then Γ(S)≤t I and t<μ because c_i<1, S_ii≤μ. If t=0, Γ(S)=0 and (1) gives G=Y+S rank≥k+1 (orthogonal supports) impossible because ℓ<k. So t>0.

Choose coordinate i attaining t; then S_ii>t, since c_i∈(0,1). Let z_i=Z^T e_i. Test single-row perturbation H=e_i b^T for b perpendicular to z_i. D(H)=e_i(Zb)^T+(Zb)e_i^T has zero diagonal (only i may be nonzero but z_i^Tb=0), so L(D)=D and
 Q(H)=−S_ii ||b||²+||Zb||²= b^T(C−S_ii I)b≥0.                   (2)
This exact inequality does not depend on w_j of other coordinates. Unlike complete graph centered case, the chosen t is strictly smaller than the stress appearing in this diagonal row Hessian.

Write G=P P^T with P p×ℓ (including ℓ=0 empty). The linear map on (b,h)∈R^k×R,
 (b,h) ↦ (P^T(V b+h v), z_i^T b)∈R^ℓ×R
has nonzero kernel because k>ℓ. Choose one such nonzero pair, u=Vb+h v. Orthogonality yields ||u||²=||b||²+h², u^T G u=0, u^T Y u=b^T Cb, u^T S u=μh². From (1), (2) and Γ(S)≤t I,
 0=u^T G u ≥ b^T(C−t I)b+(μ−t)h²
             ≥(S_ii−t)||b||²+(μ−t)h²>0,
contradiction. Therefore S=0, injectivity of L yields Y=G. Since G realizable in k columns, this is exactly zero and global minimum. Any other stationary point has non-PSD Hessian hence strict negative direction. This proves all p,k>ℓ, including k≥p where full-rank S≠0 contradiction already immediate. No compactness or genericity needed.

Orthogonal frame version: if all atoms lie along directions of common orthonormal basis, Γ(X)=diag(c_i X_ii) with c_i=Σ_{atoms along i}||a||^4≤(1−η)Σ||a||²≤1−η by F1/F2. Conversely each c_i∈[0,1) achievable single atom a_i=c_i^(1/4)e_i, satisfying F1 and F2 for finite family. Thus exactly this structured-inverse subclass, not merely one special finite set.

## 3 Sharpness at equal rank, strict local minima

Fix k=ℓ≥1, p=k+1, w>3 and w_1=w_2=w, others1. Let s=sqrt((w−1)/(w+1))∈(0,1). For k=1 take ground P rows (1,1) in R, candidate Z rows (s,−s). For all k let ground P first two rows e1,e1, remaining rows R e_j for j=2,...,k (row index j+1). Candidate Z first two rows s e1,−s e1 and remaining same R e_j. Here R>0 choose R²>2 t0, t0=2w/(w+1)>0 (irrelevant if k=1). Then G=PP^T rank k, Y=ZZ^T rank k, Y≠G. Direct stress S has first 2×2 block t0 times all-ones matrix and all other entries zero, since w(1−s²)=1+s²=t0. Therefore SZ=0 exactly, nonglobal stationary.

Show Hessian PSD with precise zero space. Partition arbitrary perturbation H by top pair + lower rows and by first column + remaining columns. The quadratic Q splits into the following independent terms because Gram derivative blocks disjoint:
(a) Top two first-column perturbations (a,b). Their scalar energy is that of rankone objective w(z1²−1)²+w(z2²−1)²+2(z1 z2−1)². At (s,−s), 2×2 ordinary Hessian has diagonal 4w(3s²−1)+4s² and offdiagonal −8s²−4. Eigenvalues along (1,1) and (1,−1) respectively 8w(w−3)/(w+1)>0 and 8(w−1)>0 (check latter: diagonal+8s²+4=4w(3s²−1)+12s²+4 = 8(w−1) exactly). Thus Q strictly positive unless a=b=0. Other perturbation components do not enter these top Gram derivative entries or this part of stress.
(b) For each j≥2, top two entries h_1j=u, h_2j=v and lower row h_{j+1,1}=b produce cross Gram derivative between top and that lower row R u+s b, R v−s b. Their Q contribution is
 (R u+s b)²+(R v−s b)²−t0(u+v)²
   =(R²/2−t0)(u+v)²+2[s b+R(u−v)/2]²≥0.
Equality iff u+v=0 and s b+R u=0 since R²>2t0. These are exactly infinitesimal right rotations between columns1 and j: u=s A_1j, v=−s A_1j, b=R A_j1=−R A_1j for skew A.
(c) Entire lower (k−1)×(k−1) block H_low in columns2..k. Its Gram derivative is R(H_low+H_low^T), so Q≥0 with equality iff H_low skew (L identity on lower block). These are remaining right rotations, since lower Z=R I. No stress there. This exhausts all H; for k=1 only (a).
Thus full Hessian positive semidefinite, its kernel precisely {ZA:A skew}. This gives a spurious strict local minimum modulo orthogonal orbit: objective invariant under right orthogonal action, orbit smooth compact because full rank, tangent precisely kernel, Hessian positive-definite on normal complement. For sufficiently near points Z', take closest point ZQ on compact orbit, displacement normal to its tangent by first derivative of squared distance. Rotate back by Q^-1 to Z; normal Hessian lower bound positive and remainder O(||displacement||³) by polynomial smoothness. Hence objective strictly larger than g(Z)>0 for every sufficiently close off-orbit point; orbit itself equal. This is actual local minimum, not just semidefinite second-order point.

Rankone w=3 corresponds to normalized global quadratic condition ratio3 and thus RIP δ=1/2, consistent with known sharp rankone theory; we only claim w>3 for strict local minimum. We do not assert characterization for smaller diagonal weights at k=ℓ. For w>3, construction proves uniform rank threshold k=ℓ+1 cannot be reduced in this arbitrary heavy diagonal family, and the benign theorem holds regardless of w magnitude (hence beyond generic bounded-RIP sufficient bounds).

## 4 Scope

This is a complete theorem for one broad structured-inverse subclass, not a full answer to Criscitiello's open Remark4.8 for nonorthogonal frame atoms; no claim for nonuniform off-diagonal distance weights or incomplete EDM. One-extra-dimensional complete-graph theorem explicitly prior Yan–Zhao October2026. Potential practical Gram fitting interpretation only; no algorithm convergence rate, noisy-data guarantee or hardware claim.