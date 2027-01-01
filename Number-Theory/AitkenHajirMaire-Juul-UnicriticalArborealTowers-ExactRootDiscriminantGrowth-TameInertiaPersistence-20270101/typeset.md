# Exact logarithmic root-discriminant growth in unicritical arboreal towers

Blake Stone — January 1, 2027

## Abstract

Assuming the reported moving-binary-forms inequality of December 11, 2026, we determine the exact leading logarithmic root discriminant of the splitting fields of iterates of a unicritical polynomial \(z^d+c\). The result holds for every finite algebraic target outside its positive critical orbit, with bounded field degree and a stated height-control condition. The leading coefficient is one for a nonperiodic target and \(1-d^{-p}\) for a target of exact period p. No stability or irreducibility of the iterates is required. The key ramification result is unconditional: a tame prime with valuation one at its first critical-to-target hit at time j has full local ramification index d, and that index persists unchanged through any later level n with \(j>n/2\), even when the target has repeated modular hits before n. The wild primes dividing d contribute only \(O_d(n)\) to the logarithmic root discriminant by a local abelian Kummer conductor estimate. Together with the exact primitive-prime mass this yields the stated asymptotic for the actual splitting fields, rather than their defining polynomial discriminants.

## 1. Setting and statement

Fix d≥2, a degree bound E, and C>0. Let K be a number field with \([K:\mathbb Q]\le E\). Let
\[
 f(z)=z^d+c,\quad c\in K,\quad u_j=f^j(0),
\]
where the critical point 0 is wandering. In particular \(c\ne0\) and \(u_j\) are distinct. Let \(\beta\in K\) satisfy
\[
 \beta\notin\{u_j:j\ge1\}.
 \tag{1}
\]
The target 0 is allowed: the positive-time exclusion, not a time-zero exclusion, is the correct condition for the splitting fields below. The iterated polynomial \(f^n(z)-\beta\) has distinct roots for every n≥1, since the only finite critical point of f is 0 and its positive orbit does not contain \(\beta\). Let
\[
 A=\widehat h_f(0)>0,\qquad
 H=1+h(c)+h(\beta)+\frac{\log|\operatorname{Disc}K|}{[K:\mathbb Q]},\qquad H\le CA.
 \tag{2}
\]
Here h is the ordinary absolute Weil height. Write \(K_n\) for the splitting field of \(f^n(z)-\beta\) over K, and \(K_0=K\). These fields are nested even without irreducibility, since f maps each level onto the previous roots. For a number field L write
\[
 \delta_L=\frac{\log|\operatorname{Disc}L|}{[L:\mathbb Q]}.
\]
Thus \(\delta_L\) is the logarithm of the ordinary absolute root discriminant, not the discriminant of a defining polynomial, nor a relative discriminant without normalization.

Define
\[
 \sigma(f,\beta)=
 \begin{cases}
 1,&\beta\text{ nonperiodic},\\
 1-d^{-p},&\beta\text{ of exact period }p.
 \end{cases}
 \tag{3}
\]
Only the given target's actual geometric period occurs here. By (1) no positive critical orbit point equals \(\beta\), so it has no ramified backward paths, and in the periodic case its entire cycle is unramified.

**Theorem 1.** Assume the reported moving-binary-forms inequality [O, Theorem B], i.e. (4) below. Uniformly over inputs satisfying (1),(2) with fixed d,E,C, as \(n\to\infty\),
\[
 \frac{\delta_{K_n}}{d^n A}-\sigma(f,\beta)\longrightarrow0.
 \tag{T1}
\]
Equivalently the same limit holds with \(\delta_{K_n}-\delta_K\) in the numerator. The individual increments satisfy uniformly
\[
 \frac{\delta_{K_n}-\delta_{K_{n-1}}}{d^n A}
       -(1-1/d)\sigma(f,\beta)\longrightarrow0. \tag{T2}
\]
The arithmetic hypothesis is conditional throughout. In particular the result asserts rapid growth in the actual field discriminants and infinitely many distinct ramified primes, not merely growth in their defining polynomial discriminants. No claim is made concerning postcritically finite c, targets on the positive critical orbit, general rational maps with multiple critical points, or arbitrary unbounded-degree uncontrolled-height families.

**Theorem 2 (late-hit inertia, unconditional).** At a finite prime \(\mathfrak p\) of K suppose \(c,\beta\) are integral, the residue characteristic does not divide d, and for some \(j\ge1\) the first positive-time critical-to-target coincidence satisfies
\[
 v_{\mathfrak p}(u_j-\beta)=1,\qquad
 v_{\mathfrak p}(u_i-\beta)=0\quad(1\le i<j).
 \tag{F}
\]
For any \(n\) with \(j\le n<2j\), the ramification index of \(K_n/K\) at \(\mathfrak p\) is exactly d, and the local extension is tame. This assertion does not require (2), the moving-forms input, or irreducibility. In particular it holds at every prime of \(K_n\) above \(\mathfrak p\).

We explicitly credit earlier arboreal ramification results. Aitken–Hajir–Maire [AHM], Theorem 1.1 and Proposition 3.2, give the classical discriminant recurrence for iterated polynomials and finitely ramified postcritically finite towers; their Theorem 1.2 treats local **polynomial** discriminants in the wild good-reduction PCF case. Juul–Krieger–Looper–Manes–Thompson–Walton [J], Theorem 8, studies new ramification and resulting relative Galois group growth via new critical-orbit primes. Related unicritical finite-index and primitive-divisor results [GNT,L] are also credited. We do not re-prove their Galois-index theorems, nor assert first detection of ramification by critical-orbit primes. Our conclusion concerns exact leading asymptotics of absolute splitting-field root discriminants and an inertia persistence lemma that permits this asymptotic, including wild-prime control.

## 2. The exact primitive-prime input

We state precisely the conditional input rather than attributing the conclusion to classical abc alone. For a fixed squarefree homogeneous binary form F of degree r≥3, over a number field of bounded degree, and a projective point P off its divisor, write \(N^{(1)}(F,P)\) for the normalized sum of logarithmic finite-prime weights where the value of the form has positive valuation after separate local primitive normalization of form and point. The reported [O, Theorem B] is
\[
 (r-2-\eta)h(P)\le N^{(1)}(F,P)
   +O_{E,r,\eta}(1+h(F)+\delta_K) \qquad(\eta>0).
 \tag{4}
\]
All uses of this inequality in the cited companions have a degree fixed before the iteration time tends to infinity.

For each \(j\ge1\), at finite primes with \(c,\beta\) integral, call a prime primitive at j when (F) holds but with the order at j allowed to be any positive integer. Discard primes dividing d. Let \(P_j\) be this primitive set, and \(P_j^{=1}\) its valuation-one subset. Set \(w_K(S)=[K:\mathbb Q]^{-1}\sum_{\mathfrak p\in S}\log N\mathfrak p\).

The general one-target exact primitive valuation distribution [S,V], applied to the wandering starting point \(a=c=f(0)\), whose canonical height is dA, gives uniformly under (1),(2)
\[
 \begin{aligned}
 \frac{w_K(P_j^{=1})}{d^j A}-\sigma(f,\beta)&\longrightarrow0,\\
 \frac{w_K(P_j\setminus P_j^{=1})}{d^j A}&\longrightarrow0 .
 \end{aligned}\tag{5}
\]
Indeed the target is outside the entire forward orbit of a, and time \(j-1\) from that starting point is precisely \(u_j\). The height (2) controls the coefficient height of f, target height and root discriminant in those companions, up to a constant depending only on d. The geometric coefficient is elementary here: no backward path to \(\beta\) can contain the finite critical point 0 at a pre-endpoint position, by (1), and no path to finite \(\beta\) can contain infinity (a fixed point of the polynomial). Thus every backward point at a fixed depth is simple. If \(\beta\) is nonperiodic all are first-hit; if it has exact period p, the earlier-hit part of the depth-L fiber for L≥p is precisely the depth-\((L-p)\) fiber, with unramified multiplicity one. This gives (3) and all higher first-hit multiplicity coordinates are zero. [V] proves uniform convergence including the unweighted sum of the higher valuation mass; no assertion about classical abc alone is used. Removing nonintegral primes of \(c,\beta\) and primes dividing d costs only \(O_d(H)\) unweighted logarithmic mass, which is negligible in (5). On the remaining primes f has good reduction and all \(u_j\) are integral, so the projective contact in [S,V] equals the affine difference valuation used here. In particular (5) holds in the stated affine, tame, integral region.

We will also use the elementary bound valid for every j,
\[
 w_K\{\mathfrak p:c,\beta\text{ integral},\,
                  v_{\mathfrak p}(u_j-\beta)>0\}
 \le h(u_j-\beta)\le d^j A+O_d(H). \tag{6}
\]
The first inequality is the normalized numerator contact bound; the second follows from the canonical height comparison \(h(u_j)=d^j A+O_d(1+h(c))\) and \(h(x-y)\le h(x)+h(y)+\log2\). The assumption (1) ensures the difference is never zero.

## 3. Unconditional local tame ramification and persistence

For all levels \(k\ge1\), the roots of \(f^k(z)-\beta\) are the d-th roots of \(\alpha-c\) for all roots \(\alpha\) at level \(k-1\), with level zero consisting just of \(\beta\):
\[
 K_k=K_{k-1}\bigl(\zeta_d,\sqrt[d]{\,\alpha-c\,}:\ f^{k-1}(\alpha)=\beta\bigr).
 \tag{7}
\]
Here all radicands are nonzero by (1), and \(K_1\) already contains all d-th roots of unity as ratios of roots of \(z^d-(\beta-c)\). Thus for \(k\ge2\) the cyclotomic adjoining is redundant. No transitivity of the global Galois group is needed.

Take a prime \(\mathfrak p\) with \(c,\beta\) integral and residue characteristic prime to d. The roots are integral over its valuation ring since the iterated polynomials are monic with integral coefficients. If
\[
 v_{\mathfrak p}(u_i-\beta)=0\quad(1\le i\le k),
\]
then the reduction of \(f^k(z)-\beta\) is separable: its derivative is
\(d^k\prod_{\ell=0}^{k-1}f^\ell(z)^{d-1}\), so a common root of it and the polynomial would exhibit a critical hit \(f^{k-\ell}(0)=\beta\) in reduction with \(1\le k-\ell\le k\). A monic polynomial with separable reduction has an unramified local splitting field, by Hensel lifting of its roots over a finite unramified extension containing the residue roots. This proves that at a primitive prime first hit at j the extension \(K_{j-1}/K\) is unramified. Also a prime with no positive-time hit up to n is unramified throughout \(K_n/K\). This is the elementary unicritical specialization of the classical discriminant support result [AHM].

Now assume (F). If \(j=1\), the sole level-zero radicand \(\beta-c\) has valuation one in the local base. If \(j>1\), the polynomial \(f^{j-1}(z)-\beta\) has distinct roots modulo \(\mathfrak p\) because of the preceding paragraph. Exactly one root \(\alpha\) reduces to c, since \(f^{j-1}(c)=u_j\equiv\beta\pmod{\mathfrak p}\). In any chosen completion of \(K_{j-1}\) over \(\mathfrak p\), all these roots are present, and the product identity
\[
 \prod_{f^{j-1}(\alpha)=\beta}(c-\alpha)=u_j-\beta
\]
shows that the unique radicand \(\alpha-c\) reducing to zero has normalized integral valuation one there (the base extension is unramified); the others are units. Adjoining \(\zeta_d\) at a residue characteristic prime to d is unramified. Over a nonarchimedean local base containing \(\zeta_d\), the splitting field of \(X^d-\pi u\) with unit u and uniformizer \(\pi\) has ramification index d by the Eisenstein criterion (alternatively the valuation of a root has denominator d). Every d-th root of a unit is contained in an unramified extension, by Hensel lifting of roots of its residue polynomial since the residue characteristic is prime to d. Therefore the local inertia index at the first-hit level \(j\) is exactly d. The same proof works at j=1 by taking its cyclotomic unramified extension first. More generally, if a radicand has valuation divisible by d, its radical is unramified after removing a d-th power of the uniformizer.

We prove that this index persists for any \(k\in(j,n]\) when \(n<2j\). Suppose by induction that \(K_{k-1}/K\) has index d at the chosen completion. If \(u_k-\beta\) is a unit, then every radicand at level k is a unit by the same product identity and integrality. They give only unramified extensions. Otherwise \(u_k\equiv\beta\pmod{\mathfrak p}\), a later critical hit. The reduced point \(\beta\) is then on a cycle of period s dividing \(k-j\); in particular \(s\le k-j<j\). The reduction of 0 cannot itself be periodic: if it were, the cycle that it enters at \(\beta\) would already contain it, and the first **positive** hitting time of any target on that same cycle is at most s. This contradicts the defining primitive first-hit time j. This reasoning also handles \(\beta=0\), for which the first positive hit of the initial point is exactly the cycle length, not zero.

The derivative of \(f^{k-1}(z)-\beta\) at the residue of c is nonzero. Indeed a zero derivative would give \(f^\ell(c)=0\) in the residue field for some \(0\le\ell\le k-2\), hence \(f^{\ell+1}(0)=0\) and 0 would be periodic, a contradiction. Thus c is a simple root in reduction of this polynomial, even though other roots elsewhere in the residue field may be multiple. In any completion of \(K_{k-1}\) over \(\mathfrak p\), exactly one level-\((k-1)\) root therefore reduces to c. All roots are integral, so the product identity again shows that the normalized valuation of its radicand \(\alpha-c\) equals the normalized valuation of \(u_k-\beta\) in this completion. The latter is
\[
 e(K_{k-1}/K)\,v_{\mathfrak p}(u_k-\beta)
          =d\,v_{\mathfrak p}(u_k-\beta),
\]
which is divisible by d. All other radicands are units. By the local radical observation, the extension \(K_k/K_{k-1}\) is unramified here. Induction proves that the original index d is unchanged through level n. Since the extensions are global splitting fields, all conjugate primes have the same ramification index, and the argument works separately at each completion. Tameness follows as every step has Galois degree a product of primes dividing d (including the cyclotomic first step, unramified at this prime), so the ramification indices are prime to the residue characteristic. This proves Theorem 2.

## 4. Wild-prime contribution: a uniform linear bound

We bound the logarithmic root-discriminant contribution at rational primes dividing d even for nonintegral radicands, no matter how many roots occur. Let \(K'=K(\zeta_d)\). It satisfies \([K':\mathbb Q]\le E\varphi(d)\) and
\(\delta_{K'}\le\delta_K+\delta_{\mathbb Q(\zeta_d)}=\delta_K+O_d(1)\), by the standard root discriminant compositum inequality (the different of a compositum divides the product of the lifted differents). All actual splitting fields \(K_k\), \(k\ge1\), contain \(K'\). For the field tower estimate use this as level zero. Canonical heights and the geometric \(\sigma\) are unchanged under finite base extension, and the height-control condition remains of the same form with a new constant depending only on d,C, since \(A\ge1/C\). We may therefore prove (T1) over \(K'\). The primitive contact mass (5) on this enlarged base is valid by the bounded-degree theorem, and all ultimate absolute fields are unchanged. The difference between the original and the new initial root discriminant is \(O_d(H)\), so does not affect the normalized claim. In the rest of this section and the next we may assume \(K\) already contains \(\zeta_d\).

At a step \(L/F\) of (7), fix a finite place of F with normalized integral valuation v of residue characteristic p dividing d. Work over the local field \(F_v\). Each individual radical splitting extension is cyclic of degree dividing d (or trivial) because all roots of unity are in the base. Any nonzero radicand a may be multiplied by a d-th power of a uniformizer so that \(0\le v(a)\le d-1\), without changing the extension. The monic polynomial \(X^d-a\) is then integral with discriminant of valuation
\[
 v(\operatorname{disc}(X^d-a))
 = d\,v(d)+(d-1)v(a)\le d\,v(d)+(d-1)^2=:M_v. \tag{8}
\]
If the polynomial is reducible, choose the minimal polynomial of the selected root. All factors are monic integral because all roots are integral. Its discriminant valuation is at most that of the full separable polynomial, by the discriminant-factor identity and the nonnegative valuations of integral resultants. The field discriminant divides the minimal polynomial discriminant, so its valuation is at most \(M_v\). This remains valid in every ramification situation and does not depend on the original valuation of a.

The compositum of arbitrarily many such cyclic radical fields is a finite abelian extension of \(F_v\). By the local conductor–discriminant formula the conductor exponent of each character of any individual cyclic extension is at most its discriminant valuation, hence at most \(M_v\). The Galois group of the compositum injects into the product of the individual cyclic groups. Every character of this subgroup extends to a character of the finite abelian product (equivalently the restriction map on finite abelian duals is surjective). Thus every character of the compositum is a product of inflated cyclic characters viewed as characters of the same absolute local Galois group. The conductor exponent of a product is at most the largest constituent conductor exponent: if each character is trivial on the corresponding conductor subgroup beyond a threshold, their product is also trivial there. It follows that every character of the compositum has conductor exponent at most \(M_v\). Apply conductor–discriminant once again to this entire local extension:
\[
 \frac{v(\operatorname{Disc}(L_w/F_v))}{[L_w:F_v]}
 \le M_v. \tag{9}
\]
This is a bound on the *normalized* local discriminant; summing discriminants of individual radicals would have been invalid for the desired asymptotic because their number grows exponentially. The two standard local class field facts used here are precisely the abelian conductor–discriminant formula and the nesting of the conductor filtration; no wild tame-equivalence assertion is used.

For any global Galois extension \(L/F\), its increase in logarithmic root discriminant equals
\[
 \delta_L-\delta_F
 =\frac1{[F:\mathbb Q]}\sum_{v\ {\rm finite}}
       \frac{v(\operatorname{Disc}(L_w/F_v))}{[L_w:F_v]}\log Nv,
 \tag{10}
\]
where w denotes any place above v. This follows from the relative discriminant tower formula: the exponent of the global local discriminant is the local exponent multiplied by the number of primes above v, which in the Galois case is \([L:F]/[L_w:F_v]\). Each summand is nonnegative.

For each rational p dividing d,
\[
 \frac1{[F:\mathbb Q]}\sum_{v\mid p}v(d)\log Nv
       =v_p(d)\log p,\qquad
 \frac1{[F:\mathbb Q]}\sum_{v\mid p}\log Nv\le \log p .
\]
Indeed \(v(d)=e(v/p)v_p(d)\), \(\log Nv=f(v/p)\log p\), and \(\sum_{v|p} e(v/p)f(v/p)=[F:\mathbb Q]\). Hence (8)–(10) give a bound on the entire wild-prime contribution of a single step of (7) by
\[
 d\log d+(d-1)^2\sum_{p\mid d}\log p=O_d(1). \tag{11}
\]
This includes all finite places over p dividing d, with no integrality condition on c or \(\beta\). Summing over the n steps from the root-of-unity base shows that their increase in logarithmic root discriminant is \(O_d(n)\). In particular even if a single wild prime has an enormous relative extension degree its *normalized* contribution is controlled.

At primes of residue characteristic prime to d, the extension over the cyclotomic base is tame, since the successive Galois degrees divide powers of d. For a tame local Galois extension with ramification index e, the local different has valuation e−1 in the extension, so the local discriminant exponent divided by local degree is \(1-1/e\). Thus the entire relative contribution over K, at any such prime up to any level n, is at most its normalized logarithmic prime weight, and exactly \((1-1/d)\) times that weight when the index is d. This holds even at a prime with nonintegral c or \(\beta\); no local monic reduction condition is used for that upper bound. The normalized logarithmic weight of the primes where c or \(\beta\) is nonintegral is at most \(h(c)+h(\beta)\). Their total tame contribution is consequently \(O(H)\). These estimates show explicitly why wild primes and denominator primes cannot affect the asymptotic at scale \(d^nA\).

## 5. Assembly of the exact global asymptotic

Use the cyclotomic base as in §4. For \(j>n/2\), let \(P_j^{=1}\) be the primitive unit prime set defined in §2. These sets are mutually disjoint because the first positive hit is unique. Theorem 2 says that every prime in their union has precisely local index d at level n, so their total contribution to the relative logarithmic root discriminant is **exactly**
\[
 (1-1/d)\sum_{n/2<j\le n}w_K(P_j^{=1}). \tag{12}
\]
In particular no estimate of inertia persistence by independence or local group transitivity is needed.

We bound the contributions of every other prime. Wild primes contribute \(O_d(n)\) and tame denominator primes contribute \(O(H)\) by §4. At the remaining primes with c,\(\beta\) integral and residue characteristic prime to d, any prime ramifying by level n has a positive-time critical-to-target hit by level n, by §3. If the first hit j is at most \(\lfloor n/2\rfloor\), all such primes together have logarithmic weight at most
\[
 \sum_{j\le n/2}(d^j A+O_d(H))
 =O_d(d^{n/2}A+nH) \tag{13}
\]
by (6); this bounds their entire tame contribution even if their inertia indices subsequently grow. If the first hit is late but of valuation greater than one, all such primes together have weight at most
\(\sum_{n/2<j\le n}w_K(P_j\setminus P_j^{=1})\). By the second uniform limit of (5) this is \(o_{d,E,C}(d^nA)\), since the supremum of its normalized individual errors for \(j>n/2\) tends to zero and \(\sum_{j\le n}d^j\le d^{n+1}/(d-1)\). Finally \(\delta_K\) itself is \(O(H)\). All contributions are nonnegative by (10).

Combining these upper bounds with the exact contribution (12) proves
\[
 \delta_{K_n}
 = (1-1/d)\sum_{n/2<j\le n}w_K(P_j^{=1})
      +o_{d,E,C}(d^nA). \tag{14}
\]
The error is uniform; in particular \(nH/(d^nA)\to0\) and \(n/(d^nA)\to0\) uniformly by (2). Any initial cyclotomic extension changes this error by only \(O(H)\), so the statement equally holds for the original base.

Now apply the first uniform limit in (5). With \(\sigma=\sigma(f,\beta)\), which depends on the input but always lies in \([1-1/d,1]\),
\[
 \begin{aligned}
 \sum_{n/2<j\le n}w_K(P_j^{=1})
 &=\sigma A\sum_{n/2<j\le n}d^j+o_{d,E,C}(d^nA)\\
 &=\sigma A\,\frac{d}{d-1}d^n+o_{d,E,C}(d^nA).
 \end{aligned}
\]
Thus the factor \(1-1/d\) in (14) cancels \(d/(d-1)\) exactly, proving (T1). Subtracting the uniform result at \(n-1\) and dividing by \(d^nA\) proves (T2). These are exact leading coefficients, not just upper or lower orders. Because \(\sigma\ge1-1/d>0\), the tower is asymptotically bad in the standard root-discriminant sense. In fact infinitely many distinct primes ramify, already from the new good unit primes at every sufficiently large level by (5) and Theorem 2. As an immediate consequence,
\[
 \lim_{n\to\infty}\frac{\log\log \operatorname{rd}(K_n)}{n}=\log d
\]
for each fixed admissible input, where \(\operatorname{rd}(L)=|\operatorname{Disc}L|^{1/[L:\mathbb Q]}\). This latter formula is much weaker than (T1), and is included only to express the scale in familiar terms.

## 6. Scope and prior attribution

For the classical critical-target tower with \(\beta=0\) and wandering 0, the coefficient is exactly one, despite the fact that time zero is itself a hit. The first positive hit condition used throughout is what distinguishes ramification levels. For a periodic finite target not on the positive critical orbit, the coefficient is \(1-d^{-p}\) and comes from the first-hit exclusion of one periodically repeated backward fiber; treating all contact primes as new would give the wrong constant. The proof does not require that \(\beta\) or \(c\) be integral at every prime, nor that every successive field extension have maximal degree. The local conductor estimate treats genuine splitting fields and not polynomial orders. It is not a claim to resolve the general arboreal open image conjectures, which concern global Galois groups and often have additional dynamical stability hypotheses.

**Exact finite diagnostic.** The companion standalone JavaScript enumerates all residue parameters and targets in 117 degree/prime cases, giving 73,699 first positive critical hits and 12,948 repeated hits strictly before twice the first positive hitting time. It checks the nonvanishing derivative at the critical value, including at a first hit, and the first-hit convention, with 160,346 exact checks. These finite tests check only the modular combinatorial mechanism of §3, not local class field theory or the assumed height inequality.

[AHM] W. Aitken, F. Hajir, C. Maire, *Finitely ramified iterated extensions*, IMRN 2005(14), 855–880, DOI 10.1155/IMRN.2005.855, https://arxiv.org/abs/math/0408170 . Actual https://arxiv.org/pdf/math/0408170 , Theorem 1.1, Proposition 3.2 and §3 for the discriminant recurrence and finite critical ramification support; Theorem 1.2 and §4 concern polynomial discriminants for PCF towers in the wild good-reduction setting. Their §6 examples analyze certain PCF stem-field discriminants and their §7 questions discuss asymptotically good towers. The present result instead concerns conditional exact leading absolute splitting-field root discriminants for wandering unicritical orbits.

[J] J. Juul, H. Krieger, N. Looper, M. Manes, B. Thompson, L. Walton, *Arboreal representations for rational maps with few critical points*, https://arxiv.org/abs/1804.06053 ; actual https://arxiv.org/pdf/1804.06053 , Theorem 8 and related proof: new critical primes and local inertia used to obtain relative Galois group growth. New-prime ramification is prior; the present tame persistence and normalized absolute discriminant law are different conclusions.

[GNT] C. Gratton, K. Nguyen and T. J. Tucker, *ABC implies primitive prime divisors in arithmetic dynamics*, Bull. Lond. Math. Soc. 45 (2013), 1194–1208, https://arxiv.org/abs/1208.2989 , fixed-map primitive prime existence and squarefree primitivity in its stated unramified scope.

[L] N. Looper, *The abc-Conjecture implies uniform bounds on dynamical Zsigmondy sets*, https://arxiv.org/abs/1711.01507 , uniform primitive divisor bounds for unicritical families under the assumptions there. Earlier finite-index work remains credited and is not claimed anew.

[O] OpenAI, *The abc conjecture*, December 11, 2026, family 383, Theorem B (reported moving binary forms), immutable exact primary statement https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-abc-conjecture-December-11-2026/build/main.tex#L188-L198 .

[S] B. Stone, *Exact valuation-one primitive-prime mass for rational-map orbits*, January 1, 2027, immutable https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/paper.md . Uniform primitive mass conditional on (4), including (1)–(3) in the unicritical specialization discussed here.

[V] B. Stone, *The complete primitive-prime valuation distribution in rational-map dynamics*, January 1, 2027, immutable https://github.com/blakestone-x/math/blob/2b5c7a6e50bf812a7295492cf52f0e8636ec41fc/Number-Theory/GrattonNguyenTucker-Goel-GeneralRationalMaps-ExactValuationOnePrimitiveMass-UniformBackwardTreeCoefficient-20270101/CompletePrimitiveValuationDistribution/paper.md . Whole primitive valuation distribution, providing the negligible higher-valuation error in (5). The local Galois arguments in §§3–4, not a polynomial discriminant recurrence alone, are the additional mechanism in the present result.
