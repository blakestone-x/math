# A spectral proof of sharp second-intrinsic-volume stability in arbitrary dimension

**Source and priority.** Daniel Hug, *The reverse Alexandrov–Fenchel inequality and sharp stability estimates*, arXiv:2612.43109v1 (27 December 2026), p.7 immediately after Theorem 18 announces the bound C_n δ_r^{1/(n−r+3)} V_1(P) for 2≤r<n, states optimality, and explicitly reserves its proof for a separate treatment. His Theorem 1, Lemma 7 and Proposition 8 are the essential antecedents used below. Theorem 18 treats total degree n; the source's end of §7 gives a sharp r=2,n=3 triangle example. Ma Yicen, *Block inequalities for mixed intrinsic volumes and sharp-order stability*, Hexagon 2612.08570v1 (original Zenodo DOI 10.5281/zenodo.25657561), is an adjacent recent source, and Hug's comparison section credits prior matrix and stretch bounds. This note independently derives the announced conclusion at r=2 for every n≥3 and every number of summands, including sharp general-dimensional cones; it is NOT a first statement of the exponent or a new proof of Hug's reverse AF inequality. No assertion for r≥3 is made.

## Theorem

Let n≥3, m≥1, K_i⊂R^n nonempty compact convex sets, P=K_1×⋯×K_m, S=Σ_i K_i, and V_2(P)>0. Let δ=1−V_2(S)/V_2(P)∈[0,1]. There exist pairwise orthogonal linear subspaces H_i (allowing {0}) with

    Σ_i diam(P_{H_i^⊥} K_i) ≤ C_n δ^{1/(n+1)} V_1(P).

The constant depends only on n, independently of m. The exponent cannot be increased at any n≥3, even for m=2 and simple cones. As corollary, translating K_i by any xi∈K_i and projecting onto H_i approximates them by convex sets in orthogonal subspaces with summed Hausdorff error at most the displayed bound. For δ=0, the same statement follows directly from Hug's equality discussion following Theorem 1: since V_2(P)>0, direction spaces are pairwise orthogonal. We also give a matrix proof of this case below.

## 1. Reduction to first-intrinsic-volume matrices

Write w_i=V_1(K_i). Ignore w_i=0 (then K_i a point by monotonicity and the segment formula), and normalize Σ_i w_i=V_1(P)=1 by common dilation. Thus 0<w_i≤1, and diam(K_i)≤w_i: the diametral segment lies in K_i and its V_1 is its length. The product formula and expansion of V_2 by mixed intrinsic volumes give

    V_2(P)=Σ_i V_2(K_i)+Σ_{i<j} w_i w_j,
    V_2(P)−V_2(S)=Σ_{i<j} [w_i w_j−2 V_2(K_i,K_j)].

The diagonal terms cancel. Every bracket is nonnegative by Hug Theorem 1 with α_i=α_j=1, r=2. We have V_2(P)≤C_n: translate each K_i into a ball of radius diam(K_i)≤w_i and use monotonicity V_2(K_i)≤V_2(B^n)w_i², plus Σw_i=1.

For each i let A_i=A((K_i)) be the matrix of Hug Lemma 7 with k=1, and M_i=w_i A_i. Thus 0≤A_i≤I, tr A_i=1, ran A_i=dir K_i, and for any unit v and R_s=I+(s−1)v⊗v, Eq(21) gives

    (d/ds)|_{s=1} V_1(R_s K_i) = w_i <A_i v,v>.

Hug Proposition 8 for two lists of length 1 yields, for Δ_{ij}=1−2V_2(K_i,K_j)/(w_iw_j),

    2 tr(A_i A_j) ≤ 30 n² Δ_{ij}.

Multiply by w_iw_j, sum. With unordered pairs throughout, put

    D=Σ_{i<j} tr(M_i M_j) ≤ 15 n² δ V_2(P) ≤ C_n^0 δ.       (1)

Here each term is nonnegative. For δ=0 this means tr(M_i M_j)=||M_i^{1/2}M_j^{1/2}||_HS²=0, the ranges are orthogonal, and Lemma 7 identifies these as the direction spaces. This handles δ=0.

We use the tensor overlap (1), not merely the total volume deficit. Constants C_n,c_n may vary from line to line.

## 2. A dimension-sensitive width lemma

For a non-point K with w=V_1(K), M=w A((K)), and any k-dimensional subspace E, k∈{0,…,n−1}, put Q=P_{E^⊥}, d=diam(QK). Then

    d ≤ C_n w^{k/(k+1)} [tr(QM)]^{1/(k+1)}.                (2)

If d=0 this is immediate. To prove it otherwise, replace K by C=(K−K)/2. This centrally symmetric convex set has exactly the same directional widths and projected diameters, since h_C(v)=(h_K(v)+h_K(−v))/2. Also V_1(TC)=V_1(TK) for every linear T by degree-one homogeneity, Minkowski additivity, and reflection invariance. Thus it has the same M under Eq(21). The origin is centered, ||x||≤diam(K)/2≤w/2 for x∈C, and ||Qx||≤d/2. Choose x0∈C such that Qx0=(d/2)u with ||u||=1, u∈E^⊥; the maximum projected radius of the symmetric body is half its diameter.

Let g be standard n-dimensional Gaussian, split as g_E+g_Q with independent standard variables in E and E^⊥. The standard mean-width/Kubota representation V_1(C)=c'_n E h_C(g), with c'_n>0, gives, for real t,

    φ(t)=V_1((P_E+tQ)C)=c'_n E h_C(g_E+t g_Q).

This convex even function is finite. Its derivative at 1 is tr(QM). Indeed, near invertible maps T the expression E h_C(T^*g) is Fréchet differentiable as a function of T: change Gaussian variables to write it as the integral of h_C(y) times the centered Gaussian density with covariance T^*T; its derivatives are bounded uniformly locally by a fixed polynomial in ||y|| times a decaying Gaussian, and h_C grows at most linearly. The directional derivative at I is thus linear. Write Q as the sum of the k'=n−k mutually orthogonal rank-one projections of an orthonormal basis of E^⊥ and apply the derivative identity Eq(21) to each. Therefore convexity gives

    tr(QM) = φ'(1) ≥ φ(1)−φ(0).

Symmetrizing in g_Q, the pointwise integrand of (φ(1)−φ(0))/c'_n is
D(g)= [h_C(g_E+g_Q)+h_C(g_E−g_Q)]/2−h_C(g_E) ≥0 by convexity.

On the event ||g_E||≤d/(8w), ||g_Q−u||≤1/8, each of h_C(g_E+g_Q) and h_C(g_E−g_Q) is ≥ d/2−(w/2)||g_E||−(d/2)||g_Q−u|| ≥3d/8, by testing x0 and −x0 respectively. Meanwhile h_C(g_E)≤d/16. Hence D(g)≥5d/16. Because 0<d≤w, standard Gaussian ball probability in dimension k gives P(||g_E||≤d/(8w))≥c_n(d/w)^k (for k=0 this event has probability1). The other independent event has probability≥c_n>0 uniformly in the unit u and dimension 1,…,n. Consequently

    tr(QM) ≥ c_n d(d/w)^k.

This is (2). For k=n separately d=0. This proof does not require K to be full-dimensional or smooth.

Let μ_{ia} be the nonincreasing eigenvalues of M_i, a=1,…,n, and e_{ia} a corresponding orthonormal eigenbasis. Apply (2) with E spanned by the first a−1 eigenvectors. The coordinate width along e_{ia}, denoted s_{ia}=sup_{x,y∈K_i}|<x−y,e_{ia}>|, satisfies

    s_{ia} ≤ C_n w_i^{(a−1)/a} (Σ_{h≥a} μ_{ih})^{1/a}
           ≤ C_n μ_{ia}^{1/a},                           (3)

using w_i≤1 and Σ_{h≥a} μ_{ih}≤n μ_{ia}. This includes a=1 (also s_{i1}≤w_i≤n μ_{i1}).

## 3. Spectral allocation with at most n retained axes

Take η=L_n δ^{1/(n+1)}, where L_n is a sufficiently large positive constant specified below. If η≥η0(n)>0, then the theorem follows trivially by H_i={0}, since Σ diam K_i≤1≤η/η0. Thus we may assume η<η0≤1, choosing η0 small enough later.

For every body, choose k_i∈{0,…,n} to be the smallest integer with

    Σ_{a>k_i} μ_{ia} ≤ η^{k_i+1} / w_i^{k_i}.              (4)

The set of choices is nonempty because k_i=n has zero tail. Let E_i span the first k_i eigenvectors. For k_i≥1 the minimal choice implies, for each a≤k_i, that the choice a−1 failed, i.e.

    n μ_{ia} ≥ Σ_{b≥a} μ_{ib} > η^a / w_i^{a−1} ≥ η^a.   (5)

The final inequality uses w_i≤1. Thus every retained eigenvalue of rank a is >η^a/n. Also (2),(4) imply

    diam(P_{E_i^⊥}K_i) ≤ C_n η                           (6)

for 1≤k_i<n, with the same bound trivial for k_i=n. If k_i=0 then w_i≤η, and conversely.

Claim Σ_i k_i≤n. Otherwise choose integers a_i∈[0,k_i] summing n+1, and take the first a_i eigenvectors in each group. Let U be the resulting n×(n+1) column matrix of unit vectors. Its Gram matrix G=U^*U has rank≤n, trace n+1, so tr G²≥(n+1)²/n. The sum of its off-diagonal squares is ≥(n+1)/n. The within-group columns are orthonormal, so all these off-diagonal contributions are cross-group. In unordered pairs, their total is ≥(n+1)/(2n). For any two selected vectors of groups i≠j and ranks a≤a_i,b≤a_j, we have a+b≤n+1. From (5) and η≤1, μ_{ia}μ_{jb}>η^{a+b}/n²≥η^{n+1}/n². Also, spectral expansion gives

    tr(M_i M_j) = Σ_{a,b} μ_{ia} μ_{jb} |<e_{ia},e_{jb}>|².

These nonnegative terms include the selected vectors. Summing the frame lower bound implies

    D ≥ η^{n+1}(n+1)/(2n³).

Combining (1) with η^{n+1}=L_n^{n+1} δ contradicts this if L_n is chosen with L_n^{n+1}>2 n³ C_n^0/(n+1). Fix such L_n. This proves the dimension claim, including the possibility of only one retained body.

Discarded groups (k_i=0) have collection J and total W_J=Σ_{i∈J}w_i. Let R=Σ_{i∈J}M_i. From trR=W_J and rank≤n, trR²≥W_J²/n. Since μ_{ia}≤w_i≤η for those groups, tr(M_i²)≤η w_i. Cross terms sum to ≤2D. Hence W_J²/n≤η W_J+2D, implying W_J≤nη+sqrt(2nD)≤C_nη (use δ^{1/2}≤δ^{1/(n+1)}). Set H_i={0} for these groups. Their total error is at most W_J by the segment bound, uniformly in m. The remaining groups number at most n by Σk_i≤n.

## 4. Orthogonalize the retained axes, with their own width weights

Collect all retained axes as columns of an n×N matrix U, N=Σk_i≤n. If N=0 there is nothing further. In the Gram G=U^*U, diagonal entries are1 and within-group off-diagonals zero. For every cross pair of selected ranks a,b we have a+b≤N≤n and μ_{ia}μ_{jb}>η^n/n². Consequently

    ||G−I||_HS² = 2 Σ_{i<j}Σ_{a≤k_i,b≤k_j} |<e_{ia},e_{jb}>|²
                  ≤ 2n² D η^{−n} ≤ C_n η.              (7)

Last inequality uses D≤C_n^0δ and δ=(η/L_n)^{n+1}. Choose η0>0 sufficiently small that (7) forces ||G−I||_op≤1/2. Therefore G is positive definite. Define Qmat=U G^{−1/2}; its columns q_{ia} are orthonormal, and put H_i=span{q_{ia}:1≤a≤k_i}; these are mutually orthogonal.

For a retained column v=(i,a), let e_v^std be its coordinate vector in R^N. Spectral calculus on [1/2,3/2] gives

    ||q_{ia}−e_{ia}|| = ||U (G^{−1/2}−I)e_v^std||
        ≤ C ||(G−I)e_v^std||
        ≤ C Σ_{j≠i,b≤k_j}|<e_{ia},e_{jb}>|.              (8)

Indeed |x^{−1/2}−1|≤C|x−1| on that interval, allowing squared spectral coefficients to be compared in the same eigenbasis, and ||U||≤sqrt(3/2).

For any chord z=x−y of K_i, decompose z=P_{E_i^⊥}z+Σ_{a≤k_i}<z,e_{ia}>e_{ia}. With (6),(8),

    ||P_{H_i^⊥}z|| ≤ C_nη
                + C Σ_{a≤k_i,j≠i,b≤k_j} s_{ia} |<e_{ia},e_{jb}>|.     (9)

Each term in this finite sum is O_n(η), rather than only O_n(sqrt η). To see it, the exact weighted overlap formula yields |<e_{ia},e_{jb}>|≤sqrt(D/(μ_{ia}μ_{jb})). Multiply by (3):

    s_{ia}|<e_{ia},e_{jb}>| ≤ C_n sqrt(D) μ_{ia}^{1/a−1/2} μ_{jb}^{−1/2}.

If a≥2, the exponent 1/a−1/2 is nonpositive. Apply (5) to each eigenvalue and D≤C_n η^{n+1}, obtaining

    ≤ C_n η^{(n+1)/2 + 1−a/2−b/2} ≤ C_n η,

because a+b≤n and η≤1 (the exponent is at least 3/2). If a=1, use μ_{i1}^{1/2}≤1 and (5) only on μ_{jb}, yielding

    ≤ C_n η^{(n+1−b)/2} ≤ C_nη,

since b≤n−1. This verifies (9) with at most n² terms across all retained axes and groups. Taking chord suprema and summing over at most n retained groups gives Σ diam(P_{H_i^⊥}K_i)≤C_nη. Combining discarded groups and restoring scale V_1(P) proves the upper bound.

## 5. Sharpness for each n≥3

Generalize Hug's two-triangle construction at end of §7. Choose orthogonal E,F of dimensions a,b≥1 with a+b=n−1, and a unit vector u perpendicular to both. Let A=B_E be the centered Euclidean unit ball in E, B=B_F in F. For t>0 form

    K_t=conv(A∪{t u}),       L_t=conv(B∪{−t u}).

The base sets are centered and their scalar contractions are nested. At height z≥0 in K_t+L_t, the two component heights are x and −y with x−y=z and 0≤x,y≤t. The possible horizontal components belong to (1−x/t)A and (1−y/t)B. Both are maximized by x=z,y=0, which is feasible. Thus the positive-height part equals that of K_t+B. At z≤0 the analogous argument gives A+L_t. Their intersection is precisely A+B at height0. These sets are convex and have convex union K_t+L_t, so the intrinsic-volume valuation identity gives

    V_2(K_t+L_t)=V_2(K_t+B)+V_2(A+L_t)−V_2(A+B).

In each of the three sums the two factors lie in mutually orthogonal spaces. Applying the product formula on both sides yields, after diagonal cancellation,

    V_2(K_t×L_t)−V_2(K_t+L_t)
      = [V_1(K_t)−V_1(A)] [V_1(L_t)−V_1(B)].             (10)

By the Gaussian support formula, the first bracket equals c'_n E[(t g_u−||g_E||)_+], where g_u standard one-dimensional Gaussian independent of a-dimensional g_E. The upper bound is C_n t^{a+1}: condition on g_u>0 and use density bound P(||g_E||≤t g_u)≤C_a (t g_u)^a, then E[(t g_u)^{a+1}1_{g_u>0}]≤C_n t^{a+1}. The matching lower bound follows on event 1≤g_u≤2, ||g_E||≤t/2, which has probability≥c_n t^a for small t and on which the integrand is≥t/2. Similarly the second bracket is comparable to t^{b+1}. Thus (10) is comparable to t^{a+b+2}=t^{n+1}. Since V_2(K_t×L_t)→V_2(A×B)>0 by continuity and positive cross term V_1(A)V_1(B), δ(t)≍t^{n+1}. Also V_1(K_t×L_t) converges to a positive finite constant.

Each cone contains the chord from 0 to ±t u. For every mutually orthogonal H,J, trigonometric projection gives ||P_Hu||²+||P_Ju||²≤1, hence ||P_{H^⊥}u||²+||P_{J^⊥}u||²≥1 and the sum of the latter norms is at least1. Therefore

    diam(P_{H^⊥} K_t)+diam(P_{J^⊥} L_t) ≥ t.

For any exponent β>1/(n+1), a proposed upper bound C_n δ(t)^β V_1(P_t) is o(t), impossible. This proves sharpness. The n=3 case reduces to Hug's announced triangle example. We use this extension only to record sharpness transparently, not claim an earlier statement of the general exponent.

