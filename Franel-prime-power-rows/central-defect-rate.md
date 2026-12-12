# Sharp stability rate for the central-binomial branch

Use \(C_q=(D_{ap^q}(2)-D_{ap^{q-1}}(2))/p^{3q}\) from [the general stability theorem](eventual-cubic-defect.md), where \(p\ge5\), \(p\nmid a\), and \(q\ge1\). Put \(B_q=\binom{2ap^q}{ap^q}\), \(\delta=1\) for \(p=5\) and \(0\) otherwise, and
\[
 \theta_p=\frac{p^\delta}{p}\sum_{i=1}^{p-1}i^{-4}\pmod p.
\]
The previously proved cubic tower determines the valuation of \(D_{ap^q}(2)-D_{ap^{q-1}}(2)\). The following result instead determines how fast its **normalized** defect stabilizes.

**Theorem.** For every \(q\ge1\),
\[
 \frac{C_{q+1}-C_q}{ B_{q-1}p^{2q-\delta}}
    \equiv -\frac34 a^5\theta_p\pmod p .
\]
In particular, for \(p=5\) the valuation is exactly \(2q-1+v_p(\binom{2a}{a})\); for \(p\ge7\) the valuation is at least \(2q+v_p(\binom{2a}{a})\), with equality if and only if \(\sum_{i=1}^{p-1}i^{-4}\not\equiv0\bmod p^2\). The same leading digit and exact valuations hold for the **limit error** \(C_\infty-C_q\) whenever \(\theta_p\ne0\), since all subsequent differences are at least two powers deeper.

**A higher-precision form.** The centered harmonic means \(\eta_{4,q}\) defined below converge to a limit \(\Lambda_{4,p}\in p^{-\delta}\mathbb Z_p\), independent of \(a\), and
\[
 \frac{C_{q+1}-C_q}{B_{q-1}p^{2q}}\equiv \frac34 (p^2-1)a^5\Lambda_{4,p}\pmod {p^q}.
\]
This is a congruence in \(\mathbb Q_p\), allowing valuation \(-1\) at \(p=5\). In particular if \(\Lambda_{4,p}\ne0\), once \(q>v_p(\Lambda_{4,p})\) the exact valuation is \(2q+v_p(\binom{2a}{a})+v_p(\Lambda_{4,p})\); if \(\Lambda_{4,p}=0\) the increments are at least \(3q+v_p(\binom{2a}{a})\). No general claim about nonvanishing of \(\Lambda_{4,p}\) is needed.

## Proof

For \(r=2\), Vandermonde gives \(D_n(2)=-\binom{2n}{n}/2\). If \(N=ap^q\), dividing the binomial product at levels \(q\) and \(q-1\) cancels precisely the nonunit indices. The last factor of the original product, from index \(N\), cancels too, so
\[
 G_q=\log(B_q/B_{q-1})=\sum_{\substack{0<i<N\\p\nmid i}}\log(1+N/i).
\]
Center at \(t_i=i-N/2\), a unit. Since \(i\mapsto N-i\) exchanges \(t_i,-t_i\), use
\(\log(1+N/i)=\log(1+3N/(2t_i))-\log(1+N/(2t_i))\) and average it with the reflected term. Write
\[
 \eta_{d,q}=\frac1N\sum_{\substack{0<i<N\\p\nmid i}}t_i^{-d}.
\]
We obtain the exact expansion
\[
 \frac{G_q}{p^{3q}}
 =-\sum_{j\ge1}\frac{9^j-1}{2j4^j}\,a^{2j+1}p^{(2j-2)q}\eta_{2j,q}.
 \tag{1}
\]
In general \(v_p(\eta_{d,q})\ge-1\), and it is at least zero if \(p-1\nmid d\). To see the first bound, the unit residues given by the \(t_i\) consist of \(a\) copies of a full block modulo \(p^q\). A full block's inverse-power sum is divisible by \(p^{q-1}\) by induction: replacing each unit modulo \(p^{q-1}\) by its \(p\) lifts, the linear Taylor term vanishes modulo \(p^q\) because the shifts \(j\) sum to a multiple of \(p\); higher terms also vanish. The second bound follows by permuting units by a multiplier whose \(d\)th power is not 1 modulo \(p\).

In the centered block for \(pN\), split into \(p\) translates of the \(N\)-block by \(jN\), for \(j=-(p-1)/2,\dots,(p-1)/2\). The odd powers of the shifts cancel exactly; the average of the squared shifts is \((p^2-1)/12\). For any even \(d\), the resulting expansion is
\[
 \eta_{d,q+1}-\eta_{d,q}
 =\sum_{k\ge1}\binom{d+2k-1}{2k}N^{2k}
            \left(\frac1p\sum_j j^{2k}\right)\eta_{d+2k,q}.
\]
Each averaged shift sum has valuation at least \(-1\) and is integral if \(p-1\nmid 2k\). Thus
\[
 \eta_{2,q+1}-\eta_{2,q}\equiv (p^2-1)N^2\eta_{4,q}/4
       \pmod {p^{2q-\delta+1}},\qquad
 \eta_{4,q+1}-\eta_{4,q}\in p^{2q-1}\mathbb Z_p. \tag{2}
\]
For the first congruence, the \(k=2\) term has valuation at least \(4q-1\) for \(p\ge7\) and \(4q-2\) for \(p=5\); terms \(k\ge3\) have valuation at least \(6q-2\). For the second, the \(k=1\) average is integral and the terms \(k\ge2\) have valuation at least \(4q-2\).

In particular \(p^\delta\eta_{4,q}\equiv\theta_p\bmod p\): (2) reduces to \(q=1\), then split the \(ap\) block into the \(a\) centered translates of the \(p\)-block. Any odd Taylor term sums to zero over the centered \(p\)-block (the summand is odd under \(i\mapsto p-i\)); terms in degree at least 2 gain at least \(2-1=1\) after normalizing by \(p\). Removing the original centering by \(p/2\) at \(q=1,a=1\) changes the sum divided by \(p\) by a multiple of \(p\), because the linear term is a multiple of the inverse-fifth-power sum modulo \(p\) and higher terms gain a power directly. For \(p=5\), \(\theta_p=-1\) since every nonzero residue has fourth power 1.

Truncate (1) at \(j=2\); its tail has valuation at least \(2q+1\) using \(v_p(\eta_{2j,q})\ge-1\) and \((2j-2)q-v_p(j)-1\ge2q+1\) for \(j\ge3\). Accordingly,
\[
 G_q/p^{3q}\equiv-a^3\eta_{2,q}-(5/4)a^5p^{2q}\eta_{4,q}\pmod{p^{2q-\delta+1}}.
\]
Subtract the adjacent levels using (2); the difference is \(-(3/2)(p^2-1)a^5p^{2q}\eta_{4,q}\) to this precision. Also \(G_q\in p^{3q}\mathbb Z_p\) by (1), so replacing \(G_q\) by \(\exp(G_q)-1\) in the normalized expression adds an error divisible by \(p^{3q}\). Finally
\[
 C_q=-\frac{B_{q-1}}2\,\frac{\exp(G_q)-1}{p^{3q}},
 \qquad B_q/B_{q-1}\equiv1\bmod p^{3q}.
\]
In the difference \(C_{q+1}-C_q\), replace \(B_q/B_{q-1}\) by 1 to precision \(p^{2q-\delta+1}\) after dividing by \(B_{q-1}\). This gives the displayed coefficient \(-(3/4)a^5\theta_p\bmod p\). The valuation of \(B_{q-1}\) is the valuation of \(\binom{2a}{a}\) by Legendre's formula (appending zero base-\(p\) digits changes no carries).

For the higher-precision form, all the errors in (2)'s first congruence are in \(p^{3q}\mathbb Z_p\): the apparent \(p=5\) bound \(4q-2\) improves to \(4q-1\) by the factor \(\binom54=5\) of the \(k=2\) term. In (1), the same logarithmic tail is in \(p^{3q}\mathbb Z_p\): \(j=3\) has valuation at least \(4q-1\), and \(j\ge4\) satisfies \((2j-2)q-v_p(j)-1\ge3q\). The bound on consecutive \(\eta_{4,q}\)'s in (2) proves convergence with error valuation at least \(2q-1\). Splitting the centered \(ap^q\)-block into \(a\) centered \(p^q\)-blocks yields precisely the same bound on the difference of their means, by odd-moment cancellation and the factor \(p^{2q}\) in every remaining shifted term, so the limit is independent of \(a\). Thus replacing \(\eta_{4,q}\) by its limit in the normalized difference incurs an error at least \(4q-1\ge3q\) before dividing by \(p^{2q}\); the exponential and binomial-ratio errors were already divisible by \(p^{3q}\). This establishes the higher-precision congruence.

**Classical context.** The input binomial quotient is in the Jacobsthal–Kazandzidis family; see [Kazandzidis’s original paper](https://hdml.di.ionio.gr/pdfs/journals/994.pdf) and [Robert’s discussion of the p-adic gamma expression](https://www.sas.rochester.edu/mth/sites/doug-ravenel/otherpapers/robert.pdf#page=396). The statement here concerns consecutive *normalized* cubic defects; the proof directly isolates their quintic harmonic coefficient and does not assert priority over consequences of the classical gamma expansion. The [modular checker](verify_central_defect_rate.js) compares direct binomial products to the higher-precision congruence.

For example, direct inverse-power summation gives \(\theta_{37}=0\) and \(\eta_{4,2}\equiv 222=6\cdot37\pmod {37^2}\) for \(a=1\). Since \(v_{37}(\Lambda_{4,37}-\eta_{4,2})\ge3\), the rate at \(p=37\) is exactly \(2q+1+v_{37}(\binom{2a}{a})\) for every \(q\ge2\). This is a genuine extra digit beyond the usual \(p\ge7\) rate.
