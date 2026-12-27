# Resolution of the flat planar critical mass: exact second-order logarithmic-window Steklov symmetry selection

Internally audited companion to [the planar nonvanishing-excess result](03-Planar-Nonvanishing-Excess.md). That theorem's leading profile is identically 1/2 when excess mass tends to 2π, explicitly leaving subleading selection open. We resolve the full window of excess-mass shifts on the inverse logarithmic scale, determining a shifted threshold and exact second-order optimum. The structural parent (13582B classification as at most two antipodal caps) is needed only for unrestricted global optimizer transfer; the comparison for explicitly specified arc supports is independent. This resolves a distinct subleading question.

Source Kao–Mohammadi arXiv:2509.22398v2 https://arxiv.org/html/2509.22398v2, published DOI10.1007/s00245-026-10438-8, exact positive-bound weighted density model. Sun arXiv:2612.11040v2 https://arxiv.org/abs/2612.11040 proves equal antipodal arcs in ZERO-baseline mixed problem; explicitly credited, no contradiction. Denis S. Grebenkov DOI10.1137/24M1689697 and Grebenkov–Ward DOI10.1017/S0956792525100284 earlier small-patch Green-operator asymptotics in mixed models, including interaction constants, credit the general technique. This is specifically the nonzero background critical cancellation and second-order symmetry threshold. Current indexed searches weighted Steklov positive density small cap critical excess mass logarithmic correction, antipodal arcs and WRS/Diderot exact topic yielded source, Sun, and mixed small-patch prior only; exact current repo search Steklov small cap critical log2 zero matches. Prior status provisional. No new named source conjecture count.

## 1. Exact theorem

On the unit disk with arclength measure, let omega=2π, lower density 1, high density 1+b(A), mass gamma=omega+b(A)A. Let E be two antipodal arcs of lengths θA,(1−θ)A, θ∈[0,1] (empty arc allowed), and ρ=1+b1_E. Set L=log(1/A), κ_A=bA/(omega+bA). Suppose

    L→∞,   z_A=L(κ_A−1/2) → z∈R.

This implies bA→2π. Uniformly in θ∈[0,1],

    (π/(bA)) λ_1(ρ)^(-1) = L/2 + H_z(θ)+o(1),              (1)

where p=θ(1−θ), s=θ²+(1−θ)²=1−2p, and with 0²log(1/0)=0,

    H_z(θ)= 3/4 +
      [θ²log(1/θ)+(1−θ)²log(1/(1−θ))+2p log2]/(2s)
      − z (1−4p)/s.                                         (2)

The sharp second-order optimum equals

    max_θ H_z(θ)=3/4+max{log2,−z}.                           (3)

Its maximizing set is precisely:
- z>−log2: {1/2};
- z<−log2: {0,1};
- z=−log2: {0,1/2,1}.

Thus all sequences of optimal splits approach the indicated set; for unrestricted measurable densities this follows with the structural parent. At equal threshold no third-order selection among these three splits claimed. Strict single-cap versus equal-antipodal-cap comparison for z away from shifted threshold follows for sufficiently small A. No claim about exact finite-A optimizer endpoints, merely their limiting split.

In particular at exact flat critical mass bA=2π (or z_A→0), optimal split tends to equal, and for bA=2π exactly,

    λ_opt^(-1)=log(1/A)+3/2+2log2+o(1).

One cap instead gives log(1/A)+3/2+o(1). In terms of excess mass the shifted threshold is bA=2π−8π(log2)/L+o(1/L), since z_A=L(bA−2π)/(2(2π+bA)). The theorem addresses any finite z limit, not wider diverging-z or exact tie refinements.

## 2. Variational operators and uniform rank-two expansion to order A

On mean-zero L² of the circle let J=Λ^(-1), ordinary inverse DtN, extend by zero on constants. Its kernel in unnormalized arclength is J(φ,ψ)=−log(2|sin((φ−ψ)/2)|)/π, and ||J||=1. Let S=P_E J^(1/2) be the restriction map, T_E=SS*=P_E J P_E on L²(E). With e_E=1_E/√A, Q_A=I−κ_A e_E e_E*,

    λ_1(ρ)^(-1)=||J+b S*Q_A S||.

This was proved in parent by writing unweighted mean-zero trace u, optimizing its additive constant in weighted L² variance, and setting u=J^(1/2)v in its Dirichlet-energy norm. Here κ_A stays in a compact subinterval of (0,1), so Q_A positive and invertible; we still permit θ=0,1.

Let e_1,e_2 normalized arc constants (suppress zero-length arc, or add formal zero-dimensional-kernel dummy direction so formulas remain 2×2), D=diag(θ,1−θ) on their span, D=0 on orthogonal complement. Put ℓ=AL/π. There is a bounded self-adjoint B_A on L²(E) such that

    (π/A) T_E = L D + B_A,   ||B_A||≤C                       (4)

uniformly in θ including endpoints. Let B^c(θ) be its compression onto normalized arc constants. Then

    B^c(θ) = B(θ)+O(A²),                                   (5)
    B(θ) = [[θ(log(1/θ)+3/2), −sqrt(p) log2],
            [−sqrt(p) log2, (1−θ)(log(1/(1−θ))+3/2)]].

Indeed a single arc length u=θA (or (1−θ)A), pulled back isometrically to unit interval [−1/2,1/2], has kernel

    (u/π)[log(1/u)+log(1/|x−y|)]+O(u³)

with uniform error off diagonal via sin expansion. Dividing by A/π the constant log(1/A) contribution is θL; remaining θ log(1/θ) uniformly bounded, and θ times logarithmic kernel uniformly bounded by Schur. Compression of the latter onto interval-constant has scalar

    ∫∫ log(1/|x−y|) dx dy = 2∫_0^1 (1−r)(−log r)dr =3/2.

Remainder norm after dividing by A is O(u³/A)≤O(A²). For antipodal arcs, angular difference is π+O(A); kernel equals −log2/π+O(A²) uniformly. Under isometric pullbacks on the two distinct unit intervals, cross block acquires factor sqrt(u(A−u)); division by A/π leaves −sqrt(p)log2+O(A²), again uniform. This proves (4),(5). An empty arc contributes exactly zero entries by continuous limits; no division by θ is used in operator bounds.

## 3. Simple critical spectral branch and baseline error

Let Q_0=I−(1/2)e_E e_E*. On the constant span e_E has coordinates v=(√θ,√(1−θ)); it is exactly normalized even at endpoints. Set

    K_0(θ)=Q_0^(1/2) D Q_0^(1/2).

Its nonzero eigenvalues are those of

    C_0=D^(1/2) Q_0 D^(1/2)=D−(1/2)ww^T,
    w=(θ,1−θ)^T,

by equality of nonzero eigenvalues of X X* and X* X. The two eigenvalues (with zero dummy if needed) are 1/2 and p≤1/4; this follows from trace1/2+p and determinant p/2. Outside the two-constant span it is zero. Thus top eigenvalue simple and gap ≥1/4 uniformly. Its normalized eigenvector can be represented via C_0 normalized top eigenvector

    x=(θ,−(1−θ))/√s.

Direct multiplication verifies C_0 x=(1/2)x even at endpoints. Let y=√2 Q_0^(1/2)D^(1/2)x be the corresponding unit top eigenvector of K_0. For nonzero arc components,

    Q_0^(1/2)y=(1/√2) D^(-1/2)x,                           (6)

using C_0 x=(1/2)x. Endpoint interpretation is the continuous vector (1/√(2s))(√θ,−√(1−θ)); this follows also directly by evaluating (6) and thus never creates unbounded coefficients.

We use elementary uniform isolated-eigenvalue perturbation: if bounded self-adjoint K has simple top eigenvalue with gap g>0, then for self-adjoint perturbation R with ||R||≤g/4, its top eigenvalue equals λ(K)+<y,Ry>+O(||R||²/g), uniformly in K within these hypotheses. One proof uses the spectral decomposition onto y and its complement; the perturbed top eigenvalue lies within ||R|| by variational principle, complement resolvent norm ≤2/g; elimination in the eigenvector equation bounds the second-order remainder. The eigenspace remains simple by min-max gap. This proof applies equally to our compact operators or fixed matrices.

By (4),(5), the patch operator normalized by ℓ is

    Q_A^(1/2)(T_E/ℓ)Q_A^(1/2)
       = Q_A^(1/2)D Q_A^(1/2)
         + L^(-1) Q_A^(1/2)B_A Q_A^(1/2).

On account of explicit rank-one Q_A, its square root differs from Q_0^(1/2) by O(|κ_A−1/2|)=O(1/L) uniformly. The second term consequently changes by O(1/L²) upon replacing Q_A there by Q_0. The leading part's top eigenvalue is that of C_A=D−κ_A w w^T. Applying the isolated perturbation formula to C_A−C_0 gives

    λ_top(C_A)=1/2−(κ_A−1/2)(w^T x)^2+O(1/L²)
              =1/2−(κ_A−1/2)(1−4p)/s+O(1/L²).

Its uniform gap persists, and unit eigenprojector differs from K_0 top projector by O(1/L) using the same complement resolvent argument. Applying first-order formula to the full normalized patch operator, the λ correction from B_A is thus L^(-1)<y,Q_0^(1/2)B_A Q_0^(1/2)y>+O(1/L²). Inserting (5),(6), this scalar is

    3/4 + [θ² log(1/θ)+(1−θ)²log(1/(1−θ))+2p log2]/(2s)
      +O(A²).

The endpoint formula holds directly (single arc) or continuously by the bounded vector (6). Combining and z_A→z proves patch eigenvalue expansion

    λ_top(Q_A^(1/2)T_E Q_A^(1/2))=(A/π)[L/2+H_z(θ)+o(1)]

uniform in θ, with top-to-second gap ≥c A L.

It remains essential to sharpen parent's additive1 baseline inequality, which is not adequate at second order bA=O(1). Put P=b S*Q_A S. Its nonzero eigenvalues equal those of b Q_A^(1/2)T_E Q_A^(1/2), so top λ_P≈bAL≈L and spectral gap ≥c L uniformly. If v_P is normalized top eigenvector of the latter patch matrix/operator (on L²(E)), then ψ=√(b/λ_P) S*Q_A^(1/2)v_P is normalized top eigenvector of P. Applying isolated perturbation formula with perturbation J of norm1 and gap ≥cL gives

    ||P+J||=λ_P+<ψ,Jψ>+O(1/L).

The scalar is at most (b/λ_P)||P_E J² P_E||. Indeed S J S* is P_E J² P_E and Q_A contraction. J² kernel (1/π)Σ_{l≥1} cos(l(φ−ψ))/l² bounded uniformly by absolutely summable Fourier series. Thus ||P_E J² P_E||≤C A by Schur, and the scalar ≤C bA/L=O(1/L). Hence ||P+J||−λ_P=O(1/L)=o(1). Multiplying by π/(bA) bounded, we obtain (1), which rigorously retains all order-one terms. No fine asymptotic assumption on arc sizes beyond total A→0 is required.

## 4. Exact maximization of subleading profile

Set t=(2θ−1)²∈[0,1], so p=(1−t)/4, s=(1+t)/2. Define

    G(t)=(1+sqrt(t))² log(1+sqrt(t))+(1−sqrt(t))² log(1−sqrt(t)),

with 0²log0=0. Substitution in (2) gives

    H_z = 3/4+[log2−G(t)/4−2zt]/(1+t).

A direct second derivative in the variable x=sqrt t gives

    d²/dx² [(1+x)² log(1+x)+(1−x)² log(1−x)]
       = 6+2log(1−x²).

By integrating the power series log(1−x²)=−Σ_{m≥1}x^(2m)/m twice, with both function and first derivative zero at x=0, obtain

    G(t)=3t−Σ_{m≥1} 2 t^(m+1)/[m(2m+1)(2m+2)].

This converges at t=1 and agrees by continuity there. All coefficients beyond linear strictly negative, so G is strictly concave on [0,1] (already negative t² term; other negative powers concave). Therefore numerator f(t)=log2−G(t)/4−2zt is strictly convex. For 0<t<1,

    f(t)<(1−t) f(0)+t f(1),

and denominator 1+t=(1−t)×1+t×2. Divide to express upper chord as a convex combination of endpoint ratios f(0)/1 and f(1)/2, both positive weights. Hence every strict interior t gives H_z strictly less than the larger endpoint value, even when both endpoints tie. Since G(0)=0,G(1)=4log2, H_z at t=0 is 3/4+log2, and t=1 is 3/4−z. This proves (3) and exact argmax set. Uniform expansion plus compactness yields corresponding optimizer cluster sets. At z=−log2 only third and higher order can distinguish the one-cap from two-equal-cap alternatives, not the present result.

All statements are mathematical and scoped to the prescribed positive-background weighted model. No claim about exact finite-A split, arbitrary boundary geometry, higher-index modes, or a new first response to Sun's distinct zero-background problem. Two independent cold mathematical audits passed; external review and priority remain provisional.
