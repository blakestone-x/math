# All-dimensional strengthening: strict ellipsoid excess in every d≥3

Extends exact proof freeze9037B. For integer d≥3, let n=d−2≥1, H regular centered hexagon, Euclidean norm on R^n. Define
 K_{p,d}={(x,z)∈R²×R^n: ||x||_H^p+|z|_2^p≤1}.
For every d≥3 there exists ε_d>0 such that M(K_{p,d})>2κ_{d−1}/κ_d for all 2−ε_d<p<2. The d3 proof is a special case. Thus the exact Problem3 maximum is strictly above the ellipsoid benchmark in every dimension asked by Mustafaev. No exact global max claim.

## Surface formula
Use notation of base note: A area H, common inradius a and edge length L, ν_j normals, ℓ_j(v)=<ν_j,v>/a and m=max_j|ℓ_j(v)|. Let w=|t|_2 for direction (v,t)∈R²×R^n. Use f_p(r),g_p(r) exactly as base, r=|z|_2. K is unit ball of sum norm; volume A∫_{B^n} f_p(r)^2 dz. Side surface parametrization (s,z)→(f_p(r)y_j(s),z) over open edge j and |z|<1 has oriented area vector
 f_p(r)(ν_j,−a∇_z f_p(r)) ds dz.
Indeed the vector is perpendicular to each tangent and its component in ν_j equals the determinant of the tangent projection onto edge-tangent direction and z-space, i.e. f_p. The graph is C1 inside ball since p>1 (radial derivative at 0 exists and zero). Seams parametrized by each vertex and z have H^{d−1}-measure zero: on compact subballs they are Lipschitz images of dimension n=d−2, countably exhaust; boundary |z|=1 has x=0 and dimension n−1. This also justifies exhaustion for Cauchy's formula. Sum sides using ∑ aL=2A as before; with Z uniform in B^n, R=|Z|, Ω=Z/|Z| (arbitrary at Z=0 null), and symmetry z↔−z, obtain
 h_{ΠK}(v,t)=A κ_n E_{Z,j} max(f_p(R)|ℓ_j(v)|,g_p(R)|Ω·t|).
 Vol(K)=A κ_n E_Z f_p(R)^2.
Hence
 C_{p,d}(v,t)=2 E_{Z,j} max(f_p(R)|ℓ_j(v)|,g_p(R)|Ω·t|)
                  / [E_Z f_p(R)^2 (m^p+w^p)^{1/p}].       (A)
At n=1 this reduces to base (2), since |Z| uniform [0,1], Ω=±1.

## p=2 strict non-Euclidean gap
Let Y=(Y_1,Y_2,Z) uniform on the unit sphere S^{d−1}. Its last n coordinates Z are uniform in B^n: by the standard sphere projection marginal density proportional (1−|z|²)^{(d−n−2)/2}=1. Direct Gaussian proof: split iid standard Gaussian coordinates in 2 and n groups, squared norms independent χ²_2,χ²_n, ratio R²~Beta(n/2,1) and radial direction uniform; that radial density is n r^{n−1}, as uniform ball. Thus E f_2(R)^2=E(Y_1²+Y_2²)=2/d. Since f_2(R)=√(Y_1²+Y_2²), g_2(R)=R, the numerator expectation in (A) equals
 E_j E_Y | |ℓ_j(v)|√(Y_1²+Y_2²)+ w Y_3 |
after rotating z-space to align t with first z-axis (if w=0 arbitrary). Equality with max uses Y_3↔−Y_3 symmetry. Let L=√(Y_1²+Y_2²+Y_3²), U=(Y_1,Y_2,Y_3)/L. Then U uniform S² independent of L by spherical invariance or Gaussian representation; for d=3 L=1, otherwise L>0 a.s. Therefore that expectation is E L times the base F(|ℓ_j(v)|,w). So
 C_{2,d}(v,t)=d E L · E_j F(|ℓ_j(v)|,w)/√(m²+w²).
Base proof establishes 3 E_j F/√(m²+w²)>3/2 if m>0, equality exactly when m=0; thus displayed quantity >d E L/2 when m>0, equality at pure Euclidean directions m=0. Since E|Y_3|=(E L)E|U_3|=E L/2, classical unit-sphere first absolute coordinate moment gives d E L/2=d E|Y_3|=2κ_{d−1}/κ_d (also by Cauchy's formula for unit ball surface). This proves strict pointwise excess at p=2 away from compact pure Euclidean direction set.

## Strict improving derivative at m=0
When v=0, w=1, orthogonal projection of K onto the hyperplane perpendicular to t is the same construction with z-space dimension n−1: setting omitted z-coordinate to zero minimizes its norm and attains every allowed projection. Central chord along t length2. Write I_{p,k}=∫_0^1 r^{k−1} f_p(r)^2 dr for k≥1. For n≥2,
 C_{p,d}(0,t)=2 κ_{n−1}(n−1) I_{p,n−1}/(κ_n n I_{p,n}).
For n=1 it is 1/I_{p,1}, by base case.

Base derivative majorants apply to radial measures r^{k−1}dr (bounded by dr). Let h_p(r)=∂p log f_p(r)^2. For 0<r<1, with x=r^p,
 h_p(r)= (2/p²)[−log(1−x)−x log x/(1−x)].
This is strictly positive and strictly increasing in r because derivative of bracket with respect to x equals −log x/(1−x)^2>0. Thus logarithmic derivatives ∂p log I_{p,k}=E_{k,p} h_p under probability density proportional r^{k−1}f_p(r)^2. For n≥2, changing k=n−1 to k=n size-biases by r. Strict covariance Cov_{n−1,p}(r,h_p(r))>0 follows from independent-pair identity 2Cov=E[(r−r′)(h_p(r)−h_p(r′))], positive because distribution has positive density on (0,1). Hence ∂p log I_{p,n}>∂p log I_{p,n−1}. The pure Euclidean directional ratio has strictly negative p derivative. For n=1 negativity follows directly from h_p>0. These derivatives are finite by dominated derivative bounds as base.

## Uniform perturbation
Normalize all directions by m+w=1, compact. Formula (A) jointly continuous in p,direction as base via radial majorants; for p near2, its derivative in p exists and is jointly continuous on w>1/2. Indeed use polar z=RΩ, radial density nR^{n−1}, independent uniform Ω∈S^{n−1}. For n=1, Ω=±1. For n≥2 and t≠0, Ω·t≠0 almost surely since equatorial subsphere has surface measure zero (including n=2). At any fixed such Ω and edge j, the two max branches tie at most once in 0<R<1 by strict monotonicity |f'_p|; if ℓ_j(v)=0 no interior ties. Thus for each fixed parameter tuple max is differentiable in p at almost every (Z,j) and derivative selects strict branch. Uniform radial derivative domination from base remains valid using nR^{n−1}≤n, bounded |Ω·t|, |ℓ_j(v)|≤1. For parameter sequences, at almost every (Z,j) the strict branch of limit persists, implying jointly continuous derivative by DCT. Denominator smooth in p as base.

The compact pure Euclidean direction set m=0,w=1 has uniformly negative p derivative at p=2 (constant by rotational symmetry, strict above). By compactness and gradient continuity, constants c,δ,η>0 exist so derivative≤−c throughout m≤δ, |p−2|≤η. Thus p=2−e raises every ratio there by ≥ce relative to p=2, which is at least ellipsoid value. Other directions m≥δ form compact set with strict positive p=2 gap, preserved by uniform continuity for all small e. Therefore full directional minimum strictly exceeds ellipsoid value for every p sufficiently close to2 from below. QED.

Scope: all d in actual Mustafaev Q3; prior source and classical benchmark unchanged. This does not prove the global optimizing body/value.
