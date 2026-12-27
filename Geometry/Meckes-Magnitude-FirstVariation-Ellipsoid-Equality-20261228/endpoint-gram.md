# Exact small-scale magnitude coefficient for every finite-direction hypermetric norm: a finite Gram computation

Two independent mathematical/source audits passed ([A](gram-audit-a.md), [B](gram-audit-b.md)); priority provisional.

Short computational companion to the same geometric classification, not another named source result. Dependency exact 21,772 bytes SHA c557d5f5e5b87fffdd4996f46eec4f21fe5b8d1371809d577f4ed337eed84951, Meckes-FirstOrder-Magnitude-Conjectures5-1-7-Exact-Crofton-Deficit-Ellipsoid-Equality-FullSupport-FiniteDirection-Polynomial-Classification-Pendyala-PriorAware-Review-20261228.md, particularly (1) and Theorem B. First derivative = maximal signed energy and exponential bound explicitly prior Pendyala arXiv2610.13958 Thm3.1, not new. Here the ridge-function annihilator identified in Theorem B gives a finite exact matrix algorithm for the entire corrected coefficient, not merely the sign of the deficit.

Let ||x||=Σ_{i=1}^m w_i|u_i·x| on R^n, with w_i>0, nonparallel unit directions spanning R^n. Let full-dimensional compact convex K have support endpoints a_i<b_i in these directions. W=Σ w_i(b_i−a_i). For k=1,...,m−2 form the nullspace

C_k={c∈R^m : Σ_i c_i u_i^{⊗k}=0}.

Take any real basis c^{(k,r)} of C_k, omitting zero-dimensional spaces. Let indices α=(k,r), β=(l,s) run over the concatenated bases. Define vector and matrix

b_α = (1/2) Σ_i c_i^(k,r) (a_i^k+b_i^k),

G_{αβ} = [kl/(k+l−1)] Σ_i (c_i^(k,r)c_i^(l,s)/w_i) (b_i^{k+l−1}−a_i^{k+l−1}).

(The symbols b_i are support endpoints, whereas b_α is a relation vector.) Then the exact first-order magnitude coefficient for K is

lim_{t↓0}(Mag(tK)−1)/t = W/2 − 2 b^T G^{-1} b.             (1)

If the relation list is empty, the second term is zero. For a lower-dimensional compact convex K, project and normalize directions to its actual affine hull, discard zero vectors, merge parallel directions and transform endpoints and weights accordingly, as in parent. For singleton the coefficient zero.

## Proof of finite SPD Gram formula

In H=⊕_i L²((a_i,b_i),w_i ds), define φ_x,i(s)=1_{s<u_i·x}, ψ≡1/2. The affine hull A has direction subspace L=closure span{φ_x−φ_x0}. The parent proved that the orthogonal complement N=L^⊥ consists exactly of g whose primitives f_i(t)=w_i∫_{a_i}^t g_i(s)ds satisfy constant Σ f_i(u_i·x) on K, and after separate constants irrelevant to g are suppressed these primitives are polynomials of degree≤m−2 with homogeneous coefficient relations at each degree. The key proof is distributionally differentiating along all other perpendicular directions on int K; it imposes no regularity beyond H¹ on a bounded interval. For m=1,2 this orthogonal complement is zero.

Thus N has basis g^α given by g_i^α(s)=k c_i^(k,r) s^{k−1}/w_i. It spans because each homogeneous coefficient vector is in C_k, and any such relation gives a constant (zero) homogeneous sum, with endpoint constants removed if using anchored primitives. It is linearly independent: a vanishing linear combination of g^α in H means each component polynomial vanishes almost everywhere on a nonempty interval, hence identically; compare degrees to get vanishing linear combination of the chosen independent C_k basis at each k. Therefore G is its positive definite Gram matrix, obtained by integrating products in H. No pseudoinverse or hidden redundant relations needed.

For any x0∈K, projection residual from ψ to A has norm ||P_N(ψ−φ_x0)||. Inner product of ψ−φ_x0 with g^α is

Σ_i c_i^(k,r)( (a_i^k+b_i^k)/2 − (u_i·x0)^k ) = b_α

because the last sum is zero by membership in C_k. The orthogonal projection coordinates are G^{-1}b, with squared norm b^TG^{-1}b. Substitute into exact Crofton deficit W/2−2 dist(ψ,A)^2 proved in parent, and use the prior derivative-energy identity. This proves (1). Every matrix entry is a finite explicit function of metric weights, directions and support endpoints. Invariance under basis changes follows from ordinary Gram transformation. Translation of K changes coordinates in endpoint powers but not the final scalar, by projection or binomial identity.

## Examples and dimension of the computation

For m=3 nonparallel directions spanning a two-dimensional space, only first-degree relations occur, and C1 is one-dimensional. Choose any nonzero relation c1 u1+c2 u2+c3 u3=0. Then

Mag'(0)=W/2−2[Σ_i c_i(a_i+b_i)/2]^2 / [Σ_i c_i²(b_i−a_i)/w_i].

All centrally symmetric K saturate in such a metric because midpoint vector comes from a common center. This contrasts with full-support norms, where symmetry alone does not suffice and equality forces an ellipsoid.

For n=2 and any m distinct projective directions, homogeneous degree-k evaluation map has rank min(k+1,m). Indeed choose an auxiliary coordinate in which no u_i has zero first coordinate, divide row by its nonzero first coordinate to kth power, and use a Vandermonde matrix in distinct slopes. Thus dimension of N is Σ_{k=1}^{m−2}(m−k−1)=(m−1)(m−2)/2. In higher dimensions use actual rank from symmetric powers; no generic assumptions are necessary. Formula (1) shifts the first-order conjecture from an infinite optimization to fixed finite nullspaces and one SPD Gram solve for every finite-direction norm.

Prior status: this is an exact algebraic consequence of the new parent geometric annihilator classification. Pendyala's first-variation theorem, original Meckes Conj1.7, and HNW/Carando–Galicer–Pinasco energy antecedents remain credited. No separate named problem count, no claims on conditioning/numerical stability of finite Gram solve, no priority guarantee. Independent audits passed.
