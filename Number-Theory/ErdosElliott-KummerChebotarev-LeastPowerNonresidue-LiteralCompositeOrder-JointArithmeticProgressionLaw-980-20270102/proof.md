# Least power nonresidues at all contributing primes: exact joint laws in arithmetic progressions

Blake Stone — January 2, 2027.

## 1. Scope and main theorem

Let \(k\ge2\). For a rational prime \(p\), let \(N_k(p)\) be the least positive integer whose residue modulo \(p\) is not a \(k\)-th power, if one exists, and set \(N_k(p)=0\) otherwise. In the multiplicative group \(\mathbf F_p^\times\), writing \(d=\gcd(k,p-1)\), the \(k\)-th powers are exactly the \(d\)-th powers. Thus
\[
N_k(p)=\begin{cases}0&d=1,\\N_d(p)&d>1.\end{cases}                 \tag{1}
\]
The least nonresidue, when positive, is prime: if it were composite, its smaller prime factors would all be powers, and therefore so would their product. The residue zero is always a power, so the least nonresidue lies in \([2,p-1]\).

Erdős asked in 1961/1965 for a mean asymptotic for the least \(k\)-th power nonresidue of each prime. Elliott's celebrated 1967 theorem uses the convention that the least nonresidue is set to zero unless \(p\equiv1\pmod k\), and proves much stronger scalar moments under that convention. The two conventions agree for prime \(k\), but for composite \(k\) the literal definition (1) may contribute on additional cyclotomic classes. We prove the literal form (including its positive exact constant) as a consequence of the classical theorem, and give the full joint law for arbitrary fixed orders and arbitrary fixed reduced prime progressions. The historical restricted mean is not new, and the extension is an elementary application of the classical moment theorem and Kummer independence, rather than a new large-sieve bound.

Fix \(r\ge1\), integers \(k_1,\ldots,k_r\ge2\), a modulus \(m\ge1\), and a reduced class \(a\pmod m\). Put
\[
L=\operatorname{lcm}(m,k_1,\ldots,k_r),\qquad
F=\mathbf Q(\zeta_L),\qquad
F_0=F(q^{1/L}:q\text{ prime},\ q\mid L).
\]
Use positive real roots, and let \(G_0=\operatorname{Gal}(F_0/\mathbf Q)\). For \(\sigma\in G_0\) write \(t(\sigma)\in(\mathbf Z/L)^\times\) for its cyclotomic exponent, so \(\sigma\zeta_L=\zeta_L^t\). Define
\[
G_{0,a}=\{\sigma\in G_0:t(\sigma)\equiv a\pmod m\}.
\]
This set is nonempty: the reduction map of unit groups is surjective, and Galois restriction to the cyclotomic field is surjective. For modulus one the congruence is vacuous.

**Theorem 1 (explicit joint law).** Sample \(\sigma\) uniformly from \(G_{0,a}\). Let \(d_i=\gcd(k_i,t(\sigma)-1)\), independent of the chosen representative of \(t\). For each prime \(q\mid L\), define the label \(X_q\in\mathbf Z/L\) by
\[
\sigma(q^{1/L})=\zeta_L^{X_q}q^{1/L}.
\]
For every other prime \(q\nmid L\), sample \(X_q\) independently and uniformly in \(\mathbf Z/L\), independently also of \(\sigma\). Define
\[
Z_i=\begin{cases}
0&d_i=1,\\
\min\{q\text{ prime}:X_q\not\equiv0\pmod{d_i}\}&d_i>1.
\end{cases}                                                     \tag{2}
\]
The minimum is almost surely finite. Under the uniform law on primes \(p\le x\) with \(p\equiv a\pmod m\), the joint distribution of
\((N_{k_1}(p),\ldots,N_{k_r}(p))\) converges to that of \((Z_1,\ldots,Z_r)\) in total variation.

In addition, write
\[
b_* = \min\{4e^{1-1/d}: d\ge2,\ d\mid k_i\text{ for some }i\}.
\]
For every nonnegative real \(b<b_*\), and every function \(f:\mathbf N_0^r\to\mathbf R\) with \(|f(z)|\le C(1+\max_i z_i)^b\), the empirical expectation tends to \(\mathbf E f(Z)\). In particular all mixed nonnegative real moments of total degree below \(b_*\) converge, and the limiting law itself has moments of every finite order.

A larger valid moment range on a *fixed* progression is obtained by minimizing only over active values \(d=\gcd(k_i,t-1)>1\) for unit classes \(t\equiv a\pmod m\). If no such value exists, the limiting vector and all actual vectors except finitely many primes are identically zero; that progression has no moment restriction.

The result is unconditional. Its exact moment range is inherited from Elliott and no claim is made that it is optimal. For distributions and bounded test functions it requires only Chebotarev and elementary radical independence.

## 2. Exact Kummer independence outside the ramified primes

Let \(q_1,\ldots,q_h\) be any distinct rational primes not dividing \(L\). We claim
\[
[F_0(q_1^{1/L},\ldots,q_h^{1/L}):F_0]=L^h.                     \tag{3}
\]
Indeed, the cyclotomic field \(F\) is unramified outside primes dividing \(L\). The discriminant of \(X^L-q\) is, up to sign, \(L^Lq^{L-1}\), so its root field is unramified outside \(qL\). Composita of extensions unramified at a given prime remain unramified there, by the corresponding fact for their local completions. Thus the field
\(F_j=F_0(q_1^{1/L},\ldots,q_j^{1/L})\) is unramified at \(q_{j+1}\). At each prime of \(F_j\) over \(q_{j+1}\), normalize its discrete valuation to value group \(\mathbf Z\). The valuation of \(q_{j+1}\) is exactly one. The polynomial \(X^L-q_{j+1}\) is Eisenstein at this valuation, irreducible over the completion, hence over \(F_j\). Induction proves (3). All these fields are Galois over \(\mathbf Q\), since they contain the roots of unity and the full radical conjugate sets.

Let \(F_h\) denote the field in (3). Restriction induces an exact sequence
\[
1\longrightarrow \operatorname{Gal}(F_h/F_0)
\longrightarrow \operatorname{Gal}(F_h/\mathbf Q)
\longrightarrow G_0\longrightarrow1.
\]
The first group injects into \((\mathbf Z/L)^h\) by its independent exponents on the radicals of the \(q_j\). By (3) the injection is a bijection, and composition adds exponents because it fixes \(\zeta_L\). For any fixed \(\sigma\in G_0\), its extensions to \(F_h\) form a coset of this kernel. Their radical label vectors therefore run exactly once through \((\mathbf Z/L)^h\). To see this directly, composing on the left with a kernel element adds its label to each existing label; there are \(L^h\) choices. Thus conditional on a finite base Frobenius element, all unramified labels are independent uniform residues, even though the labels at primes dividing \(L\) need not be independent or uniform.

This last qualification is essential: for instance \(\sqrt2\in\mathbf Q(\zeta_8)\), so a uniform label mod eight for \(q=2\) on a split cyclotomic class would be wrong. The finite field \(F_0\) retains all such entanglement exactly.

## 3. Frobenius and the full joint law

Fix a prime cutoff \(Y\) and let \(q_1,\ldots,q_h\) be exactly the primes \(q\le Y\) not dividing \(L\). All primes \(p\) except the finitely many ramified primes in \(F_h\) have a Frobenius conjugacy class there. Choose a Frobenius element \(\tau\) at one prime above \(p\). Its cyclotomic exponent is \(p\pmod L\). Put \(d_i=\gcd(k_i,p-1)\). If \(d_i>1\), it fixes \(\zeta_{d_i}\), and on the chosen \(d_i\)-th root of \(q\) it acts by multiplying by \(\zeta_{d_i}^{X_q}\) where \(X_q\) is its label mod \(L\). This follows by raising the \(L\)-th root of \(q\) to the \(L/d_i\)-th power. For every \(q\le Y\), \(q\ne p\), the condition that \(q\) be a \(d_i\)-th power in \(\mathbf F_p^\times\) is precisely that Frobenius fix a root of \(X^{d_i}-q\). Ramification exclusions ensure its roots have distinct reductions, and its roots are all fixed or all nonfixed because Frobenius fixes \(\zeta_{d_i}\). Therefore this condition is exactly
\[
X_q\equiv0\pmod{d_i}.                                         \tag{4}
\]
It is conjugacy invariant, regardless of which prime above \(p\) was chosen.

For clarity, the conjugacy invariance also follows algebraically. If an automorphism with cyclotomic exponent \(u\) and radical label \(y_q\) conjugates an element with exponent \(t\) and radical label \(x_q\), the new label is \(u x_q+(1-t)y_q\pmod L\), while the exponent remains \(t\). Since \(u\) is invertible mod each \(d_i\) and \(d_i\mid1-t\), (4) is preserved.

Chebotarev for the finite Galois field \(F_h/\mathbf Q\) now states that the prime density of any such invariant event is its number of group elements divided by the group order. Restricting to \(p\equiv a\pmod m\) restricts to the cyclotomic event \(t\equiv a\pmod m\), of density \(1/\varphi(m)\), by the prime number theorem for fixed reduced progressions or by Chebotarev in \(\mathbf Q(\zeta_m)\). Dividing by this density yields the uniform law on the corresponding set of group elements. Section 2 shows that this finite law is exactly the distribution obtained in Theorem 1 by first sampling \(\sigma\) from \(G_{0,a}\), then sampling all unramified prime labels up to \(Y\) independently.

This proves convergence of each capped vector where every component above \(Y\) is represented by a separate overflow symbol. To remove that cap, condition in the model on \(\sigma\). For a component with \(d_i>1\), the probability that it has no hit among the \(J(Y)=\#\{q\le Y:q\nmid L\}\) unramified labels is \(d_i^{-J(Y)}\). Thus
\[
\Pr(\max_i Z_i>Y)\le r2^{-J(Y)}\longrightarrow0.               \tag{5}
\]
The actual probability of the same overflow event converges to the model probability for each fixed \(Y\) by the finite law. Hence the total variation distance of the full laws is bounded by the finite-cutoff total variation distance plus the two overflow probabilities; first let \(x\to\infty\), then \(Y\to\infty\). This proves the distribution assertion. Bound (5) has an exponentially decreasing tail in the prime index; the prime number theorem implies that every finite positive moment is finite in the limiting model.

## 4. Uniform integrability from the exact classical theorem

For \(d\ge2\), write \(E_d(p)=N_d(p)\) at primes \(p\equiv1\pmod d\) and \(E_d(p)=0\) otherwise. Elliott's original Acta Arithmetica article, Theorem 1, printed p.131, explicitly uses this convention and gives
\[
\sum_{p\le x} E_d(p)^c\sim C_{d,c}\frac{x}{\log x}
\qquad(0<c<4e^{1-1/d}).                                       \tag{6}
\]
We use only the resulting uniform upper bound, not Elliott's explicit restricted constants. The original scanned theorem and the author's 1968 corrigendum were directly inspected. The corrigendum repairs the radical lemmas and a displayed constant, and explicitly says the change does not affect succeeding arguments; the theorem's moment range is unchanged. No use is made of an uncorrected radical formula.

Identity (1) implies, for \(c>0\),
\[
N_{k_i}(p)^c\le\sum_{d\mid k_i,\ d>1} E_d(p)^c.                \tag{7}
\]
Indeed the active gcd divides \(k_i\) and makes \(p\equiv1\pmod d\). By (6), for any \(b<c<b_*\), summing (7) over primes in the fixed progression and dividing by its prime count gives an \(O(1)\) bound on the expectation of \((1+\max_i N_{k_i})^c\). This is an upper bound by the global nonnegative sum, so requires no uniformity in Elliott over progressions and no independence assumption on large least nonresidues. For the optional stronger progression-dependent range, omit from (7) all divisors that cannot occur as a gcd on that progression for primes not dividing \(L\); the finite excluded primes make no difference.

The inequality \((1+u)^b\mathbf1_{u>Y}\le(1+Y)^{b-c}(1+u)^c\) proves uniform integrability for the growth class in Theorem 1. Apply finite-law convergence to \(f\) restricted to the finite cube, then remove the restriction, using (5) or the finite model moments for its tail. This proves convergence of expectations and mixed moments. No claim about empirical moments at or above Elliott's cutoff is needed.

## 5. Exact formulas and the original literal mean

The law admits a direct finite-state recipe for its constants. Given \(\sigma\), set \(d_i\) as in (2). For any subset \(I\) of active coordinates and cutoffs \(Y_i\ge1\), define \(D(q)=\operatorname{lcm}\{d_i:i\in I, q\le Y_i\}\), with empty lcm one. Then
\[
\Pr(Z_i>Y_i\ (i\in I)\mid\sigma)
=\prod_{q\mid L}\mathbf1_{D(q)\mid X_q}
 \prod_{q\nmid L}\frac1{D(q)}.                               \tag{8}
\]
Only primes up to \(\max Y_i\) contribute nontrivially. This states simultaneously all joint survival probabilities; zero coordinates are handled by (2). Averaging over the finite \(G_{0,a}\) gives explicit joint probabilities by finite sums and differences. Notice that coordinates sharing divisors are generally dependent; a single uniform label modulo \(L\), not separate Bernoulli labels for each order, is necessary.

For individual \(k\), take \(m=1\) and \(r=1\). The literal mean has the exact asymptotic
\[
\sum_{p\le x}N_k(p)\sim C_k^{\rm lit}\frac{x}{\log x},
\qquad C_k^{\rm lit}=\mathbf E Z.                            \tag{9}
\]
This constant is strictly positive, since the class \(t=1\pmod L\) has positive weight and then \(d=k\ge2\) and \(Z\ge2\) almost surely. It is finite by (5). Primes with no least nonresidue simply contribute zero, so (9) is equivalently the sum over all primes at which one exists. If a progression has no active classes, the corresponding sum has constant zero and is \(o(x/\log x)\), rather than asymptotic equivalence to zero. For a progression with an active class it is asymptotic to \(\mathbf E Z\,x/(\varphi(m)\log x)\).

Here is a particularly simple composite illustration. For \(k=4\) and no progression restriction, the field \(F_0=\mathbf Q(i,2^{1/4})\). The polynomial \(X^4-2\) is Eisenstein over \(\mathbf Q\); the field \(\mathbf Q(2^{1/4})\) is real and has trivial intersection with \(\mathbf Q(i)\), so over \(\mathbf Q(i)\) this radical field has degree four. Therefore even the ramified label \(X_2\) is uniform mod four conditional on either cyclotomic exponent \(t=1,3\). The unramified prime labels are independent uniform by Section 2. Given \(t=1\), all primes have nonresidue probability \(3/4\) independently; given \(t=3\), all primes have nonresidue probability \(1/2\) independently. Each class has density one half. If \(q_1<q_2<\cdots\) are all rational primes, this gives
\[
C_4^{\rm lit}=
\frac12\sum_{j\ge1}q_j(3/4)4^{-(j-1)}
+\frac12\sum_{j\ge1}q_j2^{-j}.                               \tag{10}
\]
Elliott's restricted \(k=4\) mean is the first term only; (10) adds the genuinely contributing \(p\equiv3\pmod4\) class. This illustrates the exact convention difference, not a priority claim about the classical restricted constants.

More generally, if computing the finite base field is inconvenient, (8) is already an exact specification in terms of a finite explicit splitting field and ordinary prime sums. All sums for limiting moments converge absolutely by (5).

## 6. Prior scope and references

- P. Erdős, *Remarks on number theory* (1961), p.11, conjecture (4), and the 1965 problem list (79), printed p.232. The historical question is recorded at https://www.erdosproblems.com/980 and its precise literal-versus-restricted issue is explained at https://erdosproblems.ai/wiki/problems/integer_sequences/E0980 and https://erdosproblems.ai/wiki/problems/integer_sequences/E0980/claims/1967_01_09_elliott . The latter expressly identifies the additional composite orders/classes. No claim is made that the community's conventional #980 label was unsolved: it credits Elliott.
- P. D. T. A. Elliott, *A problem of Erdős concerning power residue sums*, Acta Arithmetica 13 (1967/68), 131–149. Primary scanned PDF https://bibliotekanauki.pl/articles/1394225.pdf , p.131 context and Theorem 1. Direct visual inspection confirms the printed exponent \(4e^{1-1/k}\). Corrigendum, Acta Arithmetica 14 (1968), p.131, primary PDF https://matwbn.icm.edu.pl/ksiazki/aa/aa14/aa14131.pdf . The classical restricted scalar mean and analytic moment estimate (6) are fully credited.
- G. Martin and P. Pollack, *The average least character nonresidue and further variations on a theme of Erdős*, arXiv:1112.1175, studies average least character nonresidues and related invariants. The present model concerns fixed power orders on a common prime, including the varying gcd and arbitrary fixed reduced progressions; it does not claim to improve their general character average.
- K. Ford, M. Z. Garaev and S. V. Konyagin, *On the smallest simultaneous power nonresidue modulo a prime*, Forum Mathematicum 29 (2017), arXiv:1511.08428. Their extremal simultaneous nonresidue requires one integer nonresidue for each selected order; our coordinates have individual minima and the result is a distribution theorem, not an improvement of their worst-case bounds.

The new explicit description is the joint extension (2), independent unramified prime labels conditional on the exact finite ramified field, all fixed arithmetic progressions, moments below the inherited threshold, and the literal all-contributing-prime convention (9). Classical Chebotarev and elementary local Eisenstein irreducibility are used directly. Neither the 1967 restricted theorem nor its classical techniques are represented as new.

Prior and independent verification receipts pending.

## Verification receipts

The current precise registry E0980 was directly reopened on January 2, 2027: it explicitly describes the literal all-contributing-prime composite-order variant as open, while the ordinary #980 entry is solved under Elliott's convention. The complete-splitting density Lean formalization by Ali Uyar, https://aliuyar.dev/math/erdos-980-elliott-nonresidues-lean4/ , is explicitly for the latter convention and is credited as related modern formal verification. No claim of a first Chebotarev density method is made.

Live full-record research-corpus checks at 05:19 UTC scanned WRS 14,045 and AIRR 5,340 records for least power nonresidue, Elliott, and joint Kummer law aliases, without an exact matched theorem. Targeted latest searches for literal composite order, simultaneous minima, fixed reduced progressions and joint Frobenius models located Elliott, his corrigendum, the registry's convention note, Martin–Pollack, Ford–Garaev–Konyagin, and the separate formal density result, all cited. The Director's full current own-tree gate at main 723c2dead found no relevant manuscript paths. This is a scoped negative prior search, not proof that no other antecedent exists.

Director independent cold audit HARD and independent combinatorics reviewer HARD on the exact mathematical baseline of 16,787 bytes. Both reconstructed the ramification/Eisenstein product degree, finite extensions and invariant labels, Chebotarev cap/overflow total variation, moment domination via Elliott, and the quartic example; no gap identified. The underlying classical Elliott theorem and its corrigendum are imported, not reproved or formalized here.

Independent discovery reviewer also cold HARD on exact 18,455-byte version, reconstructing all mathematical steps and corrected Elliott dependency. This is the final frozen version with all three independent audits.
