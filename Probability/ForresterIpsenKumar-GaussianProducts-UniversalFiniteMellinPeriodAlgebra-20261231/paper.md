# Universal finite Mellin-period algebra for real-eigenvalue counting of Gaussian products

## Sources, scope, and status

S. Kumar, *Exact evaluations of some Meijer G-functions and probability of all eigenvalues real for product of two Gaussian matrices*, arXiv:1507.05571v1, J. Phys. A 48 (2015), Section 4, leaves arithmetic structures for more than two Gaussian factors open. P. J. Forrester and J. R. Ipsen, *Real eigenvalue statistics for products of asymmetric real Gaussian matrices*, arXiv:1608.04097v1 (14 August 2016), Linear Algebra Appl. 510 (2016), 259–290, doi:10.1016/j.laa.2016.08.015, Section 3.3, particularly expressions (1.6)–(1.10), (3.19)–(3.23), and the paragraph on printed p.13, explicitly identifies the unsolved elementary evaluation of the Meijer G-values for m≥3. Their Section 5, (5.1)–(5.14), treats rectangular Gaussian products. The exact Pfaffian/skew polynomial framework is their result. Their arXiv version is directly checked visually. Publisher DOI available, but full published body inaccessible; the correction below is explicitly to the publicly accessible arXiv v1 equations and table, without attributing those errors to an unchecked journal version.

We prove a new arithmetic structural reduction, not an evaluation of the remaining special constants in elementary terms. For each fixed number m of Gaussian factors and parity count of rectangular offsets, all finite-dimensional probabilities of exactly k real eigenvalues are rational polynomials in at most ceil(m/2) universal one-dimensional Mellin periods (independent of N, j,k, or the sizes of the rectangular offsets). Degree at most floor(N/2); exact finite rational algorithms for all polynomial coefficients. For m=1,2 the reduction directly recovers known arithmetic classes; those are not new. Also derive an exact N=2 beta consistency check for the source arXiv rectangular table; the earlier own December 25 manuscript already corrects the underlying signs and scale.

## 1. Gaussian product model and correct input integrals

Let m≥1, N≥1, ν_0=ν_m=0 and ν_1,…,ν_{m−1}≥0 integers. Let X_i be independent real standard Gaussian matrices of dimensions (N+ν_{i−1}) by (N+ν_i). Let R_N be the number of real eigenvalues of P=X_1…X_m. Rectangular cyclic products with minimum dimension N are covered by cyclic reordering, with trivial extra zero eigenvalues added as appropriate (source discussion after (5.1)). Define ν=(ν_1,…,ν_m). Let

  w(x)=G^{m,0}_{0,m}(ν_1/2,…,ν_m/2 | x²/2^m).

This is the even real weight from source (5.6). Only its G expression is used, which is unambiguous. Write V(u)=G^{m,0}_{0,m}(ν_1/2,…,ν_m/2 | u) for u>0; its Mellin transform is ∫_0^∞u^{z−1}V(u)du=∏_i Γ(z+ν_i/2) for Re z>0. In particular V is nonnegative: it is the multiplicative convolution of positive gamma weights u^{ν_i/2}e^{−u} under Mellin measure du/u. The positive real-real monomial skew entry is

  M_jk=∫_{R²} x^{2j−2}y^{2k−1}sgn(y−x)w(x)w(y) dxdy
       =4∫_{0<x<y<∞} x^{2j−2}y^{2k−1}w(x)w(y) dxdy
       =2^{m(j+k−1/2)} a_jk,  j,k≥1,

by combining the four sign choices of x,y; for fixed x,y positive their sign-weight sum is 2[1+sgn(y−x)]=4 1_{x<y}. Substitutions v=x²/2^m, u=y²/2^m yield

  a_jk=∫_{0<v<u<∞} v^{j−3/2}u^{k−1} V(v)V(u) dv du
      = ∫_{Re s=c} [∏_i Γ(k+ν_i/2+s) Γ(j−1/2+ν_i/2−s)] ds/(2π i s),

where 0<c<1/2. The last equality can be proved by Fourier inversion without conditional integral exchange. Under independent positive measures v^{j−3/2}V(v)dv and u^{k−1}V(u)du, the variable L=log u−log v has a continuous density and tilted finite measure e^{cL}; its Fourier transform ∏ gamma factors on the indicated line is integrable by Stirling's uniform vertical-strip estimate. Invert the density for e^{cL}, multiply by e^{−cL}1_{L>0}, integrate L∈R; absolute Fubini because Fourier transform integrable and ∫_0^∞e^{−cL}dL<∞. This gives the factor 1/(c+it) with upward contour. This independently establishes the correct sign of ν_i in both gamma factors. Set a_j0=0 as a notational convention.

For compact normalization let R_j=∏_i Γ(j−1/2+ν_i/2) and S_k=∏_i Γ(k+ν_i/2) for j,k≥1. Put A_jk=a_jk/(R_j S_k), A_j0=0. The same positive integral shows A_jk=P(prod_i U_i>prod_i V_i) for independent unit-rate gamma variables U_i of shape k+ν_i/2, V_i of shape j−1/2+ν_i/2.

## 2. Normalized finite-N count polynomial

Mandatory own prior: the existing December 25 manuscript Probability/Forrester-Ipsen-Rectangular-Ginibre-Products-Arbitrary-Array-Threshold-20261225/manuscript.md already derives the normalized gamma-comparison matrix and the attendant source sign/normalization cautions in its Section 3. It sums these difference columns into a triangular equivalent matrix and counts nonreal pairs, for its arbitrary-array Poisson threshold theorem. The proof below is included for self-contained arithmetic normalization and credits that exact antecedent; the normalized determinant and sign correction are not claimed as new.

Let r=floor(N/2), G_N(z)=E[z^{(R_N−(N mod 2))/2}]. The exact source (3.5), (3.19)–(3.21), (5.9)–(5.11) gives the de Bruijn determinant after choosing the skew-orthogonal polynomials p_{2k−2}=x^{2k−2} and, for k≥2,

  p_{2k−1}(x)=x^{2k−1}−x^{2k−3} ∏_i (2k−2+ν_i),

and p_1(x)=x. We explicitly use p_1=x (also forced by the absent negative monomial); at minimum-size rectangular product ν_m=0 the product coefficient at k=1 vanishes. The total skew product of these basis polynomials is diagonal for even-odd pairs, with norm h_{j−1}=∏_i [2√(2π) Γ(2j+ν_i−1)/2^{ν_i}], source Proposition 9 (5.11). Opposite parity skew entries survive. In the real-count PGF, the full skew block equals (z−1) times the real-real skew block plus this diagonal total block. For odd N, the added border is the even monomial moment μ_j=∫_R x^{2j−2}w(x)dx=2^{m(j−1/2)}R_j, from the same Mellin transform.

Divide row j by 2^{m(j−1/2)}R_j and each ordinary column k by 2^{mk}S_k. For odd N leave the border column unchanged. This makes the real-real block equal A_jk−A_j,k−1: indeed the lower-monomial coefficient after removing its scale is 2^{−m}∏_i(2k−2+ν_i)=S_k/S_{k−1} for k≥2. The norm block becomes the identity entries δ_jk, since gamma duplication gives h_{j−1}=2^{m(2j−1/2)}R_jS_j. The border column becomes all ones. The determinant now has value one at z=1 and all row/column factors are constant in z; the PGF is normalized to one at z=1, so no remaining scalar.

Thus for N=2r,

  G_N(z)=det[δ_jk+(z−1)(A_jk−A_j,k−1)]_{1≤j,k≤r}.

For N=2r+1, take the same first r columns with j=1,…,r+1 and append a column of ones; determinant gives G_N(z). This includes N=1 with determinant 1. Coefficient [z^l] gives the probability of R_N = 2l+(N mod 2). It also gives the all-real probability by highest coefficient, equivalent to the determinant of a_jk (normalized gamma factors) after column differences telescope. These are reformulations of the author's exact Pfaffian construction and skew polynomials, with correction of source printed inconsistent powers and signs, not first finite-N determinants.

## 3. Universal periods and exact recurrence

Let e=count of even ν_i and o=count of odd ν_i; e≥1 since ν_m=0, and e+o=m. Set

  F(s)=[Γ(1+s)Γ(1/2−s)]^e [Γ(3/2+s)Γ(1−s)]^o,
  D(s)=(s−1/2)^e(s−1)^o,
  B(s)=(−1)^m(s+1)^e(s+3/2)^o,
  L(f)=∫_{Re s=c} f(s)F(s) ds/(2πi), 0<c<1/2.

All polynomials and f(s)=1/s are absolutely integrable; on any fixed pole-free vertical line the gamma product decays e^{−mπ|Im s|} times polynomial powers, by Stirling. If ν_i=2h_i+η_i, η_i∈{0,1}, then putting α_i=1+η_i/2, β_i=1/2+η_i/2,

  a_jk = L(P_jk(s)/s),
  P_jk(s)=∏_i (α_i+s)_{k−1+h_i}(β_i−s)_{j−1+h_i},

where (x)_n=x(x+1)…(x+n−1), (x)_0=1. Thus P_jk∈Q[s]. This follows immediately from Γ(x+n)=Γ(x)(x)_n.

**Contour recurrence.** For any polynomial Q (and also Q(s)=1/s),

  L(D(s)Q(s)) = L(B(s)Q(s+1)).                         (R)

Proof: Shift the first line of integration from c to c+1. The only F-poles in that intervening strip occur at 1/2 (order e) and 1 (order o, absent if o=0). D cancels them; Q(s)=1/s has pole 0 outside. Uniform Stirling bounds on the top/bottom edges make their integrals tend to zero. On making the substitution s=t+1 on the shifted upward line, Γ recurrence yields D(t+1)F(t+1)=B(t)F(t). This proves (R), with no residue. For Q=1/s, the right-hand B(s)/(s+1) is polynomial because e≥1. On the left D(s)/s=D(0)/s+polynomial, D(0)=(−1)^m2^{−e}≠0. Thus L(1/s) is a rational linear combination of L(s^h) with 0≤h≤m−1, explicitly from (R).

For Q=s^n, n≥0, the polynomial D(s)s^n−B(s)(s+1)^n is identically annihilated by L. If m odd, its leading coefficient is 2 at degree m+n. For even m the degree-m+n terms cancel, and the coefficient of s^{m+n−1} is
   −e/2−o − [e+3o/2+n] = −3e/2−5o/2−n <0.
Therefore for odd m all polynomial moments reduce to L(s^h), 0≤h≤m−1; for even m to 0≤h≤m−2. Reduction uses finitely many triangular equations with rational coefficients. For even m the degree m−1 moment from the 1/s identity is also reduced by n=0.

**Reflection.** F(−1/2−s)=F(s). The open strip −1<Re s<1/2 is free of F poles. For polynomial moments we can move c to −1/4 (or reflect to −1/2−c) without residues; same Stirling horizontal estimates apply. At s=−1/4+it, F(s)=|Γ(3/4+it)|^{2e}|Γ(5/4+it)|^{2o}, an even function of t. Centered odd moments L((s+1/4)^{2h+1}) vanish. In the degree ranges from (R), the surviving centered even exponents are 2h, 0≤h<ceil(m/2). Define universal real constants

  T_{e,o,h}=π^{−m/2} L((s+1/4)^{2h})
            = (−1)^h /(2π^{1+m/2}) ∫_R t^{2h}|Γ(3/4+it)|^{2e}|Γ(5/4+it)|^{2o} dt.

The integrals are absolutely convergent. All a_jk are rational linear combinations of π^{m/2}T_{e,o,h}: use the polynomial P_jk/s, the 1/s recurrence, the triangular polynomial moments, then centered parity. In addition R_j S_k is a strictly positive rational multiple of π^{m/2}, because for each i exactly one of j−1/2+ν_i/2 and k+ν_i/2 is an integer and the other a positive half-integer. Consequently each A_jk is a rational linear combination of T_{e,o,h}. By Section 2, every coefficient of G_N belongs to the rational polynomial algebra in these universal ceil(m/2) constants, with total degree ≤r (first r columns affine-linear in those constants, border constant). All coefficients are computed exactly using rational arithmetic and finitely many triangular recurrence steps; the only transcendental constants needed are independent of N and of the magnitude of any ν_i. No claim that these constants are algebraically independent or that the bound on their number is optimal. No claim of elementary evaluations for m≥3.

## 4. Classical m=1,2 recovered, and an explicit preprint correction

For m=1, e=1,o=0. Gauss beta/Fourier inversion (or the gamma convolution integral) gives L(1)=Γ(3/2)2^{−3/2}=√π/(4√2). Hence T=1/(4√2), and all real-count probabilities are in Q(√2), the known Edelman arithmetic class.

For m=2, e=2,o=0 or e=o=1. Barnes' first lemma gives L(1)=π²/32 for e=2,o=0 (Γ(3/2)^4/Γ(3)) and L(1)=π/16 for e=o=1 (Γ(3/2)Γ(2)^2Γ(5/2)/Γ(4)). Hence all probabilities are rational polynomials of degree at most floor(N/2) in π if all offsets even, or rational if the other offset odd. For the all-real probability the polynomial is a single monomial in π when all offsets even. These arithmetic statements are prior Kumar and source Section 5, respectively; only the uniform finite-period extension is new.

Independent correction of arXiv v1: source's Eq. (5.3) prints upper parameters (3+ν_i)/2−j, but its weight (5.6) forces (3−ν_i)/2−j by the Section 1 integral. The printed (5.14) lower-monomial coefficient also fails the exact rescaling from Proposition 9: the correct factor before a_j,k−1 is 2^{−m}∏_i(2k−2+ν_i), rather than 2^{−2}∏_i 2(k+ν_i−1). Even the square formula (1.8) prints 2^{−2}; for general m the factor is 2^{−m}. The corrected normalized determinant of Section 2 follows directly, independent of suspect lines. Table 3 of arXiv v1 is visibly incorrect for rectangular offsets; to verify this without arithmetic recurrence or special-function software, take m=2, N=2, ν_1=ν, ν_2=0. Then G_N(z)=1+(z−1)A_11. Equivalently the direct all-real density integrates to A_11. The gamma representation from Section 1 uses independent unit-rate gammas U_i of shape 1+ν_i/2 and V_i of shape 1/2+ν_i/2. For independent Beta variables H_i=U_i/(U_i+V_i), the event U_1U_2>V_1V_2 is exactly H_1+H_2>1. H_2~Beta(1,1/2) so conditional on H_1, its probability is sqrt(H_1). The beta moment therefore gives the explicit formula

 p_{2,2}^{(m=2,ν)}= Γ((ν+3)/2) Γ(ν+3/2) / [Γ((ν+2)/2) Γ(ν+2)].

For ν=0,1,2,3 this equals π/4, 3/4, 15π/64, 35/48, respectively. Source arXiv v1 Table 3 gives π/4, 1/2, π/16, 1/18. The nonzero-offset values contradict the exact beta calculation, which can also be checked directly using classical generalized Schur density and its normalization. We do not assert these specific misprints are present in the journal version, whose full content has not been retrieved. Numerical direct Mellin integral at 30 decimal precision independently confirms the four correct displayed values. No claim that no later correction exists.

## Priority gate

Own 1507.05571 and 1309.7736 exact ID searches zero. Own 1608.04097 search returned five adjacent Dec 25 asymptotic manuscripts, including the exact rectangular normalized gamma matrix and sign/scale corrections just credited. Direct full text of that manuscript establishes no universal Mellin-period recurrence or finite constant algebra; source-specific and title searches for Mellin periods zero. The new claim is strictly the finite arithmetic period reduction, not a new normalized PGF or first sign/scale erratum. The illustrative N=2 beta correction to arXiv Table 3 is included as a consistency check. Raw WRS 14,045 and AIRR 5,021 full registry metadata/queries searched exact IDs and Meijer–Ginibre arithmetic phrases: no exact matches; the only adjacent result WRS-P001464 (Bures–Hall) references Forrester review 2505.04943. Current/historical directed searches for all-m finite basis, arithmetic recurrence, arbitrary parity offsets and real Ginibre product Meijer functions surfaced source, Kumar, Forrester 2025 review, and orthogonal truncated products (different model) only. Source Forrester 2025 review arXiv:2505.04943 J. Phys. A doi:10.1088/1751-8121/ae0fce Section 3 reviews m=2; no explicit all-m finite-period statement found. Classical Mellin-contiguous identities and Barnes lemma are credited; ours is their exact reduction applied to the whole probability generating polynomial. Final priority is scoped, not a guarantee of first discovery. Source open elementary values m≥3 remain open in this work.