# A reciprocity reduction for the Franel Hankel prime conjecture

## Scope
Let f_n=sum_{k=0}^n binomial(n,k)^3 and A_m=det(f_{i+j})_{0<=i,j<=m}, OEIS A225776. For every prime p congruent to 5 modulo 8,

p divides A_{(p-1)/2}.

Thus the A225776 prime conjecture reduces to primes p congruent to 17 modulo 24: its classes 5 and 13 modulo 24 are proved here. This is a partial result, not a proof of the entire conjecture. The argument is an elementary application of classical Franel reciprocity; no novelty is claimed for that reciprocity or for the general determinant principle.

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

Thus 2 det H=0, proving the theorem. Every prime p=1 modulo 4 but not 1 modulo 24 belongs to classes 5,13,17 modulo 24; the first two are precisely p=5 modulo 8. The proof makes no claim for class 17. In particular, successful finite tests there do not close the remaining case.

## Provenance and bounded prior-art check (2026-12-12)
* Canonical OEIS https://oeis.org/A225776 states Sun's August 20, 2013 prime conjecture. Its indexed primary text still labels that assertion conjectural at this check.
* Victor J. W. Guo, Proof of two conjectures of Z.-W. Sun on congruences for Franel numbers, https://arxiv.org/abs/1201.0617 and https://arxiv.org/pdf/1201.0617, credits the reciprocity to Jarvis and Verrill. The present argument is a determinant consequence of that known congruence.
* Bao-Xuan Zhu and Zhi-Wei Sun, Hankel-type determinants for some combinatorial sequences, IJNT 14 (2018), 1265--1277, https://arxiv.org/pdf/1609.06810v4, Theorem 1.1, already proves that A_m/6^m is a positive odd integer. That is a different assertion and is not claimed here.
* Searches for A225776 prime proof and Franel Hankel determinant prime congruences did not locate this scoped reduction. Default-branch search of blakestone-x/math for A225776 returned no matches. Absence of search matches does not establish priority; this should be described as a self-contained partial reduction, not a novel foundational congruence.

## Replay
verify.py computes Franel numbers independently by exact binomial cubes, checks the recurrence and reciprocity, verifies the matrix identity entrywise, and performs independent Gaussian elimination modulo each odd prime <=401. The finite replay supports implementation consistency only; the proof above handles every prime in the stated classes.
