# Prime-index cases of A362729 and A362727, with an explicit fifth-order defect

Status: scoped classical proof, not a solution of either full supercongruence tower. Checked 2026-12-11. No assertion of priority beyond the inspected sources.

## Definitions and statement

For a rational sequence b=(b_j)_{j>=1}, define

    F_b(x)=exp(2 sum_{j>=1, j odd} b_j x^j/j),
    T_b(N)=[x^N] F_b(x)^N.

All series are formal. Let p>=7 be prime and assume b_1,...,b_p belong to Z_(p), the rationals with denominator coprime to p. Then

    T_b(p) == 2 b_p + (4p^3/3) S_p(b) (mod p^5),
    S_p(b)= sum_{i,j,k positive odd; i+j+k=p} b_i b_j b_k/(ijk).

The triples are ordered. In particular, for p>=5,

    T_b(p) == 2 b_p (mod p^3).

For each of OEIS A362729 and A362727, this proves a(p)==a(1)=2 (mod p^3) for every prime p>=7. Direct evaluation includes p=5 as well. The formulas also compute the first potential defect modulo p^5; no claim that the defect vanishes is made.

## Universal proof

Work modulo x^(p+1). Write

    2 sum_{j odd} b_j x^j/j = h(x) + (2b_p/p)x^p,
    h(x)=2 sum_{1<=j<p, j odd} b_j x^j/j.

The coefficients of h lie in Z_(p). Thus

    T_b(p)=2b_p + sum_{1<=l<=p} p^l/l! [x^p]h(x)^l.

The l=1 summand vanishes because deg(h)<p. Every even-l summand vanishes because h is odd and p is odd. For 3<=l<=p, the coefficient p^l/l! has valuation l-v_p(l!), at least 3 when p>=5. This proves the cubic congruence. If p>=7, odd l>=5 have valuation at least 5 (when l=p the valuation is p-1>=6). Only l=3 remains modulo p^5. Since [x^p]h^3=8S_p(b), its coefficient is p^3/6 times 8S_p(b), as stated. All denominators in S_p are p-units because every index is positive and smaller than p.

## Identifying the two OEIS specializations

Write B_n=sum_{k=0}^n binom(n,k)^2 binom(n+k,k), the Apéry zeta(2) numbers A005258. Existing OEIS identities give

    b_n=A108628(n-1)=(2B_n-B_(n-1))/5       [A362729],
    c_n=A208675(n)=(B_n+2B_(n-1))/5         [A362727].

For the second equality one may combine the two displayed formulas on A352654 with the first equality. These are prior sequence identities, not new claims. The defining E(x)/E(-x) in each target has logarithm 2 sum over positive odd indices of its base term times x^j/j, exactly F_b or F_c.

Straub, Example 3.4, equation (25) and its following paragraph, records both B_(pm)==B_m and B_(pm-1)==B_(m-1) modulo p^3 for p>=5. The diagonal congruence is credited there to Coster; the shifted congruence to Beukers. At m=1, B_p==3 and B_(p-1)==1. For p>=7 division by 5 is valid, so both b_p and c_p are congruent to 1 modulo p^3. The universal lemma now proves the stated prime-index cases. At p=5 direct values 18502 and 12502 are congruent to 2 modulo 125.

This uses the shifted Apéry congruence explicitly: multiplying the coordinates of an off-diagonal multivariate coefficient by p is not by itself a justification for shifting indices. In particular, A108628 must be used with the offset n-1 in this construction, rather than silently applying an unshifted assertion to A108628(n).

## Precise relation to the original conjectures and prior work

Peter Bala's target formulas on A362729 and A362727 conjecture a(np^r)==a(np^(r-1)) modulo p^(3r), for all p>=7 and n,r>=1. This note proves only n=r=1, with an explicit mod-p^5 refinement at that prime index. It does not prove any r>=2 case or arbitrary n>1 case. The lower cutoff cannot simply be replaced by p>=5 for the full conjectures: exact checks give a(10)-a(2)==50 (A362729), respectively 75 (A362727), modulo 125.

A prior exact Cartier identity appears in rbajaj5's ExponentialCoefficientCartierReduction.md. That work identifies off-grid cancellation as a separate obstacle. The present short prime-index argument bypasses it only at degree p; it is not a new full Cartier estimate or a full framing theorem. Current OEIS/LTS pages still state the full tower as a conjecture. A default-branch search of blakestone-x/math for A362729 returned no files, and local available batches were searched for both target identifiers; this limited check is not a comprehensive priority certification.

## Reproducibility

Run `python3 check.py` with Python >=3.8, standard library only. No network, data downloads, symbolic package, or external checker dependency is needed. The frozen `replay.txt` records:

* exact Apéry recurrence versus direct binomial sum at 0..199;
* both base identities versus independent binomial sums at 1..199;
* 43 prime-index cubic congruences and 43 mod-p^5 defect formulas for each target, primes 7..199;
* independently generated truncated products of exponentials for primes through 43, compared to the logarithmic-derivative coefficient recurrence;
* explicit small-prime boundary failures at multiplier 2.

The universal proof, not the finite checks, establishes the all-prime statement. The coefficient recurrence is k C_k=2N sum_{j odd<=k} b_j C_(k-j), C_0=1; the independent engine multiplies exp(2N b_j x^j/j) separately using exact rational arithmetic.

## Primary and prior-source links

- https://oeis.org/A362729 and https://oeis.org/A362727 (definitions and Bala conjectures).
- https://oeis.org/A108628 and https://oeis.org/A352654 (base identities).
- Armin Straub, *Multivariate Apéry numbers and supercongruences of rational functions*, Algebra & Number Theory 8 (2014), 1985-2008, Example 3.4: https://arxiv.org/html/1401.0854 .
- https://lefttosolve.com/p/oeis-a362729 (literal tower target).
- Prior Cartier reduction: https://github.com/rbajaj5/a183068-supercongruence/blob/main/related-results/ExponentialCoefficientCartierReduction.md .
