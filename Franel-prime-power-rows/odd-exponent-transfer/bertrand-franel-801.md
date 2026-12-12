# A finite exact search for every fixed Franel multiplier

Let \(p\) be odd, \(2\le a<p\), \(P=p^q\) with \(q\ge1\), \(U=P/p\), and \(N=aP-1\). Use the full-row transfer \(\Delta_e(z)\) and the Teichmüller branch \(0\le e<p-1\) of [batch 775](all-full-row-prime-isolation-775.md).

**Theorems.**
1. No even branch has a nonintegral rational zero in \(\mathbb Z_p\), at any eligible multiplier, prime or depth. For odd \(a,e\), this also holds when \(p>a^{\varphi(h)}\), where \(h=(p-1)/\gcd(e,p-1)\). This includes the odd quadratic branch at every eligible prime.
2. In every branch, a nonintegral rational zero \(z=m/b\), in lowest terms with \(b>1\), must satisfy \(b\le2\lfloor\log_2 N\rfloor\). In the ordinary real ordering,
\[
 -1<z<aU\lceil\log_2(2aU)\rceil+2.
\]
Together with the effective parameter bounds of [batches 798](general-eventual-rational-798.md) and [799](general-large-prime-rational-799.md), this makes the complete rational classification a **finite exact computation for each fixed multiplier**. This does not assert that those finite computations have been run for arbitrary multipliers, that the exceptions are empty, or anything about irrational roots.

## A prime from the entire upper half of the row

By Bertrand's postulate choose a prime \(\ell\) with \(aP/2<\ell<aP\); taking the integer input \(\lfloor aP/2\rfloor\) works for either parity. Then \(\ell>p\), \(\ell^2>N\), and no parent coefficient or normalizer contains \(\ell\). The only nonzero \(\ell\)-adic valuations of the child binomials \(B_j=\binom Nj\) equal one, on the symmetric interval
\[
 I=\{aP-\ell,\ldots,\ell-1\}.
\]
Indeed the first Legendre floor of \(N\) is one and the next is zero. Both first floors of \(j\) and \(N-j\) vanish exactly on \(I\). This interval contains the central index or pair of central indices.

For \(z=m/b\), adjoining the principal \(b\)-th radicals \(x_\lambda=\langle\lambda\rangle^{1/b}\) for the other primes over \(K=\mathbb Q(\mu_{\operatorname{lcm}(b,p-1)})\) gives a field \(E_0\). The discrepancy is \(L_0+x_\ell^m L_1\) with \(L_i\in E_0\). As in [batch 760](full-row-rational-isolation-760.md), \(x_\ell^m\notin E_0\): if it were, the other radical monomials span \(E_0\) and an eigenvector monomial of the same Galois character would give a ratio in \(K\). Valuing its \(b\)-th power at \(\ell\) forces \(b\) to divide the cyclotomic ramification index there. That index is one if \(\ell\nmid b\), and has \(\ell\)-valuation \(v_\ell(b)-1\) otherwise, since \(\ell\nmid p-1\); both are impossible. It suffices to show \(L_1\ne0\).

For \(j=iP+k\) set \(T_i=\binom{a-1}{i}\). Lucas gives \(B_j\equiv T_i(-1)^k\pmod p\). Reducing \(L_1\) at the selected \(p\)-adic place yields the sum of \(T_i^e(-1)^{ek}\) over \(I\), because all principal radicals reduce to one. For even \(e\), if \(I\) lies in one block, its length is \(2\ell-aP\). Otherwise, its interior full blocks contribute zero modulo \(p\), and its two reflected end fragments have the same length, congruent to \(\ell\bmod p\), and equal \(T_i\). In both cases the coefficient is \(2\ell T_i^e\ne0\bmod p\), for \(i\) the first block in \(I\).

For odd \(a,e\), reflection preserves the sign and the phase. The central block meets \(I\) in an odd number of entries and contributes \(\pm T_{(a-1)/2}^e\). In the other blocks, the local alternations contribute either zero or a signed phase; reflected blocks give twice that phase. Lift the \(h\)-th roots of unity in \(\mathbb F_p\) to complex cyclotomic roots through a prime above \(p\), and divide the sum by its central signed phase. The resulting algebraic integer is \(1+2A\) with \(A\) integral. It is nonzero since \(-1/2\) is not an algebraic integer. Every conjugate of the sum has absolute value at most \(a\), because each block contributes at most one root of unity with sign. A zero reduction would force \(p\) to divide its nonzero norm, with norm magnitude at most \(a^{\varphi(h)}\). This proves the branch criterion.

## All branches: bound the denominator by comparing radical characters

Fix a central \(j_0\in I\) with maximum binomial \(B_*=B_{j_0}\). The terms of \(L_1\) are
\[
 M_j=\omega(B_j)^e\prod_{\lambda\ne\ell}x_\lambda^{\,m v_\lambda(B_j)}\qquad (j\in I).
\]
They are eigenvectors for the abelian radical extension \(E_0/K\). If \(M_j\) and \(M_{j_0}\) have the same character, their ratio \(Y\) lies in \(K\), and \(Y^b=(B_j/B_*)^m\xi\) for a root of unity \(\xi\). The \(\ell\)-valuation cancels because both indices are in \(I\). Multiply \(Y\) by a root of unity to make it the **positive** real \(b\)-th root of \((B_j/B_*)^m\). This real root lies in a possibly larger cyclotomic field. All its conjugates are real, as complex conjugation is central in an abelian extension. The positive rational number \((B_j/B_*)^m\) has at most two real \(b\)-th roots, opposite in the two-root case, so the square of the chosen root is rational. Consequently for every rational prime \(\lambda\),
\[
 b\mid 2m\,\big(v_\lambda(B_j)-v_\lambda(B_*)\big),\quad
 \text{hence}\quad b\mid 2\,\big(v_\lambda(B_j)-v_\lambda(B_*)\big).
\]
Every individual binomial valuation is between zero and \(\lfloor\log_2 N\rfloor\): each prime-power floor difference is zero or one, and only powers at most \(N\) contribute. If \(b\) exceeds twice this bound, any term with the central character must have \(B_j=B_*\). The central character component then consists of one or two **identical** nonzero central terms, so \(L_1\ne0\). The same proof gives a sharper individual sieve: for the selected \(\ell\), some noncentral \(j\in I\) must have \(b\) dividing twice the gcd of the prime-valuation differences for \(B_j/B_*\).

## An effective real bound on the exponent

Put \(N_T=aT-1\) and \(b_T(j)=2^{-N_T}\binom{N_T}{j}\) for \(T=U,P\). Under any one complex embedding, vanishing of the transfer forces equality of two sums with term magnitudes \(b_T(j)^z\) and phases of modulus one. Equal binomials in the same row have the same phase. This follows by normalizing both sums by the same principal power of \(2^{-N_P}\): the Teichmüller factors affect phase only.

For \(z=-r\le-1\), scale the magnitudes by \(2^{-rN_P}\). The two child endpoints contribute two equal units of total magnitude 2. The other child terms total at most \((N_P-1)N_P^{-r}<1\), and all parent terms at most \(aU\,2^{-r(N_P-N_U)}<1\). Thus equality is impossible.

For \(z\ge M=aU\lceil\log_2(2aU)\rceil+2\), write \(x_T=\max_j b_T(j)\). Noncentral parent probabilities are at most \((1-1/(aU))x_U\), by the adjacent coefficient ratios. The sum of those terms has magnitude less than \(x_U^z/2\), whereas the central terms contribute at least \(x_U^z\). On the child side the total is at most \(x_P^{z-1}\). As in batch 799, telescoping the squared ratios \(((2h+1)/(2h+2))^2\le(2h+1)/(2h+3)\) of central probabilities yields \(x_P/x_U\le\sqrt{(aU+1)/(aP+1)}\le1/\sqrt a\). Therefore \(x_P^{z-1}<x_U^z/2\), using \(x_U\ge1/(aU)\) and \(a\ge2\). This also rules out equality.

## Exact decision and replay

Batches 798–799 leave finitely many effectively bounded \((p,q)\) for a fixed \(a\). The new denominator and real magnitude bounds give finitely many rational exponents at those profiles. Equality for each is decidable, for example by computing the selected principal radicals modulo \(p^k\) using Hensel lifting. To make this an exact zero test, first multiply the discrepancy by \(D^{|m|}\), with \(D=R\) times the product of the positive binomial entries in both rows. The result is integral at all primes because each scaled radical term has integral \(b\)-th power. In a field containing these terms, use degree bound \(\varphi(p-1)b^L\) where \(L\) counts radical generators; every conjugate has magnitude at most \((aP+aU)(D+1)^{2|m|}\). A nonzero norm has magnitude at most the latter bound raised to the degree bound, but a zero residue modulo \(p^k\) at the selected \(\mathbb Q_p\) embedding forces the norm to be divisible by \(p^k\). Choose \(p^k\) greater than the norm bound. This procedure is finite, even when too expensive to be a practical search.

The [exact replay](verify-bertrand-franel-801.cjs) checks the valuation support by 5,337,264 literal Legendre floors, and checks 48,663 even residues and 642 odd quadratic residues on the first, middle and last available upper-half primes for the stated bounded profiles. The denominator theorem and large-exponent bounds are analytic and do not depend on the replay.

The same replay computes the gcd sieve for 1,324,172 noncentral ratios across 759 profiles, all with gcd one, ruling out denominators above two there. For \(b=2\), a ratio of terms in the same central character forces the square root of the positive squarefree kernel \(f\) of \(B_j/B_*\) into \(\mathbb Q(\mu_{2(p-1)})\): absorb a square root of the Teichmüller phase and use that \(m\) is odd. For \(f>1\), the [quadratic discriminant, equivalently the primitive quadratic character conductor](https://math.stanford.edu/~conrad/248APage/handouts/quadchar.pdf), must divide \(2(p-1)\). For \(f=1\) the test is automatically inconclusive for that ratio. This stricter sieve rules out denominator two at one or more sampled primes \(\ell\) in 753 of the 759 profiles, including all 364 odd-multiplier profiles in the sample. The six other profiles are exceptions to this screen, not examples of roots.
