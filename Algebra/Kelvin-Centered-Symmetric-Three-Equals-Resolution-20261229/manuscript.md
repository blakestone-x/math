---
title: "The explicit minimal weighted resolution of the centered symmetric three-equals ideal in six variables"
author: "Kelvin mathematical research lane"
date: "29 December 2026 | internally audited research draft"
abstract: "We give four explicit generators and all differential maps in the minimal weighted free resolution of the centered symmetric three-equals ideal in six variables. Exact elimination and Buchsbaum–Eisenbud grade establish the resolution. An independent kernel equality argument using unmixedness and Hilbert multiplicity verifies the same result without Gröbner elimination. The top Ext module identifies the non-Cohen–Macaulay curve explicitly."
---

# Problem and exact prior scope

Md. Rad Sarar Anando asks in MathOverflow 519998 [1] for the minimal graded free resolution of the symmetric three-equals ideal of six variables after imposing the zero sum condition. The primary question describes the invariant map through one triple-root parameter and the residual three symmetric variables. Its sign convention on one parameter has a harmless inconsistency; we spell out the corrected map, whose kernel is identical.

Classical work of Feigin–Jimbo–Miwa–Mukhin [2] gives a Jack basis implying the Hilbert series (so we do not claim that numerator as novel). Brookner–Corwin–Etingof–Sam [3] already prove the relevant invariant algebra is non-Cohen–Macaulay and their two-cluster argument implies the double-triple-root failure locus. Thus non-Cohen–Macaulayness and the set-theoretic curve should not be viewed as new phenomena. The full ambient equivariant resolutions studied by Berkesch Zamaere–Griffeth–Sam [4] and the BGG theorem of Bowman–Norton–Simental [5] provide broader arrangement theory; taking invariants may require graded cancellations. Chipalkatti and Kurmann [6,7] study coincident-root ideals. The present contribution is the explicit minimal weighted differential maps and shifts for this centered invariant slice, with the explicit graded Ext module and two independent exact proofs. Scoped prior searches found no matching published explicit resolution; priority provisional.

# Result

R=Q[a,b,c,d,e], weights (2,3,4,5,6), a=e₂,b=e₃,c=e₄,d=e₅,e=e₆. I centered symmetric three-equals ideal. Its full minimal resolution as an ideal is

$$
0\to R(-25)\to\bigoplus_{j=19}^{22}R(-j)
\to R(-12)\oplus R(-14)\oplus R(-15)\oplus R(-16)\to I\to 0.
$$

For R/I append F1→R→R/I. Thus ideal graded Betti numbers 1 at (0,12),(0,14),(0,15),(0,16),(1,19),(1,20),(1,21),(1,22),(2,25), zero else; quotient shift homological indices +1, plus β₀,₀=1. Resolution is explicit below. Further depth(R/I)=2 (not CM); the explicit Ext module below recovers the double-triple-root curve. Hilbert numerator over weighted denominator ∏_{i=2}^6(1−t^i) is 1−t^12−t^14−t^15−t^16+t^19+t^20+t^21+t^22−t^25.

# 1. Elimination / source sign correction

On triple locus (x,x,x,y,z,w), y+z+w=−3x, p=yz+zw+wy, r=yzw. Direct elementary symmetric expansion gives e₂=p−6x², e₃=3xp+r−8x³, e₄=3x²p+3xr−3x⁴, e₅=x³p+3x²r, e₆=x³r. Source has negative signs on r terms, a parameter sign typo; replacing r by −r is polynomial ring automorphism so kernel is identical. x,p,r algebraically independent: e.g. residual symmetric polynomials in y,z,w with fixed e₁=−3x identify Q[x,p,r]; ordinary elementary symmetric polynomial theorem and e₁ elimination. Symmetry makes restriction to one triple sufficient for all triples. Change coordinates p=a+6x², r=b−3ax−10x³ gives exact map R→Q[x,a,b], a,b fixed, 
 c→C=3bx−6ax²−15x⁴,
 d→D=3bx²−8ax³−24x⁵,
 e→E=bx³−3ax⁴−10x⁶.
Then I=(c−C,d−D,e−E)∩R. I prime. Since c maps to degree4 polynomial in x with nonzero constant leading coefficient, a,b,c images algebraically independent (over Q(a,b), c transcendental). Hence trdeg image3, ht I2. No reliance on printed source Jacobian.

# 2. Explicit minimal generators and maps

Define row F=(f₁,f₂,f₃,f₄):
**f₁ (degree 12).**

12a³e −3a²bd +a²c² −126ace +75ad² +81b²e −45bcd +12c³ +405e².

**f₂ (degree 14).**

96a²ce −135a²d² −27ab²e +111abcd −32ac³ −864ae² −27b³d +9b²c² −135bde +288c²e −75cd².

**f₃ (degree 15).**

384a²de −288abce −15abd² +32ac²d +81b³e −9b²cd +2592be² −1440cde +375d³.

**f₄ (degree 16).**

36a²b²e +1152a²e² −9ab³d +3ab²c² −1260abde −768ac²e +675acd² +729b²ce +225b²d² −540bc²d +128c⁴ +1125d²e.

Define M as 4×4 matrix with following columns (degrees19,20,21,22 respectively):

m₁=(160ad−96bc, −3ab+75d, −5a²+15c, 9b)^T.

m₂=(−3ab²−96ae−15bd+32c², 5ac−45e, 3ab, a²−3c)^T.

m₃=(160a²d−96abc+27b³+864be−480cd, −3a²b+75ad−36bc, −5a³+30ac−27b²−135e, 45d)^T.

m₄=(−3b²c+25d², −12ae+4c², −5ad+3bc, ac−9e)^T.

Final column h=(a³−6ac+27e, −9ab+45d, −a²+3c, 27b)^T, source weight25.

Exact symbolic computations checked simultaneous substitution of C,D,E into all four f_i vanishes; F M=0 and M h=0 polynomial identities; adj(M)=−5 h F, scalar exact rational. Each entry has expected homogeneous degree and positive weight (none a nonzero constant).

# 3. Equality of generated ideal and full kernel by exact elimination

Let J=(f₁,…,f₄). J⊆I by direct substitution. Compute exact Gröbner basis G of graph ideal (c−C,d−D,e−E) in Q[x,a,b,c,d,e] with custom admissible block order (m_x, sum of other exponents, negative reverse tuple of other exponents), i.e. eliminate x with grevlex within base block. SymPy f5b exact arithmetic produces 35 basis polynomials, six x-free. By elimination theorem these generate I. Compute exact grevlex Gröbner basis of J, six polynomials. Every x-free basis polynomial of G has zero remainder on division by J's basis. Hence I⊆J and equality. Reproducible code below, no degree cutoff or numerical rank assumptions. Gröbner custom order is monomial well order: first x exponent, then total degree, then reverse lex; additive under monomial multiplication, finite degree layers. Elimination valid because any positive x exponent exceeds every x-free monomial.

Exact ordinary grevlex leading monomial exponent vectors of J GB in order (a,b,c,d,e):
 (2,1,1,1,0), (1,2,0,2,0), (0,3,0,2,0), (2,0,2,0,0), (0,2,2,0,0), (0,2,1,1,0).
As independent numerical invariant confirmation, 64-term lcm inclusion-exclusion of initial ideal monomials gives exact weighted Hilbert numerator stated above (initial GB homogeneous in weighted grading, leading monomials retain degree). First discovery computed exact rational ranks of each weight space through28 and constructed explicit kernel/syzygy vectors by nullspace and quotient spans; no finite degree inference used in proof of exactness.

# 4. Acyclicity and minimality via determinantal grade criterion

Consider complex 0→R→R⁴→R⁴→R with weights prescribed, maps h,M,F. Over fraction field, F,h nonzero, rank1 each. M h=0 implies rank M≤3. Adj(M)=−5 h F≠0 implies rank M≥3, hence rank3. Expected ranks for Buchsbaum–Eisenbud acyclicity criterion (free complex) r1=1,r2=3,r3=1. Ideals of minors I_{r_i}(d_i) have grades at least i:

- I₁(F)=I prime of height2. In regular polynomial ring grade=height, ≥1.

- I₃(M) generated by entries of adj(M), up to transposition/sign. Identity gives ideal I*H, H=(entries h). Height product min(ht(I),ht(H))=min(2,4)=2 since V(IH)=V(I)∪V(H), so grade2.

- I₁(h)=H=(b,d,c−a²/3,e−a³/27), exact triangular equivalence by rational linear elimination. Its quotient Q[a], height4, grade4≥3.
Thus all hypotheses of classical Buchsbaum–Eisenbud exactness criterion hold; complex exact on positive homological degrees. Cokernel F=R/I, so obtain free resolution. All matrices entries homogeneous positive weight, thus vanish mod homogeneous maximal ideal (a,b,c,d,e); resolution is minimal in graded local sense. The given four f_i consequently minimally generate. This proof uses standard commutative algebra theorem, not a claim Lean-verified.

# 5. Geometric corollary: non-CM locus

Projective dimension R/I over R is3 and dim R/I=3, regular ring dimension5 implies depth2 by Auslander–Buchsbaum at homogeneous maximal ideal. Dual last differential h^T gives Ext³_R(R/I,R)=R/H(25) (grading shift as usual). For any prime P⊃I, localized pd exactly3 iff H⊆P by top Ext support; if H not contained, pd≤2. Since ht I=2 and R_P regular, pd≥2 (dimension inequality), so pd exactly2 outside H. Catenary dimension formula dim(R/I)_P=ht P−2, and Auslander–Buchsbaum gives depth(R/I)_P=ht P−pd. Thus CM precisely when P not containing H. Geometrically H is double triple root curve: for roots (x,x,x,−x,−x,−x), e₂=−3x²=a, e₃=e₅=0, e₄=3x⁴=a²/3, e₆=−x⁶=a³/27. Over algebraic closure every point of V(H) arises, including all-six equal origin. H contains I (evaluate f under triangular equations or via this locus), so non-CM locus exactly this curve. Distinguish from singular locus (larger, not classified here).

# 6. Relation to ambient three-equals resolutions

Over characteristic0 symmetric group invariants functor exact by Reynolds averaging. Centered polynomial ring S on reflection representation is free over R with equivariant coinvariant tensor decomposition S≅R⊗C (graded coinvariant algebra, classical Chevalley–Shephard–Todd/coinvariant theorem). Thus taking invariants of a suitably equivariant free resolution of ambient arrangement ideal indeed gives a free weighted R-resolution: terms S⊗V become R⊗(C⊗V)^G with induced shifts. However minimality need not survive: entries positive in degree-one original variables can induce scalar coefficients between shifts supplied by graded coinvariants; cancellation may be needed. This explains connection without claiming any specific previously known resolution descends minimally or deriving our explicit matrices from it. Chipalkatti/Kurmann binary homogeneous coincident-root literature related but distinct grading and slice; direct map proof above independent. Further current literature check before any first-priority claim.


# Independent kernel-equality argument without elimination

Let J=(f_i). The same four substitution identities give J⊆I. The polynomials f1,f2 are coprime: f1 has leading e coefficient 405, a nonzero constant, so any nonunit common factor must have positive e degree with constant leading coefficient. Specializing a=b=d=0,c=1 leaves f1=12+405e², f2=288e, which are coprime and preserve positive degree of any such factor. Thus ht(J)≥2 and since J⊆I, equality holds. The chain and adjugate identities and height 4 of H then give exactness for R/J by the same grade criterion, without knowing J=I. The top Ext support lies in V(H). Every associated prime of R/J has height at least 2 and at most 3 by Auslander–Buchsbaum applied locally to the length-three resolution. Height three is impossible: depth zero would require projective dimension three, hence such a prime would contain H of height four. Thus R/J is unmixed of dimension three.

Write A=Q[a,b,c], with c as the quartic image polynomial. Then B=Q[a,b,x] is free of rank four over A by the monic quartic relation. The image algebra C=R/I lies in B and is a finite A-module, since A is Noetherian. In B the image of d reduces to (8ax³−9bx²+8cx)/5. Specializing a=b=0 gives d=(8/5)cx; hence the four elements 1,d,d²,d³ have nonzero coordinate determinant as elements of the rank-four free module (specialized determinant 262144 c^6/15625). They are independent over A. Consequently C has rank four over A.

The Hilbert series leading coefficient of R/J at its pole of order three is 1/6: from the exact resolution numerator its order-two coefficient at t=1 is 120, and the product of the five weights is 720. The finite A-module C of rank four has the same pole coefficient 4/(2·3·4)=1/6. This uses the standard fact that torsion over A has smaller dimension and contributes no order-three leading coefficient. The exact sequence I/J→R/J→C shows dim(I/J)<3. A nonzero submodule of the unmixed R/J would have an associated prime of dimension three, a contradiction. Hence J=I. This independent proof uses no Gröbner elimination, and confirms the generation, exactness and Ext computation.

# Verification and references

The attached SymPy verifier uses exact rational coefficients; a second independent polynomial implementation in V8 reproduced the graph elimination Gröbner basis (35 elements, six free of x) and target ideal basis (six elements), all reductions, all matrix products and 16 adjugate identities. Another independent verifier used a distinct exact calculation and supplied the multiplicity argument above. The Hilbert numerator also follows from the classical admissible partitions of [2] (and was independently reproduced by enumerating the truncated five difference variables). No formal theorem-prover or outside referee acceptance is claimed. The explicit maps, not a novel general theory of arrangements, are the scope.

[1] Md. Rad Sarar Anando, Minimal graded free resolution of the symmetric three-equals ideal for six variables, MathOverflow 519998 (December 2026). https://mathoverflow.net/questions/519998.

[2] Feigin, Jimbo, Miwa and Mukhin, arXiv:math/0112127 (IMRN 2002), admissible Jack basis. https://arxiv.org/abs/math/0112127.

[3] Brookner, Corwin, Etingof and Sam, arXiv:1410.5096v2 (IMRN 2016), especially Theorem 1.2 and Proposition 4.7. https://arxiv.org/abs/1410.5096.

[4] Berkesch Zamaere, Griffeth and Sam, arXiv:1303.4126, equivariant resolutions. https://arxiv.org/abs/1303.4126.

[5] Bowman, Norton and Simental, Selecta Mathematica 28:29 (2022), Theorem 5.24, BGG resolution.

[6] J. Chipalkatti, On equations defining coincident root loci, Journal of Algebra 267 (2003), 246–271, https://arxiv.org/abs/math/0110224.

[7] Kurmann, 2012, corrections to coincident-root locus results.

