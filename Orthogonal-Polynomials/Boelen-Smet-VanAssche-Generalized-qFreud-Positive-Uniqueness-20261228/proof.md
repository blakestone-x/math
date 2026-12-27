# Unique positive solution of the generalized modified q-Freud Painlevé equation for every nonpositive modification parameter

Authored candidate, frozen for independent cold review. This answers the literal generalized Eq (4.4) positivity question, not merely a new diagonal identity.

## Source and priority
Lies Boelen, Christophe Smet and Walter Van Assche, q-Discrete Painlevé equations for recurrence coefficients of modified q-Freud orthogonal polynomials, J Difference Equations Appl 16(1), 37–53 (2010), DOI https://doi.org/10.1080/10236190802392435; primary https://arxiv.org/pdf/0808.0982, arXiv PDF pp.9–10 Eqs (4.1), (4.3), (4.4). On printed preprint p.13, end of §6 before Remark 6.2, they explicitly report that uniqueness of the positive solutions of (4.4) with y_0=0 remains to be proved, including the generalized parameter. The earlier c=−1 case was proved by Tomas Lasic Latimer, Unique positive solutions to q-discrete equations associated with orthogonal polynomials, J Difference Equations Appl 27 (2021), DOI https://doi.org/10.1080/10236198.2021.1944121; https://arxiv.org/pdf/2011.06270, v2 Thm 3.5. Latimer §4 final paragraph explicitly identifies the generalized Boelen conjecture as still open. His quartic structure and moment method receives full priority credit; we extend it to every c≤0 with a direct telescoping identity that eliminates the generalized nonlinear terms, and use a support/measure identification argument that also avoids a gap in an induction-style equivalence proof. The c=0 limiting explicit case is known, with a typographic discrepancy noted below. No first proof of the original c=−1, alpha≥0 case is claimed. Searches for the exact source Eq (4.4), generalized parameter, recent follow-ups and public proof registries (WRS, Hexagon, LeftToSolve, AIProofWatch, certXiv) found no exact competing full generalized result; repo exact arXiv ID search returned zero. Priority unconfirmed by external reviewers.

## Theorem (literal Eq (4.4))
For every q∈(0,1), alpha>−1, and c≤0, there is exactly one sequence y_0=0, y_n>0 for all n≥1 satisfying Boelen–Smet–Van Assche Eq (4.4):
q^{n−alpha}(−c y_n y_{n+1}+q^alpha)(−c y_n y_{n−1}+q^alpha)
= (q^alpha−y_n)(q^alpha−c y_n)q^{−alpha} for even n,
= (1−y_n)(1−c y_n) for odd n.
Equivalently, their Eq (4.3) for b_n=a_n²=q^{n−1}y_n has a unique positive solution with b_0=0. It is the sequence of squared monic recurrence coefficients (i.e. the coefficients b_n multiplying the preceding monic polynomial) of the symmetric probability measure on {±q^j:j≥0} with masses proportional at both signs to
q^{j(alpha+1)}/[(q²;q²)_j (c q²;q²)_j].
Here (a;Q)_j=prod_{l=0}^{j−1}(1−a Q^l). This is exactly the source's weight (4.1) times d_q x, after normalization.

In particular
b_1=[sum_{j≥0} q^{j(alpha+3)}/((q²;q²)_j(cq²;q²)_j)]/[sum_{j≥0} q^{j(alpha+1)}/((q²;q²)_j(cq²;q²)_j)].

The following proof also works for −1<alpha<0, beyond Latimer's c=−1 hypothesis alpha≥0. There is no positive-parameter conjecture claim; the original uniqueness problem in §6 concerns c<0. For c=0 existence and uniqueness follow at once from the scalar equation.

## Step 1: exact local-to-sum invariant
Set t=−c≥0, L=1−t, b_0=0, b_n=q^{n−1}y_n. For integer n write E_n=1 if n is even and zero otherwise, define
z_n=q^{1−n−alpha E_n}b_n,   s_n=q^{n+alpha(1−E_n)}.
Thus b_n=s_{n−1} z_n for n≥1, z_0=0, and s_{n+1}=q²s_{n−1}. The source Eq (4.4) is precisely
s_n(1+t z_nz_{n+1})(1+t z_nz_{n−1})=(1−z_n)(1+t z_n),  n≥1.   (1)
To verify normalization, if n even the original RHS has factor q^alpha removed, leaving q^n on the left. If n odd the factor on the left is q^{n+alpha}. In particular all z_n in the stated range satisfy 0<z_n<1.

Put r_n=s_{n−1}(1−s_n), n≥1; r_0=0. This is q^{alpha+n−1}(1−q^n) for even n and q^{n−1}(1−q^{alpha+n}) for odd n. Let S_j=sum_{i=1}^j b_i for j≥1 and S_j=0 for j≤0. Expansion of (1), moving the constant s_n to the right and multiplying by s_{n−1}, gives exactly Eq (4.3), or equivalently
b_n[L+t(b_{n+1}+z_n+q²b_{n−1}+t z_n z_{n−1}b_{n+1})]=r_n.   (2)
For verification, expand (1), subtract the constant s_n, divide by z_n>0, use b_{n+1}=s_n z_{n+1} and q²b_{n−1}=s_n z_{n−1}; the resulting bracket equals (1−s_n)/z_n, and multiplication by b_n=s_{n−1}z_n gives (2).

The key identity is
J_n:=z_n−b_n+t z_n z_{n−1} b_{n+1}=(1−q²) S_{n−1}.   (3)
Indeed J_1=0. For n≥2, simple subtraction gives, with v=z_n, w=z_{n−1},
J_n−J_{n−1}−(1−q²)b_{n−1}
= w[s_n(1+t v z_{n+1})−1]−v[s_{n−1}(1+t w z_{n−2})−1].
By (1), the first bracket is
[(1−v)(1+t v)−(1+t vw)]/(1+t vw)
= v[(t−1)−t(v+w)]/(1+t vw).
The second is the same expression with v,w swapped. Thus the difference vanishes. The denominator is strictly positive for t≥0, so the identity is exact for all terms. Induction proves (3). Substituting into (2) gives the nonlocal relation
b_n[L+t(S_{n+1}−q² S_{n−2})]=r_n.   (4)
We only use this implication, not an unproved converse.

## Step 2: algebraic structure relation
From b_n>0 for n≥1, Favard gives monic orthogonal polynomials P_0=1, P_1=x, xP_n=P_{n+1}+b_n P_{n−1}, under a normalized positive measure μ with all moments. P_n parity is n; symmetrize μ if needed to obtain an even measure without changing orthogonality or coefficients, since each product of same-parity polynomials is even and cross-parity integral of symmetrized measure vanishes. Set b_n=P_{n−1}=0 where the coefficient index is ≤0 or polynomial index negative, respectively.

Let D_q f=(f(x)−f(qx))/(x(1−q)), and [n]_q=(1−q^n)/(1−q). Define A_n=0 for n<2, B_n=0 for n<4, and otherwise
A_n = q^{1−n−alpha} b_n b_{n−1}[L+t(S_{n+1}−q² S_{n−3})]/(1−q),
B_n = t q^{3−n−alpha} b_n b_{n−1} b_{n−2} b_{n−3}/(1−q).
Then
xD_q P_n=[n]_q P_n+A_n P_{n−2}+B_n P_{n−4}.   (5)

Here is a complete algebraic proof, extending Latimer's Lemma 3.1. For the proposed right sides T_n, use the three-term recurrence. To have T_{n+1}+b_n T_{n−1}=x(qT_n+P_n) one must and suffices to compare coefficients:
[n+1]_q=q[n]_q+1;
A_{n+1}−qA_n=([n+1]_q−[n−1]_q)b_n;
B_{n+1}−qB_n=q A_n b_{n−2}−b_n A_{n−1};
q B_n b_{n−4}=b_n B_{n−1}.
These comparisons apply for n≥1 with negative polynomial terms omitted. First and fourth are immediate. For the second, inserting A formulas and factoring q^{−n−alpha}b_n/(1−q) leaves
b_{n+1}[L+t(S_{n+2}−q² S_{n−2})]
−q² b_{n−1}[L+t(S_{n+1}−q² S_{n−3})].
By (4), the first is r_{n+1}+t q² b_{n+1}b_{n−1}; the second removes q² r_{n−1}+t q² b_{n+1}b_{n−1}; exact remainder r_{n+1}−q²r_{n−1}
=q^{alpha+2n−1}(1−q²), including n=1 with r_0=0. Multiplication by the common factor gives b_n q^{n−1}(1+q) as wanted. For the third, both sides after substitution equal
t q^{2−n−alpha} b_n b_{n−1} b_{n−2}(b_{n+1}−q²b_{n−3})/(1−q);
on the A side the L terms cancel and the sums telescope. Near n=1,2 the zero factors or omitted polys yield the same identities. Finally T_0=0=xD_q P_0 and T_1=x=xD_q P_1. Since xD_q(xf)=x(q xD_q f+f), induction on n gives (5) for all n.

## Step 3: moment Pearson identity
Set W(x)=Lx²+t x⁴ and Q_0=q^{alpha+1}. We prove for every polynomial f
(1−q) Q_0 int xD_q f dμ = int [W(x)−(1−Q_0)] f(x)dμ.  (6)
It suffices to check f=P_n. By (5) the left is zero except n=2 or 4. On the right, orthogonality kills all n>4 and odd n. For n=2, the coefficient of P_0 in W P_2 is b_1b_2[L+t(b_1+b_2+b_3)], by two or four applications of the monic recurrence. This equals (1−q) Q_0 A_2. For n=4 the coefficient is t b_1 b_2 b_3 b_4=(1−q)Q_0 B_4. For n=0 the coefficient is b_1[L+t(b_1+b_2)] = r_1=1−Q_0 by (4). Thus all cases hold. Substituting the definition of D_q into (6) yields
int R(x) f(x)dμ(x)=Q_0 int f(qx)dμ(x), R(x)=1−W(x)=(1−x²)(1+t x²).
In particular, with f=x^{2j}, the integral on the left is positive for every j≥0, since the right side is Q_0 q^{2j} int x^{2j}dμ≥0.

The support of μ is contained in [−1,1]. Otherwise some {|x|≥1+δ} has positive mass. The contribution there to the last left integral is at most −[(1+δ)²−1](1+δ)^{2j} times this mass (because t≥0). The rest outside [−1,1] also contributes nonpositively, while the contribution on [−1,1] is uniformly bounded above by maxR. This contradicts the nonnegative moment equality for large j. All these integrals are finite by Favard, and no exchanging divergent positive/negative limits is needed. Compactness and polynomial density now identify finite signed measures:
R μ=Q_0 (D_q^scale)_* μ, where D_q^scale(x)=qx.   (7)
Here D_q^scale is a scaling map, not the q-derivative.

## Step 4: uniqueness of the probability measure
Equation (7) is the exact measure Pearson equation. If x∈supp μ with 0<|x|<1, R(x)>0. The measure on the left has x in its support, so x/q∈supp μ by the right side. Iterate upward. Since |x|≤1, this must encounter one of ±1 rather than exceed it. Hence every nonzero support point lies on the discrete q-geometric rays ±q^j. At zero, (7) gives μ{0}=Q_0 μ{0}; Q_0<1 implies zero atom. For j≥1, evaluating (7) at ±q^j gives
μ{±q^j}=Q_0 μ{±q^{j−1}}/[(1−q^{2j})(1+t q^{2j})].
Symmetry fixes equal seed masses, and probability normalization fixes their unique common value. They are nonzero, since otherwise all masses vanish. The product of denominators converges to a finite positive constant because q<1, giving a summable geometric tail Q_0^j. This proves the claimed measure exactly. Since the measure has infinite support, its monic orthogonal polynomials and all positive recurrence coefficients are unique. Thus every positive sequence of the published local recurrence must equal these coefficients.

Existence is supplied by the source's derivation of Eq (4.3) from the same measure (weight (4.1), Pearson identity, Lemma 4.1). For completeness the weight and moments above are positive and summable for every alpha>−1, not just alpha≥0. The algebra of that source derivation uses finite polynomial identities and absolutely convergent moments, so the same derivation applies for −1<alpha<0. Alternatively existence for every alpha>−1 follows by analytic continuation of the source Eq (4.3) identities: the positive mass moments are real analytic in alpha on (−1,infty) by locally uniform convergence of exponentially decaying terms including their derivatives. Each b_n is a positive Hankel determinant ratio (all moment Gram determinants strictly positive), therefore real analytic in alpha. The source identity for alpha≥0 extends by the real-analytic identity theorem on the connected interval. No analytic continuation in q or c is needed.

## Known c=0 case and source discrepancy
At t=0, (1) gives z_n=1−s_n directly. Thus y_n=q^alpha(1−q^n) for even n and y_n=1−q^{n+alpha} for odd n, so b_n=q^{n+alpha−1}(1−q^n) for even and q^{n−1}(1−q^{n+alpha}) for odd. Source Remark 6.2 prints the even exponent as n+alpha inside the parentheses, inconsistent with both Eqs (4.3), (4.4) unless alpha=0; this is only a typographical correction, not new discovery of the limiting case. Source weight and the q-Pearson identity are compatible with the corrected formula.

For positive c the original uniqueness question does not apply: the denominator 1−c z_nz_{n−1} in Step 1 may vanish. This proof is not extrapolated to c>0, and the separate source Remark 4.2 asks other limit and singularity-confinement questions there. No claim of solving those.

## Cold review requests
Require exact Eq (4.4) normalized parity factors, local invariant subtraction, coefficient cancellations including n=1 and n=2, moment signs and support argument, and primary §6/Latimer §4 priority. Check the c=0 printed discrepancy directly. No external acceptance or priority implied.
