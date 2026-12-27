# A purely formal proof of de Bruijn’s inverse-series Stirling identity, with the Bernoulli-polynomial shift family
Candidate, 27 December 2026; independent review required. No novelty claim for the identity itself or for formal Gaussian calculus.

## 1. Exact source and prior distinction

Toufik Mansour, *Interview with Ira Gessel*, Enumerative Combinatorics and Applications 2:2 (2022), interview S3I8, p3 item (1), direct https://ecajournal.haifa.ac.il/Volume2022/ECA2022_S3I8.pdf. Let v(x)=Σ_{n≥1} v_n x^n/n! be the compositional inverse of sqrt(2x−2log(1+x)), with linear coefficient +1. The source credits N. G. de Bruijn for the identity
 Σ_{j≥0} 2^{-j} v_{2j+1} h^j/j!
 = exp( Σ_{k≥2} B_k h^{k−1}/(k(k−1)) )
obtained by two asymptotic expansions of the gamma function, and asks explicitly whether there is a formal power series proof. We answer that methodological question, not first proof of this established identity.

Gessel’s direct earlier slides https://people.brandeis.edu/~gessel/homepage/slides/analysis-nec.pdf pp14–16 present the analytic derivation and explicitly ask whether analysis is necessary; his later *Problems in Enumerative Combinatorics* slides https://people.brandeis.edu/~gessel/homepage/slides/Enum%20comb%20probs%20slides.pdf pp62–64 revisit it. In his MathOverflow answer May 13 2024 https://mathoverflow.net/questions/471091/reference-request-gessel-interviews-generating-function-identities, Gessel himself credits de Bruijn, *Asymptotic Methods in Analysis*, Dover 1981 p71. That answer gives reference for known identity, not a new formal derivation. Conventional exact searches for “Gessel de Bruijn formal power series proof”, “Stirling inverse series formal Gaussian integration”, later author slides and discussion found original analytic proof, not a matching proof of the requested formal identity. Direct live code queries Gessel de Bruijn formal power, S3I8 Stirling inverse, Gessel gamma formal Gaussian returned no results. No priority certification; specialist registry coverage may be incomplete.

Formal Gaussian change of variables is established calculus, used widely in perturbative mathematics. For direct examples see Garoufalidis–Storzer–Wheeler, *Perturbative invariants of cusped hyperbolic 3-manifolds*, 11 July 2023, §3.1, https://www.ihes.fr/~wheeler/files/text36.pdf; also *KP integrability through the x–y swap relation*, §8.1, Selecta Mathematica DOI https://doi.org/10.1007/s00029-025-01035-8, explicitly discusses formal Gaussian invariance. We credit general machinery and give elementary one-dimensional proof from monomial recurrence, entirely within the formal series ring. The application of two specific changes of variables to the de Bruijn identity and its parameterized version is the candidate answer. The Bernoulli-polynomial coefficient family is compatible with classical shifted gamma asymptotic formulas, not claimed new as an asymptotic formula; the derivation here is wholly algebraic.

## 2. Statement, including shift family

Let h formal and ε formal with h=ε². Over Q[a], a an indeterminate (can specialize to any value in a Q-algebra), set
 φ(w)=w−log(1+w) ∈ (w²/2)+w³ Q[[w]],
 u(w)=sqrt(2φ(w))=w+O(w²),
 v=u^{−1}(w) ∈ w+w² Q[[w]].
Square root means unique formal series with specified positive linear coefficient, not analytic branch. Define normalized linear functional M on Q[a][z] by
 M(z^{2j})=(2j)!/(2^j j!),     M(z^{2j+1})=0.
Extend coefficientwise to Q[a][z][[ε]] (with independent polynomial or formal variables as needed). This is an algebraic map, not a real integral or limit.

Define Bernoulli polynomials by z formal and
 Σ_{k≥0} B_k(c) z^k/k! = z e^{cz}/(e^z−1);
B_k=B_k(0). Here B_1(c)=c−1/2.

**Theorem (formal shifted inverse identity).** The following is an identity in Q[a][[h]]:
 M[(1+v(ε z))^a v'(ε z)]
 = exp( Σ_{k≥2} (−1)^k B_k(a+1) h^{k−1}/(k(k−1)) ).                (1)

All operations formal and coefficients polynomial in a. At a=0, M[v'(ε z)] equals Σ_j v_{2j+1} h^j/(2^j j!). Since B_k(1)=B_k(0) for k>=2 and B_k=0 for odd k>1, (1) at a=0 is exactly the source's displayed formula. No analytic estimate or asymptotic uniqueness used.

## 3. Algebraic Gaussian substitution

By checking monomials and the factorial recurrence, for any polynomial P,
 M(∂_z P−zP)=0.                                                    (2)
Indeed for even degree both terms vanish by odd parity; for degree 2j+1, M(∂P)=(2j+1)(2j−1)!!=(2j+1)!!=M(zP). Constant case obvious. All operations extend coefficientwise, with no convergence issue.

For ψ(z)=z+O(ε) in Q[a][z][[ε]] and P(z) in same ring, prove formal substitution rule
 M[ ψ'(z) exp((z²−ψ(z)²)/2) P(ψ(z)) ] = M[P(z)].                 (3)
Every composition is defined: at each ε-degree only finitely many contributing terms, polynomials in z. The exponent has zero ε-constant term. Introduce an independent polynomial variable λ and set ψ_λ(z)=z+λ(ψ(z)−z). Let
 H_λ=ψ_λ' exp((z²−ψ_λ²)/2) P(ψ_λ),
 J_λ=(∂_λ ψ_λ) exp((z²−ψ_λ²)/2) P(ψ_λ).
Formal product and chain rules give the exact identity
 ∂_λ H_λ=(∂_z−z)J_λ.
To check, differentiation of exponential in λ supplies −ψ_λ ∂_λψ_λ; in z it supplies z−ψ_λ ψ_λ', and subtraction of z cancels the first part; the remaining chain/product terms coincide. Applying (2) yields ∂_λ M(H_λ)=0. Because coefficients polynomial in λ over characteristic zero, each is constant. Evaluate λ=0,1 to obtain (3). This proves change of variables with a Jacobian, including both nonlinear maps and affine translations of formal size O(ε), purely algebraically. No contour, measure or integration endpoints invoked.

## 4. Formal saddle transform and parameter recursion

Write w=εz and
 Q_h(z)=exp( z²/2 − φ(ε z)/h ).
The exponent belongs to ε Q[z][[ε]] since φ(w)=w²/2+O(w³); h division is exactly canceled by its leading ε². For a formal exponent a, use (1+w)^a=exp(a log(1+w)), well-defined. Define
 F_a(h)=M[(1+w)^a Q_h(z)].
Under replacing ε by −ε, the integrand becomes its z→−z transform, so M unchanged; F_a depends only on h, not sign of ε. Its h-constant term 1, hence F_a∈1+h Q[a][[h]], allowing formal logarithm.

Apply (3) to P(z)=(1+ε z)^a Q_h(z) with ψ(z)=v(ε z)/ε = z+O(ε). Division by ε valid because v has zero constant term; derivative ψ'=v'(ε z). Since φ(v(ε z))=(ε z)²/2 as a formal identity, substitution exactly cancels Gaussian exponent:
 exp((z²−ψ²)/2) Q_h(ψ)
 = exp(z²/2−φ(v(ε z))/h)=1.
Therefore
 F_a(h)=M[(1+v(ε z))^a v'(ε z)].                                (4)
The left side of (1) is exactly F_a. This resembles the saddle change in de Bruijn's analytic proof, but (3) proves it solely by polynomial identities and homotopy.

Next use Ward (2) with P=(1+w)^{a+1}Q_h. Since φ'(w)=w/(1+w), and ∂_z Q_h=(z−φ'(w)/ε)Q_h, direct algebra gives
 (∂_z−z)P
 = [(a+1)ε (1+w)^a − (1+w)^{a+1}φ'(w)/ε]Q_h
 = [(a+1)ε−w/ε](1+w)^a Q_h.
Apply M, multiply by ε (formal exact identity), and find
 M[w(1+w)^a Q_h]=(a+1)h F_a.
As (1+w)^{a+1}=(1+w)^a(1+w),
 F_{a+1}(h)=(1+(a+1)h)F_a(h).                                  (5)
This is an algebraic shifted-factor recursion from monomial Ward, not gamma functional equation imported from analysis.

## 5. Exact formal inverse-time shift

Let h'=h/(1+h), ε'=ε/(1+h)^{1/2} with root unit branch and ε'^2=h'. In definition of F_a(h') we may substitute ε': coefficientwise composition is legitimate since ε' has zero constant term and linear ε coefficient 1. Introduce
 z'=ψ(z)=(z−ε)/(1+h)^{1/2} = z+O(ε),  ψ'=(1+h)^{−1/2}.
Then w'=ε' z'=(w−h)/(1+h), so 1+w'=(1+w)/(1+h). Algebraically,
 −φ(w')/h' = −φ(w)/h + log(1+w) + 1 − (1/h+1)log(1+h).
All terms as Laurent formal series with h poles canceled on expansion. In particular 1−(1/h+1)log(1+h) has zero constant, so its exponential is purely formal, requiring no numerical e constant.

Apply (3) to P(z)=(1+ε'z)^a Q_{h'}(z) and this affine ψ. With formal log additivity on units 1+O(ε), use (1+w')^a=(1+w)^a(1+h)^{−a}; then
 F_a(h')
 = (1+h)^{−1/2} M[(1+w')^a exp(z²/2−φ(w')/h')]
 = exp[1−(1/h+a+3/2)log(1+h)] F_{a+1}(h).
By (5),
 F_a(h') = exp[1−(1/h+a+3/2)log(1+h)] (1+(a+1)h) F_a(h).        (6)

Let c=a+1, L_a(h)=log F_a(h)∈h Q[a][[h]]. Then
 L_a(h/(1+h))−L_a(h)
 = R_c(h) := 1−(1/h+c+1/2)log(1+h)+log(1+c h).                  (7)
Every expression formal. Right side is in h²Q[a][[h]]; its constant and linear terms cancel. Equation (7) has at most one solution in h Q[a][[h]]: a nonzero difference f with leading coefficient b h^k, k>=1, satisfies
 f(h/(1+h))−f(h) = −k b h^{k+1}+O(h^{k+2}),
which cannot vanish over Q[a]. Constants excluded by L_a(0)=0.

## 6. Identify the solution by Bernoulli generating function

Define candidate
 S_c(h)=Σ_{k≥2} (−1)^k B_k(c) h^{k−1}/(k(k−1)).
We prove it satisfies (7) using formal differentiation and a shift operator.

Let D=−h² ∂_h on Q[c][[h]], raising the h-order by at least one for positive-degree terms. Extend to a symbol λ=log t with t=1/h and Dλ=h; e^{bD} then well-defined on λ modulo addition of ordinary h-series, because iterated derivatives raise degree after first. Explicitly for b polynomial parameter:
 e^{bD} h=h/(1+b h),
 e^{bD} λ=λ+log(1+b h).
The first follows by D^j h=(−1)^j j! h^{j+1}; second by D^k λ=(−1)^{k−1}(k−1)! h^k for k≥1. Since D is derivation, e^{bD} acts by substitution h→h/(1+b h) on all formal h-series.

By the Bernoulli polynomial EGF,
 (D e^{cD}/(e^D−1)) = Σ_{k≥0} B_k(c) D^k/k!
as formal operator series (the quotient notation means the regular series z e^{cz}/(e^z−1) substituted at D; not inversion of a noninvertible operator). Hence
 D S_c = [ D e^{cD}/(e^D−1) − 1 − (c−1/2)D ] λ.              (8)
Indeed terms k≥2 on RHS are (−1)^{k−1} B_k(c)h^k/k, exactly D of the displayed S_c; B_0 and B_1 removed.

Multiply (8) by e^D−1; operators commute and the regular formal series identity gives
 (e^D−1)D S_c
 = D e^{cD} λ − (e^D−1)λ − (c−1/2)(e^D−1)Dλ
 = h/(1+c h) − log(1+h) − (c−1/2)[h/(1+h)−h].                (9)
But direct differentiation of R_c in (7) gives
 D R_c
 = −log(1+h) + (1/h+c+1/2)h²/(1+h) − c h²/(1+c h)
 = h/(1+c h) − log(1+h) + (c−1/2)h²/(1+h),
equal to (9). Since D commutes with e^D−1,
 D[(e^D−1)S_c−R_c]=0.
On ordinary h-series, ker D consists exactly of constants (characteristic zero). Both terms have constant zero, hence
 S_c(h/(1+h))−S_c(h)=R_c(h).
Uniqueness from §5 implies L_a(h)=S_{a+1}(h). Exponentiating proves (1).

At a=0 parity identities follow from EGF directly: B_k(1)−B_k(0) are coefficients of z, so equal for k≠1; B_k(0)=0 for odd k≥3 because z/(e^z−1)+z/2 is even. Thus signs (−1)^k on B_k(1) for k≥2 can be dropped. Meanwhile (4) expands v'(εz)=Σ v_{j+1}(εz)^j/j!, and M retains j=2k with multiplier (2k)!/(2^k k!), giving exactly Gessel's requested formula. No positive analytic variable, Gaussian integral, asymptotics, gamma function, or analytic branch enters any proof step.

A quick check of first terms at a=0:
 log F_0(h) = h/12−h³/360+h⁵/1260−...,
 F_0(h)=1+h/12+h²/288−139h³/51840−571h⁴/2488320+...,
consistent with known Stirling series. At a=1 identity (5) gives F_1=(1+h)F_0; exponent shift from B_k(2)−B_k(1)=k also gives log(1+h), confirming the parameter convention. These checks not used as proof.

## 7. Limitations and independent review

The formal monomial Gaussian rule and change-of-variable framework are classical prior. The theorem supplies directly the pure formal proof requested for the known de Bruijn identity and its natural parameter family; does not assert previously unknown numerical coefficients or new asymptotic estimates. All manipulations take place in a polynomial-coefficient formal power series ring, with one explicitly extended formal log symbol only to express Bernoulli operator identity. Main risks to audit: Jacobian/homotopy derivative, cancellation of h^{-1} terms in inverse-time shift, parameter (a+1) orientation and signs, Bernoulli operator regular quotient, uniqueness without analytic arguments. No external acceptance or Lean formalization claimed.