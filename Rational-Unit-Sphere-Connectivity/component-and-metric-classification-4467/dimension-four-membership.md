# Exact pairwise component membership in dimension four

Use [the exact local subgroup computation](../exact-dimensions-4463/dimension-four-components.md) and [independent reconstruction](../exact-dimensions-4463/independent-component-reconstruction.md). If ρ=q(4−q)/4 is in −Q₂^{×2}, no edges exist and points share a component iff identical. Otherwise write d=v₂(q), Q=||x−y||², Q'=4−Q, with v₂(0)=∞. For even d≥4, R=ρ/2^d; for d=2, m=v₂(4−q)≥3 and in even m case R=ρ/2^m. R is a dyadic odd unit.

| Case | Same component iff |
|---|---|
| d=0 | always |
| d=1 | v₂(Q)≥1 |
| d odd≥3 or even d≥4 with R≡1 mod4 | v₂(Q)≥d |
| d even≥4, R≡3 mod4 | v₂(Q)≥d+2 or v₂(Q)=d and Q/2^d≡3 mod4 |
| d=2, m odd | v₂(Q)≥m or v₂(Q')≥m |
| d=2, m even, R≡1 mod4 | v₂(Q)≥m+1 or v₂(Q')=m |
| d=2, m even, R≡3 mod4 | v₂(Q)≥m+2 or v₂(Q')=m and Q'/2^m≡3 mod4 |

Proof. In the quaternion notation of 4463, w=x^{-1}y lies in the computed subgroup W exactly for pairs in the same component. v_D(w−1)=v₂(Q), v_D(−w−1)=v₂(Q'). The K_r membership tests immediately give all ordinary coset rows. For exceptional even d=2k and R≡3, the nonidentity coset modulo K_{d+2} is represented by a scalar a=1+2^k modulo P^{d+2}. Thus the condition is v₂(Nrd(w−a))≥d+2. But Nrd(w−a)=(a−1)²+aQ=2^d+aQ, with a≡1 mod4. This is equivalent to v₂(Q)=d and Q/2^d≡3 mod4. Negative cosets use −w, hence Q'. For d=2 even m R≡1, the negative coset is exactly the nonzero grade m in K_m/K_{m+1}, giving equality v₂(Q')=m rather than inequality; −1 need not belong to W. All cases agree with the exact index table of 4463. Independent cold audit by Thin and root check passed. External peer review outstanding.
