# Exact all-positive-order moment spectrum for signed discounted branching path suprema

Internally audited companion, not a new named-problem count. Extends the [preceding signed random-discount expected-supremum result](../Proof.md), using its ancestral-chain and stopping-line arguments. Geometry lane independently found same moment extension; parent routed this freeze to prior lane, no novelty claim for either independent reconstruction.

## Statement and exact scope

Let IID reproduction vectors (N,C_1,...,C_N) satisfy 1<EN<∞, 0<c_-≤C_i≤c_+<1, arbitrary sibling dependence. For a vertex v let R_v be the product along its ancestral edges. Let iid real marks Y_v independent of the entire weighted tree, E log(1+|Y|)<∞, and let α>0 solve EΣ_i C_i^α=1. Put W=sup_finite paths Σ_{v≠root}R_v|Y_v|. For each immortal vertex choose a tree-determined infinite ray through it, and let M be the supremum of the absolute signed convergent sums over this countable family, zero if extinct. Assume the weighted LlogL condition E[Zα log^+Zα]<∞ with Zα=Σ_i C_i^α. Then for every r>0 the following three conditions are equivalent: E M^r<∞; E W^r<∞; the indicated mark criterion:

    0<r<α: E|Y|^α<∞;
    r=α:   E[|Y|^α log(1+|Y|)]<∞;
    r>α:   E|Y|^r<∞.

For the finite cases only upper bound c_+<1, positive discounts, and finite mean reproduction are needed, with no LlogL. All finite cases imply absolute uniform convergence over rays by parent theorem (already prior for nonnegative bounded discounts). Thus full signed absolute ray supremum and full absolute-mark ray supremum have the same criterion, sandwiched between M and W. The extinction convention affects neither equivalence; W still includes finite branches.

Prior: Aldous–Bandyopadhyay 2005 OP31 general random weights is much broader: no general answer claimed. Athreya 1985 discounted branching random walks gives strict-power margins and some distribution bounds. Aïdékon–Hu–Shi 2409.01048v2 Thm1.3 strict-tail exponent threshold; Zhang 2602.18919v1 Prop2 expected supremum finite for deterministic discounts α=1/H>1 under higher offspring moment (source p2). Skiredj–Berrada 2610.33897v1 Thm2.7, Cor2.9, Thm2.10, Thm2.11 already prove nonnegative critical mark finiteness, uniform convergence and positive tilted drift stopping-line necessity under weighted LlogL, plus sparse-tail obstruction; credit their exact prior, not a first finiteness theorem. Their Appendix D treats different, negative-drift models and logarithmic mark-tail sufficient conditions for path boundedness, not power moments of the random supremum in our bounded contracting subclass. The exact positive-order integrability spectrum above is a distinct refinement provisionally: searches "discounted branching random walk supremum moments critical log", Skiredj–Berrada expected/supremum moment source find, Zhang source full Prop2 did not identify identical all-r theorem. Search incomplete, no certainty of priority.

## Proof of sufficiency

Set Z=|Y|. Let A(s)=EΣ_{v≠root}1{R_v Z_v>s}. Parent §2 proves via tilted renewal spacing, for every s>0,

    A(s)≤K s^{-α} E[Z^α; Z>s].

Assume the stipulated moment condition, hence finite E Z^α. Parent §3 proves that probability of a chain containing h marks each exceeding level s is at most

    A(s) B(s)^{h−1}/(h−1)!,
    B(s)=Σ_{k≥1} P(Z>s c_+^{-k})≤K'(1+log_+(1/s)).

This bound counts chains by their LAST marked vertex and the subset of previous ancestor depths, conditional on the weighted tree. Those depths uniquely identify predecessors, so no missing branching factor; conditional independence of marks and elementary symmetric polynomial bound give the factorial.

For u≥1 and j≥0 let s_j=u2^{-j}. Choose arbitrary L>max(r,α) log 2 and choose K0 sufficiently large, fixed in u,j, with h_j=ceil(K0(j+1))+1. Since B(s_j)≤C(j+1), Stirling lower bound k!≥(k/e)^k gives B(s_j)^{h_j−1}/(h_j−1)!≤e^{-L(j+1)}. If no global discounted mark exceeds u and every finite path contains fewer than h_j marks above s_j for all j, then for every path its sum is at most

    Σ_{j≥0} s_j h_{j+1} ≤ K1 u.

Indeed each positive discounted amplitude lies in one of the bins (s_{j+1},s_j], and bin occupancy is at most count above s_{j+1}. Thus union bound gives

    P(W>K1 u) ≤ A(u)+Σ_{j≥0}e^{-L(j+1)}A(u2^{-j}).             (A)

For moment integration, define I_j=∫_1^∞ u^{r−1}A(u2^{-j})du. Substitution v=u2^{-j} gives

    I_j ≤ K2^{jr} E[ Z^α ∫_{2^{-j}}^∞ 1{v<Z}v^{r−1−α}dv ].

If r>α the inner integral ≤Z^{r−α}/(r−α), so I_j≤C2^{jr}EZ^r. If r=α it equals [log(Z2^j)]_+, bounded by log(1+Z)+j log2, so I_j≤C2^{jα}(E Z^α log(1+Z)+j EZ^α). If r<α the integral ≤2^{j(α−r)}/(α−r), so I_j≤C2^{jα}EZ^α. Geometric summability against e^{-Lj} shows by (A) and the layer-cake identity that E W^r<∞. Constants may depend on mark moments, α,c_+,r. No additional reproductions moments used.

## Proof of necessity

If E Z^α=∞, parent signed canonical-ray theorem under weighted LlogL implies M=∞ a.s. on survival, which has positive probability. Therefore finite E M^r always requires E Z^α<∞.

If r>α and E Z^r=∞, first suppose symmetric Y. On surviving weighted tree choose one immortal vertex v≠root and its canonical ray. Given tree and magnitudes, choose free sign at v: at least one sign choice gives absolute sum ≥R_v Z_v, by max(|x+y|,|x−y|)≥y. It follows E[M^r|tree]≥R_v^r EZ^r/2=∞, since tree-determined v independent of marks. For general iid Y take independent copy Y' conditional on same tree, difference symmetric and P(|Y−Y'|>x)≥P(|Y|>2x)P(|Y'|≤x), hence infinite r moment. The same canonical rays used in both copies give M(Y−Y')^r≤2^{max(r−1,0)}(M(Y)^r+M(Y')^r). This transfers divergence and proves necessity.

Finally r=α assume finite E Z^α but E Z^α log(1+Z)=∞. Let a=−log c_+, b=−log c_-, t_j=j(b+1). Parent §§4–6 give disjoint first-crossing lines, with at least C_tree e^{α t_j} immortal vertices eventually on each surviving tree, discounts ≥e^{-t_j-b}. This uses Biggins weighted martingale nondegenerate on survival, stopping-line conditional decomposition, and Chernoff lower counts (line subtrees are fresh conditional on line exposure; lines need not independent). For the maximum discounted magnitude over these immortal vertices, conditional independence of marks gives lower tail 1−exp(−C_tree A_-(u)), where

    A_-(u)=Σ_{j≥J_tree} e^{α t_j}P(Z>u e^{t_j+b}).

Geometric spacing and finite EZ^α imply A_-(u)≤C u^{-α}EZ^α→0. Hence tail ≥C'_tree A_-(u) for u≥u0(tree). For symmetric Y select a marked vertex exceeding u using magnitudes alone, then its canonical ray; same free-sign inequality gives conditional tail of M at least half this lower bound. Tonelli yields

    ∫_{u0}^∞ α u^{α−1} A_-(u)du
      = E Σ_{j≥J_tree} [e^{-α b}Z^α−u0^α e^{α t_j}]_+.

For large Z=y count j with t_j≤log(y/(2u0 e^b)); there are ≥c_tree log y of them, and each summand ≥(1−2^{-α})e^{-αb} y^α. Thus this integral diverges by the stipulated infinite logarithmic moment, giving E M^α=∞. For nonsymmetric marks the independent-copy difference tail comparison preserves infinite α-log moment as well as finite α moment; apply symmetric proof and the same r-quasitriangle inequality. All ray sums used here are individually absolutely convergent a.s. on the countable family because E log(1+Z)<∞ and c_+<1; no uncountable measurability gap. This finishes proof.

The r=1 specialization exactly agrees with parent three-region criterion. This proof uses no moment estimates of W beyond the displayed sharp threshold and does not give general tail asymptotics or arbitrarily amplifying discounts. Two independent internal cold audits passed.