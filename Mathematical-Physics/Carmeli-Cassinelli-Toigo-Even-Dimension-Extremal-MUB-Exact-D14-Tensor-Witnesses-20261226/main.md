# Extremal compatible noisy MUB in even dimension: exact answer via a known isolated Hadamard

**Review status:** Independent internal mathematical audits passed; original frozen source SHA256 `82914e6b6a08c821ebf0c0f351ddea23f1373cd4095ce8280725e0c44e925b89`. No external peer review or settled priority.
Internally mathematically audited; comprehensive priority remains provisional. Source C. Carmeli, G. Cassinelli, A. Toigo, Constructing extremal compatible quantum observables by means of two mutually unbiased bases, arXiv:1904.09451 (https://arxiv.org/pdf/1904.09451), §5.2 printed p10, explicitly asks whether there exist mutually unbiased bases in EVEN dimension for which -1 is absent from spectrum of the Haagerup real matrix Lambda of Eq(13). Source Theorem1 characterizes extremal compatibility on the ellipse arc Gamma_d with both noise coordinates nonzero by exactly this condition. Source Proposition3 proves Fourier conjugate pairs work iff odd. Table1 tests several non-Fourier pairs d=4,6,7 and all tested even cases fail. The candidate answer is positive in d=14 and infinitely many even dimensions. It does not claim dimension 14 minimal.

Attribution: the 14x14 complex Hadamard itself is NOT new; it is the displayed L14A^(0) of P.H.J. Lampio, F. Szollosi, P.R.J. Ostergard, The quaternary complex Hadamard matrices of orders 10,12,14, Discrete Mathematics 313 (2013)189–206 DOI10.1016/j.disc.2012.10.001, arXiv:1204.5164, §7 p12 (https://arxiv.org/pdf/1204.5164). Its isolation and classification are prior. New candidate consequence is its application to CCT's 2019 open question, with exact determinant and tensor extension. Direct live repo source ID 1904.09451 search returned zero. Conventional direct source/title/Haagerup even-dimensional extremal-MUB queries found source and general MUB literature but no solution of this particular open question; specialist priority remains unsettled. No external acceptance, no physical hardware claims.

## 1. Finite witness
Let E be the following matrix of exponents in Z/4 (rows separated by newlines), and set Hxy=i^E_xy. E transcribes exactly the 2012 arXiv §7 displayed example.
```
00000000000000
00022032213210
00111303232022
00133321120132
00302123001222
01232231032010
01310223323101
02002111233302
02031202311133
02120022002331
02201320210320
02323013121013
03210101023223
03223200201201
```
The rows all have length14 and entries in 0..3. For each pair of distinct rows x,z the counts n_a of differences E_xy−E_zy modulo4 satisfy n0=n2 and n1=n3, verified by the short exact checker below. Thus HH*=14I; H/sqrt14 is unitary and flat. Take first basis standard and second its columns. They are MUB.

For d=14, Eq(13) of CCT gives Lambda indexed by pairs (x,y),(z,t) with x,y,z,t each in 0..13. Set K=d(I+Lambda). Its integer entries are
K_{(x,y),(z,t)} = d 1_{x=z,y=t} + c[(E_zy − E_zt + E_xt − E_xy) mod4],
where c=(1,0,−1,0). (The exponent above is the conjugate of the source Eq(13) cross ratio using our convention Hxy=<phi_x|psi_y> sqrt d; cosine/real part unchanged.) In particular K is symmetric, d² by d². Exact modular row elimination gives det K ≡47 mod101. As 101 is prime and residue nonzero, K is nonsingular as an integer matrix. For cross checks det K ≡796 mod1009 and ≡273750 mod1000003. The prime choice is verified by trial division in checker; only one nonzero residue is necessary. Hence -1 is absent from Lambda's spectrum, as required by source. CCT Theorem1 now yields extremal compatible uniformly noisy versions of the two observables on every point of Gamma_14 with both nonzero coordinates, for example lambda=1/2 and mu=gamma_lambda>0 as in source Eq(12). This is the precise noisy-compatibility statement, not a claim that the original two sharp MUB observables are compatible.

## 2. Exact replay, Python 3, no dependencies
```python
rows = """00000000000000
00022032213210
00111303232022
00133321120132
00302123001222
01232231032010
01310223323101
02002111233302
02031202311133
02120022002331
02201320210320
02323013121013
03210101023223
03223200201201"""
E = [[int(c) for c in r] for r in rows.splitlines()]
d = len(E)
assert d == 14 and all(len(r)==d and set(r)<=set(range(4)) for r in E)
pairs = 0
for x in range(d):
    for z in range(x):
        h = [0]*4
        for y in range(d):
            h[(E[x][y]-E[z][y])%4] += 1
        assert h[0]==h[2] and h[1]==h[3]
        pairs += 1
assert pairs == 91
n = d*d
C = [1,0,-1,0]
K = [[d*(i==j)+C[(E[j//d][i%d]-E[j//d][j%d]+E[i//d][j%d]-E[i//d][i%d])%4] for j in range(n)] for i in range(n)]
assert all(K[i][j]==K[j][i] for i in range(n) for j in range(n))

def detmod(K,p):
    assert p>1 and all(p%a for a in range(2,1+int(p**.5)))
    M = [[x%p for x in row] for row in K]
    det = 1
    for k in range(len(M)):
        pivot = next((i for i in range(k,len(M)) if M[i][k]),None)
        if pivot is None:
            return 0
        if pivot != k:
            M[k],M[pivot] = M[pivot],M[k]
            det = -det
        v = M[k][k]
        det = det*v % p
        inv = pow(v,p-2,p)
        for i in range(k+1,len(M)):
            a = M[i][k]*inv % p
            for j in range(k,len(M)):
                M[i][j] = (M[i][j]-a*M[k][j]) % p
    return det%p

for p,res in [(101,47),(1009,796),(1000003,273750)]:
    assert detmod(K,p)==res
print("91 orthogonality pairs; 196-dimensional determinant nonzero: PASS")
```
The independent author-side V8 integer calculation verified all row pairs and all three modular determinants; Python listing implements the same exact integer steps. Every intermediate modular product is smaller than p² for the V8 replay and hence below the exact integer range. No floating eigenvalue inference. The primality bounds in Python are harmless because listed p are small and trial division includes floor sqrt(p).

## 3. Infinite family of even dimensions
For an arbitrary complex Hadamard H of size d with unit-modulus entries define the complex cross matrix
U_H[(x,y),(z,t)] = d^-1 H_zy overline(H_zt) H_xt overline(H_xy).
Its transpose equals itself by commutativity of scalar products. Its rows are orthonormal: the inner product of rows (x,y) and (x',y') is
d^-2 overline(H_xy)H_x'y' [sum_z H_zy overline(H_zy')] [sum_t H_xt overline(H_x't)]
= 1_{x=x', y=y'}.
Consequently U_H is unitary and symmetric, U_H*=overline(U_H), and Lambda_H=Re U_H=(U_H+U_H*)/2. By the spectral theorem, Lambda has eigenvalues Re u for U-eigenvalues u on the unit circle. Thus -1 belongs to Lambda's spectrum iff U_H has an eigenvalue -1. Our exact witness excludes the latter.

For two Hadamards H and F, regrouping index pairs gives U_(H tensor F) permutation-similar to U_H tensor U_F. Let F_m be the unnormalized Fourier matrix of the cyclic group Z_m. The cross matrix U_F is convolution on Z_m² with kernel m^-1 exp(−2pi i ab/m) for displacement (a,b) (opposite sign depending on orientation). Characters diagonalize it: summing over b first yields every eigenvalue exp(2pi i rs/m) for frequencies r,s up to an inessential sign. Hence all eigenvalues are mth roots of unity.

The entries of U_H for the 14 witness lie in Q(i); any eigenvalue u has algebraic degree ≤196 over Q(i), hence ≤392 over Q by the tower bound. For every integer m>=1 whose prime factors are all >393, a nontrivial mth root of unity has order ell dividing m, ell>1 and phi(ell)>=q−1>392 for any prime q dividing ell. (Use the product formula for phi, or subfield Q(zeta_q) contained in Q(zeta_ell).) If U_H tensor U_Fm had eigenvalue -1, one pair would satisfy u v=-1, where v is an mth root. If v=1, this contradicts the finite witness. Otherwise −u=v^-1 has algebraic degree phi(ell)>392, contradiction. Thus every such size d=14m also satisfies the CCT condition. In particular infinitely many even dimensions 14p with prime p≥397; m=1 is the original witness. This is a simple exact lifting consequence, not a claim for all even d, minimum d, or construction of new complex Hadamards.

## Status
Mathematical witness independently reproducible, source explicitly states the open question. Known Hadamard prior credited, CCT criterion prior credited. Strong positive existence answer; infinitely many even dimensions. Internal independent audit and specialist priority still required before external claims; no new physics implementation.