# Bipartite degree realizability: strictly expanded polynomial-time region and sharp capacity-admissible split threshold
28 December 2026. Two independent cold internal mathematical/source audits passed. Does not settle unrestricted BDR or entire open intervening region.

## Source
István Miklós, *On the Complexity of Bipartite Degree Realizability*, arXiv:2512.17709v3 (1 December 2026), https://arxiv.org/html/2512.17709v3. Theorem 3.2 and Corollary 3.4, L51–52, L223–228, prove the P region α(1−β)≥β² by every equal-sum split being bigraphic. Remark 3.5, L229–234, proves sharpness of this structural statement using a split whose smaller side size is less than the largest degree on the opposite side. Theorem 4.2 gives conditional NP-completeness in (α+β)²>2α for β<1/2, conditional on general simple BDR NP-complete. Section 5 explicitly asks closing remaining gap:
 (√(α(α+4))−α)/2 < β ≤ √(2α)−α.
We exploit an extra necessary condition: each degree fits into opposite side's size. This can be checked together with equality of sums by polynomial cardinality-constrained subset sum. This strictly enlarges polynomial region. Gale–Ryser, the author's affine-chord estimates and least-balanced extremizers, cardinality-constrained subset sum are all prior mechanisms. Main improvement from imposing individual two-sided caps in the author's extremal inequality, including asymmetric sizes below global max. No priority claim outside checked scope.

Direct conventional searches exact ID, Miklós/bipartite degree realization/cardinality/equal-sum/threshold, current journal/conference and GitHub indexed search produced source and Bar-Noy–Böhnlein–Peleg–Rawitz predecessors but no exact stronger region result. WRS live 13,646 works: exact2512.17709=0, bigraphic0, Miklós3 unrelated, bipartite degree realization7 unrelated, Gale Ryser3 unrelated. Diderot live330 submissions: exact ID, Miklós, bigraphic, Gale Ryser zero, bipartite degree gives unrelated independent transversals. Exact live default-branch repository search for 2512.17709 returned no results before publication. No absolute novelty certificate.

## 1. Exact finite theorem
Let D be a list of n nonnegative integers with minimum a and maximum b. Call a split D=A⊔B size-admissible if sums equal M and every entry of A is at most |B|, every entry of B is at most |A|. These are necessary for a simple bipartite realization. Include empty sides when all zero.

**Theorem.** If
                         b² ≤ a(n−a),                     (1)
then every size-admissible equal-sum split of D is bigraphic. Consequently deciding BDR is polynomial-time for these lists, regardless of graphicality promise.

In particular for 0<α≤β≤1 and β²≤α(1−α) with α≤1/2, this applies to all D with degrees between αn and βn. Indeed actual a≥αn, actual b≤βn≤n/2; then a(n−a) is increasing on [0,n/2]. If α>1/2 the problem is trivial negative for nonempty lists, as in source. At α=0, β=0 trivial all-zero. Thus the new nontrivial upper curve is β≤√(α(1−α)), strictly above source curve whenever 0<α<1/2. For example α=1/4, β=0.42 lies in the new region and outside old α(1−β)≥β². It is below conditional-hardness curve (α+β)²=2α, with equality only on degenerate α=β or other boundary as relevant. This is a strict partial closure of §5, not full closure.

Proof. All-zero case trivial; if a=b>0, equality of sums forces equal sizes, and size-admissibility entails regular bipartite realization (or directly Gale–Ryser). Otherwise a<b. Let s=|A|≤t=|B|, s+t=n, after possibly switching labels. Since positive a, nonempty both, s,t≥a. Condition (1) entails b≤n/2≤t, so all A entries lie in [a,b]; B entries lie in [a,c], c=min(b,s). If s=a, c=a and every B entry equals a=s; equality of sums forces all A entries t (and then b=t). Thus complete bipartite and done. More generally c=a means s=a except already treated a=b; same conclusion.

Gale–Ryser says for each k∈{0,...,s},
 L(k)=sum of k largest entries of A ≤ R(k)=sum_{d∈B} min(k,d).
If k≤a then R=kt≥L since A entries≤t. If k≥c then R=M≥L. For a<k<c, by the usual pointwise chord bound on concave min(k,d),
 L≤min(kb,M−(s−k)a),
 R≥ a t (c−k)/(c−a) + M (k−a)/(c−a).
Consider the resulting lower bound f(M) on R−L as a function of M on the real line. The slope of the second expression minus the minimum of two affine functions is negative before their intersection M*=kb+(s−k)a, positive after. Thus regardless of whether M* is feasible, f(M)≥f(M*). Direct substitution yields
 f(M*)=[a t(c−k)+a(s−k)(k−a)−kb(c−k)]/(c−a).          (2)

Case s≤b, c=s. Factor (2) as
 (s−k)/(s−a) [a(t−a)−k(b−a)]
 ≥ (s−k)/(s−a) [a(n−a)−sb] ≥0,
 since k≤s, s≤b and (1).

Case b≤s≤n/2, c=b. For fixed k, (2) is affine in s because t=n−s, so it suffices check endpoints s=b and s=n/2 (even if n odd, this is an affine inequality for real s). At s=b the preceding expression already gives ≥0. At s=n/2 define τ=(k−a)/(b−a). Then (2) simplifies to
 a(n/2−b)−τ(1−τ)(b−a)²
 ≥ [2an−(a+b)²]/4
 ≥0,
 because 2an≥2(a²+b²)≥(a+b)² by (1). All inequalities verified. Gale–Ryser proves theorem.

Algorithm: iterate side size s=0,...,floor(n/2), t=n−s. Force any d>s to A (it cannot be on B), forbid d>t from A (and since t≥s, reject d>t altogether). Use standard exact subset-sum DP with state (number assigned to A,total degree assigned to A), including only legal side assignments, test terminal (s,S/2) where S=sum D is even. State size O(n S)=O(n³), per input vertex O(n S), for all s O(n³S)=O(n^5) as S≤n². Can retain parents and reconstruct split; Gale–Ryser construction explicit polynomial. If no size passes, impossible for any input; if any passes under (1), guaranteed realization. Zero degrees and odd S naturally treated. Outside (1), the inequalities (2) with actual fixed s and actual M remain checkable certificates, but no general decision claim.

## 2. Sharpness of structural theorem after capacity check
For fixed real 0<α<β≤1/2 with β²>α(1−α), there exist for all sufficiently large n graphic lists in [αn,βn] having a size-admissible equal-sum split which is not bigraphic. Thus the new boundary is sharp for the universal statement underlying this stronger DP, even among graphic sequences. It is not asserted to be a sharp complexity threshold.

Choose a rate a0 strictly between α and r=(1−√(1−4β²))/2 and sufficiently close to r that (a0+β)²<4a0; this is possible because α<r≤β and at r the difference 4r−(r+β)²=r(3−2β)>0. Then β²>a0(1−a0). Take a=ceil(a0 n), b=floor(β n), s=b, t=n−b. Choose κ<β sufficiently close to β such that
 a0(1−β−a0)−κ(β−a0)<0,
 and a0(1−β)<κβ+(β−κ)a0<β(1−β).
At κ=β left bracket equals a0(1−a0)−β²<0, and lower sum inequality strict by that same inequality and a0≤β; upper bound at κ=β is strict if β<1/2 and can be achieved just below β when β=1/2. Also choose κ>a0. Set k=floor(κ n), A with k entries b and s−k entries a; total M=kb+(s−k)a. Then for large n, a t≤M≤b t. Choose B with t entries a or b except at most one intermediate integer realizing same sum (greedy replace a entries by b plus remainder). Both capacities hold: B degrees≤b=s, A degrees≤b≤t. Total degree sum 2M even.

At k, L=kb exactly. Upper compare R to the affine chord of min(k,d), equal for all endpoint degrees in B, discrepancy at the one exceptional entry at most b. Formula (2) at M* (here c=s=b) says chord value minus L equals
 (b−k)/(b−a) [a(t−a)−k(b−a)] = −Θ(n²)
by strict coefficient choices. Hence R−L≤−Θ(n²)+b<0. Split not bigraphic.

To verify D itself graphic, apply Erdős–Gallai. For any j, L_j=sum j largest degrees≤jb. If j≤a, right side j(j−1)+(n−j)j=j(n−1)≥jb. If j≥b+1, right side≥j(j−1)≥jb. For a<j≤b, right side minus jb ≥ j(j−1)+(n−j)a−jb = j²−(a+b+1)j+na ≥ na−(a+b+1)²/4>0 for all large n because (a0+β)²<4a0. Sum even, so Erdős–Gallai assures graphical. This establishes exact structural obstruction with capacity already enforced; unlike source Remark3.5, no oversized individual degrees. For β>1/2 and α<1/2, one can use β'=1/2≤β and choose a0 similarly, if desired; no meaningful all-high α≥1/2 dependence here.

## 3. Quantifier and prior discipline
The strict region gain uses a necessary condition readily encoded in a DP and a different sharp extremizer. Previous source result concerns *all* equal-sum splits and remains correct and sharp; this is a stronger decision algorithm with extra feasibility test, not correction. Counterexamples to universal size-admissible split sufficiency need not be forcibly nonbipartite, and do not show NP-hardness. Remaining gap β>√(α(1−α)) to β≤√(2α)−α at fixed α<1/2 remains unresolved by this argument. No promise of exact polynomial-time all BD degree sequences, no general NP-hardness. No external contact or edits.
