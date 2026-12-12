# Exact large-deviation rate for the occupied maximum

Supplement to the [boundary-layer proof](../occupied-cycle-boundary-layers-1254/proof.md). No Gaussian claim in this supplement.

Use the canonical permutation model and definitions h, ell=log h, kappa=log2, I(a)=log((exp(a)-1)/a), J(a)=int_0^a I(z)dz/z, and C=J(kappa)+I(kappa)^2/2 from that proof. Put T_n=(h-M)ell/h and b_n=h/ell.

For each t>0 let a(t)>0 be the unique solution I(a(t))=t. Define

    R(t)=C-J(a(t))+t log a(t)+t^2/2  (t>0),
    R(0)=C,
    R(t)=+infinity (t<0).

## Theorem

T_n obeys a large-deviation principle on the real line, with speed b_n and good rate function R. Thus for every Borel B,

    -inf_{B interior} R <= liminf b_n^(-1) log P(T_n in B)
      <= limsup b_n^(-1) log P(T_n in B) <= -inf_{closure B} R.

For any integers m_n<=h with (h-m_n)ell/h->t>0,

    b_n^(-1) log P(M=m_n) -> -R(t).

In addition the exact endpoint satisfies, along all integers n,

    b_n^(-1) log P(M=h) -> -C.

For 0<=a<I(kappa),

    b_n^(-1)log P(T_n<=a) -> -R(a),

where a=0 means M=h. For a>I(kappa),

    b_n^(-1)log P(T_n>=a) -> -R(a).

The rate is strictly convex on (0,infinity), uniquely zero at t=I(kappa), continuous from the right at zero, and has curvature

    R''(I(kappa))=2 log2/(2 log2-1).

This curvature is not by itself a central limit or variance theorem.

## Proof

The product lemma in proof.md applies uniformly to a in any compact positive interval. Its Cauchy calculation, for bounded t and fixed a>0, gives

    log p_nm <= B_h+b_n[J(a)-t log a-t^2/2+o(1)],
    B_h=-h log h+h.

The same calculation is uniform when t and a vary in positive compact intervals. The derivative of the bracket with respect to log a is I(a)-t. Since I strictly increases from zero to infinity, the unique minimum occurs at a(t). Write the minimized bracket as Phi(t). For t bounded away from zero, this yields the compact-uniform upper bound

    log p_nm <= B_h+b_n[Phi(t)+o(1)].

A matching lower bound holds for every sequence t_n->t>0: in Section 3 of proof.md replace the designated kappa by a(t), choose a_n tending to a(t) so the mean residual is the desired R_n minus twice a uniform standard-deviation bound, and repeat the Chebyshev atom selection and injective repair. The variance bound, repair loss o(b_n), and uniform product limits apply without change. Hence

    log p_{n,m_n}=B_h+b_n[Phi(t)+o(1)].

The same lower statement is uniform on positive compact t intervals: otherwise a failing sequence has a convergent subsequence within such an interval, contradicting the just-proved sequential statement.

At the endpoint m=h, put r=n-s_h, so 0<=r<=h. If r=0, p_nh>=1/h!. If r>0, take one cycle of each length 1,...,h and one additional cycle of length r. Its weight is 1/(2r h!), so p_nh>=1/(2h h!). Therefore log p_nh>=B_h-O(log h). For an upper bound, first use any fixed a>0 in the Cauchy formula at t=0, obtaining limsup (log p_nh-B_h)/b_n<=J(a), and then let a decrease to zero. Since J(a)->0, log p_nh=B_h+o(b_n). This proves the endpoint after division by Z_n from proof.md.

For compact-uniform upper bounds near zero, first fix a sufficiently small positive a, use the unoptimized bound for all 0<=t<=delta, and then let delta decrease to zero. Its limiting upper exponent is arbitrarily close to zero. Thus the optimized continuous bound extends to zero in the local-upper-bound sense needed below.

Continuity at zero follows from I(a)=a/2+O(a^2) and J(a)=a/2+O(a^2): a(t)~2t, t log a(t)->0, and Phi(t)->0. For t>0, differentiation using I(a(t))=t gives

    Phi'(t)=-log a(t)-t,
    R'(t)=log a(t)+t=log(exp(a(t))-1),
    R''(t)=1+1/[a(t) I'(a(t))]>0.

The unique minimizer is a=log2, and substituting log kappa=-I(kappa) gives R=0 there. Since aI'(a)=a/(1-exp(-a))-1, its curvature is as stated.

The remote-range estimates in Section 2 of proof.md imply exponential tightness: for any A>0 there is T such that

    limsup b_n^(-1)log P(T_n>T)<=-A.

Indeed the bound -t^2/3+A_1 t+A_2 for h/2<=m<=h can be made arbitrarily negative, while m<h/2 has probability exp(-c h log h). The compact-uniform optimized upper bound, the endpoint local upper bound, a finite covering argument on compact t sets, and log h=o(b_n) now give the closed-set upper bound. Exponential tightness extends it from compact sets to all closed sets.

For an open-set lower bound, choose any t>0 in the open set, and an integer m_n nearest h-t h/ell; its T_n converges to t and its point probability has the stated exponent. If an open set contains zero, it contains positive t tending to zero, or one can directly use M=h. Taking the infimum proves the open-set lower bound. Sets in the negative half-line have zero probability. The same arguments show R is good: it is lower semicontinuous and its sublevel sets are bounded by exponential tightness or by the displayed strict-convex rate formula, whose derivative tends to infinity.

Finally strict monotonic decrease on [0,I(kappa)] and increase thereafter give the two one-sided tail formulas by matching the LDP upper and lower bounds. At the endpoint a=0 use the exact endpoint result. All calculations hold for arbitrary triangular remainder r, not just n=s_h.
