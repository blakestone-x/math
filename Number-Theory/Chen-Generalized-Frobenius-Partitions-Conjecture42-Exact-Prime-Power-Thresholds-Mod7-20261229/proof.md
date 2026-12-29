# Chen Conjecture 4.2: exact prime-power threshold in generalized Frobenius partitions
Frozen 29 Dec 2026. Complete proof with two finite exact Sturm certificates. No external contact, two independent mathematical HARD audits completed and the final direct priority screen is provisionally clear.

## Theorem and source
Rong Chen, arXiv:2612.44033v1, *Canonical Ramanujan-type congruences for generalized Frobenius partitions*, §4 Conjecture 4.2, https://arxiv.org/html/2612.44033v1, asks for every positive m and k=2+7^{2m}, whether the canonical mod7 congruence at progression 7^a holds simultaneously for all admissible beta exactly when a≥2m+1. We prove this affirmative in full. In fact the same least exponent holds for every positive k congruent to 2+7^{2m} modulo 7^{2m+1}, m≥1. For a≤2m at least one beta fails (indeed we do not claim all fail); for a≥2m+1 all beta and n≥0 hold. Source defines B_k={β∈k/2+Z:0≤β≤k/2} and canonical delta_{7^a,k,beta} by 24k delta≡12β²−2k² mod7^a. Since 7∤k all fractions modulo 7^a have denominators prime to 7. This is not a resolution of other conjectures in source.

Primary source §1 eqs (1.15)–(1.18), Theorem3.3 mod-prime Frobenius transfer are mandatory credit. Jiang–Rolen–Woodbury JCTA190(2022)105633 Jacobi coefficient formula, Chen–Zhu 2506.16823v2 source modular permutations and internal congruences, Garvan–Sellers Integers14(2014)A7 Frobenius transfer, classical Jacobi triple product/eta quotient/Hecke/Sturm/Serre derivative are prior. No first underlying modular technique claim. Fresh own GitHub exact ID zero. Direct current WRS downloaded index (13,749 records; exact ID and generalized Frobenius partitions title zero), recent indexed title/conj and historical equivalent search no corresponding threshold found, and the final direct alternative registry/source-specific gate is now complete, provisionally clear. Primary article links no research repository or supplementary code (HTML feedback links only), no later version identified. IIS posed-7402 lists question, not independently verified status. Distinct from source Theorem1.1 which excludes residue k≡2 mod7 only at a=1; here arbitrary first prime-power exponent.

## 1. Generating and projection notation
Let q formal, z variable. Write F_k(q,z)=z^{k/2}∏_{j≥1}(1+z q^j)^k(1+z^{-1}q^{j-1})^k, as in source (1.15). Work over F7[z^{±1/2}][[q]], integral domain; each q coefficient finite Laurent polynomial. By source (1.16), for r∈k/2+Z, β chosen representative of ±r mod k in B_k,
[z^r] F_k(q,z)=q^{(r²−β²)/(2k)} CΨ_{k,β}(q).
Here CΨ=Σ cψ(n)q^n, and the displayed shift is a nonnegative integer (also follows from source formula). After scaling q→q^{24}, define normalized series for charge R:
f_{k,R}(q)=q^{2k−12R²/k}[z^R]F_k(q^{24},z)
=q^{2k−12β²/k} CΨ_{k,β}(q^{24}).
Its exponents e are rationals with denominator prime to7 when 7∤k. For fixed k, β, canonical condition (source 1.14) is exactly e≡0 mod7^a, since k e=24k n+2k²−12β² (or 24k n+2k²−12R² for unnormalized charged coefficient). Thus (simultaneous all β) congruence is equivalent to vanishing modulo7 of all charged projected terms of F_k with discriminant 24k n+2k²−12R² divisible 7^a. This uses source (1.18) argument identically for prime powers. Progression residue δ is unique because 24k unit; n≥0 exactly original series.

For k=1 Jacobi triple product gives
[z^s]F_1(q,z) = q^{(s²−1/4)/2} / E(q), s∈1/2+Z, E(q)=∏(1−q^j).
Therefore f_{1,s}(q)=η(24τ)^{-1}, independent of s, where q=e^{2πiτ} and η(24τ)=q E(q^{24}). Algebra proof of this: factor z^{1/2}, expand the Jacobi product with coefficients q^{j(j+1)/2}, put s=j+1/2. For k=2, square the k1 product and sum over a+b=r. Then r∈Z and
f_{2,r}(q)=Θ_β(24τ)/η(24τ)^2,
β∈{0,1} parity r, Θ_1(t)=Σ_{j∈Z} e^{2πit j²}, Θ_0(t)=Σ_{j∈Z} e^{2πit (j+1/2)^2}.
Denote f_β=f_{2,r}. To check directly: a²+b²=r²/2+2(a−r/2)²; exponents after normalization are 24(a−r/2)²−2+24h for p² coefficient. If r odd, a−r/2 integer; if r even, half-integer. Thus f_1=q^{-2}E(q^{24})^{-2}Σ q^{24j²}, f_0=q^4 E(q^{24})^{-2}Σ q^{24 j(j+1)}. Both Laurent series have integral powers; f1 only negative term q^{-2}, f0 none.

## 2. Modular identities used for both beta
Define H=η(24τ) and H_7=η(168τ). Over F7, H^7≡H_7 by Frobenius, also H inverse legitimate Laurent series. Let U=U7 act formally on Laurent q-series by coefficient extraction [q^n]U(g)=[q^{7n}]g. Multiplication identity U(A(q)B(q^7))=(UA)(q)B(q) for bounded-below Laurent series. We prove:
(I) U³ f_β = U f_β mod7, and U f_β and U² f_β are nonzero.
(II) S_β=(U² f_β)/H mod7 has support only congruence classes 3,5,6 modulo7 (quadratic nonresidues).
Both for β=0,1. Full proofs below via finite small-weight modular forms, not finite-prefix guess.

Define M_β=Θ_β(24τ) H^5. Jacobi eta identities give
M_1=η(24τ)^3 η(48τ)^5 / η(96τ)^2,
M_0=2η(24τ)^5 η(96τ)^2 / η(48τ).
These are weight3 cusp forms on Γ0(576) with quadratic character χ_{−2}(d)=Kronecker(−2/d). Indeed by Newman eta-quotient theorem the sums Σδrδ and Σ(576/δ)rδ are respectively 120,120 for M1 and 264,120 for M0, divisible24. Product δ^{rδ} has squarefree part2 in both, weight3 gives −2. For cusp c|576, Ligozat order has positive prefactor times Σ gcd(c,δ)^2 rδ/δ. Positive for M1 because gcd(c,96)≤2gcd(c,48): negative −2*g96²/96≥−4*g48²/48, less magnitude than +5*g48²/48. For M0 gcd(c,48)≤2gcd(c,24): negative ≤ magnitude2*g24²/24, less than +5*g24²/24. Thus cusp positivity at all cusps. Also H^6 is weight3 cusp form at same level with char χ_{−1}; exponents satisfy 24*6=144, (576/24)*6=144. Positive cusp orders immediate. These have integer Fourier coefficients, as do Hecke transforms (integer weight, quadratic char). Standard primary references: D. Savitt, *An elementary proof of Newman’s eta-quotient theorem*, https://math.jhu.edu/~savitt/papers/pdfs/newman.pdf ; G. Ligozat 1975 cusp order, Ono *The Web of Modularity* Thms1.64,1.65 for both; Sturm 1987, Stein *Modular Forms: A Computational Approach* section 9.4 and Theorem9.18/Cor9.20 (verify numbering before bibliography), https://wstein.org/books/modform/modform/newforms.html ; D. Zagier *Elliptic Modular Forms and Their Applications*, §5, Serre derivative.

Set N1=T_7 M_β (weight3 χ−2), N2=T_7(N1 H^6) (weight6 χ2), N3=T_7(N2 H^6) (weight9 χ−2); χ2=χ−2 χ−1, all same level576. Since 7∤576 and integer weight at least3, Fourier Hecke formula T7(g)=Ug+χ(7) 7^{w−1} g(q^7) implies T7(g)≡Ug mod7. All forms holomorphic cusp. Since f=Θ/H²≡M/H_7, U f≡N1/H. Inductively if U^j f≡Nj/H then rewrite Nj/H ≡ Nj H^6/H_7 and apply U, giving U^{j+1} f≡Nj+1/H. Thus U³f−Uf≡(N3−E6 N1)/H (E6≡1 mod7). Numerator is holomorphic cusp weight9 level576 char χ−2. Γ0 index576(1+1/2)(1+1/3)=1152, so Sturm bound floor(9*1152/12)=864. Check U³f−Uf coefficients exponents 0 through 864; both series have no negative powers because q^{-2} is not divisible by7. Then multiplying by H with leading q gives numerator zero through degree864 (indeed865). Sturm yields (I). If concerned about character version when prime divides level, square the difference to reduce to trivial character: vanishing through B for form h implies h² vanishes through 2B+1, classical trivial-character Sturm bound floor(2w*index/12)=2B or 2B+1, including p|N. Here bounds are integers exactly. Over integral domain F7[[q]], h²=0 implies h=0. This also handles second test. All denominators of differential operators later are powers12, units modulo7.

To prove (II), S=U² f/H≡N2/H²≡N2 H^5/H_7. Set G=N2 H^5 H_7; then G≡H_7² S. The eta product H^5 H_7 is weight3, level4032=576*7, character χ−7: first sum5*24+168=288, second sum5*(4032/24)+(4032/168)=864, both divisible24; all cusp orders positive and squarefree part7. Hence G weight9 level4032 char χ−14 cusp form. Its coefficients integers. H_7²=q^{14}E(q^{168})² only powers multiples of7. Thus G has support only nonresidue exponent classes iff S does: write decomposition by classes mod7, multiplication by H_7² shifts none, is injective on each since Laurent-series domain. 

For integer weight w modular g at Γ0(N), Dirichlet character χ, Serre derivative D_w g=θg−w E2 g/12 is holomorphic weight w+2 with same character (θ=q d/dq). Holomorphic at every cusp follows from usual transformation relation for E2 and Fourier expansion at cusp, independent of p|N. Since E6≡1 and E8≡E2 mod7 (coefficient −504 multiple7; 480≡−24 mod7 and d^7≡d), the holomorphic form L_w(g)=E6 D_w g+(w/12) E8 g has weight w+8 and reduces to θg. Apply three successive L to G (weights9→17→25→33), and add E6^4 G (weight33). The result is holomorphic weight33 level4032 char χ−14 with 7-integral rational coefficients, reducing to (θ³+1)G. Hence its vanishing is equivalent to G support residues 3,5,6 because n³+1 vanishes mod7 precisely there (n multiple7 gives1). Level index 4032*(3/2)*(4/3)*(8/7)=9216. Sturm bound floor(33*9216/12)=25344. Check directly S coefficients through degree25344 at all exponents outside 3,5,6 vanish; S no negative exponent since U49 f exponents ≥1 and H leading q, and checks will confirm no constant. Then G≡H_7² S likewise has support in tested range only nonresidues. Sturm gives full global support (II). No reliance on modularity of the weakly holomorphic quotient itself at p-dividing level, only explicit holomorphic numerator G and Serre derivative lifts.

The exact coefficient certificate in §5 proves both finite tests and nonzero seeds, using only integer arithmetic and exact cusp checks. By Sturm, (I),(II) are rigorously all-index. (I) implies U^{a+2}f=U^a f for every a≥1; both parity sequences are nonzero, and for any even L≥2 U^L f=U² f.

## 3. Exact infinite Frobenius threshold
Fix m≥1; set P=7^{2m}, k=2+P. Source F_k=F_1^k. By Frobenius in characteristic7,
F_k(q,z)≡F_2(q,z) F_1(q^P,z^P).
Fix half-integer total charge R, write r+P s=R with r integer and s∈1/2+Z. For any pair r,s, use normalized component exponents defined in §1. Let e_2 be an exponent in f_{2,r}, and 24h−1 exponent of f_{1,s}=1/H. Set t=s−r/2∈(1/2)Z. Direct weighted variance calculation gives that the corresponding normalized exponent e in the charged component f_{k,R} of product is
 e=e_2+P(24h−1+24t²/k).
Indeed the difference between normalized sums is 6r²+12P s²−12(r+P s)²/k = (6P/k)(r−2s)²=(24P/k)t². This identity is exact in Q, with denominators prime to7. For fixed r,s, charged terms have bounded-below exponents and only finitely many pairs contribute to each original q^n, because coefficient support finite; hence projections and products coefficientwise legitimate.

Suppose e≡0 mod7P. Then e_2≡0 modP since all other terms divisible P in Z_(7). Restrict e_2 to multiples P and divide exponents by P. For the fixed pair r,s, the resulting formal series in q with rational exponents becomes
q^{24t²/k} (U^{2m} f_β)(q) / H(q), beta parity r.
By (I) U^{2m} f=U² f, so by (II) the unshifted factor only exponent classes 3,5,6. But if its exponent plus 24t²/k is 0 mod7, then the original class must be −24t²/k≡−12t²≡2t² mod7, which is zero or a square (2=3² mod7). This is disjoint from 3,5,6. Thus every fixed r,s contributes zero to the sought 7P canonical extraction. Since all charges R included, by §1 all cψ_{k,β}(7^{2m+1}n+δ) vanish simultaneously modulo7. Larger a imply stricter subset of the same congruence condition, so hold too.

For 1≤a≤2m, in the unnormalized F_k product, terms n_total=n_2+Pj, R=r+Ps have discriminant modulo7^a equal to that of F2 because k≡2≡k₂, n_total≡n₂, and R≡r mod7^a. Therefore the projected series of F_k is exactly the projected F₂ multiplied by the full F1(q^P,z^P) modulo7. By (I) U^a f_β≠0 for both beta (nonzero seeds alternate), so projected F₂ is nonzero; see equivalence §1. F1(q^P,z^P) is nonzero with nonzero constant Laurent polynomial z^{P/2}+z^{−P/2}; product nonzero in integral domain F7[z^{±1/2}][[q]]. Consequently at least one admissible β and n violates the simultaneous congruence. Exact iff for all positive m and a proved.

## 4. Residue-class strengthening
For every k'=2+P+7P d, d≥0, by Frobenius F_{k'}≡F_k(q,z) F_d(q^{7P},z^{7P}) (F_0=1). At any a≤2m+1, projection selection discriminant of a summand is unchanged modulo7^a because k'≡k, added q and z exponents multiples of 7P (half-integral charges allowed, 2 unit), exactly source Theorem3.3 argument at prime powers. Thus projected series for k' equals projected F_k times nonzero F_d, and vanishing is equivalent. For a above threshold, projection subset again vanishes. All positive integers in that residue class are such k' (representative 2+P<7P). Note k' may even or odd, but charged projection formula §1 holds for arbitrary k'. This gives whole congruence classes with unbounded exact thresholds and is an extra beyond literal source question.

## 5. Exact reproducible certificate
Python3 standard library only. Euler pentagonal theorem recursion for partition and squared partition coefficients is exact modulo7. For second finite test, check support of S through25344, not an assumption that finite test determines entire formal series; modular Sturm bound derived in §2. Script path verify.py. Actual output:
beta 0 passed Sturm 864 25344 support [3, 5, 6] nonzero U7/U49 seeds 4 4
beta 1 passed Sturm 864 25344 support [3, 5, 6] nonzero U7/U49 seeds 10 46
Exact certificate passed, partition cutoff 51747

```python
#!/usr/bin/env python3
"""Exact coefficient certificate for the two Sturm tests; stdlib only."""
from math import gcd, isqrt
from fractions import Fraction
from functools import lru_cache
P = 7
N0 = 576
N1 = 4032
def index(N):
    ans = Fraction(N)
    x = N
    p = 2
    while p*p <= x:
        if x%p == 0:
            ans *= Fraction(p+1,p)
            while x%p == 0: x//=p
        p+=1
    if x>1: ans *= Fraction(x+1,x)
    assert ans.denominator==1
    return int(ans)
B0=9*index(N0)//12
B1=33*index(N1)//12
assert (B0,B1)==(864,25344)
# Cusp-order numerator checks and Newman congruences.
def eta_check(N,weights,w):
    assert all(N%d==0 for d in weights)
    assert sum(weights.values())==2*w
    assert sum(d*r for d,r in weights.items())%24==0
    assert sum(N//d*r for d,r in weights.items())%24==0
    denoms=[x for x in range(1,N+1) if N%x==0]
    assert all(sum(Fraction(gcd(c,d)**2*r,d) for d,r in weights.items())>0
               for c in denoms)
for weights in ({24:3,48:5,96:-2},{24:5,48:-1,96:2}):
    eta_check(N0,weights,3)
eta_check(N0,{24:6},3)
eta_check(N1,{24:5,168:1},3)
# f_beta exponents n=24 j + 4 - 6 beta^2; U343 f <=B0,
# U49 f <=B1+1 suffices for the respective finite tests.
limit=(max(343*B0,49*(B1+1))+2)//24+1
pent=[]
k=1
while k*(3*k-1)//2<=limit:
    sg=1 if k%2 else -1
    pent.append((k*(3*k-1)//2,sg))
    if k*(3*k+1)//2<=limit:pent.append((k*(3*k+1)//2,sg))
    k+=1
assert pent==sorted(pent)
# Euler pentagonal recursion for E(q)^{-1}, then E(q)^{-2}.
def divide_E(a):
    b=[0]*(limit+1)
    for j in range(limit+1):
        v=a[j]
        for d,sg in pent:
            if d>j: break
            v += sg*b[j-d]
        b[j]=v%7
    return b
p=divide_E([1]+[0]*limit)
p2=divide_E(p)
@lru_cache(None)
def f(beta,e):
    off=4-6*beta*beta
    j,r=divmod(e-off,24)
    if r or j<0:return 0
    assert j<=limit
    if beta==1:
        return (p2[j]+2*sum(p2[j-i*i] for i in range(1,isqrt(j)+1)))%7
    return (2*sum(p2[j-i*(i+1)] for i in range(isqrt(j)+1) if i*(i+1)<=j))%7
for beta in (0,1):
    assert all(f(beta,343*e)==f(beta,7*e) for e in range(B0+1))
    assert any(f(beta,7*e) for e in range(100))
    assert any(f(beta,49*e) for e in range(100))
    # U49 f / eta(24)= convolution with q^{-1} p(q^{24}).
    support=set()
    for e in range(B1+1):
        # j>=0, f argument 49*(e+1-24j) must be >= -2.
        # Allowed e+1-24j >=0 because integer and >= -2/49.
        v=sum(p[j]*f(beta,49*(e+1-24*j))
              for j in range((e+1)//24+1))%7
        if v:support.add(e%7); assert e%7 in (3,5,6)
    assert support=={3,5,6}
    print('beta',beta,'passed','Sturm',B0,B1,'support',sorted(support),
          'nonzero U7/U49 seeds',
          next(e for e in range(100) if f(beta,7*e)),
          next(e for e in range(100) if f(beta,49*e)))
print('Exact certificate passed, partition cutoff',limit)

```

## Scope and safeguards
Source Conj4.2 full, plus residue-class extension by source's general transfer mechanism. The two small modular identities appear independent and are proved by rigorous finite Sturm certificates, not unbounded testing. No claim about Conj4.3,4.4, general prime-power classification, or formal Lean verification. Two independent mathematical HARD PASS reviews and the direct final priority gate completed; no outside review. All external outreach prohibited without approval.

Completed verification 29 Dec 19:34 UTC: two independent mathematical reviewers HARD PASS exact 17,019-byte frozen proof. Proof reviewer independently computed Euler inverse recurrence and Sturm bounds 864/25344 and q cutoff51747. Science reviewer independently used E^-2=E^5/E(q^7), sparse pentagonal product and recursive quotient, both beta seeds/support, exact Sturm bounds and eta/Hecke/Serre hypotheses (including p dividing level), weighted variance, Frobenius transfer and lower nonzero product. Final direct source v1 §4 Conj4.2 exact all m simultaneous β iff a≥2m+1, live WRS ID and canonical Ramanujan zero, related Frobenius nine unrelated, prior papers fixed other prime classes and twelve-colored distinct, no current linked author repo. Provisional priority clear, no source coefficient/conjecture novelty, no Lean/external review. The earlier text requesting audits and final gate is superseded by this completed verification. Five-page TeX/PDF clean and visually checked: TeX SHA583b3be38072fb054ee4e72480f8fefcdc0d36fa8ce4ba6e4ef4cfc1e65b90a5 PDF SHA91d04d9f423ebeb6d0cf84337b27ad6f66b28238787ec2f718a30309f7be1d04.