# Sharp solvability threshold and Fitting-index bound from the Chermak–Delgado deficit

## Sources and exact scope

G. Fasolă and M. Tărnăuceanu, *Finite groups with large Chermak–Delgado lattices*, Bull. Aust. Math. Soc. 107 (2023), 451–455, DOI10.1017/S0004972722000806, arXiv:2209.00705v1, p.3, ask for all finite groups with exactly k≥3 subgroups outside their Chermak–Delgado lattice. D. Burrell, W. Cocke, R. McCulloch, *On groups with few subgroups not in the Chermak–Delgado lattice*, Arnold Math. J. 9 (2023), arXiv:2211.14910v1, §6 p.14, refine this into five explicit questions. Their Question 4 asks for the largest m such that δ_CD(G)<m forces G solvable. We answer m=57, with unique nonsolvable extremizer A5, by a short deduction from Das–Mandal's later exact subgroup-count theorem. Their Question 2 (upper bound in the total number of prime factors of |G| counted with multiplicity) also has a simple negative answer. The new structural statements below control the nonsolvable composition factors and the Fitting index in terms of δ. This paper does not give the full k-family classification or answer Q1/Q3/Q5.

For a finite group G put m_G(H)=|H||C_G(H)|, m*(G)=max_(H≤G)m_G(H), CD(G)={H:m_G(H)=m*}, δ(G)=|L(G)\CD(G)|. The omitted subgroups are conjugation-invariant.

We use the established subnormality theorem: every member of CD(G) is subnormal in G (B. Brewster and E. Wilcox, *Some groups with computable Chermak–Delgado lattices*, Bull. Aust. Math. Soc.86(1) (2012),29–40; W. Cocke *Subnormality and the Chermak–Delgado lattice*, J. Algebra Appl. 19(08) (2020), 2050141; the latter §2 directly states it and gives Foguel 1997 alternative via conjugate-permutability). We also use standard subnormality under passage to an intermediate group containing the subgroup and under quotient maps: intersect the chain of normal inclusions with the intermediate group, respectively take the images of all normal inclusions. A proper nontrivial subgroup of a nonabelian simple group cannot be subnormal, since deleting repetitions in a subnormal chain leads to a proper nontrivial normal subgroup of the simple group.

## 1. Every nonsolvable composition factor contributes its subgroup deficit

For any finite G and any section H/N within G, where N normal in H and S=H/N is nonabelian simple, write l(S)=|L(S)|. We claim

    δ(G) ≥ l(S)−2.                                                (1)

Indeed for every 1<J<S let K be its full preimage in H. If K∈CD(G), then K is subnormal G, hence subnormal H (intersect its chain with H). Passing to the quotient N implies J subnormal S, impossible. Consequently the l(S)−2 distinct strict intermediate subgroups N<K<H all lie outside CD(G).

Take a composition series 1=G_0 normal-in G_1 normal-in ... normal-in G_t=G, all inclusions strict. For each nonabelian simple factor S_i=G_i/G_(i−1), the witnesses in (1) lie strictly between G_(i−1) and G_i. These sets are pairwise disjoint, because for i<j every member from interval i is strictly contained in G_i≤G_(j−1), while any member from interval j strictly contains G_(j−1). Thus

    δ(G) ≥ Σ_(i: S_i nonabelian) [l(S_i)−2].                        (2)

Angsuman Das and Arnab Mandal, *Solvability of a group based on its number of subgroups*, Commun. Algebra 54(4) (2026),1476–1491, DOI10.1080/00927872.2025.2557374, arXiv:2403.01262v1 actual Theorems2.1–2.2 p.4, prove that a nonsolvable finite group has at least 59 subgroups, and that A5 is the unique nonsolvable group with exactly 59. We use those exact numerical results as antecedents, not as new claims. In particular each summand in (2) is at least 57, equality only for S_i≅A5. Therefore

    δ(G) ≥ 57 t_ns(G),                                            (3)

where t_ns(G) is the number of nonabelian composition factors with multiplicity. A finite group is solvable iff no such factors exist.

## 2. Exact solvability threshold and its unique extremizer

Theorem. Every finite G with δ(G)<57 is solvable. The only nonsolvable group having δ(G)=57 is A5, so the largest integer m in Burrell–Cocke–McCulloch Question4 is exactly 57.

Proof. The lower bound is (3). For G=A5, no nontrivial proper subgroup can be in CD by subnormality. Both 1 and G have measure |G|, since G is centerless. The maximum is attained somewhere; it cannot be attained at any nontrivial proper subgroup, so m*=|G| and CD(A5)={1,A5}. Its total subgroup count is 59 by Das–Mandal, hence δ(A5)=57.

Conversely suppose δ(G)=57 and G is nonsolvable. Choose any nonabelian simple composition section H/N in G. By (1) and Das–Mandal, its subgroup count is exactly 59 and H/N≅A5. Every one of the 57 omitted subgroups must be one of the strict lifts N<K<H (there are exactly 57 of these). In particular 1∈CD(G), hence m*(G)=|G|. For any prime p dividing |G| and any Sylow p-subgroup P of G, |P|=p^a, C_G(P) contains Z(P), whose order is divisible by p. Thus p^(a+1) divides m_G(P) but not |G|. It follows that every nontrivial Sylow p-subgroup is omitted, and hence belongs to the strict lift interval N<K<H.

Since H/N≅A5, at least primes 2 and 3 divide |G|. If N≠1, its containment in every Sylow subgroup (among the lifts) implies N is simultaneously a 2-group and a 3-group, contradiction. Thus N=1. All Sylow subgroups of G are also contained in H. Their orders show that H has the complete prime-power factors of |G| and therefore |G| divides |H|. Since H≤G, equality holds, giving G=H≅A5. QED.

## 3. A faithful permutation quotient modulo a nilpotent kernel

Theorem. For every finite group G with δ(G)=k, there is a normal nilpotent subgroup U of index dividing k!, with G/U isomorphic to a subgroup of the symmetric group S_k. In particular

    [G:F(G)] divides k!,                                         (4)

where F(G) is the Fitting subgroup, and G/F(G) is a quotient of a subgroup of S_k.

Proof. Let G act by conjugation on the k omitted subgroups, and let U be the kernel. It is normal, with G/U embedded in S_k. We claim U is nilpotent. Let P be any nontrivial Sylow p-subgroup of U. A Sylow subgroup which is subnormal is normal: induct along the subnormal chain, using that it is the unique Sylow of the first group in which it is normal, therefore characteristic there, and hence normal at the next step. If P were not normal in U, it could not be subnormal in U and so could not be in CD(G) (subnormality in G would restrict to U). Thus P would be one of the omitted subgroups fixed by every u∈U; that precisely means P normal in U, contradiction. All Sylows of U are normal, so U is their direct product and nilpotent. Since U normal in G and nilpotent, U≤F(G). The quotient G/F(G) is a quotient of G/U and its order divides |G/U|, which divides k!. The proof includes k=0 with S_0 trivial. QED.

Large prime consequence. If p>k divides |G|, then its full Sylow p-subgroup P is contained in U since p∤k!, and is the unique Sylow p-subgroup of the normal nilpotent U, hence normal in G. More strongly P is a direct factor in G: by Schur–Zassenhaus write G=P⋊V for a p'-complement V. For any cyclic H≤V, the H-conjugate orbit under P either is trivial or has size ≥p>k. If nontrivial, all its conjugates must be in CD(G), because a conjugacy orbit consists wholly of CD or of omitted elements and there are at most k omitted. Any pair H,H^x (x∈P) of distinct conjugates in CD has product a subgroup (the CD lattice permutability property; Burrell–Cocke–McCulloch §1). This product has p'-order because |HH^x|=|H||H^x|/|H∩H^x|. Its quotient image in G/P, however, equals the common image of H and H^x, of order |H|. A p'-subgroup maps injectively to G/P, so |HH^x|=|H| and H^x=H, contradiction. Therefore every cyclic H≤V is normalized by P. For x∈P, h∈H, h^x∈H and h^xP=hP; injectivity on H gives h^x=h. Hence P and V commute and G=P×V.

Moreover P is cyclic: if it were noncyclic, because p>k with k≥1 and noncyclic Sylow implies p=2 exception possible only k=1, first note Burrell–Cocke–McCulloch Lemma2.7 proves δ(G)≥ number of subgroups of prime order. For odd p, a noncyclic p-group has at least p+1 subgroups of order p by the standard unique-prime-subgroup theorem and the congruence 1 mod p. This would contradict δ=k. For p=2>k≥1, k=1, source Fasolă–Tărnăuceanu Theorem1.1(a) gives G=C_q or Q8. Thus the only noncyclic large-prime Sylow exception is G=Q8 and k=1. For all other large-prime factors P=C_(p^a). Since |P|,|V| coprime, every subgroup of P×V is a product, and CD product holds (Brewster–Wilcox Theorem2.9). Consequently

    δ(C_(p^a)×V)=(a+1)|L(V)|−|CD(V)|=a |L(V)|+δ(V),

so a≤k. Repeated splitting removes all p>k factors (or directly apply the argument to each such p in G), yielding a factorization into a bounded-exponent cyclic Hall subgroup on primes >k and a complementary subgroup whose prime divisors are ≤k, except for Q8 at k=1. This is not a bound on exponents at the small primes, nor a complete classification for arbitrary k.

## 4. The source's Question 2 has a negative answer

For a finite abelian group G, C_G(H)=G for every H, so CD(G)={G}. Set G=C_p×C_p with p prime. Its proper subgroups are the trivial subgroup and the p+1 lines of the two-dimensional vector space over F_p. Thus δ(G)=p+2, unbounded as p grows, although the total number of prime factors of |G| counted with multiplicity is always two. This directly answers Question 2 negatively. It is included as an elementary observation rather than a separate research claim.

## Prior gate and limitations

Actual source Q4 and Q2 in Burrell–Cocke–McCulloch arXiv2211.14910v1 p.14; journal p.123. Follow-up 2025 electronic research archive paper (ERA33(9),5769–5775) determines k≤6 and proves weaker solvability δ<13 (Lemma3.1). The 2026 finite-p-group p²+p-deficit classification and the later conjugacy-class-count version concern different scopes. Das–Mandal 2403.01262v1 Thm2.1–2.2 directly state the older total-subgroup numerical threshold, and Das–Dey–Galindo–Sharma 2604.08040v2 normalized subgroup counts are related but distinct. Exact historical/current source/author and broad terms ("Chermak Delgado" "57" solvable, Fitting index/factorial, Q4) found no matching deficit threshold or Fitting-index argument. Own repository exact source IDs 2209.00705 and 2211.14910 zero; raw WRS/AIRR all-version source IDs, authors and Chermak-Delgado terms zero. WRS-P002115 uses Das–Mandal source 2403.01262 §6 for the nine-count Lagrangian assertion, unrelated to Thms2.1/2.2. Explicit antecedents credited. We do not claim new subgroup-count theorem or independent solution of all original classification questions.
