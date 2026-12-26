# Exact minimum essential tropical sample sizes for finite projective and affine geometries

Short companion to Lin–Yoshida inverse prescribed-median program, 26 December 2026. Parent minimum sample theorem (exact9731B SHA1b7e2888d1c6ae02e676089cf908e247aca3553bb0568d202eb4d71906f24428) establishes the criterion below for finite loopless matroid rank≥3. This gives closed values for all finite projective geometries, complementing the parent's uniform matroid value. A brief affine geometry corollary is included. Same research program, not a separate conjecture resolution. Source Lin–Yoshida arXiv:1604.04674v3 https://arxiv.org/pdf/1604.04674, Prop10 and its preceding question u(n) in the ambient torus, with original inverse existence Conj23 treated in parent. The finite-vector-space covering classification used here is prior, specifically M. Aliabadi, arXiv:2610.07051v2 https://arxiv.org/abs/2610.07051 (October 2026), whose abstract gives exact maximum union size and equality by a common codimension-two pencil. It credits classical covering number q+1 to Jamison, Khare and Clark. We give elementary counting for self-containment, no new claim about this finite geometry covering theorem. Focused conventional tropical/projective geometry inverse median search returned no matching minimum essential size formula; priority provisional.

## Theorem

Let q≥2 be a prime power and r≥3. For the rank-r projective geometry matroid PG(r−1,q) (ground set one-dimensional subspaces of F_q^r), the exact minimum essential unweighted sample size of distinct matroid ultrametric classes with unique ambient constant-class tropical median is q+2. For the rank-r affine geometry matroid AG(r−1,q) on the points of F_q^(r−1), it is max(3,q). All realizing sample sites can be arbitrarily close to the target and have global objective error bound at least the tropical distance to that target.

At nonconstant targets the parent's theorem gives exactly 3 throughout both families.

## Proof

Normalize constant target to zero. The parent theorem proves that the minimum is exactly the least cardinality m of a multiset of nonempty proper flats P_1,...,P_m such that for every nontrivial subset S⊊E,

(1) # {i:P_i∩S≠∅} > # {i:E\S⊆P_i}.

Every feasible sequence gives data v_i=−epsilon_i 1_{P_i}, where epsilon_i>0 distinct arbitrarily small, and unique ambient median zero with objective excess at least d_tr(x,0). Essentiality follows because zero is excluded from these distinct sites. In particular any feasible family covers E, from singleton S, and has empty intersection: otherwise take e lying in all P_i and S=E\{e}; the right hand side equals m and the left is at most m. These are necessary, not sufficient in arbitrary families.

A useful sufficient condition: any family of m≥3 distinct pairwise incomparable nonempty proper flats covering E and with empty total intersection satisfies (1). For T=E\S (nonempty proper), the left count in (1) equals m−# {i:P_i⊆T}; the right equals # {i:T⊆P_i}. The sum of the latter two counts is m−I(T)+J(T), where I(T) counts flats incomparable with T and J(T) counts flats equal to T. Thus strict (1) equivalent to I(T)>J(T). If T equals a family member, J=1 and I=m−1≥2. Otherwise if I=0 then all flats comparable to T. They must all be contained in T or all contain T, since a mix would give comparability P_i⊂T⊂P_j of distinct family members. The first option contradicts coverage, the second empty intersection. Hence I≥1, J=0. This proves the sufficient condition. We do not claim that antichain condition necessary.

### Projective lower bound

Flats of PG(r−1,q) correspond to linear subspaces W of V=F_q^r, with empty flat corresponding to {0} and E to V; union and intersection coverage of projective points is equivalent to covering all nonzero vectors, and empty intersection of projective flats means intersection of their linear subspaces equals {0}.

Suppose m proper nonzero linear subspaces W_i cover V. Extend each to a hyperplane H_i, arbitrarily. Even with repetitions allowed,

|union H_i| ≤ q^(r−1)+(m−1)(q^(r−1)−q^(r−2))
= q^(r−2)[1+m(q−1)],

because H_1 has q^(r−1) elements, and for any other distinct hyperplane H_i the size of H_i\H_1 is q^(r−1)−q^(r−2); repeated H_1 adds zero. Coverage of V of size q^r implies m≥q+1.

When m=q+1 all inequalities must be equalities. Thus H_i distinct, and H_i\H_1 for i≥2 pairwise disjoint. For any distinct i,j≥2 we have H_i∩H_j ⊆ H_1. Since H_i∩H_j has dimension r−2, equal to that of H_i∩H_1 and H_j∩H_1, all these intersections are equal to a common codimension-two W. Hence all q+1 H_i are exactly the pencil of hyperplanes containing W (in the quotient V/W of dimension2 they correspond to its q+1 projective lines). This is the standard extremal cover classification also in the credited Aliabadi work.

Return to the original subspaces W_i⊆H_i. Every vector in H_i\W belongs to no other H_j, therefore coverage by W_i forces it into W_i. But H_i\W spans H_i: choose u∈H_i\W, then for any w∈W both u and u+w lie in H_i\W, so their difference w is in the span. Thus W_i=H_i for all i. Their intersection is W of dimension r−2≥1. Accordingly their projective flats have nonempty total intersection, incompatible with necessary (1). This excludes all multisets of q+1 or fewer, proving m≥q+2. In particular the argument does not assume in advance that the candidate flats are hyperplanes.

### Projective upper bound

Fix any codimension-two subspace W⊂V. Let H_1,...,H_{q+1} be its entire pencil of hyperplanes, all distinct. Choose a complementary 2-dimensional linear subspace L with V=W⊕L. Since r≥3, L is a nonzero proper subspace. The q+2 subspaces H_1,...,H_{q+1},L cover V (pencil alone does), have total intersection W∩L={0}, and form an antichain. The H_i are distinct hyperplanes, so pairwise incomparable. No H_i contains L, because L maps onto all of V/W whereas H_i maps to a one-dimensional subspace. For r>3, dim H_i=r−1>2=dim L, so H_i is not contained in L; for r=3, same dimensions but distinct because L not contained H_i. Therefore their corresponding projective flats are distinct, pairwise incomparable, cover E and have empty total intersection. The sufficient criterion with m=q+2≥4 applies. The parent's lowered-flat construction provides actual sites and global bound; q+2 is exact.

### Affine geometry corollary

In AG(r−1,q), nonempty flats are affine subspaces. Each proper flat has size at most q^(r−2), while |E|=q^(r−1). Hence necessary coverage gives m≥q, and any essential unique sample has m≥3 as proved in parent. For q≥3 the q parallel affine hyperplanes of any fixed direction partition E into q nonempty proper flats. For q=2, split one of the two parallel affine hyperplanes into two parallel affine codimension-one subspaces within that hyperplane (dimension r−3≥0); keeping the other yields a partition into three nonempty proper flats. Each partition is an antichain with empty total intersection and covers E, so sufficient criterion gives exact m=max(3,q). This affine result is a direct corollary, not a separate discovery.

## Scope

Finite PG and AG geometries, all prime powers q and r≥3, exact unweighted minimum essential sample count at constant target (the whole ambient tropical median is unique, not merely constrained uniqueness). Parent deals with rank1/2 obstructions, all nonconstant targets, and uniform constant cases; general matroids still characterized by the multiset invariant rather than closed formula. Finite subspace-cover equality is credited prior, no claimed discovery of blocking number. No accepted priority or separate conjecture count.