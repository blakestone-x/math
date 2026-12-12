# A finite harmonic obstruction at pure prime-square depth

Status: proved reduction, not a proof of the depth-two cubic congruence. The remaining harmonic vanishing is supported by finite checks only. All congruences below are in Z_(p), with p>=7 prime.

Let B_n=sum_k binom(n,k)^2 binom(n+k,k), and put

    b_n=(2B_n-B_(n-1))/5,
    c_n=(B_n+2B_(n-1))/5, n>=1.

These are A108628(n-1) and A208675(n), respectively. For either v=b or c, set

    g_v(x)=2 sum_{j>=1 odd} v_j x^j/j,
    T_v(N)=[x^N] exp(N g_v(x)),
    D_v=T_v(p^2)-T_v(p).

Thus T_b is A362729, T_c is A362727. Define, in F_p,

    H_v=sum_{a=1}^{p-1} v_a v_(p-a)/a^2,
    W_s=sum_{0<=k<=s-1, k even} B_k B_(s-1-k),
    K_v=sum_{2<=s<=p-1, s even} v_(p-s) W_s/(p-s).

## Theorem (unconditional reduction)

D_v is divisible by p^5, and

    D_v/p^5 == -4 H_v K_v (mod p).

Consequently the desired pure-depth-two cubic congruence is equivalent to H_v K_v=0 in F_p. Moreover H_c=-H_b, and

    H_b=sum_{a=1}^{p-1} (-1)^(a-1) b_a c_a/a^2.

In particular, vanishing of this single common harmonic sum suffices for both targets at depth two. This note DOES NOT prove that vanishing for all primes and does not claim either full tower.

## Established inputs

The Apéry recurrence is

    (n+1)^2 B_(n+1)=(11n^2+11n+3)B_n+n^2 B_(n-1).

The shifted and unshifted cubic Apéry congruences give, for v=b,c and p>=7,

    v_(pm)==v_m (mod p^(3+3 ord_p(m))).

These are existing inputs, not new results here. See Straub, Example 3.4, equation (25) and its following paragraph, crediting Coster and Beukers; the denominator 5 is a p-unit. Sequence identities are those on OEIS A108628 and A352654.

Lucas's binomial congruence applied to the defining sum gives

    B_(kp+a)==B_k B_a (mod p), 0<=a<p.

For clarity, in a summation index lp+d, terms with d>a vanish; if a+d>=p the third binomial vanishes from the low-digit carry. In all other terms the low and high digit sums separate. Consequently, for 1<=a<p,

    v_(kp+a)==B_k v_a (mod p).

Only k<p is needed below. Reflection gives B_(p-1-a)==(-1)^a B_a. This also follows directly by reversing the displayed recurrence modulo p: initial values B_(p-1)=1 and B_(p-2)=-3 follow from the shifted congruence and the recurrence at n=p-1; induction propagates the relation. Thus

    b_(p-a)==(-1)^(a-1)c_a,
    c_(p-a)==(-1)^a b_a.

These prove the assertion about H_b and H_c.

## Cartier expansion with precision retained

Work through degree p^2 and write

    delta(x)=p^2 g_v(x)-p g_v(x^p),
    Q(x)=exp(p g_v(x^p)).

Then D_v=[x^(p^2)] Q(x)(exp(delta(x))-1). Every delta coefficient in this truncation has valuation at least two:

* at positive odd j prime to p: 2p^2 v_j/j;
* at j=pk, k odd and 1<=k<p: 2p(v_(pk)-v_k)/k, valuation at least four;
* at j=p^2: 2(v_(p^2)-v_p), valuation at least six.

Even coefficients vanish. Every term delta^l/l! for l>=3 has valuation at least 2l-v_p(l!)>=6. Since Q is integral through the required degree, these can be discarded modulo p^6. Integrality here does not require a global theorem: in exp(p g_v(y)) through degree p, the degree-p logarithm coefficient is 2v_p, and all smaller positive degrees have valuation at least one; each factorial denominator is compensated by powers of p.

The linear delta contribution vanishes modulo p^6. Q has support on multiples of p, so unit-degree delta terms cannot contribute. For j=pk with k<p odd, the remaining coefficient of exp(p g_v(y)) has degree p-k, positive and even. Odd logarithmic support forces at least two factors, giving valuation at least two (all degrees are below p). Combine this with valuation four of delta_(pk). The endpoint coefficient already has valuation six.

In the quadratic contribution, any factor whose degree is divisible by p has valuation at least four, so paired with any other factor contributes at least six. It remains to keep only

    U(x)=sum_{j odd, 1<=j<p^2, p not dividing j} v_j x^j/j,
    (1/2)(2p^2 U)^2 = 2p^4 U^2.

Because Q is supported on multiples of p, the contributing degrees of U^2 are ps, with s even and 2<=s<=p-1. For odd d=p-s<p,

    [y^d]exp(p g_v(y)) == 2p v_d/d (mod p^2).

The next possible number of logarithmic factors is three. Therefore

    D_v == 4p^5 sum_{s even,2<=s<p} v_(p-s)/(p-s) C_s (mod p^6),
    C_s=[x^(ps)]U^2 (mod p).

This already proves p^5 divisibility.

## Factorization of the quadratic unit term

Write a unit index i=kp+a with 1<=a<p. The partner index is

    ps-i=(s-1-k)p+(p-a), 0<=k<=s-1.

The restriction that i and its partner are odd is k+a odd. Their denominator product is -a^2 modulo p. Lucas factorization gives

    C_s=-sum_{a=1}^{p-1} v_a v_(p-a)/a^2
              * sum_{0<=k<s, k+a odd} B_k B_(s-1-k).

Since s-1 is odd, the involution k -> s-1-k interchanges even and odd k without changing the summand. Both restricted inner sums equal W_s, irrespective of a. Thus C_s=-H_v W_s, completing the defect formula.

## Exact checks and unresolved work

`python3 check.py` uses only Python >=3.8 standard-library integer arithmetic. It verifies reflection and H_b=H_c=0 for all 43 primes 7..199. For the eight primes 7..31 it additionally verifies all needed Lucas indices, every quadratic coefficient factorization, and the final depth-two defect by direct exact diagonal extraction at N=p^2. The frozen output is in replay.txt. Those finite vanishings are evidence, not the missing all-prime proof.

A rational quadratic telescoper search for the harmonic sum using the Apéry recurrence found no certificate in the small tested ansatz. No conclusion follows from that search. A useful next step is an all-prime proof of the harmonic vanishing, or a different cancellation showing H_v K_v=0.

## Prior sources and scope

- https://oeis.org/A362729 and https://oeis.org/A362727: original cubic-tower conjectures.
- https://oeis.org/A108628 and https://oeis.org/A352654: prior base identities.
- https://arxiv.org/html/1401.0854 : Straub, Example 3.4 (shifted/unshifted inputs).
- https://github.com/rbajaj5/a183068-supercongruence/blob/main/related-results/ExponentialCoefficientCartierReduction.md : prior exact Cartier framework.
- https://github.com/lefttosolve2/open-math-agents/pull/60287 : prior quadratic and pure-prime enhanced odd-log towers for the two ordinary Apéry sources. Those are not the two offset sources treated here. No priority claim for the generic p^5 mechanism is made.

No external submission or repository change was made for this reduction.

### Nonzero controls and sharp boundary

The checker additionally builds six synthetic integer source prefixes (p=7,11; seeds=1,2,3) with exact v_(pk)=v_k and v_(kp+a)=A_k v_a. These satisfy precisely the dilation and block-factorization assumptions used in the defect derivation, without imposing the special Apéry harmonic cancellation. All six have H and K nonzero, and direct rational exponential coefficients produce the predicted NONZERO D/p^5 residue. Thus the replay checks the sign and factor 4 nontrivially rather than only zero against zero. The seeds use A_0=1, A_k=k^2+seed*k+2 (k>0), and low residues v_a=a^2+seed.

For the actual Apéry sources and primes 7..199, K_b vanishes only at p=83,109; K_c never vanishes. H, not K, accounts for the observed cancellation at most tested primes. Direct low-prime evaluation gives ord_3(D_b)=ord_3(D_c)=6 and ord_5(D_b)=ord_5(D_c)=5. Thus the cubic depth-two conclusion genuinely fails at p=5 for both targets; the theorem and its input division by 5 retain the stated p>=7 domain.
