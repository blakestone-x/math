# Kohls–Kraft Question 2: local classification of finite groups with no noncyclic nonmodular subquotient

Internally audited companion manuscript, 26 December 2026. No settled priority. This is a separate question from maximal separating degree (Question 1).

## Abstract

Fix a prime p. A finite group G has no noncyclic subquotient of order prime to p if and only if (i) every Sylow q-subgroup for q != p is cyclic, and (ii) the conjugation automorphism group N_G(A)/C_G(A) of each subgroup A of prime order q != p is a p-group. Only one order-q subgroup of one Sylow q-subgroup need be checked for each q. This is an explicit local structural test from Sylow cyclicity and normalizer-centralizer indices, rather than an enumeration of all subquotients or an isomorphism-family list. It answers the group classification question posed by Kohls–Kraft in 2010 in this local-characterization sense. The proof uses minimal supplements, the classical nilpotence of the finite Frattini subgroup and Schur–Zassenhaus, and Burnside's normal complement theorem. All these tools are prior.

## 1. Source and scope

M. Kohls and H. Kraft, "Degree bounds for separating invariants", Math. Res. Lett. 17 (2010), 1171–1182, DOI 10.4310/MRL.2010.v17.n6.a15, arXiv:1001.5216, https://arxiv.org/pdf/1001.5216, end of the final section, PDF pp10–11, Question 2 asks which finite groups do not have a non-cyclic non-modular subquotient. They refer to characteristic p; "nonmodular" means a finite group of order not divisible by p. Such a subquotient is a quotient H/N with H<=G, N normal in H, p∤|H/N|. Their Proposition 11 derives strictly improved separating-degree bounds when a noncyclic nonmodular subquotient exists. They explicitly note that the absence of such a subquotient does not characterize maximal beta_sep, giving S_3 in characteristic two as an example. Their separate Question 1 on maximal beta_sep is answered in another candidate manuscript, not by the theorem below.

In characteristic zero every finite group is nonmodular, so the absence of any noncyclic nonmodular subquotient holds exactly for cyclic G; this is immediate. Below p is a positive prime, also including p∤|G|.

## 2. Local criterion (full equivalence)

Theorem. For a finite group G and a prime p, the following are equivalent:

(A) For every subgroup H<=G and normal subgroup N of H such that |H/N| is prime to p, H/N is cyclic.
(B) Every subgroup of G of order prime to p is cyclic.
(C) For every prime q!=p dividing |G|, a Sylow q-subgroup S is cyclic, and for its unique subgroup A of order q the quotient N_G(A)/C_G(A) has order a power of p (including 1).
(D) For every prime q!=p dividing |G|, all Sylow q-subgroups are cyclic, and for every order-q subgroup A the quotient N_G(A)/C_G(A) is a p-group.

The tests in (C) are independent of which Sylow subgroup was chosen. In particular there is a finite local decision procedure using one Sylow and one normalizer/centralizer calculation per prime divisor q!=p.

Proof.

(A) implies (B), by taking N={1}.

(B) implies (D). Each Sylow q-subgroup for q!=p itself has p'-order, so is cyclic. For any order-q subgroup A, the conjugation action embeds N_G(A)/C_G(A) in Aut(A), which is cyclic of order q-1. If this quotient were not a p-group, choose a prime r!=p dividing its order; necessarily r!=q. There exists an r-element x in N_G(A) whose image in the quotient is nonidentity. Explicitly, take a preimage y of an order-r element of the quotient (Cauchy's theorem on the quotient), write order(y)=r^b t with gcd(r,t)=1, and choose x=y^t. Then x has r-power order and its image is a generator of the cyclic order-r subgroup because t not divisible by r. It acts nontrivially on A. The subgroup A<x> is well-defined since x normalizes A; since A∩<x>=1 by coprime orders it has order q r^a for some a>=1, prime to p. Its nontrivial conjugation action makes it nonabelian, contradiction. Thus N_G(A)/C_G(A) is a p-group.

(D) implies (C) immediately. Conversely, (C) implies (D): all Sylow q-subgroups are conjugate, and every order-q subgroup lies in a Sylow q-subgroup. Within each cyclic Sylow subgroup there is exactly one order-q subgroup. Thus all order-q subgroups are conjugate to the chosen A and share the same normalizer-centralizer index.

(D) implies (B). Let K<=G have p'-order. For each prime q dividing |K|, a Sylow q-subgroup S of K is cyclic, since it embeds in a cyclic Sylow q-subgroup of G. Let A<=S be its unique subgroup of order q. Every element of N_K(S) normalizes A because A is characteristic in S. The induced action of N_K(S) on A factors through N_G(A)/C_G(A), a p-group by (D), but N_K(S) is a p'-group. Hence that induced action is trivial. The conjugation action on S embeds N_K(S)/C_K(S) into Aut(S); its image is in the kernel of the restriction map Aut(C_{q^a})->Aut(C_q), a q-group of order q^{a-1}. On the other hand, S<=C_K(S) because S cyclic, and S is a Sylow q-subgroup of N_K(S). Thus the index [N_K(S):C_K(S)] is prime to q. The image is both a q-group and of q'-order, therefore trivial. Consequently N_K(S)=C_K(S), and S<=Z(N_K(S)). By the classical Burnside normal q-complement theorem, K has a normal q-complement K_q (normal subgroup whose index is the full q-part and order prime to q). This holds for every q dividing |K|. For a fixed q, intersect all K_r over primes r!=q dividing |K| (empty intersection means all of K). The intersection J is normal and its order is a q-power because it is in each K_r of r'-order. Moreover S<=J: for r!=q each image of S in K/K_r, an r-group, is trivial. Thus J=S, since S is maximal q-subgroup. We have shown every Sylow subgroup of K is normal as well as cyclic. Normal subgroups of coprime orders commute (their commutator lies in the trivial intersection); their product has full order. Hence K is the direct product of cyclic groups of pairwise coprime orders, so cyclic. This proves (B).

It remains to prove (B) implies (A); this uses the following general lifting lemma, included to avoid any unjustified Hall subgroup assumption for a nonsolvable group.

Lemma. For any finite H and N normal in H such that H/N is of order prime to p, there exists a p'-subgroup L of H mapping onto H/N.

Proof. Choose an inclusion-minimal supplement L to N, so LN=H and no proper subgroup L' of L satisfies L'N=H. Let M=L∩N, normal in L. For any maximal proper subgroup J of L, if M were not contained in J, then JM=L because M normal and J maximal; this would imply JN=LN=H, contradiction. Thus M lies in every maximal subgroup, hence M<=Phi(L), the Frattini subgroup (intersection of maximal proper subgroups; trivial group handled separately). The isomorphism L/M ≅ H/N shows L/M has p'-order, hence all p-subgroups of L, in particular a Sylow P of L, are contained in M<=Phi(L). The Frattini subgroup of a finite group is nilpotent, a classical result, and normal characteristic in L. Its unique Sylow p-subgroup is then P itself, hence P is normal in L (indeed characteristic in Phi(L)). This means P is a normal Hall subgroup of L. Schur–Zassenhaus gives a complement K to P in L, since a normal Hall subgroup of a finite group has a complement. If P!=1, K is proper and K Phi(L)=L because KP=L and P<=Phi(L). But no proper subgroup K can satisfy this, since K is contained in some maximal subgroup J, which also contains Phi(L), so K Phi(L)<=J<L. Therefore P=1. The supplement L is itself a p'-group, and maps onto H/N because LN=H. This proves the lemma.

Apply the lemma to each H/N in (A). By (B), the supplement L<=H<=G is cyclic, so its image H/N is cyclic as well. Thus (B) implies (A), and the full equivalence holds.

## 3. Consequences and examples

- This criterion uses only prime-local data of G. It is strictly more operational than the original property quantified over all normal subquotients: check cyclicity of one Sylow q-subgroup and index [N_G(A):C_G(A)] for its unique subgroup A of order q once for each q!=p. It is an exact local-structural classification, not a tabulation of abstract isomorphism types. For permutation/multiplication-table input, these computations are finite; no runtime claim for arbitrary black-box group encodings.
- In characteristic p=2, both S_3 and A_5 satisfy the test: all odd Sylows cyclic, and normalizer action groups on odd prime subgroups have order 1 or 2. In S_3 the order-three subgroup has normalizer S_3 and centralizer C_3, index2. In A_5 order-three cyclic subgroup normalizer order6 and centralizer order3, index2; order-five cyclic subgroup normalizer order10 and centralizer order5, likewise. Thus A_5 has no noncyclic odd-order subquotient even though a Hall odd-order subgroup need not exist. These examples emphasize why a naive Hall-subgroup argument would be wrong for arbitrary G. Neither S_3 nor A_5 has normal Sylow 2-subgroup; by the separate maximal-beta classification they have strictly submaximal separating degree. S_3's strictness was already noted by Kohls–Kraft. A_5's separating degree is not computed exactly here.
- If G has a normal Sylow p-subgroup with cyclic quotient then any p'-subgroup injects into that cyclic quotient, so the criterion holds. The converse is false (above).
- If G is solvable, Hall's theorem on p'-subgroups permits a simpler equivalent test that a Hall p'-subgroup of G is cyclic: every p'-subgroup embeds in a Hall p'-subgroup, and they are all conjugate. This is a standard prior corollary, not a new claim.
- No nonmodular subquotient of a group passing this criterion triggers Kohls–Kraft Proposition11. Other methods can and do prove strict separating-degree improvement for such groups, as the separate Question1 proof establishes.

## 4. Priority and references

Primary Question2 verified at arXiv1001.5216 pp10–11. Searches 26 December 2026 for exact phrase "non-cyclic non-modular subquotient" and Question2, all p'-subgroups cyclic with normalizer/centralizer conditions, and equivalent local cyclicity conditions returned the original source and related standard group theory, but no exact source-question answer was located. This is an elementary application of well-established finite-group theorems, so priority is expressly uncertain; we do not claim novel Frattini, Sylow or complement results. It is a candidate complete local answer, not an asserted first structural classification. Exact source-ID internal repository search returned zero on 1001.5216. Specialist WRS/AIProofWatch full-text unavailable/unauthorized in this context; no negative claim. None of these results has external peer review.

References:
- M. Kohls and H. Kraft, Degree bounds for separating invariants, Math. Res. Lett. 17 (2010), 1171–1182, DOI 10.4310/MRL.2010.v17.n6.a15, Question2.
- Standard finite-group theory references: D. Gorenstein, Finite Groups (Frattini nilpotence, Schur–Zassenhaus, Burnside normal complement); J. J. Rotman, An Introduction to the Theory of Groups, 4th ed., Springer (1995).
- D. A. Craven, finite group theory notes, normal p-complement theorem (https://web.mat.bham.ac.uk/D.A.Craven/docs/lectures/finitegroups2010.pdf).
- Companion candidate theorem on Kohls–Kraft Question1, not used as an input to the local equivalence; referenced only for its distinct maximal-beta consequence.
