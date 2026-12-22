# Exact outgoing signed domination order for spiders with at least three distinct arm lengths

This is an extension of [the complete spider-versus-path classification](../signed-spider-classification-4428/theorem.md) and uses the same finite Gram realization lemma and near-orthogonal PSD spectral family. Source and target may have different total edge counts. For any spider S write n_i its multiplicity at positive length ℓ_i. The signed relation is BCNS §8 cross-power comparison on all bounded symmetric real kernels.

**Theorem.** Suppose source spider S has at least three distinct positive arm lengths. Then S signed-dominates a spider Q if and only if S,Q have proportional multiplicity vectors, and on writing n(S)=k d,n(Q)=l d with d their common primitive nonnegative integer vector (gcd of positive entries 1), either k=l or k is even and k≥l. In particular every collection of nonisomorphic same-edge-count spiders each having at least three distinct lengths is an antichain for signed relation. This is NOT an antichain claim for nonnegative graphon relation.

Proof. Use union of all source and target distinct lengths, say ℓ_1,…,ℓ_d (reuse d here as dimension, primitive multiplicity vector will be denoted d⃗). Let near-orthogonal family T₀, e₀, normalized vectors v_i= T₀^{ℓ_i}e₀ / ||T₀^{ℓ_i}e₀|| be as in the main note: positive semidefinite T₀ with eigenvalues R^{ℓ_j} and e₀ spectral weights proportional R^{−ℓ_j²}, ℓ_0=0. Gram entries c_ij>0 for distinct i,j approach zero, means g_i=⟨e₀,v_i⟩>0 approach zero, and vectors e₀,v_i have full rank for large R. The following additional realization permits one or two distinguished coordinates where ALL the v_i are nonzero.

## Gram freedom with distinguished coordinates

Choose large R so for every i, Σ_{j≠i}c_ij<1/4 and Σ_i g_i²<1/16. Pick any one or two arbitrary vectors (x_{it})_{i=1}^d, t=1,…,h, h∈{1,2}, with all entries nonzero and tiny in absolute value. Specifically require |Σ_t x_it x_jt|<c_ij/2 for every i≠j, Σ_t x_it²<1/4; this is ensured by a fixed small box around zero and admits arbitrary ratios and signs of nonzero entries.

Prescribe v'_i coordinate x_it at each distinguished t. Give remaining components via pair coordinates {i,j}, both vectors assigned √(c_ij−Σ_t x_it x_jt)>0, and private coordinate i assigned
a_i=√(1−Σ_t x_it²−Σ_{j≠i}(c_ij−Σ_t x_it x_jt))>0.
Indeed radicand≥1−1/4−(3/2)(1/4)=3/8. Then exact Gram, and outside distinguished coordinates at most two v'_i are ever nonzero.

Give e' any sufficiently small positive coordinates u_t at distinguished points, and all pair coords a common sufficiently small η>0. For private coord i choose (g_i−Σ_t u_t x_it−ηΣ_{j≠i}√(c_ij−Σ_t x_it x_jt))/a_i. For u_t,η sufficiently tiny these are all positive; squared norm outside an extra unused coordinate is <1, by Σ_i g_i²<1/16 and a_i²≥3/8 at u_t=η=0. Thus assign positive extra coordinate completing norm1. This freedom holds uniformly over a sufficiently small closed box of x's and arbitrarily small u_t with any fixed positive ratios. Apply exact finite Gram realization with atom weights e'^2; f_i function at distinguished coordinate t is b_i x_it/u_t where b_i=||T₀^{ℓ_i}e₀||>0. All other atoms support at most two distinct f_i. Crucially the b_i are fixed when varying x,u.

## Exclude targets of arity at most two

Since source has at least three distinct lengths, the original pair/private/extra construction with no distinguished coordinates yields t(S)=0. All v'_i nonnegative there. If Q has one distinct length its product density positive on its private coordinate. If it has two distinct lengths its density positive on their pair coordinate. Thus t(Q)>0 and domination fails.

## Nonproportional multiplicities when both arities at least three

Write p_i and q_i for source and target multiplicities, allowing zeros. Let E_P=Σℓ_i p_i, E_Q=Σℓ_i q_i. Choose one distinguished coordinate, all x_i positive and e'_*=u>0 fixed tiny. Both densities receive contributions only there, because each has at least three distinct lengths. Thus
D_P=u²∏_i (b_i x_i/u)^{p_i}, D_Q=u²∏_i(b_i x_i/u)^{q_i},
both positive, and ratio of cross-powers
D_P^{E_Q}/D_Q^{E_P}=u^{2(E_Q−E_P)}∏_i (b_i x_i/u)^{p_i E_Q−q_i E_P}.
If multiplicities not proportional, exponents not all zero, and their weighted sum by ℓ_i is zero, so at least one strictly positive. Hold all other x_i and u fixed in the allowed box, send that coordinate x_i→0 through positive values. Ratio→0. Thus comparison fails even for a PSD family. This covers different support sets as well.

## Proportional multiplicities

Write primitive d⃗=(d_i) with positive entries gcd1, and p=k d⃗, q=l d⃗, common edge base L=Σℓ_i d_i and arm count w₀=Σd_i≥3. For any symmetric real kernel, let Z=∏_i f_i^{d_i} be a real-valued function. Then D_P=∫Z^k, D_Q=∫Z^l, E_P=kL,E_Q=lL. If k=l comparison trivial. If k is even and k≥l, D_P=∫|Z|^k≥|∫Z^l|^{k/l} by standard L^p monotonicity. Since kL even, this gives cross-power comparison including negative D_Q.

If k<l, one distinguished atom with all x_i positive as above gives ratio u^{2(E_Q−E_P)}<1 exactly (multiplicity exponent contributions cancel), so fails for all parities.

It remains k odd, k>l. Construct two distinguished atoms. Choose all x_i1 positive tiny, all x_i2 positive tiny except at one i having d_i odd, where sign is negative (such i exists by primitive gcd1). Let P₁=∏(b_i x_i1)^{d_i}>0 and P₂=|∏(b_i x_i2)^{d_i}|>0, choose P₂/P₁≠1 (arbitrary tiny coefficients allow this). Then Z on the distinguished atoms is respectively P₁/u₁^{w₀} and −P₂/u₂^{w₀}, elsewhere zero. Set
u₂/u₁=(P₂/P₁)^{k/(k w₀−2)}
with u₁ arbitrarily tiny, so Gram freedom applies. Since k odd, the kth signed moment vanishes by exact equality P₁^k u₁^{2−kw₀}=P₂^k u₂^{2−kw₀}. But magnitude ratio of on-atom Z values equals (P₂/P₁)^{−2/(kw₀−2)}≠1. Therefore lth moment never vanishes when l≠k: if l even positive directly; if l odd, equality of both kth and lth magnitudes would force equal absolute values. If exponent kL is odd and l odd, choose signs assigning the negative product to the other atom when needed to flip ∫Z^l (same cancellation). Thus (∫Z^l)^{kL}>0 while (∫Z^k)^{lL}=0. Comparison fails. This completes every case.

Every counterexample uses a finite positive semidefinite real kernel, scaled if desired to |U|≤1. This strictly extends source-spider vs path classification; incoming relations from spiders with at most two distinct lengths to larger support are not covered. Prior BCNS §8 question and signed graphon literature credited per main note. Novelty pending stronger search and independent audit.
