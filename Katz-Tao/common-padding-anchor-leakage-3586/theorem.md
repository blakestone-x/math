# Common padding amortizes joint anchor leakage in the K8 correlation ledger

Work with the weighted graph setup of batch 3575, pinned at 9e91b9527366da7d59335f1431431b9cccfae720. Thus the core consists of X, the n coordinates X+Y_i, and edges X+Y_i+Y_j, with weights 1, 1, c_e respectively, where c_e∈[0,1], Σ_e c_e=3n, and the total edge weight hitting any set of t vertices is at least 3t. Every edge e={i,j} has four unit-weight satellites W_e, W_e+Y_i, W_e+Y_j, W_e+Y_i+Y_j, where W_e=X+D_e. This includes K8 with c_e=6/7; feasibility implies n≥7. All variables have finite rational support. Suppose that Y is independent of (X,W), all Y_i have the law of a scalar A, and for every edge e={i,j} the law of Y_i+Y_j is the convolution law of two independent copies of A. In particular, the coordinates of Y may be identically distributed and only pairwise independent rather than jointly independent. No independence among W_e is assumed and X may depend on W. Logs use one fixed base.

Let A' be an independent copy of A, use all fresh independent variables on the right of entropy expressions, and set:
- S=H(A+A')−H(A),
- Δ1=H(X+A)−H(A),
- Δ2=H(X+A+A')−H(A+A').
Choose any edge e₀, write Q=(W_e−W_{e₀})_e, and set K=I(X;Q), R=I(X;W|Q). Then if G is the full weighted row entropy minus [4H(Y,D)+H(X|Y,D)], one has

    G ≥ 4TC(Y)+TC(W)+K−2R+(n−3)Δ1+3nΔ2+(3n−3)S.

The total correlations and the three last terms are nonnegative. In particular, the exact fixed-weight bound holds whenever X and W are conditionally independent given the contrasts Q. More generally it holds whenever twice the residual information R is at most the other displayed terms.

## Proof

All scalar pads below are independent of everything else. Write J=I(X;D) and let P be any pad. In every vector expression P or X denotes the common translation by that scalar in each coordinate. Set D'=D+P=W+P−X, and δ(P)=H(P−X)−H(P). The contrasts Q are deterministic functions of each of W, D, D', and W+P. Hence H(D|Q)≤H(D'|Q): condition additionally on P in the latter, then translate and use independence. Furthermore

    I(X;D'|Q) ≤ I(X;W,P−X|Q)
             = R+H(P−X|W,Q)−H(P) ≤ R+δ(P).

The entropy H(D'|X,Q) equals H(W+P|X,Q) by translating at fixed X and is at most H(W+P|Q). Also H(D|X,Q)=H(W|X,Q)=H(W|Q)−R. Since J=K+I(X;D|Q), these facts give

    J ≤ K+2R+δ(P)+H(W+P|Q)−H(W|Q)
      = K+2R+δ(P)+H(W+P)−H(W)
      ≤ K+2R+δ(P)+TC(W)+Σ_e [H(W_e+P)−H(W_e)].

This is the common-padding step: the loss δ(P) is paid once per entire 28-edge channel, not once per edge. The first equality on the second line uses precisely the preservation of contrasts, and the last inequality is subadditivity of vector entropy.

Apply this with two pads of law A and one of law A+A'. The increments in their sum are exactly the total Σ_{e,F}I(W_e+Σ_{i∈F}Y_i;Y), since W is independent of Y; bare F=∅ contributes zero. Batch 3575's second exact ledger simplifies to

    G=C+4TC(W)+Σ_{e,F}I(W_e+Σ_{i∈F}Y_i;Y)+4(K+R)−3J,

where C is weighted core entropy minus [4H(Y)+H(X)], and the assumed singleton and edge-sum laws give exactly C=4TC(Y)+nΔ1+3nΔ2+3nS, using TC(Y)=nH(A)−H(Y). Consequently G≥C+TC(W)+K−2R−2δ(A)−δ(A+A').

For either pad P, entropic Ruzsa triangle with intermediary −A'' (a fresh copy independent of all participants) gives

    H(P−X) ≤ H(P+A'')+H(X+A'')−H(A'').

A quick proof: for independent B,C,T the pair (B−T,C−T) determines B−C, and its conditional entropy given B−C is at least H(T) by conditioning further on B,C. Subadditivity for that pair gives H(B−C)+H(T)≤H(B−T)+H(C−T). Use B=P, C=X, T=−A''. For P=A, H(P+A'')−H(P)=S. For P=A+A', the same increment is at most S, since the independent additive channel adding A' can only decrease I(A'';A+A'') when applied to A+A''. Thus δ(P)≤S+Δ1 for each pad. Substitution proves the asserted inequality.

## An explicit law outside the preceding four sufficient regimes

In K8 choose X and Y_i mutually independent and uniform on {0,1,2,3}. Independently choose W_e iid uniform on {0,1}, and put D_e=W_e−X. Here R=K=0, so the new theorem applies. By contrast, with L=H(X|Y), V=H(X|Y,D), J=I(X;D|Y), one has L=2 (bits), J>0 and V<L, because H(D_e)≥H(X)=2>H(W_e)=1. Hence H(X|Y,W)=L>(L+3V)/4. Also 4H(Y)=64>29L=58, and Σ H(W_e|Y)<Σ H(D_e|Y). Finally D_e are independent conditional on X, so TC(D|Y)=Σ I(X;D_e|Y)−J, and the first sufficient condition of 3575 requires 0≤−3J, which fails. This is not a counterexample to the universal bound; it isolates a genuinely new scope not covered by the four earlier sufficient tests.

No historical priority, external review, or unconditional nonlinear K8 closure is claimed. The unresolved step is general Y and arbitrary remaining anchor correlation.
