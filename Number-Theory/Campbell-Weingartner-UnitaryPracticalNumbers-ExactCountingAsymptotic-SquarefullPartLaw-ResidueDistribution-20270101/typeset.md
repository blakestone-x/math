# Unitary-practical numbers: exact counting asymptotics, squarefull-part law and distribution in residue classes

Blake Stone — January 1, 2027.

## Abstract

An integer \(n\) is unitary-practical if every integer from \(1\) to \(n\) is a sum of distinct unitary divisors of \(n\). We prove \(U(x)\sim c_u x/\log x\), with \(c_u>0\), and an exact limiting law in total variation for its squarefull part when sampled uniformly from the unitary-practical integers up to \(x\). We give an effective finite criterion for the support of that law, an absolutely convergent representation of the constants in terms of ordinary prime-factor-constrained counting constants, and the limiting distribution in every fixed arithmetic progression, including joint distributions with the squarefull part. Residue constants depend only on the gcd of the residue and modulus. In addition, Weingartner's known prime-factor normal order transfers to this class and gives a substantially stronger typical-order lower bound for the unitary analogue of Campbell's representation-length function, for almost every numerator as well as the worst numerator. Unlike ordinary practical numbers, ordering the prime powers rather than the underlying primes is essential to the unitary property. The proof first embeds the unitary condition into a weaker prime-ordered class, then isolates its finite-prime information and bounds the large-square tail. No claim is made to solve ordinary practical-number counting, the previously known unitary coverage criterion, the previously studied squarefree-practical counting case, or the worst-case unitary representation-length problem.

## 1. Precise results

Let \(\sigma^*(n)=\prod_{p^a\parallel n}(1+p^a)\). A unitary divisor is a divisor \(d\) satisfying \(\gcd(d,n/d)=1\). Define
\[
 {\cal U}=\{n\ge1: [0,n]\cap\mathbb Z \text{ consists of sums of distinct unitary divisors of }n\},
 \quad U(x)=|{\cal U}\cap[1,x]|.
\]
Let \(\mathfrak{s}(n)=\prod_{p^a\parallel n:a\ge2}p^a\), with the empty product 1. A squarefull integer is a positive integer whose nonzero prime exponents are at least two. For each squarefull \(s\), put \(H(s)=\max_{p^a\parallel s}p^a\), and \(H(1)=1\). Write
\[
 M_s=s\prod_{\substack{p\le H(s)\\p\nmid s}}p.
\]

**Theorem 1.** There exist nonnegative constants \(c_s\), indexed by all squarefull integers, with
\[
 U_s(x):=\#\{n\le x:n\in{\cal U},\mathfrak{s}(n)=s\}
     = c_s\,x/\log x+o_s(x/\log x).
\]
They satisfy \(c_s\ll\log(2s)/s\), and
\[
 U(x)\sim c_u x/\log x,\quad c_u=\sum_{s\ {\rm squarefull}}c_s>0.
\]
The exact support criterion is \(c_s>0\) if and only if \(M_s\in{\cal U}\); this is decidable by a finite product test given below. More strongly, \(c_s=0\) if and only if there is no unitary-practical integer with squarefull part \(s\). For a uniformly sampled \(n\in{\cal U}\cap[1,x]\), the squarefull part converges in total variation to the probability on the squarefull integers with masses \(c_s/c_u\). In particular the limiting probability of squarefull part \(>Y\) is \(O(\log(2Y)/\sqrt Y)\).

**Theorem 2.** For every fixed positive integer \(q\), residue \(a\), and squarefull \(s\), there is a nonnegative constant \(c_{s;q,a}\) such that
\[
 \#\{n\le x:n\in{\cal U},\mathfrak{s}(n)=s,\ n\equiv a\bmod q\}
   =c_{s;q,a}\,x/\log x+o_{s,q}(x/\log x).
\]
The coefficient depends on \(a\) only through \(d=\gcd(a,q)\) (where \(\gcd(0,q)=q\)). The analogous asymptotic without the squarefull restriction has coefficient \(c_{q,a}=\sum_s c_{s;q,a}\). Its value is determined by the limiting divisibility probabilities:
\[
 c_{q,a}=\frac1{\varphi(q/d)}\sum_{e\mid q/d}\mu(e)c_{de,0}.
 \qquad \text{(1)}
\]
Here \(c_{de,0}\) means the coefficient for multiples of \(de\), not the squarefull-part coefficient \(c_s\). The joint squarefull part/residue distribution converges in total variation. All constants admit formulas in Section 4.

**Theorem 3.** Put \(C=(1-e^{-\gamma})^{-1}\), \(A=C\log2=1.580577\ldots\). For all but \(o(U(x))\) unitary-practical integers \(n\le x\) we have \(\omega(n)\sim C\log\log n\), and therefore there are \((\log n)^{A+o(1)}\) unitary divisors. Let \(f_u(n)\) denote the least \(k\) such that every integer \(1,\ldots,n\) is a sum of at most \(k\) distinct unitary divisors. For each fixed \(\epsilon>0\), all but \(o(U(x))\) such \(n\) satisfy
\[
 f_u(n)\ge \left(\frac1{A-1}-\epsilon\right)\frac{\log n}{\log\log n}.
 \qquad \text{(2)}
\]
In fact for all but \(o(U(x))\) such \(n\), the proportion of numerators \(1\le m\le n\) representable by fewer than the right side of (2) summands tends to zero. This is a lower bound, not an exact normal order of \(f_u\).

## 2. Coverage and the auxiliary prime-ordered class

List the distinct prime powers of \(n\) in increasing numerical order \(b_1<\cdots<b_k\); they have distinct prime bases. Let \(m_i=\prod_{j\le i}b_j\), \(m_0=1\). The classical elementary test is
\[
 n\in{\cal U}\quad\Longleftrightarrow\quad
 b_i\le 1+\sigma^*(m_{i-1})\quad(1\le i\le k).
 \qquad \text{(3)}
\]
Indeed, if the first failure is \(b_i>S+1\) with \(S=\sigma^*(m_{i-1})\), then every unitary divisor outside the already scanned collection is at least \(b_i\), whereas the sum of all scanned unitary divisors is \(S\). Hence \(S+1<b_i\le n\) is missing. Conversely, the unitary divisors of \(m_i\) consist of the two disjoint collections \(D^*(m_{i-1})\) and \(b_iD^*(m_{i-1})\). If the former realizes all sums \(0,\ldots,S\), then the enlarged collection realizes every integer in the union of \([b_it,b_it+S]\), \(0\le t\le S\), contiguous when \(b_i\le S+1\). This gives all sums up to \((1+b_i)S=\sigma^*(m_i)\). In particular every prefix is unitary-practical, and the condition is stronger than ordinary practicality. For unitary-practical \(m>1\), the sum of its proper unitary divisors is at least \(m-1\), since a representation of \(m-1\) cannot use \(m\) itself. Thus
\[
 1+\sigma^*(m)\ge 2m \quad(m\in{\cal U}),
 \qquad \text{(4)}
\]
also true for \(m=1\). Criterion (3) is not asserted as new: see OEIS A286652 and Jung [J].

Define \(\theta(n)=1+\sigma^*(n)\), and let \({\cal B}={\cal B}_\theta\) be the class defined by the canonical increasing *prime-base* factorization \(n=p_1^{a_1}\cdots p_j^{a_j}\), with each \(p_i\le\theta(p_1^{a_1}\cdots p_{i-1}^{a_{i-1}})\). We include 1. The function \(\theta\) is nondecreasing on divisibility and
\[
 \max(2,n)\le\theta(n)\le \sigma(n)+1,\qquad
 \theta(mn)\le \sigma^*(m)\theta(n)\le (2m^2)\theta(n).
 \qquad \text{(5)}
\]
The submultiplicativity of \(\sigma^*\) follows prime by prime from \(1+p^{a+b}\le(1+p^a)(1+p^b)\) for nonnegative exponents (for exponent zero use factor 1).

**Lemma 1.** \({\cal U}\subseteq{\cal B}\subseteq\) ordinary practical numbers.

For each prime \(p\mid n\), consider the first block in the increasing prime-power list whose underlying prime is at least \(p\). This block has value at least \(p\), and each preceding block has underlying prime less than \(p\). By (3) and divisibility monotonicity of \(\theta\), \(p\) is bounded by \(\theta\) of the product of *all* exact prime powers with underlying prime less than \(p\), proving the first inclusion. The second follows from \(\theta(n)\le1+\sigma(n)\) and the Stewart–Sierpiński criterion. It would be incorrect to identify \({\cal U}\) and \({\cal B}\) in general.

**Lemma 2.** Fix a squarefull \(s\), \(H=H(s)\). Factor \(n\) with \(\mathfrak{s}(n)=s\) uniquely as \(mb\), with
\[
 m=s a,\quad a\ \text{squarefree},\quad (a,s)=1,\quad P^+(a)\le H,
 \quad b\ \text{squarefree},\ P^-(b)>H .
 \qquad \text{(6)}
\]
Use \(P^+(1)=1,\ P^-(1)=\infty\). Then \(n\in{\cal U}\) if and only if \(m\in{\cal U}\) and \(n\in{\cal B}\).

Every prime-power block of \(m\) has value at most \(H\); those of \(b\) are distinct ordinary primes exceeding \(H\). The sorted-power test for \(n\) first tests \(m\), then the same inequalities as the prime-base ordered \({\cal B}\) criterion along the suffix \(b\). Necessity also uses Lemma 1. Sufficiency follows because \(m\) passes (3) and the suffix satisfies that test by membership in \({\cal B}\). This is the relevant finite-prime reduction.

## 3. Two analytic inputs and a uniform tail estimate

From Weingartner [W1], arXiv:2011.06627v2, Corollary 3, the conditions \(\theta(1)\ge2\), \(\theta(n)\ge P^+(n)\), \(n\le\theta(n)\ll\sigma(n)\), and \(\theta(n)\le\theta(mn)\ll m^{O(1)}\theta(n)\) imply for every fixed modulus \(Q\) and residue \(r\)
\[
 \#\{n\le x:n\in{\cal B},n\equiv r\bmod Q\}
 =\beta_{Q,r}\frac{x}{\log x}+O_{\theta,Q}(x/\log^2 x).
 \qquad \text{(7)}
\]
The coefficients \(\beta_{Q,r}\ge0\) depend on the residue only through \(\gcd(r,Q)\). Each hypothesis follows from (5); \(\beta\) refers to this auxiliary class only. The constants are explicitly prescribed by (6) of [W1] in terms of the divisibility-modified growth functions \(\theta_d\) and their constants \(c_{\theta_d}\); the series displayed immediately after Corollary 3 gives those constants. We do not assume uniformity of (7) for increasing \(Q\).

For ordinary practical numbers, Pomerance–Weingartner [PW], Proposition 1 and the first step of the proof of Corollary 4, supply the uniform estimate
\[
 \#\{n\le x:n\text{ ordinary practical},\ d\mid n\}
 \ll \frac{x}{d}\frac{\log(2d)}{\log(2x/d)}
 \quad(1\le d\le x).
 \qquad \text{(8)}
\]
For clarity, their Proposition 1 bounds the count of \(z\theta_0\)-constrained numbers up to \(X\) by \(O(X\log(2z)/\log X)\) for \(z\ge1,X\ge2\), when \(y=X\) and \(\theta_0(n)=\sigma(n)+1\ll n\log\log(3n)\). The proof of Corollary 4 shows that \(n=dk\in{\cal B}_{\theta_0}\) implies \(k\in{\cal B}_{Cd^A\theta_0}\), since \(\theta_0(dk')\le Cd^A\theta_0(k')\); \(X=x/d\) gives (8), and \(1\le X<2\) is covered trivially. These are uniform in \(d\). We use (8) also for subsets of ordinary practical numbers by Lemma 1.

Each squarefull integer can be written as \(r^2t^3\) with \(t\) squarefree, whence the number at most \(T\) is \(O(\sqrt T)\) by summing \(\sqrt T/t^{3/2}\). Consequently
\[
 \sum_{\substack{s>Y\\s\ {\rm squarefull}}}\frac{\log(2s)}s
 \ll\frac{\log(2Y)}{\sqrt Y}.
 \qquad \text{(9)}
\]
Splitting \(s\) at \(\sqrt x\), (8) on \(s\le\sqrt x\) and the trivial \(x/s\) above it give
\[
 \limsup_{x\to\infty}\frac{\log x}{x}\#\{n\le x:n\text{ practical},\ \mathfrak{s}(n)>Y\}
 \ll\frac{\log(2Y)}{\sqrt Y}.
 \qquad \text{(10)}
\]
The upper portion contributes \(O(\log x\,x^{-1/4})\) on the displayed normalization. In particular the same bound holds for \({\cal U}\) and \({\cal B}\). Likewise, for a large prime square we have
\[
 \limsup_{x\to\infty}\frac{\log x}{x}\#\{n\le x:n\in{\cal B},
         \ p^2\mid n\text{ for some prime }p>Y\}
 \ll \sum_{p>Y}\frac{\log(2p)}{p^2}
 \ll \frac{\log(2Y)}Y .
 \qquad \text{(11)}
\]
Apply (8) to \(p^2\le\sqrt x\), and for \(p>x^{1/4}\) use \(x/p^2\), giving normalized \(O(\log x\,x^{-1/4})\). No growth in the implicit constants with a fixed congruence modulus or a fixed squarefull part is necessary. Formula (11) is the key tightness at infinity.

## 4. Fixed squarefull part and congruence constants

For fixed \(s\), set \(H=H(s)\), and let \({\cal M}_s\) be the finite set of \(m\)'s in (6) passing (3). For \(Y\ge H\), consider the periodic set \(E_{s,Y}\) of integers \(n\) satisfying:
* for each prime \(p\le H\), \(v_p(n)\) agrees exactly with \(v_p(m)\) for one \(m\in{\cal M}_s\);
* no prime \(H<p\le Y\) has \(p^2\mid n\).

This requires only residue information modulo \(Q_{s,Y}=\prod_{p\le H}p^{\max(2,v_p(s)+1)}\prod_{H<p\le Y}p^2\). For \(s=1\) the first product is empty and \({\cal M}_1=\{1\}\); the conditions have their evident meaning. By Lemma 2,
\[
 \{n\in{\cal U}:\mathfrak{s}(n)=s\}
   ={\cal B}\cap \bigcap_{Y\ge H} E_{s,Y}.
 \qquad \text{(12)}
\]
For any fixed \(q,a,Y\), the extra condition \(n\equiv a\bmod q\) is periodic together with \(E_{s,Y}\); let \(L=\operatorname{lcm}(q,Q_{s,Y})\), and \(R_{s,Y;q,a}\) be its allowed residues modulo \(L\). Define
\[
 c_{s;q,a}^{(Y)}=\sum_{r\in R_{s,Y;q,a}}\beta_{L,r}.
 \qquad \text{(13)}
\]
By (7), this is the exact normalized counting limit for the finite sieve. It is nonnegative and decreases as \(Y\) increases. The difference between this finite approximation and the exact set (12) is bounded by (11); therefore
\[
 c_{s;q,a}=\lim_{Y\to\infty}c_{s;q,a}^{(Y)},\qquad
 0\le c_{s;q,a}^{(Y)}-c_{s;q,a}\ll\log(2Y)/Y.
 \qquad \text{(14)}
\]
This proves the claimed fixed-\(s\) congruence asymptotic by a limsup/liminf sandwich. It also gives a quantitative truncation of the formula for each fixed \(s\). Set \(c_s=c_{s;1,0}\).

To see the gcd invariance, take any two residues \(a,a'\) with the same gcd with \(q\); a unit \(u\bmod q\) sends one to the other. Lift \(u\) to a unit modulo \(L\) by CRT (choose a residue 1 at prime-power components of \(L\) lying outside \(q\), and any unit lifting the old residue at primes dividing \(q\)). Multiplication by this lift preserves every exact valuation and square exclusion defining \(E_{s,Y}\) and permutes the residue sets in (13). It preserves \(\gcd(r,L)\), so (7) implies the sums coincide. Let \(Y\to\infty\). Summing over squarefull \(s\) gives coefficients without fixed-\(s\) restriction: domination comes from (8), yielding \(c_s\ll\log(2s)/s\), together with the uniform tail (10). In particular these sums are absolutely convergent. Formula (1) follows by finite inclusion-exclusion for integers with \(\gcd(n,q)=d\) and equal sharing over the \(\varphi(q/d)\) such residues. Once \(c_u>0\) is established, the total variation statements follow from pointwise mass convergence and the uniform tail (10), with finitely many residues at fixed \(q\).

## 5. Exact positive support

Suppose \({\cal M}_s\) contains \(m\); then it contains \(M_s\). To verify this, insert any missing prime \(p\le H\), \(p\nmid s\), into the ordered list. If \(s=1\) nothing is inserted. Otherwise the existing list contains the terminal block \(H\). Since \(p\) is missing and distinct from \(H\), some next existing block \(b_i>p\) occurs. At the insertion point the old preceding blocks give an upper threshold at least \(b_i>p\). All later tests remain true after inserting \(p\), by monotonicity. Induction proves the claim. The converse is immediate; hence \({\cal M}_s\ne\emptyset\) exactly when \(M_s\) passes the finite criterion (3).

For an accepted \(m\) we now establish \(c_s>0\), not just existence of a single integer. Append every prime \(H<p\le K\) to \(m\), obtaining \(m'\). Every append is permissible: if \(H\ge2\) the first prime after \(H\) is less than \(2H\le2m\) by Bertrand's theorem. Subsequent primes are less than twice their predecessor, and each current product is at least that predecessor. The threshold bound (4) applies at every step. For \(s=1\) use \(m=1,H=1\) and start with \(p=2\). Moreover,
\[
 \frac{\sigma^*(m')}{\prod_{p\le K}p}
 =\frac{\sigma^*(m)}{\prod_{p\le H}p}
       \prod_{H<p\le K}(1+1/p)\longrightarrow\infty .
\]
Choose a fixed \(K\) for which that ratio is at least 2. Let \(P_K=\prod_{p\le K}p\).

We use the classical squarefree 2-dense integers \(a\) satisfying for the ordered distinct prime factors \(p_1,\ldots,p_t\) the inequalities \(p_i\le2p_1\cdots p_{i-1}\). Saias [S], Theorem 1, proves that there are \(\gg X/\log X\) such integers up to \(X\); see also Weingartner [W2], Section 1.4 and (13), the sharper asymptotic. For each such \(a\le x/m'\), retain \(b=a/\gcd(a,P_K)\) and form \(n=m'b\le x\). Its squarefull part is exactly \(s\). At each retained prime \(p>K\) the 2-dense criterion gives \(p\le2P_K b_{\rm prev}\le\sigma^*(m') b_{\rm prev}\le\sigma^*(m'b_{\rm prev})\), proving that the extension is unitary-practical by (3). A given \(n\) has at most \(2^{\pi(K)}\) preimages \(a\), since its retained part is determined. Thus \(U_s(x)\gg_s x/\log x\), and (14) implies \(c_s>0\).

If \(M_s\) fails (3), no \(m\) in (6) passes it, and by Lemma 2 no such \(n\) exists. This proves the exact support criterion. In particular \(s=1\) gives \(c_1>0\). It is classical that ordinary practical integers themselves number \(c_{\rm pr}x/\log x\). The strict comparisons
\[
 0<c_1<c_u<c_{\rm pr}
\]
also follow. For the first strictness, \(m=2\cdot3\cdot5\cdot49\) passes (3) (then \(49\le1+(1+2)(1+3)(1+5)=73\)), so \(c_{49}>0\) by the preceding construction. For the second, unitary-practical \(n>1\) must have exact 2-adic valuation 1 by (3) at the first block (only 2 qualifies). Ordinary practical multiples of 4 have a positive \(x/\log x\) coefficient by [W1], Corollary 3 applied to \(\theta_0=\sigma+1\): there are more than one such practical number (for example 4 and 8). They are disjoint from \({\cal U}\). This also shows the count theorem is not merely the ordinary practical-number asymptotic.

## 6. A typical representation-length consequence

Weingartner [W3], Corollary 2, proves the normal order \(C\log\log n\) of \(\omega(n)\) for ordinary practical numbers (as well as more general \({\cal B}_\theta\)). It applies directly to the ordinary practical class; by Lemma 1, the exceptional number of unitary-practical integers up to \(x\) is bounded by the ordinary-practical exceptional number, \(o(x/\log x)=o(U(x))\). This proves the first claim of Theorem 3. The count of unitary divisors \(D=2^{\omega(n)}\) gives the second.

Fix \(\epsilon>0\) sufficiently small, and let \(k=\lfloor(1/(A-1)-\epsilon)\log n/\log\log n\rfloor\). The total possible subsets of no more than \(k\) unitary divisors is at most \((k+1)(eD/k)^k\) for \(1\le k\le D/2\), by the standard binomial estimate \(\binom Dk\le(eD/k)^k\) and monotonicity. Along the normal-order class,
\[
 \log\!\left((k+1)(eD/k)^k\right)
 \le (1-(A-1)\epsilon+o(1))\log n.
\]
Indeed \(\log D=(A+o(1))\log\log n\), \(\log k=(1+o(1))\log\log n\). The number of represented numerators is bounded by the number of subsets, hence is \(o(n)\). This yields (2), including the almost-every-numerator assertion. The stronger typical lower bound is not an all-\(n\) bound: the argument uses the normal order, not a uniform upper bound on \(\omega(n)\).

## 7. Sources, exact scope and priority record

[J] Henry Chan Jung, *Unitary divisor coverage and logarithmic representation lengths along a prime chain*, Transoperability MATHEMATICA No.147, December 2, 2026, version 1.0.1, DOI 10.5281/zenodo.24981568, https://www.transoperability.com/research/147/. The publicly accessible exact abstract states the ordered prime-power characterization, full coverage up to the unitary divisor sum, and logarithmic minimum-summand behavior along a selected prime chain. The linked Zenodo PDF was not retrievable in this pass; we make no novelty claim for the criterion or chain result. OEIS https://oeis.org/A286652 already gives the exact criterion in its code and definition and identifies the nonsquarefree members as A287173.

[Ca] John M. Campbell, *On a problem due to Erdős related to practical numbers*, arXiv:2612.01830v1, December 1, 2026, https://arxiv.org/pdf/2612.01830v1 (actual final paragraph, printed p.17). The author solves the historic ordinary-practical representation-length problem and asks about its unitary analogue. Our main theorem concerns the arithmetic distribution of those integers, not the first ordinary representation-length theorem or full unitary \(f_u\) normal-order result. Theorem 3 provides a one-sided typical estimate.

[W1] Andreas Weingartner, *An extension of the Siegel-Walfisz theorem*, Proc. Amer. Math. Soc., DOI 10.1090/PROC/15607, arXiv:2011.06627v2, https://arxiv.org/pdf/2011.06627, actual (2), Corollary 3, formulas (5)–(6) and immediately following constant formula. This is the prime-ordered AP theorem used verbatim as a black box; the present finite-square and sorted-power transfer is distinct.

[PW] Carl Pomerance and Andreas Weingartner, *On primes and practical numbers*, arXiv:2007.11062, https://math.dartmouth.edu/~carlp/PW072320.pdf, actual Proposition 1 and proof of Corollary 4. The uniform scaled-growth upper bound (8) is their result and is also explicitly recalled in the recent preprint *The Liouville function on practical numbers, and practical shifted primes*, Hexagon 2612.02183v1, December 2026, actual Eq.(2.4), §7.1, https://hexagonmath.org/pdf/2612.02183v1. That latter source treats ordinary practical integers and shifted-prime constants, not the unitary-practical count.

[S] Eric Saias, *Entiers à diviseurs denses 1*, J. Number Theory 62 (1997), 163–191, Theorem 1, DOI 10.1006/jnth.1997.2057.

[W2] Andreas Weingartner, *On the constant factor in several related asymptotic estimates*, Math. Comp. 88 (2019), 1883–1902, DOI 10.1090/mcom/3402, arXiv:1705.06349v2, https://arxiv.org/pdf/1705.06349, actual Section 1.4, especially Eq.(13). This gives the squarefree 2-dense asymptotic and directly notes how to obtain the ordinary squarefree-practical count. The latter is also explicitly given in OEIS A265501 (Weingartner's January 24, 2025 comment); no first squarefree-practical count is claimed.

[PTW] Carl Pomerance, Lola Thompson and Andreas Weingartner, *On integers \(n\) for which \(X^n-1\) has a divisor of every degree*, Acta Arith. 175 (2016), 225–243, arXiv:1511.03357, actual author PDF https://math.dartmouth.edu/~carlp/practicalacta.pdf, §§3–4. This prior work uses squarefull starters to count \(\varphi\)-practical integers, and proves uniform starter asymptotics under linear growth of \(\theta\). Our use of fixed arithmetic progressions and the uniform ordinary-practical square tail avoids importing that theorem outside its linear-growth hypothesis: \(\sigma^*(n)+1\) is not bounded by a fixed multiple of \(n\).

[W3] Andreas Weingartner, *The number of prime factors of integers with dense divisors*, arXiv:2101.11585v2, https://arxiv.org/pdf/2101.11585, actual Corollary 2. The prime-factor normal order is prior literature; the unitary counting theorem makes its transfer immediate, and the binomial counting lower bound then applies to the novel class.

Current targeted searches on unitary-practical count/density/asymptotic, unitary divisor coverage/counting and squarefull parts found [J], [Ca], OEIS and ordinary/phi-practical work above, but no exact all-unitary-practical counting or fixed squarefull/CRT law. The live WRS JSON catalog (January 1, 16:04 UTC) contained 14,045 records, unchanged from the earlier snapshot. The live AIRR catalog contained 5,241 records, 29 new relative to 5,212; full metadata scans for both unitary/practical orderings yielded no matching records. The fresh untruncated own repository tree at main 9e00318 (86,966 paths) gave zero matches for unitary-practical and squarefull/practical aliases. The ordinary-practical coefficient prior in our repository is distinct and not claimed. Two independent proof reviews (root and combinatorics peer) reconstructed the entire 22,513-byte mathematical core, including exact sorted-power versus prime-base inclusion, uniform tail, finite congruence approximation, positive support via squarefree 2-dense injection, and the typical binomial bound. Both independently verified the strict c_u<c_pr comparison using [W1], actual Corollary 3's positivity criterion for a fixed arithmetic progression. No mathematical changes after these checks.
