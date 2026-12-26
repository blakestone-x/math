# Exact Green–Kubo zeta identity for arbitrary fractional exponent via rank-one spectral compression

Complete mathematical proof of the mathematical identity explicitly left open by Aritra Kundu, Cédric Bernardin, Keji Saito, Anupam Kundu and Abhishek Dhar, *Fractional equation description of an open anomalous heat conduction set-up*, J. Stat. Mech. (2019) 013205 (DOI 10.1088/1742-5468/aaf630), arXiv:1808.10870v1, https://arxiv.org/pdf/1808.10870 , section 4.3, numbered page 18, equations (51)–(55). Independent internal mathematical audits passed; publication priority remains provisional, no external peer review or microscopic heat-transport validation. Primary source directly checked 26 December 2026. Their authors numerically conjecture the equality of the two displayed expressions for the whole interval beta in (1/2,3/2), and state that proving it remains open. We prove it exactly on that entire interval, with absolute convergence of all sums. The mathematical mechanism is a general rank-one projection identity, not a new physical law.

## 1. Source identity and exact statement

Put lambda_l=(pi l)^2 for positive odd integers l. For beta between 1/2 and 3/2 define d_l=lambda_l^beta and b_l=lambda_l^(beta-1). Let mu_(2n) (n>=1) be the ordered positive zeros of

    sum_(l odd>=1) 1/(d_l-mu)=0,                                 (S)

and set

    chi_(2n,l)=D_(2n)/(d_l-mu_(2n)),
    D_(2n)=[sum_(l odd) 1/(d_l-mu_(2n))²]^(-1/2).

These are exactly source (53)–(55), with the same indexing of even mode labels. The source conventions lambda_l=(pi l)^2 are stated near the introduction and Eq. (7). The precise theorem is

  8(1-2^(2 beta-4)) pi^(2 beta-4) zeta(4-2 beta)
     - sum_(n>=1) sum_(l,l' odd>=1)
           8 chi_(2n,l) chi_(2n,l') / [mu_(2n) (lambda_l lambda_l')^(1-beta)]
   =  1/[8 (2^(2 beta)-1) (2pi)^(-2 beta) zeta(2 beta)].          (1)

All terms of the triple series have absolutely summable magnitudes, not just the iterated quadratic grouping. This proves the source Eq. (51) versus Eq. (52) equality in its full proposed open interval. The source interprets these quantities as linear steady response and equilibrium current fluctuation within its fractional description; the present proof only evaluates these exact mathematical expressions. It does not assert a microscopic realization of arbitrary beta, an experimental result, or the separate section 4.4 nonequilibrium correlation conjecture.

## 2. General rank-one spectral identity

The following mathematical statement is convenient independently of the physical variables. Let (d_j)_(j>=1) be strictly increasing positive real numbers tending to infinity with sum_j 1/d_j finite. Let (b_j) be real numbers with sum_j b_j²/d_j finite. Define

    S(mu)=sum_j 1/(d_j-mu).

On every interval between successive poles d_n,d_(n+1), this is continuous and strictly increasing. Indeed the tails converge uniformly on every compact interval away from poles because d_j→∞ and sum 1/d_j finite; each summand derivative 1/(d_j-mu)^2 is positive, and strictly increasing on each interval. At d_n+ the nth term tends to minus infinity and at d_(n+1)- the (n+1)th term tends to plus infinity; all other terms have finite limits, with uniformly convergent tails. Thus exactly one real zero mu_n in each open interval, and none below d_1 (all summands positive there). Define

    c_n=[sum_j (d_j-mu_n)^(-2)]^(-1/2),
    x^(n)_j=c_n/(d_j-mu_n).

These real vectors are normalized in ordinary sequence l². We prove

    sum_j b_j²/d_j - sum_(n>=1) (sum_j b_j x^(n)_j)^2/mu_n
       = (sum_j b_j/d_j)^2/(sum_j 1/d_j).                        (2)

The inner sums on the left converge absolutely by weighted Cauchy–Schwarz, and the outer sum of nonnegative squares converges.

Proof. Work in the real Hilbert space l²(N) with its ordinary inner product. Put v_j=d_j^(-1/2); by assumption v is a nonzero vector in l². Let M=v^perp, and let P be the orthogonal projection onto M. Let T be the diagonal bounded compact operator with diagonal 1/d_j. This is compact since its finite coordinate truncations converge to it in operator norm. On M define A=P T|_M. It is self-adjoint on M, compact and positive, since for u in M,

    <u,A u>=<u,T u>=sum_j u_j²/d_j>0     when u≠0.

It therefore has no kernel; by the spectral theorem for compact self-adjoint operators its positive eigenvectors form an orthonormal basis of M. We identify them explicitly.

If A y=kappa y for y≠0 in M, then kappa>0 and Ty-kappa y is a scalar multiple c v. (The coefficient is some real number because all operators are real.) Put z_j=y_j/sqrt(d_j). Coordinatewise,

    (1-kappa d_j) z_j = c.                                   (3)

Let mu=1/kappa. If mu=d_i for some i, then (3) forces c=0, and z_j=0 for j≠i. But y perpendicular to v means sum_j z_j=0, forcing z_i=0; contradiction. (The sum converges absolutely since v,y in l².) If mu is not a pole, c cannot vanish, since then all z_j vanish. Thus z is a nonzero scalar multiple of the sequence 1/(d_j-mu), and the orthogonality condition is exactly S(mu)=0. Since mu is positive, all real eigenvalues arise from the roots above.

Conversely, for each root mu_n, set

    y^(n)_j = sqrt(d_j) x^(n)_j/sqrt(mu_n).

This is in l²: for large j, d_j/(d_j-mu_n)^2 ≤4/d_j, summable. It lies in M by the secular equation. Its norm equals 1 because

    sum_j d_j (x^(n)_j)^2
        = mu_n sum_j (x^(n)_j)^2
          + c_n² sum_j 1/(d_j-mu_n)
        = mu_n.

Both series used are convergent, and the equality follows by termwise d_j=(d_j-mu_n)+mu_n. The difference (T-1/mu_n) y^(n) is a fixed multiple of v, so A y^(n)=y^(n)/mu_n. The eigenspace is one-dimensional by (3); since every eigenvalue has already been identified, the sequence y^(n) is a complete orthonormal basis of M. This also directly justifies the completeness of the normalized secular-root eigenvectors in the required weighted space, without assuming completeness of a formal truncated matrix.

Now put w_j=b_j/sqrt(d_j), which belongs to l² by hypothesis. The coefficient against y^(n) is

    <w,y^(n)> = (sum_j b_j x^(n)_j)/sqrt(mu_n).

Its inner sum is absolutely convergent by weighted Cauchy–Schwarz and the computed weighted norm of x^(n). Parseval on M yields

    sum_n (sum_j b_j x^(n)_j)^2/mu_n = ||P w||².

The difference from ||w||² is exactly the squared norm of projection onto the one-dimensional orthogonal complement, span(v):

    ||w||²-||P w||² = |<w,v>|²/||v||²
                    = (sum_j b_j/d_j)^2/(sum_j 1/d_j).

The cross sum on right is absolutely convergent by ordinary Cauchy–Schwarz in l². This proves (2). The physical identity is a direct specialization of this rank-one complement formula.

## 3. Specialization and exact evaluation of constants

Index j>=1 corresponds to odd l=2j−1. Set d_j=lambda_(2j−1)^beta and b_j=lambda_(2j−1)^(beta−1). The hypotheses hold because

    sum_(l odd) 1/d_l = sum_(l odd) lambda_l^(-beta) < infinity iff beta>1/2,
    sum_(l odd) b_l²/d_l = sum_(l odd) lambda_l^(beta−2) < infinity iff beta<3/2.

Strict ordering and divergence of d_j hold because beta>0. The roots mu_n and vectors x^(n) correspond exactly to source mu_(2n) and chi_(2n,l). The general identity (2) reads

    sum_(l odd) lambda_l^(beta−2)
      − sum_(n>=1) [sum_(l odd) lambda_l^(beta−1) chi_(2n,l)]²/mu_(2n)
        = (sum_(l odd) lambda_l^(-1))² / (sum_(l odd) lambda_l^(-beta)).   (4)

The elementary odd-integer zeta sums are

    sum_(l odd) lambda_l^(beta−2)
      = pi^(2beta−4)(1−2^(2beta−4)) zeta(4−2beta),
    sum_(l odd) lambda_l^(-1)
      = pi^(-2)(1−2^(-2)) zeta(2)=1/8,
    sum_(l odd) lambda_l^(-beta)
      = pi^(-2beta)(1−2^(-2beta)) zeta(2beta)
      = (2^(2beta)−1)(2pi)^(-2beta) zeta(2beta).

Multiply (4) by 8 and expand the square (justified further below). The result is precisely (1), as claimed.

For clarity, no normalization of Fourier coefficients has been changed: all factors of 8 and odd/even indices are those in source equations (51)–(55). At beta=1 each sum can also be evaluated explicitly and the right side equals 1, agreeing with the usual diffusive constant in the source normalization.

## 4. Absolute convergence of the displayed triple series

The general identity already proves (1) in its natural iterated interpretation (outer sum of normalized squared inner series). Here we also prove absolute convergence of the entire sum over n,l,l', to eliminate any ambiguity of summation order. With ordinary index j=(l+1)/2 and p=2beta in (1,3), constants depending only on beta give

    d_j = (pi(2j−1))^p ~ constant * j^p,
    |b_j| = (pi(2j−1))^(p−2) ≤ C j^(p−2).

There are constants c,C>0 with c j^p≤d_j≤C j^p. Root interlacing gives d_n<mu_n<d_(n+1) and hence mu_n asymptotic to a constant times n^p. The normalization c_n obeys

    c_n ≤ min(mu_n−d_n, d_(n+1)−mu_n)
        ≤ d_(n+1)−d_n ≤ C n^(p−1),

by the particular nth and (n+1)th terms in the normalizing sum and the mean value theorem. Also |x^(n)_j|≤1 for all j.

For j=n or n+1, contribution to sum_j |b_j x^(n)_j| is ≤C n^(p−2). For n/2<j≤2n+2 excluding n,n+1, the differences from the intervening poles satisfy

    |d_j−mu_n| ≥ c n^(p−1) min(|j−n|, |j−n−1|),

with min at least 1. This follows by summing the successive gap lower bound c n^(p−1) over the intervening indices on this comparable-index interval (using the mean value theorem for x^p). Thus in this range the sum is bounded by C n^(p−2)(1+log n), summing the reciprocal distances. For j≤n/2 and sufficiently large n, d_j≤(say) (3/4)^p d_n, so |d_j−mu_n|≥c n^p. The contribution there is at most

    C n^(p−1) / n^p * sum_(j≤n/2) j^(p−2) ≤ C n^(p−2),

because p>1. For j>2n+2, mu_n<d_(n+1)≤(3/4)^p d_j, so |d_j−mu_n|≥c j^p; contribution ≤C n^(p−1) sum_(j>2n+2) j^(-2)≤C n^(p−2). Constants absorb finitely many n and integer endpoints. Therefore

    sum_j |b_j x^(n)_j| ≤ C n^(p−2)(1+log n).

The full sum of absolute values of the triple series (without its harmless factor8) equals, by nonnegative Tonelli,

    sum_n (1/mu_n)(sum_j |b_j x^(n)_j|)²
       ≤ C sum_n n^(p−4)(1+log n)^2 < infinity,

since p<3. Hence no conditional regrouping or regularization is needed anywhere in the full claimed interval. The endpoint conditions beta>1/2 and beta<3/2 have not been silently relaxed; at endpoints the displayed original zeta terms or secular sums can cease to converge.

## 5. Source comparison, novelty and limitations

The authors' arXiv §4.3 is a direct mathematical open statement for (51)–(52) and interval (1/2,3/2). Their secular eigenvectors and interlacing representation are credited; we use them as definitions and independently prove the completeness and exact sum identity. The general compact self-adjoint spectral theorem and Parseval are classical and are not claimed new. The contribution is this exact evaluation of their stated zeta/secular-root identity, via recognizing the missing rank-one direction, plus the full convergence justification.

Internal repository exact search 1808.10870 returned no matching result. Conventional searches by source ID, title, Green-Kubo identity, arbitrary fractional power and spectral-root words retrieved the 2019 paper, author Kundu's 2019 thesis repeating the question, background Green-Kubo results and a 2026 boundary thermalization paper concerning a different hydrodynamic-limit problem. No exact previous proof identified in these conventional searches. Specialist priority archives not asserted checked. No claim to exhaustive priority or peer-reviewed resolution. The separate §4.4 NESS-correlation conjecture, arbitrary-exponent microscopic models, finite-chain simulation properties, or device-level heat transport are not proved by this mathematical sum identity.

References:
- A. Kundu, C. Bernardin, K. Saito, A. Kundu, A. Dhar, Fractional equation description of an open anomalous heat conduction set-up, J. Stat. Mech. (2019), DOI 10.1088/1742-5468/aaf630; arXiv:1808.10870, https://arxiv.org/pdf/1808.10870 , §4.3, Eqs. (51)–(55).
- A. Kundu, Analytically tractable models of anomalous transport, PhD thesis, 2019, https://thesis.icts.res.in/sites/default/files/2019-04/dissertation%28Aritra%20Kundu%29.pdf , repeats the mathematical conjecture.
