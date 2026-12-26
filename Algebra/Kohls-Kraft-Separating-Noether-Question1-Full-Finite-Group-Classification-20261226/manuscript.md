# Kohls–Kraft Question 1: maximal separating Noether number for every finite group

Internally audited research manuscript, 26 December 2026. No claimed first priority or external peer review.

## Abstract

For a finite group G over an algebraically closed field k of characteristic p>0, the separating Noether number beta_sep(G) equals |G| exactly when a Sylow p-subgroup P is normal and G/P is cyclic. This answers Question 1 of Kohls–Kraft (2010) and the further question explicitly reproduced after Conjecture 4.9 by Elmer–Kohls (2013). A structural reduction via subgroup and quotient inequalities, Baer–Suzuki, and the odd-order theorem leaves only nontrivial semidirect products C_q ⋊ C_p of distinct prime orders p<q in characteristic p. We establish a strict degree bound for all representations of those groups when p is odd, using low-degree invariant evaluations, support recovery in the C_q eigenspaces, and an interpolating transfer that converts generic partial separation into full orbit separation. The p=2 dihedral bound is credited to Kohls–Sezer. Combined with the zero-separating classification, this gives equivalence of maximal zero-separation and maximal full separation. No general formula for beta_sep outside the extremal class is asserted.

## 1. Primary source and exact question

Martin Kohls and Hanspeter Kraft, "Degree bounds for separating invariants", Mathematical Research Letters 17 (2010), 1171–1182, DOI 10.4310/MRL.2010.v17.n6.a15, arXiv:1001.5216, https://arxiv.org/pdf/1001.5216. Their Question 1 appears at end of the paper’s final section, PDF p.10: classify finite groups satisfying beta_sep(G)=|G|. They work over an algebraically closed field of arbitrary characteristic (Introduction). Their Theorem 2 provides the precise relative inequalities used here. Their Proposition 11 gives strict improvement when a noncyclic nonmodular subquotient exists. The separate Question 2 asks for a characterization of groups without such a subquotient and is not claimed here. Note added in proof of the published paper records the resolution of the dihedral special case.

Jonathan Elmer and Martin Kohls, "Zero-separating invariants for finite groups", arXiv:1308.0991, DOI 10.1016/j.jalgebra.2014.03.044, https://arxiv.org/pdf/1308.0991. Their p.15 after Conjecture 4.9 repeats the separating-number question and establishes the direction beta_sep(G)=|G| when P is normal and G/P is cyclic via their Theorem 4.3 and Proposition 1.4.

Our companion proof (independent candidate manuscript "Elmer–Kohls Conjecture 4.9: exact maximal zero-separating degree for every finite group") gives the complete sigma(G) classification by formal orbit-polynomial factorization. The present theorem addresses full orbit separation, and its converse does NOT follow just from sigma<=beta_sep. We reproduce or cite all ingredients needed for the separate beta proof below.

## 2. Notation and prior inputs

For a finite group G and finite-dimensional kG-module V, beta_sep(G,V) is the smallest d for which invariants of degree at most d distinguish every pair of distinct G-orbits in V. Finite group orbits are closed; equivalently this degree bound distinguishes all pairs distinguishable by invariant polynomials. Define beta_sep(G)=sup_V beta_sep(G,V). We use four standard/credited facts:

(a) For finite G in every characteristic, beta_sep(G)<=|G| (Kohls–Kraft Theorems A and 2, classical orbit polynomial argument). Indeed for a pair v,w in distinct orbits, choose one linear functional l injective on the finite union Gv union Gw. The multisets of values indexed by g in G differ, and their monic orbit polynomials differ in some coefficient, an invariant of degree <=|G|.

(b) For H<=G, beta_sep(G)<=[G:H] beta_sep(H); for N normal in G, beta_sep(G)<=beta_sep(N) beta_sep(G/N). These are exactly Kohls–Kraft Theorem 2; no new claim for these inequalities. In particular maximal beta_sep(G)=|G| forces maximal beta_sep on all subgroups and subquotients (apply (a) to each factor and compare integer bounds).

(c) For a noncyclic group in nonmodular characteristic, beta_sep(G)<=beta(G)<|G|, using Sezer's nonmodular sharpened Noether bound (Kohls–Kraft Proposition 11 with H=G,N=1; prior to that source). A cyclic nonmodular group has beta_sep=|G|, e.g. by its faithful one-dimensional character. Thus in the characteristic-zero or nonmodular case the extremal group is cyclic, a previously known result.

(d) In characteristic 2 and odd prime q, beta_sep(D_{2q})=q+1<2q. This is the established result of M. Kohls and M. Sezer, "Invariants of the dihedral group D2p in characteristic two", arXiv:1010.2761, https://arxiv.org/pdf/1010.2761; PDF abstract and theorem on separating degree. Note their p denotes our odd q. They in fact cover odd integer q. The dihedral case is not a new result here.

For sufficiency in the proposed theorem we use Elmer–Kohls Theorem 4.3 and sigma(G)<=beta_sep(G)<=|G| from their Proposition 1.4 and the finite-group bound. Thus if normal P with cyclic quotient, sigma(G)=|G| gives beta_sep(G)=|G|. The direct regular-module witness in the companion manuscript also supplies this step. No novelty is claimed for this direction.

## 3. New strict bound for the prime-by-prime semidirect product

Proposition. Let p be an odd prime, q a prime such that p divides q-1, k algebraically closed of characteristic p, and G=H ⋊ C with H=C_q and C=C_p acting faithfully/nontrivially on H. Then
  beta_sep(G) <= (p-1)(q-1)+q = pq-p+1 < pq.
This is a bound for every finite-dimensional representation, not only the regular representation or induced modules.

Proof. Let h generate H, c generate C. Fix primitive q-th root xi in k. Since p!=q, h is diagonalizable, giving V=direct sum_{a in F_q} V_a where h x=xi^a x for x in V_a. The action of c permutes weight spaces by multiplication by some fixed omega in F_q^* of order p (depending on the chosen convention it is the given automorphism's inverse). In particular each nonzero-weight orbit under c has size p, and V_0 is C-stable. No semisimplicity of C on V_0 is assumed. Write x_a for the weight component of x in V, and S(x)={a in F_q^*: x_a!=0} for its nonzero-weight support.

Let U be the finite-dimensional vector space of all H-invariant polynomials on V of total degree at most q-1, including constants. This is stable under C because H normal; the evaluation map
  E:V -> U^*, E(x)(f)=f(x)
is polynomial of degree <=q-1, H-invariant and C-equivariant. Give U^* the dual C action. The latter follows from the convention (c f)(x)=f(c^-1 x).

Suppose v,w have the same value for every homogeneous G-invariant of degree at most D=(p-1)(q-1)+q. They then agree also on inhomogeneous invariant polynomials of total degree at most D, by homogeneity of the action and uniqueness of homogeneous decomposition. By (a) for C, invariants on U^* of degree <=p distinguish distinct C-orbits. Pulling each back through E yields a G-invariant of degree <=p(q-1)<=D, so E(v), E(w) belong to the same C-orbit. Replace w by an appropriate C-translate (which changes no G-invariants) and assume E(v)=E(w).

### Case I: the low-degree evaluation has C-orbit size p

Choose a linear functional on U^* separating the p distinct orbit points c^j E(v), j=0,...,p-1; such a functional exists over infinite k by finite hyperplane avoidance. Use the usual univariate Lagrange interpolation on those p distinct scalar arguments, to obtain a polynomial lambda on U^* of degree at most p-1 with lambda(E(v))=1 and lambda(c^j E(v))=0 for j !=0. This interpolation is valid in characteristic p because every denominator is a difference of two distinct scalars, not the group order.

For any H-invariant f of degree at most q, the relative transfer
  T_f(x)=sum_{j=0}^{p-1} lambda(E(c^j x)) f(c^j x)
is G-invariant. C permutes summands; H also preserves each because conjugation by c stabilizes H, and both E and f are H-invariant. Its total degree is at most (p-1)(q-1)+q=D. At v only j=0 contributes, and the same holds at w because E(w)=E(v) and equivariance. Equality of T_f values therefore gives f(v)=f(w). This holds for all H-invariants of degree <=q. By (a) for H, v and w are in the same H-orbit, hence G-orbit. Notice the trace did not require dividing by p and has exactly one nonzero selected summand even in the modular characteristic.

### Case II: the low-degree evaluation is C-fixed

As C has prime order, the remaining possibility is that E(v)=E(w) is fixed by C. First recover some information uniformly from E.

For each a,b in F_q^*, a!=b, take r the representative of -b/a in {1,...,q-2} (r=q-1 would mean b=a). For arbitrary linear forms l_a on V_a and l_b on V_b (extend to V by coordinate projection), the monomial
  l_a(x_a)^r l_b(x_b)
is H-invariant and has degree r+1<=q-1. The values of all such polynomials are part of E. They are identically zero as functions of l_a,l_b if either weight component is zero, and are not identically zero if both are nonzero. Therefore the collection of unordered pairs of distinct elements of S(x) is determined by E(x). If |S(v)|>=2, then S(v)=S(w), because the union of those pairs is exactly the support. Furthermore, because E(cv)=E(v) in Case II, S(cv)=S(v). Such a nonempty invariant subset of F_q^* is a union of multiplication-by-omega orbits of size p. Since p>=3, it has at least three elements and contains two weights a,b with b!=a,-a.

For these weights, and for every other weight in the common support, the same mixed polynomial family determines component directions: fix any distinct pair a,b in the support and a linear form l_a nonzero on v_a and w_a (exist by infinite k). Equality of the mixed invariant as l_b varies gives l_b(w_b)=t_b l_b(v_b) for all l_b, with fixed nonzero scalar t_b; equivalently w_b=t_b v_b. Do this for each b using another component a, which exists because support has at least two weights. Thus w_c=t_c v_c with t_c!=0 for every c in S(v). The weight-zero components agree because all linear functions on V_0 are H-invariant and of degree <=q-1.

Now select a,b not equal or opposite as above. Then r=-b/a has integer representative in {2,...,q-2}. Put j=ceil(q/r), i=rj-q. The primality of q and 2<=r<q ensure 1<=i<=r-1. Since r(q-r)>=2(q-2)>=q for q>=5, we have j<=q-r, hence i+j<=q-1. Both pairs of exponents (r,1) and (i,j) are nonnegative integer vectors with positive entries and have respective sums at most q-1; also ar+b=0 and ai+bj=0 in F_q. Accordingly, their mixed monomials lie in U. Evaluating at v,w with linear forms nonzero on the two components and dividing, we get
  t_a^r t_b=1,   t_a^i t_b^j=1.
Since i-rj=-q, these equations give t_a^q=1. Thus t_a=xi^z for some z mod q. The first equation gives t_b=t_a^{-r}=xi^{z b/a}. For any other c!=a in S(v), the mixed invariant with exponent r_c=-c/a mod q in {1,...,q-2} gives t_a^{r_c} t_c=1, hence t_c=xi^{z c/a}. The same formula holds for a. Let m=z/a in F_q, then h^m v_c = xi^{mc} v_c = w_c for every c in the support and for zero-weight component h acts trivially, so h^m v=w. This proves separation when |S(v)|>=2. By the pair-detection argument the same conclusion applies if either support has size >=2.

It remains in Case II that both v,w have at most one nonzero-weight component. Their V_0 components agree and are C-fixed: the degree-one invariant evaluation E(cv)=E(v) shows (cv)_0=v_0. Consider for each nonzero weight a and linear form l_a on V_a the invariant transfer
  R_a,l(x)=sum_{j=0}^{p-1} l_a((c^j x)_a)^q.
Each summand is H-invariant, because q annihilates weight a. The sum is C-invariant, and degree q<=D. If S(v)={a}, choose l_a(v_a)!=0. Since the C-action on nonzero weights is free, the sum has just one potentially nonzero term, at identity j=0. It is nonzero. Therefore equal transfer values force S(w) to be nonempty and its sole weight to lie in the C-orbit of a. If S(v) is empty and S(w) not, apply same argument with v,w exchanged. If both empty, equality of V_0 components gives v=w.

For the nonempty case, replace w by a C translate to align its unique weight with a, without changing its C-fixed V_0 component. Now for every l_a we obtain l_a(v_a)^q=l_a(w_a)^q by equality of the transfer, since each sum has only the identity term. Over an infinite field this is equality of polynomials in l_a. Factoring X^q-Y^q over the q distinct roots of unity and using the integral domain polynomial ring shows w_a=xi^z v_a for some z. Find m in F_q with ma=z; then h^m v=w on V_a and V_0, and all other components vanish. Thus v,w belong to the same G-orbit.

This closes Case II and all representations. Therefore all G-invariants of degree <=D are separating, proving the proposition. The proof applies without any bound on dim V. It specifically uses p odd in the fixed-evaluation support case, to guarantee a pair of distinct nonopposite weights. For p=2 we invoke the stronger known dihedral bound (d) instead. No new claim for exact optimal D vs the actual beta_sep(C_q ⋊ C_p).

## 4. Full finite-group classification

Theorem. For any finite group G and algebraically closed field k of characteristic p>0 with P a Sylow p-subgroup, beta_sep(G)=|G| if and only if P is normal and G/P cyclic. In characteristic zero the same statement with P=1 is the known nonmodular cyclic classification.

The sufficiency is the credited Elmer–Kohls result from Section 2. For necessity assume there is a counterexample of minimal group order at fixed characteristic p, i.e. maximal beta_sep(G) but G lacks the stated structure. It is modular, by (c). Every proper subgroup and quotient is maximal beta_sep by (a),(b); by minimality each therefore has the stated structure in characteristic p. For any proper nontrivial normal p-subgroup N, G/N has normal Sylow p and cyclic quotient, so its Sylow preimage P is normal in G and G/P cyclic. Thus O_p(G)=1, since if G itself were a p-group it would already be in the class. In addition G cannot have a normal Sylow p-subgroup: if it did, quotient G/P is proper (p divides |G|) and maximal beta_sep, hence cyclic since p does not divide |G/P|. Therefore P is not normal.

Case p=2. Since O_2(G)=1, choose any involution t (exists by Cauchy). Baer–Suzuki theorem in its standard element formulation says that an element of p-power order is in O_p(G) if it generates a p-group with every conjugate. Hence there is a conjugate t' such that <t,t'> is not a 2-group. Two involutions generate a dihedral group, with rotation r=tt' and t r t^-1=r^-1. Since the group is not a 2-group, the order m of r has an odd prime divisor q. The subgroup generated by r^{m/q} and t is D_{2q} of order 2q: the rotation has order q, and t of order two conjugates it by inversion and cannot lie in the odd cyclic subgroup. Its separating invariant bound is q+1<2q by Kohls–Sezer. By the subgroup inequality this implies beta_sep(G) <= [G:D_{2q}](q+1)<|G|, contradiction, even if the dihedral subgroup were all of G.

Case p odd. We first show G solvable. If |G| is even, a Sylow 2-subgroup S is proper because p also divides |G|. It lies in the claimed class and, being a p'-group, must be cyclic. Since S is cyclic, S<=C_G(S) and the quotient N_G(S)/C_G(S) has odd order (both have S as Sylow 2-subgroup) and embeds in Aut(S), a 2-group. Thus it is trivial and S<=Z(N_G(S)). The classical Burnside normal p-complement theorem at prime 2 gives a normal subgroup K of odd order and 2-power index. By the Feit–Thompson odd-order theorem K is solvable, and its 2-group quotient is solvable, so G is solvable. If |G| is already odd, it is solvable by Feit–Thompson directly. These are standard established group theorems, not new claims. In fact the even case also yields P normal directly because the proper subgroup K contains P and has normal P, which is characteristic in K, hence normal G.

A finite solvable nontrivial group has a minimal nontrivial normal subgroup N elementary abelian of prime-power order q^a. Such an N is proper unless G itself is elementary abelian; the latter would be already in the extremal class if p divides |G|. Since O_p(G)=1 we have q!=p. The proper subgroup N, in the claimed class and of p'-order, is cyclic; thus a=1, N=C_q. Since G/N is in the class, its unique Sylow p-subgroup PN/N is normal, so PN is normal in G. If PN is proper, it is in the class and has normal Sylow p-subgroup P; uniqueness implies characteristic in PN. Then P is normal in G, a contradiction. Thus G=NP with intersection N∩P={1}, giving semidirect product N⋊P.

Conjugation by P on N is a homomorphism to Aut(C_q)=C_{q-1}. The action is nontrivial, or else P would be normal by commutation with N. Its kernel K=C_P(N) is normal in P and centralized by N, hence normal in G; a p-subgroup, it must be trivial by O_p(G)=1. Thus P embeds in cyclic Aut(C_q), so P is cyclic of order p^b with b>=1 and p divides q-1. If b>1, the unique subgroup P_1 of order p acts nontrivially on N (faithfulness), and NP_1 is proper with nonnormal Sylow p (if its Sylow p were normal, its commutator with normal N would be in N∩P_1=1, contradicting nontrivial action). This is impossible by minimality. Hence b=1. Thus G=C_q⋊C_p, with the nontrivial prime-by-prime action, and Section 3 yields beta_sep(G)<|G|, contradiction.

All cases are excluded. This proves the theorem.

## 5. Consequences and exact scope

Combining with the companion zero-separating proof, for any characteristic and algebraically closed ground field we obtain sigma(G)=|G| iff beta_sep(G)=|G| iff the Sylow p-subgroup (trivial in characteristic zero) is normal and the quotient is cyclic. The nonmodular classification and the sufficiency directions were prior. The new full-separation necessity is not a corollary of the zero-separating one and uses the additional argument above.

One may combine the proof with the relative inequalities to get an explicit relative gap whenever G has a relevant strict-extremality obstruction subquotient, e.g. D_{2q} char2 gives factor (q+1)/(2q), and C_q⋊C_p odd p gives factor (pq-p+1)/(pq). These are not uniform sharp constants. We do not solve the original source's separate Question 2 about noncyclic nonmodular subquotients. We make no general formula for beta_sep(G) below extremality, and do not claim equality of beta_sep and sigma when either is submaximal. The classical nonmodular beta bound, Kohls–Kraft relative inequalities, Baer–Suzuki, Burnside normal complement, Feit–Thompson, and Kohls–Sezer dihedral computation are used as established theorems and credited explicitly. The new prime-by-prime semidirect estimate is elementary given the orbit polynomial bound, and the reduction uses no classification of finite simple groups beyond the cited established structural theorems.

## 6. Prior screening and references

Exact source 1001.5216 repo search returned zero; exact source 1308.0991 likewise. Ordinary current searches 26 December 2026 for "Kohls" "Kraft" "Question 1" "separating invariants" solved normal Sylow cyclic; "separating Noether number" "normal Sylow" "cyclic" modular extremal classification; and "C_q" "C_p" modular semidirect separating invariants returned original sources, known dihedral computation, and related nonmodular results, but no matching proof for the all-group necessity or this odd-prime modular bound was identified. Specialist archive full-text completeness unavailable here; no negative WRS/AI Proof Watch claim. Priority remains provisional. No publication, communication or repository edits.

- M. Kohls and H. Kraft, Degree bounds for separating invariants, Math. Res. Lett. 17 (2010), 1171–1182, DOI 10.4310/MRL.2010.v17.n6.a15, arXiv:1001.5216, https://intlpress.com/site/pub/files/_fulltext/journals/mrl/2010/0017/0006/MRL-2010-0017-0006-a015.pdf. Theorem 2, Proposition 11, Question 1.
- J. Elmer and M. Kohls, Zero-separating invariants for finite groups, J. Algebra (2014), DOI 10.1016/j.jalgebra.2014.03.044, arXiv:1308.0991, Theorem 4.3 and Proposition 1.4.
- M. Kohls and M. Sezer, Invariants of the dihedral group D2p in characteristic two, Math. Proc. Cambridge Philos. Soc. 152 (2012), 1–7; arXiv:1010.2761.
- M. Sezer, Sharpening the generalized Noether bound in the invariant theory of finite groups, J. Algebra 254 (2002), 252–263 (as cited by Kohls–Kraft Proposition 11).
- D. Gorenstein, Finite Groups, standard Baer–Suzuki and Burnside transfer/complement theory; see also Guralnick–Malle, Variations on Baer–Suzuki, for modern formulation. The Baer–Suzuki element statement is independently recorded in standard reference notes https://site.uvm.edu/rfoote/files/2024/01/Burnside-Baer-Suzuki-Thompson.pdf.
- W. Burnside, normal p-complement theorem; standard statement if a Sylow p-subgroup lies in center of its normalizer, the group has a normal p-complement. Applied only to cyclic Sylow 2.
- W. Feit and J. G. Thompson, Solvability of groups of odd order, Pacific J. Math. 13 (1963), 775–1029.
