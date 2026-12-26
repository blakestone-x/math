# Faithful trace, conductor, and an exact multiplicity dichotomy in dimension one

Internally audited resolution of Matthew Weaver, *On trace ideals and annihilators*, arXiv:2612.39942v1, §5 Questions 5.1 and 5.2 (printed p.10), direct source https://arxiv.org/pdf/2612.39942. The result is prior-aware: the conductor lower bound is known (Pérez–R.G. 2021, Prop.4.19 for the domain case), and the finite-normalization upper bound is immediate from the usual rank-one trace formula. We explicitly treat nonfinite normalization and reduced rings, and show why the proposed unrestricted multiplicity maximum fails even in dimension one. Independent internal mathematical audits passed; no external expert review or priority claim.

## 1. Exact source and theorem

Let (R,m) be a commutative Noetherian local ring of dimension one, reduced but not necessarily a domain, with total quotient ring K and normalization V in K. Write c=(R:V)={r∈R:rV⊆R} for the conductor. Since R is reduced and one-dimensional local, each minimal prime has dimension-one quotient and every associated prime of R is minimal, so R is Cohen–Macaulay. Equivalently, prime avoidance gives a nonzerodivisor in m. For a finitely generated R-module M, let tr_R(M)=Σ_{f∈Hom_R(M,R)} f(M). As in Weaver Definition4.12, define
  ftr(R)= ⋂_{M finite faithful maximal Cohen–Macaulay} tr_R(M).

The source Question5.1 asks whether ftr(R)=c for every one-dimensional local domain, not restricting to complete or analytically unramified rings. Question5.2 proposes a maximum of Hilbert–Samuel multiplicities e_m(R/tr_R(M)) over finite faithful MCM modules and asks whether it is attained at ftr(R).

**Theorem.** For every R as above:
1. ftr(R)=c. In fact the intersection may be restricted to finite integral birational intermediate rings R⊆S⊆V, or just S=R[x] with x∈V. Thus the answer to Question5.1 is affirmative, and extends to reduced one-dimensional local rings.
2. For every finite faithful MCM module M, tr_R(M) contains a nonzerodivisor, and hence R/tr_R(M) has finite length (possibly zero). If V is a finite R-module, the maximum of these lengths, equivalently of their Hilbert–Samuel multiplicities, exists and equals length_R(R/c), achieved at M=V. In particular this value vanishes exactly when R is a discrete valuation ring.
3. If V is not finite over R, these lengths are unbounded even for finite intermediate S, each of which is a faithful MCM R-module. In that case there is no maximum, and e_m(R/ftr(R)) is finite and cannot equal the supremum, which is +∞. Thus the proposed unrestricted maximum in Question5.2 does not exist in general, already for one-dimensional local domains. We make no claim about existence under extra higher-dimensional hypotheses.

We use the convention e_m(0)=0. For a nonzero finite-length module L, e_m(L)=length_R L, since its Hilbert–Samuel function is eventually constant.

## 2. Total quotient ring and two elementary trace facts

For reduced Noetherian R, K is the product of the fraction fields K_i of R/p_i over its finitely many minimal primes p_i. By Krull–Akizuki in dimension one, V is a finite product of Dedekind domains V_i (each semilocal here, but semilocality is not needed). This does not assert module-finiteness over R. See Stacks Project Lemma10.120.18, Lemma33.41.1 (https://stacks.math.columbia.edu/tag/0C45), for this standard normalization structure.

Let S be any finite integral intermediate R-algebra R⊆S⊆V. It is a finitely generated R-module, faithful since it contains R, and multiplication by a regular element of R remains injective in K, hence on S. Thus it is MCM. Tensoring with K gives K⊗_R S=K as K-module. Any f∈Hom_R(S,R) extends to multiplication by a unique a∈K under localization, and f(S)⊆R iff aS⊆R. Since 1∈S, then a∈R. Consequently
  Hom_R(S,R)=(R:S)
under the multiplier identification. The conductor I=(R:S) is an S-ideal: if aS⊆R and s∈S then asS⊆aS⊆R and as∈R. Therefore
  tr_R(S)=(R:S)S=(R:S).
The equality uses 1∈S in the reverse containment. This is the standard fractional-ideal trace formula (e.g. Faber arXiv:1901.04766; Lindo–Maitra–Zhang, *Trace does not preserve reflexivity*, Prop2.3(3), DOI10.1007/s13348-026-00515-0); we included the elementary proof to cover all intermediate rings directly.

Second, the conductor contains a regular element if and only if V is finite over R. If a∈c is regular, then V⊆a^{-1}R⊆K, a finite R-module, and submodules are finite by Noetherianity. Conversely if V is generated as an R-module by finitely many fractions, multiply their regular denominators to obtain a regular a with aV⊆R. The same argument shows that for every finite intermediate S, its conductor (R:S) contains a regular element, independent of whether V is finite.

## 3. Conductor lower bound for all faithful MCM modules

Let M be finite faithful MCM over R. Since Ass_R(M) cannot contain m and every other prime is minimal (dim R=1), every regular element of R is M-regular. Thus M embeds in W=K⊗_R M. On each component K_i, M⊗_R K_i is a nonzero finite-dimensional vector space: if M_{p_i}=0, finite generation would imply that some element of R\p_i annihilates M, contradicting faithfulness. Define N=VM⊆W, the V-module spanned by M. It is finite over V, and on each Dedekind domain component V_i it is torsionfree of positive rank, hence projective.

The trace of N over V is all of V. To see this without assuming that N is free, localize at each maximal ideal n of V: N_n is a free module of positive rank, so its localized evaluation map Hom_V(N,V)_n⊗N_n→V_n is onto. Hom localization is valid for this finite projective module. If the image ideal were proper it would be contained in a maximal ideal, contradicting onto localization. Hence there exist finitely many V-linear maps φ_j:N→V and vectors n_j∈N with Σ_j φ_j(n_j)=1.

Write n_j=Σ_l v_{jl}m_{jl}, v_{jl}∈V, m_{jl}∈M. For every c_0∈c, multiplication by c_0v_{jl} takes V to R. Thus
  f_{jl}: M→R,  m↦ c_0 v_{jl} φ_j(m)
is a well-defined R-linear map. Evaluating and summing yields
  c_0=Σ_{j,l} f_{jl}(m_{jl})∈tr_R(M).
Therefore c⊆tr_R(M) and c⊆ftr(R). In the domain case this is precisely the known lower-bound mechanism of Pérez–R.G. Prop4.19; no claim of originality for that implication.

## 4. Equality even without finite normalization

Every x∈V is integral over R. Therefore S=R[x] is a finite R-module (its generators are the finitely many monomials in x below the degree of its integral equation). By section 2 it is faithful MCM with trace (R:R[x]). Hence
  ftr(R)⊆⋂_{x∈V}(R:R[x])=c.
For the last equality, inclusion of c is clear. Conversely if a is in all these conductors then ax∈R for every x∈V by evaluating at x∈R[x]; hence aV⊆R. Combined with section3 this proves equality.

The important point is that V itself need not be finite and need not occur among the modules defining ftr. The collection of its finite monogenic subalgebras already detects its conductor exactly. More generally the same proof shows
  ⋂_{all finite integral birational S}(R:S)=c
because that collection contains every R[x] and all its conductors contain c.

If V is finite, the intersection equality follows directly by taking S=V; this specialization is a direct consequence of the known lower bound and rank-one trace formula. The nonfinite case is where that simple single-module argument cannot be applied, and the intersection argument is essential.

## 5. All faithful MCM traces have finite colength

For each minimal prime p_i, R_{p_i}=K_i is a field, and M_{p_i} is nonzero by faithfulness and finite generation. Finite presentation over Noetherian R ensures Hom and trace commute with localization, so
  tr_R(M)_{p_i}=tr_{K_i}(M_{p_i})=K_i.
The last equality holds because a nonzero finite-dimensional vector space admits a linear functional onto its coefficient field. Thus tr_R(M) is not contained in any p_i. Prime avoidance yields an element outside their union, a nonzerodivisor of R. If the trace is the unit ideal the quotient vanishes; otherwise the only possible prime containing this regular element is m, so the quotient is Artinian of finite length.

If V is finite, then c=tr_R(V), and c⊆tr_R(M) for every M. The surjection R/c→R/tr_R(M) bounds lengths above by length(R/c), attained at V. That length is zero iff c=R iff R=V, an integrally closed one-dimensional local domain (a reduced normal local ring is a domain; the finite product of Dedekind components must have one local component). Such R is a discrete valuation ring, and the converse is immediate.

## 6. Nonfinite normalization gives unbounded lengths

Let F be the directed collection of all finite integral intermediate R-algebras S⊆V, including R. Directedness follows because for finite S,T, finite algebra generators of both are integral and the algebra they generate jointly is finite over R (iterated adjunction of finitely many integral elements). Write I_S=(R:S). Then for inclusions S⊆T, I_T⊆I_S; each I_S contains a regular element by section2 so L(S)=length_R(R/I_S) is finite. The intersection of the I_S is c.

Suppose V is not finite and the integers L(S) are bounded. Choose S0 at which the maximum (an integer) occurs. For every S, find T containing S0 and S. Then I_T⊆I_{S0} and I_T⊆I_S, and the lengths of R/I_T and R/I_{S0} agree by maximality. Exact sequence
  0→I_{S0}/I_T→R/I_T→R/I_{S0}→0
forces equality I_T=I_{S0}. Therefore I_{S0}⊆I_S for every S, so I_{S0}=c. But I_{S0} contains a nonzerodivisor, which by section2 would make V finite. Contradiction.

It follows that the multiplicities e_m(R/tr_R(S))=L(S) are unbounded, despite each being finite. Meanwhile e_m(R/ftr(R))=e_m(R/c) is a finite integer because R/c is a finite module over Noetherian local R; when V is not finite, c contains no nonzerodivisor, so c is contained in some minimal prime and dim(R/c)=1. This shows concretely why using the faithful trace itself as the proposed maximum multiplicity fails.

For a classical explicit class of counterexamples, take any one-dimensional Noetherian local domain with nonfinite normalization. Existence is classical Akizuki (1935); see Miles Reid, *Akizuki's counterexample*, arXiv:alg-geom/9503017, https://arxiv.org/abs/alg-geom/9503017, which constructs exactly such a local integral domain C_M in dimension one with nonfinite normalization. This is a cited known construction, not an original pathology claimed here. Such a domain is automatically Cohen–Macaulay, within the source's allowed class, so it rules out the universal proposal of Question5.2. The positive and negative cases jointly classify the behavior in dimension one under reducedness.

## 7. Source alignment, prior and limits

Weaver source printed p.9 Definition4.12 defines faithful trace over finite faithful MCM modules. Printed p.10 Questions5.1/5.2 (PDF p10 indexed lines526–538) asks exactly the equality for one-dimensional local domains and a proposed multiplicity maximum in positive dimension. We prove the equality under that full wording, extend it to reduced rings, and show the unrestricted maximum fails. No statement is made for nonreduced rings or for arbitrary higher-dimensional domains under extra conditions.

Pérez and Rebecca R.G., *Characteristic-free test ideals*, Trans. AMS Ser. B 8 (2021), 754–787, arXiv:1907.02150v2, Prop4.19, direct https://arxiv.org/pdf/1907.02150 printed p.18, explicitly gives the conductor lower bound and proves it via the normalization lattice for MCM modules. The source Weaver cites this exact implication. We reuse it in spirit and generalize the proof to each component for reduced one-dimensional rings. Its printed proposition says “any finitely-generated R-module,” but its proof requires MCM (as is appropriate here); we do not invoke the literal broader phrase. The nonzero conductor claim in its surrounding discussion likewise requires finite normalization, but its last sentence correctly uses analytical unramifiedness for nonzero conductor. No correction to that paper is asserted here.

Standard rank-one trace identification, Krull–Akizuki, projectivity of finite torsionfree modules over Dedekind domains, and Akizuki examples are fully credited. The finite-normalization branch is an immediate corollary of these known facts and should not be portrayed as a new substantive theorem. The nonfinite normalization intersection, componentwise reduced extension and exact multiplicity finite/unbounded split are the distinct contributions relative to the stated source. Conventional searches on 26 Dec 2026 for exact Weaver source 2612.39942 and faithful trace conductor/maximum identified the primary question and adjacent trace/normalization literature, not a matching answer to the nonfinite case. Repository exact source ID and author query returned zero, generic phrase returned unrelated prior-search file. Specialist priority provisional; no first-priority, human peer review or external publication claim.