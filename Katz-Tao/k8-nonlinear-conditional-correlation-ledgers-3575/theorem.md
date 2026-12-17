# A nonlinear K8 closure under conditional independence and two correlation ledgers

Use the 3568 fixed weight vertex (a,b,c)=(1,1,6/7) and all 112 satellite weights one, with the 8-dimensional core Z_F=X+Σ_{i∈F}Y_i for |F|≤2. Write L=H(X|Y), V=H(X|Y,D), U=H(Y,D). For W_e=X+D_e and satellite outputs S_{e,F}=W_e+Σ_{i∈F}Y_i, define TC(A|B)=Σ H(A_e|B)−H(A|B).

**Core lemma.** The weighted core total is at least 4H(Y)+L. Indeed apply the weighted entropy ordering lemma of batch 3494, §3 at one quarter of these weights: the weights are nonincreasing in inclusion, the empty-face weight is 1/4, and for a set of t axes the total original hit weight is
t+(6/7)(28−binom(8−t,2))=t+(3/7)t(15−t)≥4t
for 1≤t≤8. Thus the lemma applies to arbitrary laws. Let C≥0 denote this core slack.

Let G be the full weighted defect, weighted row entropy minus 4U+V. Two exact identities are
     
    G = C + 4 TC(D|X,Y) + Σ_{e,F} I(S_{e,F};X,Y) −3 I(X;D|Y),
     
    G = C + L + 4 TC(W|Y) + Σ_{e,F} I(S_{e,F};Y)
                   +3V −4H(X|Y,W).
     
For the first, S_{e,F} conditioned on X,Y differs from D_e by a translation. Then Σ H(D_e|X,Y)=H(D|Y)−I(X;D|Y)+TC(D|X,Y) and L−V=I(X;D|Y). For the second, conditioned on Y the satellite differs from W_e by a translation, and (X,D) and (X,W) are related by an invertible translation map. Hence H(W|Y)−H(D|Y)=V−H(X|Y,W). Substitution gives the identity.

**A strictly stronger dependent scope.** The fresh total correlations satisfy the exact chain-rule identity

    TC(D|X,Y)=TC(D|Y)+I(X;D|Y)−Σ_e I(X;D_e|Y).

Therefore the first ledger is equivalently

    G=C+4TC(D|Y)+I(X;D|Y)+Σ_{e,F} I(S_{e,F};X,Y)−4Σ_e I(X;D_e|Y).

Thus the full weighted bound holds if 4Σ_e I(X;D_e|Y)≤I(X;D|Y)+4TC(D|Y). In particular it suffices that X be conditionally independent of every individual D_e given Y; **the joint D vector may still determine X**. For example, with Y deterministic and D_1,D_2 independent fair bits, put X=D_1⊕D_2 (bit parity viewed as 0 or 1) and set other fresh coordinates deterministic. Then X is independent of each D_e but not the joint D. Actual joint conditional independence is a special case.

**Other exact scopes.** The desired nonlinear weighted bound and hence 4U+V≤145M also holds if H(X|Y,W)≤(L+3V)/4, by the second ledger. In particular it holds when X is determined by (Y,W), without assuming X is conditionally independent of D. Finally it holds whenever 4H(Y)≤29L: each core measurement has entropy at least L by conditioning on Y, and their weight is 33, so C≥32L−4H(Y)≥3L≥3I(X;D|Y). These scopes are exact and not rank tests.

To close the universal problem by this vertex it would suffice to show that the positive terms of either correlation ledger quantitatively compensate its remaining charge everywhere. No such proof is claimed. In particular X being determined by (Y,D) alone does not satisfy conditional independence from D given Y. Discarding correlation loses the gap; the repeated-anchor law Y=0, D_e=−X for all e, has ΣI(S;X,Y)=TC(D|X,Y)=0 but the core slack is 32H(X), which covers the negative term. One cannot aim to bound that term by the two satellite positives alone.

Sources: batch 3494 theorem §3 via https://github.com/blakestone-x/math/tree/main/Katz-Tao/simplicial-kakeya-and-graph-exponents-3494; batch 3568 fixed weight polygon via https://github.com/blakestone-x/math/tree/2b778b70fadf7a3eb2d38b0939a642340a7e750e/Katz-Tao/unaugmented-k8-fixed-weight-polygon-3568. No historical priority or unrestricted K8 claim.

## Graph extension

Let the core be any simple graph on n vertices with a fresh coordinate D_e for each edge. Use all singletons and the empty core test with weight one, and core edge weights c_e in [0,1]. Assume Σ_e c_e=3n and Σ_{e:e∩T≠∅} c_e≥3|T| for every vertex set T. Keep the four satellite tests of each edge with weight one. The same core argument applies because, upon division by four, the hit condition is exactly t+Σ_{e:e∩T≠∅}c_e≥4t. Total core weight is 4n+1. Every ledger remains valid verbatim, and each stated scope implies the bound with 145 replaced by 4(n+|E|)+1; the last sufficient condition is 4H(Y)≤(4n−3)L. In particular K_n for any n≥7 works with c_e=6/(n−1): for |T|=t the weighted edge-hit total is 3t(2n−t−1)/(n−1)≥3t. This does not establish an unrestricted nonlinear bound for these graphs.

A fourth sufficient condition, for either model, is Σ_e H(W_e|Y)≥Σ_e H(D_e|Y). Direct expansion of the satellite sum gives

    G=C+I(X;D|Y)+4TC(D|Y)+Σ_{e,F} I(S_{e,F};Y)
         +4Σ_e [H(W_e|Y)−H(D_e|Y)].

This can hold even when each fresh coordinate determines X: for example, Y deterministic, X a symmetric sign, D_e=−X/2, and W_e=X/2. All variables take rational values and the two marginal entropies agree.

## A variational formulation of the remaining universal bound

For any fixed displayed weight vector w, the universal inequality at that weight is equivalent to the mixed norm

    Σ_{y,d in Z^(n+|E|)} (Σ_{x in Z} ∏_r f_r(row_r(x,y,d))^(w_r))^(1/4) ≤ 1

for all finitely supported probability masses f_r on Z (ignore rows of weight zero). For the displayed graph weights the positive-weight tests span the inputs: X and the core singleton tests recover exactly Y, and each bare satellite recovers D_e. Thus the product has finite support in the joint variables, and no divergent optimization is needed. If this support is empty the inequality is immediate.

Indeed the row entropy equals the supremum of minus-log-likelihood with the correct sign: for every distribution on a row, the supremum over f_r of E log f_r is the negative row entropy, attained at its own marginal. It follows that the best universal defect in the potentially violating direction is the supremum, over f_r and joint laws, of 4H(Y,D)+H(X|Y,D)+E log ∏_r f_r(row_r)^(w_r). Fix the masses. At fixed output y,d, optimizing the conditional law of X gives log of the inner sum by the Gibbs variational formula. Optimizing the output law with entropy coefficient 4 gives four times the log of the outer sum. Clearing rational coordinate denominators by common scaling preserves all row entropies, so the integer version is sufficient for rational-coordinate laws. This is an exact reformulation, not a proof of the stated mixed norm. Compare the closely related entropy to mixed-norm transfer in [3482](https://github.com/blakestone-x/math/blob/main/Katz-Tao/fixed-weight-sharpness-and-gaussian-lattice-optimizers-3482/theorem.md).
