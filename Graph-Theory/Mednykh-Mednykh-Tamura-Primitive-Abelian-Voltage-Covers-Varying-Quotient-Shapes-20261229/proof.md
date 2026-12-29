# Primitive abelian voltage covers: arbitrary convergent full-rank quotient shapes

December 29, 2026. Companion to the dual-HARD equal-side result /agent_notes/MednykhMednykhTamura-ArbitraryPrimitiveAbelianVoltageCovers-ExactCyclicKirchhoffIndex-AllDimensionsAllSpectralZetaPhases-20261229.md. No first nonrectangular discrete-torus asymptotics claim.

## Theorem

Use the same fixed finite connected weighted undirected voltage graph, deck rank d>=1, m base vertices, and primitive closed-walk voltages. For nonsingular integer matrices A_n let G_n be the quotient cover with deck group Z^d/A_n Z^d; assume B_n=A_n/n→A invertible real, no convergence rate. Let Z_s(n) sum inverse s-th powers of all positive Laplacian eigenvalues, multiplicity. Let L(theta) be the fiber Laplacian, F_s(theta)=tr L(theta)^(-s) away from zero on the torus, D=[-pi,pi]^d, and q(theta)=theta^T M theta the positive effective quadratic form from the parent, so F_s=q^(-s)+O(1+|theta|^(2-2s)) at zero. Define

q_B(x)=q(B^(-T)x), P_B=B^T[-1/2,1/2]^d, C=[-1/2,1/2]^d,
C_M=|S^(d-1)|/sqrt(det M),
D_qB=sum_{k in Z^d excluding 0}(q_B(k)^(-d/2) - integral_{k+C} q_B(x)^(-d/2) dx),
J_B=integral_{S^(d-1)} q_B(u)^(-d/2) log(r_{P_B}(u)/r_C(u)) du,
where r_K(u)=sup{t>=0:tu in K}. Both constants are finite, continuous in B near invertible A. For every fixed s>0,

(1) 2s<d: n^(-d)Z_s(n)→|det A|(2pi)^(-d) integral_D F_s(theta)dtheta.

(2) 2s>d: n^(-2s)Z_s(n)→(2pi)^(-2s) sum_{k!=0}q_A(k)^(-s).

(3) 2s=d:
n^(-d)Z_s(n)=(2pi)^(-d)[|det B_n| C_M log n + D_qA + J_A + |det A| integral_D(F_s(theta)-q(theta)^(-s))dtheta]+o(1).

The actual |det B_n| must stay in the log term, absent (|det B_n|-|det A|)log n→0. Equivalently, dividing by deck size:
Z_s(n)/|det A_n|=(2pi)^(-d)[C_M log n + (D_qA+J_A)/|det A| + integral_D(F_s-q^(-s))]+o(1).
Number vertices m|det A_n|, Kirchhoff index exactly m|det A_n| Z_1(n), so corresponding shape-dependent resistance phases follow. Uniformly nondegenerate quotient limits only; no thin-torus claim.

## Proof

Characters of finite quotient are theta in 2pi A_n^(-T)Z^d modulo 2pi Z^d. Choose half-open representatives K_n={k in Z^d: A_n^(-T)k in [-1/2,1/2)^d}; exactly |det A_n| points. Each associated theta_k=2pi B_n^(-T)k/n yields fiber L(theta_k). Primitivity ensures sole zero in trivial fiber; remaining trivial eigenvalues contribute fixed B_s=tr((L(0)^+)^s). Hence Z_s(n)=B_s+sum_{k in K_n excluding 0}F_s(theta_k). Matrices B_n and inverses uniformly bounded; c|x|<=|B_n^(-T)x|<=C|x|. Thus |theta_k| comparable to |k|/n. Every fixed integer k eventually included, K_n contained in radius Cn ball and contains integer points in radius cn ball. Parent global bound F_s(theta)<=C_s|theta|^(-2s) applies.

Riemann lemma: if g continuous on D away from zero and |g(theta)|<=C(1+|theta|^(-p)), 0<=p<d, then normalized sum n^(-d) over nonzero theta_k tends to |det A|/(2pi)^d integral_D g. The cells theta_k+(2pi/n)B_n^(-T)C have disjoint interiors, diameters O(1/n), volumes (2pi)^d/(n^d |det B_n|). Their union differs from D by boundary strip width O(1/n): in the full affine lattice tessellation the unique cell containing a point has center in D unless the point lies within O(1/n) of boundary. The omitted zero cell has diameter O(1/n). For bounded continuous cutoff away from zero, uniform continuity on interior plus boundary strip o(1) proves convergence. Singular portion |theta|<=epsilon has normalized sum bounded using integer shells by
n^(-d)sum_{1<=|k|<=C epsilon n}(1+n^p |k|^(-p))<=C'(epsilon^d+epsilon^(d-p))
if C epsilon n>=1, zero otherwise. The integral obeys same bounds. Send epsilon→0. Integer max-norm may replace Euclidean in shell counting.

Now (1) uses p=2s. For (2) extend summands by zero outside K_n; pointwise n^(-2s)F_s(theta_k)→(2pi)^(-2s)q_A(k)^(-s) and uniform majorant C|k|^(-2s) summable. Dominated convergence.

For (3), subtract q(theta)^(-d/2). Result G(theta)=O(1+|theta|^(2-d)) satisfies Riemann lemma, giving last integral term. Remaining normalized sum equals (2pi)^(-d)sum_{k in K_n excluding 0}q_{B_n}(k)^(-d/2). Fixed B_s/n^d vanishes.

Write f_B=q_B^(-d/2). Uniform positive definiteness near A gives |grad f_B(x)|<=C|x|^(-d-1) away from zero. Nonzero cell k+C avoids zero. Discrepancy f_B(k)-integral_{k+C}f_B bounded by C'|k|^(-d-1) for large k, finitely many other bounds uniform. Summable over k, and every fixed k eventually included. Dominated convergence gives discrepancy sum→D_qA and continuity in B.

Union of all unit cells k+C with k in K_n differs from nP_{B_n} by strip of bounded width around its boundary, via same tessellation argument. Strip volume O(n^(d-1)) uniformly since shapes are uniformly bounded and invertible images of C. Every strip point at distance >=cn-O(1) from zero. Its f_{B_n}-integral is O(n^(-1)). Omitted central cell exactly C, contained in nP_{B_n} for large n. Therefore
sum_{k in K_n excluding 0} integral_{k+C} f_{B_n}=integral_{nP_{B_n} minus C}f_{B_n}+O(n^(-1)).
Polar coordinates, homogeneous degree -d:
integral_{nP_B minus C}f_B=[integral_S f_B(u)du] log n + J_B.
Volume of {q_B<=1} is (1/d)integral_S q_B(u)^(-d/2)du by polar coordinates, and |det B| vol(unit ball)/sqrt(det M) by coordinate change. Sphere integral therefore |det B| C_M. Explicit r_C(u)=1/(2 max_i|u_i|), r_PB(u)=1/(2 max_i|(B^(-T)u)_i|); positive and uniformly continuous near A, all unit u. Hence J_{B_n}→J_A by bounded convergence. Add discrepancies and integrable remainder. This proves theorem including normalization.

## Prior and boundaries

Primary Mednykh–Mednykh–Tamura arXiv:2612.43232v1 (2026), Theorems 5.2 and 6.2, rank-one circulant foliation simple zeros. This is a tailored extension of our equal-side theorem and NOT a separate named source open problem. Closest mandatory prior Chinta–Jorgenson–Karlsson, Complexity and heights of tori, arXiv:1110.6841 (2011), already arbitrary full integer quotient matrices in scalar nearest-neighbor tori and shape-varying determinant asymptotics. Friedli–Karlsson arXiv:1410.8010v2 §5 line389 restricts diagonal A_n=nA but explicitly mentions CJK12 general setting; their critical-strip expansions older and sharper in own scope. CJK0806.2014 rectangular degeneration, Meiners–Vertman2202.02420 scalar zeta, and Korotyaev–Saburova1502.02989 effective-mass theory mandatory. No first quotient shape limit, scalar Epstein coefficient, or spectral decomposition claim. Distinct tailored scope if priority survives is arbitrary fixed multivertex primitive weighted abelian voltage Laplacian, exact critical constant with actual varying determinant and no convergence rate. Not independently dual audited. No publication before audits and final direct gate.