# Proof audit and source review

[Paper](manuscript.pdf) · [Editable source](manuscript.tex) · [Program](check.py) · [Output](results.txt)

## What is claimed

Theorem 1.1 gives a proof of [Burrell–Cocke–McCulloch, Section 6, Question 1](https://amj.math.stonybrook.edu/pdf-Springer-final/023-0237.pdf#page=14). We count actual subgroups. The cyclic deficit at order $n$ is $\tau(n)-1$. The theorem covers all groups at order eight except $Q_8$ itself. For nonnilpotent groups the improvements over the cyclic minimum are at least one for nilpotent omissions and at least two for all omissions. Proposition 5.3 classifies equality in the first improvement. Proposition 5.4 closes the remaining case for equality in the second.

The [Question 3 preprint at its original commit](https://github.com/blakestone-x/math/tree/086b44fbbb5d13022d1b6c2b9365d13c9a530e3f/Group-Theory/Chermak-Delgado-Prime-Multiplicities-20261231) proves a sum over prime multiplicities. That sum alone falls short of the divisor bound at mixed orders. The new argument uses the local chain proof in a more general setting. It avoids the earlier global summation over primes. Agreement of the two conclusions is therefore only a partial cross-check.

## Proof checks for the divisor bound

1. **Why the weights are needed.** A lift of a generator need not have the same order as its image. Even $C_{p^2}$ over its subgroup of order $p$ shows this. Only factors of the kernel with primes absent from the image are used in the product. Expanding the weights before summing gives $1+b_p+r_p$ at each prime. A naive product of divisor counts would instead give $(1+b_p)(1+r_p)$, too large when both exponents are positive.
2. **Separating lifts.** In Lemma 2.2 the normalizer in the coprime factor equals the centralizer, by the commutator inclusion. Each product determines its two Hall factors. Proposition 2.3 reserves one cyclic lift per cyclic image inside the selected Sylow subgroup. For the extra lifts, passing to $G/R_p$ removes the conjugation while remaining injective on $P_p$. A second lift of the same image is genuinely new. Strictness for a cyclic quotient is obtained by choosing the acting lift among the reserved ones. For a noncyclic quotient the extra unit already comes from the empty subset in the weight expansion.
3. **Choice of the kernel.** All nilpotent maximizers lie in the Fitting subgroup by subnormality. Their join $T$ is nilpotent, characteristic and maximizing. It need not be the entire Fitting subgroup. The treatment of groups without a nilpotent maximizer uses only the strict cyclic subgroup bound.
4. **Ambient versus internal measure.** An omission in a subgroup need not be an ambient omission. For $A\le N_p$ the test is whether $AF$ maximizes in $G$, with $F$ fixed in the other factors. The proof that 1 and a nontrivial $A$ cannot both pass uses the orbit equation in a $p$-group normalized by $C_G(F)$, then double centralization of the maximizing $F$. In the full-order case one must first replace $H$ by $HZ(T)$ before restricting its measure. At noncyclic full coordinates $M_p=Z_p$ already, which makes the desired projection unchanged.
5. **A shared prime.** The two losses at $Q_8$ cannot be ignored. At an index-two extension above $Q_8$ there are at least three new cyclic subgroups. After reserving a lift, at least two remain. In the general overlap case the fixed-coordinate lower bound can be negative, so it is truncated at zero before multiplying by the number of choices for $F$. One coordinate suffices.
6. **Center action.** In Lemma 4.1 the comparison $[Z:M]\mid[G:T]$ follows from $T\le C_G(Z)\le C_G(M)$. The largest prime missing from $|M|$ cannot be supplied by smaller cyclic automorphism groups. At larger primes already present, fixing a prime-order subgroup pointwise restricts the automorphism group of a cyclic prime-power factor to a group at that prime. This argument is used only after all noncyclic factors have full Sylow order.
7. **Quaternion Hall subgroup.** A centralizing odd complement can itself be nonnilpotent. In the direct product case the six subgroups of the quaternion group all contribute when multiplied by nontrivial cyclic subgroups of that complement. In the noncentral case an acting lift gives eight subgroups at weight four. The two cases are treated separately.
8. **Sharpness and rigidity.** Lemma 5.1 excludes a fixed subgroup of index two for a coprime action by inspecting the action on the other coset. A single surplus unit forces the moving factor to be $C_3$ or the Klein four group. The latter has four excluded coordinates at equality, where the base count used only two. When the moving factor is $C_3$, another prime above three would give a second strict lift, and a larger cyclic Sylow 3-subgroup is incompatible with inversion and a cyclic quotient.
9. **The whole group might maximize.** Counting $G$ unconditionally would fail, for instance in $A_5$. In Proposition 5.4, in the full-order case each noncyclic Sylow subgroup outside $T$ forces an excess of at least $\tau(|R_p|)$ beyond the bound $\tau(n)$. With only one unit available there can be just one such prime and $R_p=1$. All counted noncyclic subgroups outside $T$ then lie in the selected Sylow subgroup. A second conjugate would be an additional omission. Normality permits a new application of Lemma 2.2 with that Sylow subgroup as kernel. This is a fresh count, with no addition of overlapping families.

## Adversarial review of Question 3

The original [proof audit](../Chermak-Delgado-Prime-Multiplicities-20261231/audit.md) lists the earlier tests. We found no counterexample or proof gap in the following review.

- **Frattini filtration.** The product description follows from the two-generator index formula, including a separate cyclic case. The action on the first nontrivial layer uses the unique fixed line of a nontrivial unipotent group in dimension two. The induction first establishes centrality of the next layer. Only then can one commute with the first Frattini subgroup one level further down. The new program constructs these subgroups independently by intersecting all maximal subgroups, then compares with the power products and tests both commutator inclusions.
- **The square obstruction.** In characteristic two the commutator survives in the square. Its image in the final power quotient can force the squares of the generators to behave differently under commutation. The base congruences are modulo the third Frattini term, which suffices already at height three. A product with $x^{16}=1$, $y^8=x^8$ and $yxy^{-1}=x^{-1}$ illustrates why orders alone do not force $Q_8$. Both factors and $xy$ have order sixteen. Their central intersections have orders two and eight. The internal maximum hypothesis excludes this configuration.
- **One omission at a step.** The unique omitted subgroup, if present, is normal in the upper term. This allows the minimum-order cyclic choice to permute with the chosen maximizer. Its equal-order partner need not maximize. The intermediate product is a subgroup because an index-$p$ chain through the larger product induces a complete chain in the cyclic factor.
- **Order four.** The argument uses singular vectors in the quotient by the common involution. In dimension three the radical forces a larger center. In the original Sylow setting the centralizers of that center and of the common involution both contain a Sylow subgroup, so equal measures are impossible. In the new fixed-coordinate setting the weaker $b-1$ bound suffices whenever $r>0$.
- **Global count.** The original argument omits the identity at most once. Distinct primes with nontrivial cyclic maximizers would force the identity to maximize, contradicting the prime-power exclusion. For a maximizing quaternion Sylow subgroup, a nontrivial odd action gives four conjugates of one odd prime-power subgroup. Only one is on the chosen chain. The new paper gives a different global count through quotient weights.

## Computation

The previous check was rerun and its output matched the original file byte for byte. The SHA-256 of each output was `df234b430351efd2c772aa997529c8ebefed58f1c3ba7d2a355db722f1838d16`. That check inspected 179,688 generator pairs and 378 chain steps.

The new standard-library program checks group laws including associativity, enumerates subgroups by joining cyclic subgroups using set products, computes centralizers from the multiplication table and tests nilpotence by uniqueness of the Sylow subgroups. Membership in the maximizing lattice is computed from all measures. Each choice of normal nilpotent kernel is tested, including the relative bound, the per-image weights and the simultaneous surplus. Equality is checked against an independent structural test using a normal subgroup of order three and a cyclic Sylow 2-subgroup in a nonnilpotent group of order three times a power of two.

| New test | Count |
| --- | ---: |
| Named tables | 25 |
| Cyclic extension presentations | 1,643 |
| Nonnilpotent tables | 208 |
| Subgroups across all tables | 20,830 |
| Normal nilpotent kernel choices | 14,981 |
| Noncyclic coordinates sharing a prime with the quotient | 1,430 |
| Fixed-coordinate tests | 1,718 |
| Unordered pairs of cyclic factors with noncyclic prime-power subgroup product | 14,749 |
| Frattini layers tested | 2,484 |
| Ordinary chain steps in the Question 3 argument | 204 |
| Tables attaining each nonnilpotent bound | 17 |

For the systematic test the normal forms are $a^i b^j$, with $|a|=m$, quotient order $s$, $bab^{-1}=a^r$ and $b^s=a^u$. The loops cover $m,s\ge2$, $ms\le64$, $1\le r<m$, $0\le u<m$, $r^s\equiv1$ and $(r-1)u\equiv0$ modulo $m$. Repeated isomorphism types are intentional. The tests include an action on $Q_8\times C_9$ by a group of order three, simultaneously cycling the order-four subgroups and acting by the fourth power on $C_9$. This exercises the positive central loss in Lemma 4.1. The direct product $Q_8\times(C_7\rtimes C_3)$ tests an odd nonnilpotent complement. The test collection is not an exhaustive census of finite groups through any stated order.

The new program was run twice with identical output. The paper compiled in two passes without LaTeX warnings or overfull boxes. These checks can expose errors in finite cases. They do not certify a general proof. External refereeing and formal verification remain outstanding.

## Literature and scope

- [Burrell, Cocke and McCulloch](https://doi.org/10.1007/s40598-023-00237-2) give the questions, the prime-order estimate and the small-deficit classification including $S_3$. Lemma 2.9 records the restriction result of An used here.
- [Richards' theorem as restated in Theorem 2.1 of Das et al.](https://arxiv.org/pdf/2604.08040#page=4) gives strict cyclic subgroup minimality. [Jafari and Madadi](https://www.kci.go.kr/kciportal/ci/sereArticleSearch/ciSereArtiView.kci?sereArticleSearchBean.artiId=ART002285003) give the version for orders dividing any fixed divisor. These are inputs to Section 2.
- [Liu and Song](https://doi.org/10.3934/era.2025256) study deficits through six. [Liu, Qu and An](https://arxiv.org/abs/2307.13946) treat a range for prime-power groups. [The paper on few conjugacy classes](https://arxiv.org/abs/2504.14347) studies a different counting function.

The search covered author names, both question numbers, proper divisors, cyclic minimizers, multiplicities, nonnilpotent groups and small deficits. No matching general theorem or equality classification was located. This is a limited literature review without exhaustive MathSciNet or zbMATH coverage. The proposed contribution is the general divisor inequality, the sharp nonnilpotent refinements and their equality classification. The individual examples and the classical counting results do not require a novelty claim.
