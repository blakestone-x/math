# Edge-local copula correction for vector padding in the nonlinear Katz–Tao graph problem

December 17, 2026. This extends the heterogeneous vector-padding inequality [3599](https://github.com/blakestone-x/math/blob/dbacda06805678750ba907f4578e74926f0e879c/Katz-Tao/heterogeneous-vector-copula-padding-3599/theorem.md) without requiring any independence between original vertex and anchor vectors. Its sufficient conditions are directly quantitative. It does not resolve unrestricted nonlinear K8.

## Exact ledger and quantitative penalty

All variables have finite rational support. Use logarithms base 2. Let the graph have n vertices, with core rows X, X+Y_i, X+Y_i+Y_j (one such pair row for edge e={i,j}), of weights 1, 1, c_e, respectively. Assume 0≤c_e≤1, Σ c_e=3n, and Σ_{e:e∩T≠∅}c_e≥3|T| for each vertex set T. Put W_e=X+D_e. The four satellite rows of edge e are W_e+Z_{e,F} with Z_{e,F}=Σ_{i∈F}Y_i for each F⊆e, each weighted one. Define C to be weighted core entropy minus [4H(Y)+H(X|Y)], G to be total weighted row entropy minus [4H(Y,D)+H(X|Y,D)], S=I(X;W), J=I(X;D), and R=I(W;Y|X)+3I(D;Y). For a vector A, put TC(A)=Σ_e H(A_e)−H(A). The core lower bound C≥0 from the weighted entropy ordering lemma (see the graph extension of [3575](https://github.com/blakestone-x/math/blob/9e91b9527366da7d59335f1431431b9cccfae720/Katz-Tao/k8-nonlinear-conditional-correlation-ledgers-3575/theorem.md)) is not needed for the identity, but identifies the fixed-weight setup.

Choose three fresh pad vectors P_r independent of (X,Y,D), with arbitrary couplings across edges: the e-coordinate marginals are respectively the laws of Y_i, Y_j and Y_i+Y_j, using any ordering of i,j for the two singletons on each edge. The vectors need not be mutually independent. For each of the three matched rows j=(e,F≠∅), let P_j^* be the original joint law of (W_e,Z_{e,F}), Q_j^* the product of its two marginals, and let p_j,q_j be their pushforwards by addition. Write Δ_j=H(p_j)−H(q_j), δ_r=H(P_r−X·1)−H(P_r), and for each r set U_r=P_r−X·1, T_r=W+U_r. Then the following is an exact identity, with F_r≥0:
```
 G=C+TC(W)+R−2S+Σ_r[TC(W+P_r)−δ_r+F_r]+Σ_j Δ_j,
 F_r=I(P_r;T_r)+I(X;W+P_r)+I(W;U_r)+I(X;W,U_r|T_r).
```
In particular, arbitrary correlations of X, W and Y are allowed. If each W_e is independent of each of the three scalar sums Z_{e,F}, the signed row penalty vanishes, without requiring any joint independence. Even that scalar independence can be relaxed. Set ℓ_j(w,z)=−log₂ q_j(w+z) on the product of the two marginal supports, and define
```
 ω_j=inf_{a,b} [max_{w,z}(ℓ_j(w,z)−a(w)−b(z))−min_{w,z}(ℓ_j(w,z)−a(w)−b(z))].
```
All entries are finite there because every pair in these Cartesian supports has positive product mass. Let d_j be joint total variation between P_j^*,Q_j^*, t_j be their sum-law total variation, and M_j the size of the sum support of q_j. A valid nonnegative penalty for replacing Δ_j by a lower bound is
```
 E_j=min{D(p_j||q_j)+ω_j d_j, h₂(t_j)+t_j log₂(M_j−1)}
```
with zero penalty for M_j=1; h₂ is the binary entropy. One may upper bound D(p_j||q_j) by I(W_e;Z_{e,F}) and d_j by sqrt[(ln 2) I(W_e;Z_{e,F})/2]. Equivalently one may keep the exact signed defect; sum-law equality alone makes Δ_j=0 even for dependent input pairs.

**Proof.** From the definitions,
```
 G=C+Σ_sat H(row)−4H(D|Y)+I(X;D|Y)
  =C+Σ_sat H(row)−4H(W)+4S−3J+R.
```
Indeed H(W|X)=H(D|X) by translation, and I(X;D|Y)=J+I(W;Y|X)−I(D;Y) by the chain rule and conditional translation. The satellite sum itself equals
```
 H(W)+TC(W)+Σ_r[H(W+P_r)+TC(W+P_r)]+Σ_j Δ_j .
```
For one pad Q=P_r and U=Q−X, T=W+U, the four displayed terms F_r telescope:
```
 H(T)−H(D)=I(Q;T);
 H(W+Q)−H(T|X)=I(X;W+Q);
 I(X;W,U)=S+δ_r−I(W;U);
 I(X;W,U)−I(X;T)=I(X;W,U|T).
```
For the third equality use H(U|W,X)=H(Q) by independence and translation, and the fourth follows since T is a function of (W,U). Adding proves F_r=2S+δ_r+H(W+P_r)−H(W)−J; substitute for each r to obtain the identity. Next
```
 Δ_j=E_{P_j^*} ℓ_j−E_{Q_j^*} ℓ_j−D(p_j||q_j).
```
Because both pairs have the same marginals, subtract any a(w)+b(z) from the expectation difference. Its absolute value is at most the residual oscillation times d_j; take the infimum. The alternative bound follows by maximal coupling of the sum laws and conditioning on the mismatch indicator: given the other sum value and a mismatch, at most M_j−1 values remain. The KL/data processing and Pinsker bounds give the stated optional relaxation.

## Graph charge and a strictly scalar-dependent K8 instance

When each edge sum has the convolution law of its two vertex marginals, put b_i=I(X;A_i−X) with A_i an independent copy of Y_i, B=Σ b_i, α the maximum b-weight of an independent vertex set, and β the maximum b-weight of a union of two disjoint independent vertex sets. Then
```
 G ≥ C+TC(W)+R−2S−(3B−α−β)+Σ_j Δ_j
   ≥ C+TC(W)+R−2S−(3B−α−β)−Σ_j E_j.
```
For completeness, a singleton pad repeats independently sampled source values of its used vertices. The repeat map is injective and commutes with common translation; subadditivity bounds each pad cost by the sum of b_i over its used vertices. Orient to make a prescribed pair of disjoint independent sets sources and sinks, respectively; edges meeting both sets receive consistent directions. Summed singleton cost is at most 2B−β. For the pair pad, orient separately out of a min-weight vertex cover of weight B−α, and add two independent layers of fresh source values realizing each pair convolution. Data processing bounds the pair pad leakage by the first layer leakage, because the second layer is an independent kernel added equally to the translated first layer. This costs at most B−α. Nonisolated vertices follow from the weighted hit assumption; zero weights cause no problem. Dropping nonnegative TC(W+P_r) and F_r yields the two inequalities. On K8 with c_e=6/7 the full weights sum to 145 and 3B−α−β=3B−2b_(1)−b_(2), with b_(1),b_(2) the two largest weights. If the right-hand side is nonnegative this proves 4H(Y,D)+H(X|Y,D)≤145 max_row H(row).

**Witness.** Let W comprise 28 independent fair bits indexed by K8 edges, with e₀={1,2}. For a fair bit B₁ conditional on W, choose the following channel: with probability 15/16 it equals parity(W) with symmetric accuracy 9/16; with probability 1/16 set B₁=W_{e₀}. Let X equal B₁ with symmetric accuracy 3/4, with fresh noise. All remaining B_i are independent fair bits. Let U_i be independent uniforms on {0,…,N−1}, independent of all bits. Put Y_i=U_i+N·3^i B_i and D_e=W_e−X, with any integer N≥2. Each Y_i recovers its tag B_i and the Y_i are mutually independent. Each W_e with e≠e₀ is independent of (X,Y), by parity of the remaining bits; W_{e₀} is strictly dependent on Y₁ since P(B₁=W_{e₀})=17/32. Here TC(W)=0, S≤1−h via W→B₁→X, h=h₂(1/4), and b_i=1/N: conditional on the tag, the independent fair-bit translation of a uniform N-interval adds 1/N to entropy. Thus 3B−α−β=21/N.

Only two satellite defects can be nonzero, those for W_{e₀}+Y₁ and W_{e₀}+Y₁+Y₂. Their tag offsets are separated by at least 3N while each untagged support width is at most 2N−1. The output therefore recovers the involved tag vector. If T is the sum of the untagged U’s for this row, the actual and independent constructions have the same marginal distribution of T+W_{e₀}; the difference of the row entropies is precisely −I(T+W_{e₀};B₁) because any second tag B₂ is independent. Independent addition of T is a channel out of W_{e₀}; this proves
```
 0 ≥ Σ_j Δ_j ≥ −2I(W_{e₀};B₁)=−2[1−h₂(17/32)].
```
For the core, H(X)−H(X|Y)=1−h; the first singleton contributes at least H(Y₁|X)=log₂ N+h, and the other seven contribute log₂ N+1+1/N. Each pair has four disjoint tag regions and untagged conditional entropy at least log₂ N, by conditioning on X and one independent U. The edge weights sum to 24 and vertices have entropy log₂ N+1, giving C≥24+7/N. Consequently G≥24−14/N−2(1−h)−2[1−h₂(17/32)]>0 (even replacing both subtractions by 2 suffices). In this example the left/nonnegative terms R and pad slack are not needed.

This is outside the conditional regimes of [3575]. Write L=H(X|Y)=h, V=H(X|D,Y), and J_Y=h−V. For any unaffected edge, W_e independent fair given (X,Y) makes D_e an erasure channel for X given Y, revealing it with probability 1/2. Thus J_Y≥h/2. Conditional on (X,Y), translating W into D preserves total correlation. Then TC(D|X,Y)≤28−H(W|X,Y)=I(W;B₁)≤1−h₂(3/8)≤(1−h)/2. For the equality use Markov W→B₁→X and other Y components independent of these bits; for the first inequality use component binary entropies at most one. To justify h₂(3/8), all P(B₁=1|W) differ from 1/2 by at most (15/16)(1/16)+(1/16)(1/2)=23/256<1/8. The last inequality is binary entropy concavity. Since h>3/4, 4TC(D|X,Y)<3J_Y, rejecting its first threshold via the conditional TC chain identity. Next H(X|Y,W)=h>V, rejecting the second; 4H(Y)≥64>29h rejects the third. For 27 unaffected edges, H(D_e|Y)−H(W_e|Y)=h/2 by the same erasure computation, while on the exceptional edge the difference is at least −1; hence the fourth threshold fails. The purpose is strict scope relative to those named sufficient conditions (and [3586](https://github.com/blakestone-x/math/blob/e919e5ad3db188c81145f462b01f830d878f2882/Katz-Tao/common-padding-anchor-leakage-3586/theorem.md), which assumes identical vertex marginals in its illustrated rule), not an assertion of irreducibility against other possible proofs. No priority or unrestricted K8 claim.
