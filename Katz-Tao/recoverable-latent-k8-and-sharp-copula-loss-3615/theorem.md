# Recoverable latent mixtures and sharp small-copula-loss scale for nonlinear K8

December 18, 2026. Independently checked. Extends the use of conditional weighted bounds, and falsifies replacing square-root-order loss in the arbitrary-copula correction by any universal linear information bound. No unrestricted K8 claim.

Use the fixed weights and names of [3609](https://github.com/blakestone-x/math/blob/0ad8d7d6ef713f17d9da619ba8eb5652f751bc69/Katz-Tao/edge-local-copula-correction-3609/theorem.md). Write A=(Y,D), and let G be total weighted row entropy minus the bracket [4H(A)+H(X|A)]. The proof works for arbitrary finite laws on these inputs. Entropies are base 2.

## 1. Arbitrary latent mixtures with partial recovery

Let T=(T_i) be a finite latent vector (not necessarily a function of the source), and to each observed scalar row R_r of weight w_r assign a subset F_r of its coordinates. Assume Σ_{r:i∈F_r} w_r≥4 for each i. Then, writing G|T for the conditional deficit based on entropies conditioned on T,
```
G ≥ G|T + 3H(T|A)+H(T|X,A) − Σ_r w_r H(T_{F_r}|R_r).
```
In particular the inequality lifts from fibers to an arbitrary mixture whenever those local projections are exactly recoverable from their assigned rows. Approximate recovery costs precisely the displayed pessimistic allowance; it can be compared to any strict fiber slack. No assumption of independence among the latent coordinates is needed.

Indeed the chain rule gives exactly
```
G−G|T = Σ_r w_r I(R_r;T) − 4I(A;T)−I(X;T|A).
```
Evidence from a partial latent vector gives I(R_r;T)≥I(R_r;T_{F_r})=H(T_{F_r})−H(T_{F_r}|R_r). The weighted fractional-cover entropy bound Σ_r w_r H(T_{F_r})≥4H(T) follows by fixing one coordinate ordering and applying the entropy chain rule inside each F_r; each term is at least the entropy of that coordinate conditioned on all preceding coordinates, and is counted with weight at least four. Finally 4H(T)−4I(A;T)−I(X;T|A)=3H(T|A)+H(T|X,A). If all conditional laws given T=t satisfy the desired inequality, their averaged G|T is nonnegative.

Example mechanism with distinct vertex latents: assign each core singleton row its own T_i, and each core pair row both endpoint coordinates when it decodes them. Their weights already give a four-fold cover, because the weighted singleton-hit condition in the graph setup says Σ_{e∋i}c_e≥3. Larger recovering sets or satellite rows can instead be used, including a single common latent with any total recovering weight ≥4.

## 2. Carry-free correlated K8 where a coarse unconditional ledger fails

Take independent fair bits Q,x,u_i,w_e, with one u per vertex and one w per edge. Set
```
X=10Q+x,   Y_i=−10Q+u_i,   W_e=10Q+w_e,   D_e=w_e−x.
```
The single latent Q is recoverable from X alone and from every core pair row, since the untagged sums have width <10. Their total weight is 25, safely above four. Conditional on Q, shifts by constants do not affect row entropies, and ordinary vertex bits, the anchor x, and the w_e are all independent. In the conditional 3599/3609 graph-charge sufficient test, S=0, all scalar losses Δ=0, TC(W)=0, R=0, and each pad weight b_i=1/2 since the entropy of the sum/difference of two independent fair bits is 3/2. Thus on K8 the charge is 21/2. The core slack is C₀=4+24[H(Bin(3,1/2))−1] in the fiber: each singleton contributes 1/2 above the vertex bit, and each pair's weighted entropy is compared with the one-bit vertex baseline. Since the entropy of the sum of independent variables is at least each individual entropy (condition on the other variable), 3/2≤H(Bin(3,1/2))≤2. So 16≤C₀≤28 and the fiber bound is strict. The latent lifting proves G>0 in the mixed law (indeed G−G|Q=77: 25 weight units of core plus 56 of satellites expose Q, and the penalty is four because Q is determined by Y).

In the raw unconditioned law, integer tag bins are disjoint and the independent-law untagged convolution is the same as the actual untagged marginal for each row. Every singleton satellite has actual tag 0 but under the independent convolution pad has tag Q−Q' with entropy 3/2. Every pair satellite has actual tag −Q and independent-convolution tag Q−2Q', with entropy 2 because its four values are distinct. Thus its signed losses are −3/2 and −1, respectively: Σ_j Δ_j=−112. Also TC(W)=27, S=1, R=0, and C=21+C₀ (the core gains 25 tagged entropy units and its baseline gains four). Hence even the optimistic raw bound obtained by dropping the nonnegative padded terms but not yet subtracting any pad charge is
```
C+TC(W)+R−2S+Σ_j Δ_j = C₀−66 ≤ −38.
```
Subtracting nonnegative pad charges does not help. This does not falsify the exact identity, which retains the padded total correlations and pad slacks. It shows why it can be useful to take the recoverable common part out first rather than charging its raw copulas. Unconditionally the assumed convolution law for true edge sums in the graph-charge specialization also fails: each pair has tag −2Q, while convolution of the two vertex marginal tags has tag −Q−Q' (each with untagged bits unaffected). The conditional test does apply.

All four named tests in [3575](https://github.com/blakestone-x/math/blob/9e91b9527366da7d59335f1431431b9cccfae720/Katz-Tao/k8-nonlinear-conditional-correlation-ledgers-3575/theorem.md) fail. Given (X,Y), D is a coordinatewise shift of independent w_e, so TC(D|X,Y)=0; any D_e reveals x with probability 1/2 and otherwise erases it, so J_Y=I(X;D|Y)≥1/2. Thus 4 TC(D|X,Y)<3J_Y, which is the strict rejection of its equivalent first threshold. Given Y, the common tag is known, and all W bits are independent of x, so H(X|Y,W)=L=1, whereas V=H(X|Y,D)≤1/2. The second threshold fails. Also 4H(Y)=36>29L, and H(W_e|Y)=1<3/2=H(D_e|Y) identically, rejecting the third and fourth. Both vertex and anchor copulas are dependent without conditioning. This is distinct from the earlier noisy-parity witness.

## 3. No linear information penalty, even in the interior of binary K8 laws

Take all Y_i and X mutually independent fair bits, with X also independent of (W,Y). All W_e are independent fair bits and independent of Y except W_{12}'s coupling to Y_1, specified by
```
P(W₁₂=0,Y₁=0)=P(1,1)=1/4−ε,
P(W₁₂=0,Y₁=1)=P(1,0)=1/4+ε,    0<ε<1/4.
```
Use independent variables for all remaining coordinates and set D_e=W_e−X. True edge-sum laws are the independent vertex convolutions, even without conditioning. Only the singleton row W₁₂+Y₁ and the pair row W₁₂+Y₁+Y₂ have nonzero signed defects. The singleton's probability vector is (1/4−ε,1/2+2ε,1/4−ε), as compared to its reference at ε=0; its entropy derivative there is −2. The pair probability vector is (1,3,3,1)/8 + ε(−1,1,1,−1)/2 by convolution with the independent fair Y₂; its derivative is −log₂3. In both cases differentiate H(p) as −Σ_i p'_i log₂ p_i since Σ p'_i=0. Therefore
```
−Σ_j Δ_j = (2+log₂ 3)ε + O(ε²).
```
Meanwhile I(W;Y)=I(W₁₂;Y₁)=1−h₂(1/2+2ε)=O(ε²), with leading constant 8/ln 2. Data processing on the local sum input implies Σ_j I(W_e;Z_{e,F})≤2I(W;Y). Since X is independent of (W,Y), S=0 and I(W;Y|X)=I(W;Y); the map adding independent −X to the vector is a channel from W to D, so I(D;Y)≤I(W;Y). Thus R≤4I(W;Y)=O(ε²) and TC(W)=0. No inequality −Σ_jΔ_j≤K R, or −Σ_jΔ_j≤KΣ_j I(W_e;Z_{e,F}), holds for all finite rational laws with any constant K, even for binary anchor and vertex rows and under independent vertex convolution. Moreover each local input TV is at most 2ε, output TV at most 2ε, and the singleton input TV equals 2ε; the exact losses are first-order in that scale, hence of square-root order in information. This is not a counterexample to K8 or to the full 3609 ledger, only to these plausible linear compensations.
