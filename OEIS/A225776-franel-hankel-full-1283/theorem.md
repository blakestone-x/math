# Completion of the Franel Hankel prime divisibility conjecture

This manuscript combines the direct reciprocity argument below with the shifted argument in the final section. Together they prove the entire stated prime divisibility conjecture of OEIS A225776 and [Sun, arXiv:1308.2900v4, Conjecture 3.10(ii), Eq. (3.20)](https://arxiv.org/pdf/1308.2900v4). The first argument is reproduced to make dependencies explicit.

## Scope
Let f_n=sum_{k=0}^n binomial(n,k)^3 and A_m=det(f_{i+j})_{0<=i,j<=m}, OEIS A225776. For every prime p congruent to 5 modulo 8,

p divides A_{(p-1)/2}.

This first step covers classes 5 and 13 modulo 24. The final section proves the remaining class 17. The argument is an elementary application of classical Franel reciprocity; no novelty is claimed for that reciprocity or for the general determinant principle.

## General determinant principle
Work over a field of odd characteristic. Let q be nonzero and let c_0,...,c_{2m} satisfy c_{2m-n}=q^{-n}c_n. Put H=(c_{i+j})_{0<=i,j<=m}, let J reverse coordinates, and let D=diag(1,q^{-1},...,q^{-m}). Entrywise JHJ=DHD, whence

(1-q^{-m(m+1)}) det H=0.

Consequently q^{m(m+1)} != 1 forces H singular. This identity requires no positivity, analytic hypothesis, or division by a matrix entry.

## Classical Franel reciprocity, with proof
For odd prime p and 0<=n<p,

f_n = (-8)^n f_{p-1-n} (mod p).

This is the known Jarvis--Verrill congruence, quoted in Guo's arXiv:1201.0617v3, page 2. For completeness it follows from the classical Franel recurrence

n^2 f_n=(7n^2-7n+2)f_{n-1}+8(n-1)^2 f_{n-2}.

Let g_n=(-8)^n f_{p-1-n}. The recurrence at index p+1-n, reduced modulo p and rearranged, gives

n^2 g_n=(7n^2-7n+2)g_{n-1}+8(n-1)^2 g_{n-2}

for 2<=n<=p-1. Also f_{p-1}=sum_{k=0}^{p-1}(-1)^k=1. Writing r=(p-1)/2 and using binomial(p-2,k)=(-1)^k(k+1) modulo p gives

f_{p-2}=sum_{j=1}^{2r}(-1)^{j-1}j^3=-r^2(4r+3)=-1/4 (mod p).

Hence g_0=1=f_0 and g_1=2=f_1. Since n^2 is invertible throughout 2<=n<p, induction proves g_n=f_n. The recurrence itself is the standard Franel recurrence, not a new identity.

## Application
Set m=(p-1)/2 and q=-8 in F_p. The reciprocity has exactly the hypothesis of the determinant principle. If p=5 modulo 8, then m is even and m+1 is odd. Euler's criterion and the quadratic character of 2 yield

q^{m(m+1)}=(q^m)^{m+1}=((-8)/p)=(2/p)=-1.

Thus 2 det H=0, proving the theorem. Every prime p=1 modulo 4 but not 1 modulo 24 belongs to classes 5,13,17 modulo 24; the first two are precisely p=5 modulo 8. This first step alone says nothing about class 17. The second proof below covers that class for every prime.

## Provenance and bounded prior-art check (2026-12-12)
* Canonical OEIS https://oeis.org/A225776 states Sun's August 20, 2013 prime conjecture. Its indexed primary text still labels that assertion conjectural at this check.
* Victor J. W. Guo, Proof of two conjectures of Z.-W. Sun on congruences for Franel numbers, https://arxiv.org/abs/1201.0617 and https://arxiv.org/pdf/1201.0617, credits the reciprocity to Jarvis and Verrill. The present argument is a determinant consequence of that known congruence.
* Bao-Xuan Zhu and Zhi-Wei Sun, Hankel-type determinants for some combinatorial sequences, IJNT 14 (2018), 1265--1277, https://arxiv.org/pdf/1609.06810v4, Theorem 1.1, already proves that A_m/6^m is a positive odd integer. That is a different assertion and is not claimed here.
* A bounded search for a prior proof of the precise prime-divisibility assertion did not locate this argument. That does not establish historical priority. The proof uses classical inputs as cited.

## Replay
verify.py computes Franel numbers independently by exact binomial cubes, checks the recurrence and reciprocity, verifies the matrix identity entrywise, and performs independent Gaussian elimination modulo each odd prime <=401. The finite replay supports implementation consistency only; the proof above handles every prime in the stated classes.

## Shifted reciprocity and completion
Define the classical Barrucand numbers (OEIS A002893)

b_n = sum_{k=0}^n binomial(n,k)^2 binomial(2k,k)
    = sum_{k=0}^n binomial(n,k) f_k.

The second equality is the classical Barrucand identity, credited explicitly in OEIS A000172. We use the classical recurrence recorded in OEIS A002893 (Coster, 2004):

n^2 b_n = (10n^2-10n+3)b_{n-1} - 9(n-1)^2 b_{n-2}, b_0=1, b_1=3.

These two standard identities are inputs, not new claims. Sources: https://oeis.org/A000172 and https://oeis.org/A002893. Both identities are also checked independently from their binomial sums in the replay. No finite check is being used to replace the classical identities.

### Exact determinant preservation
Let P_{i,j}=binomial(i,j) for j<=i and zero otherwise, for indices 0,...,m. It is unit lower triangular. If H=(f_{i+j}), then

(P H P^T)_{i,j}
= sum_{a=0}^i sum_{b=0}^j binomial(i,a)binomial(j,b)f_{a+b}
= sum_{k=0}^{i+j} binomial(i+j,k) f_k
= b_{i+j},

where Vandermonde's identity proves the middle equality. Thus det(b_{i+j})=det H exactly over the integers. In particular this remains true modulo every prime.

### Endpoint values, without square-root choices
Let p>3 be prime, m=(p-1)/2, and chi=(-3)^m in F_p. Euler's criterion gives chi in {1,-1}. For 0<=k<=m,

binomial(2k,k)=(-4)^k binomial(m,k) (mod p),

whereas the central binomial coefficient vanishes modulo p for m<k<p. Also binomial(p-1,k)^2=1 modulo p. Consequently

b_{p-1}=sum_{k=0}^m (-4)^k binomial(m,k)=(-3)^m=chi.

Next binomial(p-2,k)^2=(k+1)^2 modulo p for 0<=k<=p-2. All central-binomial terms beyond m again vanish. Applying x^2 d^2/dx^2+3x d/dx+1 to (1-4x)^m and putting x=1 gives

b_{p-2}=16m(m-1)(-3)^{m-2}-12m(-3)^{m-1}+(-3)^m.

Since m=-1/2 modulo p, its ratio to chi is

16m(m-1)/9 + 4m + 1 = 4/3-2+1 = 1/3.

Therefore b_{p-2}=chi/3. All denominators used here are invertible because p>3.

### Reversal lemma
For 0<=n<p set c_n=chi 9^n b_{p-1-n}. Reversing the displayed recurrence at index p+1-n gives, for 2<=n<p,

n^2 c_n=(10n^2-10n+3)c_{n-1}-9(n-1)^2 c_{n-2}.

Indeed that reversed equation before rescaling is

(n-1)^2 b_{p+1-n}=(10n^2-10n+3)b_{p-n}-9n^2 b_{p-1-n}.

The endpoint calculations give c_0=chi^2=1 and c_1=chi*9*chi/3=3. Uniqueness of the recurrence, with n^2 invertible for 2<=n<p, gives

b_n=chi 9^n b_{p-1-n} (mod p).

### Determinant conclusion
Put B=(b_{i+j})_{0<=i,j<=m} and E=diag(1,9^{-1},...,9^{-m}). Then

J B J = chi E B E,

so

det B=chi^{m+1} 9^{-m(m+1)}det B=chi^{m+1}det B.

The last equality uses 9^m=3^{p-1}=1 modulo p. If p=1 modulo 4, then m+1 is odd. If also p=2 modulo 3, quadratic reciprocity gives chi=(-3/p)=-1. Thus det B=-det B and p divides A_m. This proves the assertion for every p=5 modulo 12, in particular both classes 5 and 17 modulo 24.

Together with the direct Franel proof for p=5 modulo 8 (classes 5 and 13 modulo 24), this covers all three classes 5,13,17 modulo 24 in the canonical conjecture. Hence:

**For every prime p congruent to 1 modulo 4 but not to 1 modulo 24, p divides A225776((p-1)/2).**

This is only the stated sufficient divisibility condition. It does not assert a converse, exact p-adic valuation, determinant rank, or any of the other conjectures on A002893.

### Additional provenance
The Barrucand transform and the A002893 recurrence are classical and appear in the canonical primary sequence entries cited above. The determinant invariance under binomial transformation is likewise classical; Zhu--Sun (2018), Lemma 2.1, recalls it. We supply its elementary proof to fix matrix size and indexing. The new work here is the application of the two complementary reversal arguments to the specific prime-divisibility assertion; bounded searching does not establish historical priority.
