# Exact denominator dynamics, exceptional-set Hausdorff mass, and primorial Gumbel laws for rational stopping orders

Blake Stone — January 1, 2027

## Abstract

The rational iteration \(\mathcal T(x)=\lfloor x\rfloor(1+\{x\})\) was introduced in the construction of a prime-representing constant; the conjecture that every rational \(x\ge2\) eventually becomes integral is open. We determine its full probabilistic denominator path under the natural profinite numerator law, and do the same simultaneously for the classical approximate squaring maps \(x\lceil x\rceil\) and \(x\lfloor x\rfloor\). All three are instances of one elementary unit-affine-quadratic branch class. The prime-adic denominator exponents evolve as independent geometric-loss processes, so the stopping order is exactly a maximum of independent negative-binomial waiting times. For every composite or prime-power initial denominator \(M>1\), the infinite-order set in the \(M\)-adic numerator completion has an exact Hausdorff dimension and positive, finite, explicitly computed Hausdorff measure at that dimension. This uses a full-denominator-valuation survival tree with exact branching and a strict dimension separation of the other eventual-denominator strata. The stopping order for primorial-power denominators has a sharp Gumbel law, with convergence of all fixed moments, a marked Poisson extreme process and an independent exponential mark for the responsible prime. These statements quantify the exceptional set and arithmetic time scale but do not resolve the ordinary rational finite-order conjecture.

## 1. Setting, source and theorems

The primary source is André Carvalho, *Rational dynamics of a prime-representing map*, arXiv:2605.21802, actual https://arxiv.org/pdf/2605.21802, Conjecture 1.1 (Moreira's question), Theorem 3.1 and Theorem 4.4. For rationals \(x\ge2\), let \(T_{\mathcal T}(x)\) denote the first nonnegative iteration number at which
\(\mathcal T(x)=\lfloor x\rfloor(1+\{x\})\) reaches an integer, with \(\infty\) if never. His Theorem 3.1 gives the exact modulus \(M^{n+1}\) residue recurrence for the order \(n\) of reduced numerators with denominator \(M\); his Theorem 4.4 proves density one for finite order at each fixed denominator. We do not claim these prior facts as new.

Two related maps are the classical approximate squaring functions
\[
 \mathcal S_+(x)=x\lceil x\rceil,\qquad
 \mathcal S_-(x)=x\lfloor x\rfloor.
\]
Lagarias and Sloane [LS] introduced and studied their stopping conjectures (Conjectures 1 and 3); in particular [LS, Theorems 2–5 and Corollary 2] already give arithmetic progression decompositions, power-saving exceptional counts, geometric prime-denominator order distributions and the \(p\)-adic constant-denominator escape-set dimension for approximate squaring. Azevedo, Maria Carvalho and Machiavelo [ACM, Theorem 2.3 and Corollary 2.4] give the exact composite residue recurrence and prime-power order distribution, and their §6 directly identifies the marginal order law with a random successive gcd reduction of the denominator. These are important antecedents. Our new claims are the full CRT-factored path/order law for an entire branch class, its exact composite \(M\)-adic infinite-order Hausdorff *measure*, the quantitative consequences for the Moreira map, and the marked primorial extreme asymptotics.

Here is the common class, which is slightly broader than those three maps. At each stage with reduced numerator \(a\), denominator \(d>1\), write \(a=dq+r\) with \(0<r<d\) and \((r,d)=1\). Fix integers \(A_{d,r},B_{d,r},c_{d,r}\), with
\[
 d\mid A_{d,r},\qquad \gcd(B_{d,r},d)=1.
\]
The formal numerator update before reduction is
\[
 \ell(B_{d,r}+A_{d,r}\ell),\qquad \ell=q+c_{d,r}. \tag{1}
\]
The new reduced denominator is \(d'=d/g\), where \(g=\gcd(\ell,d)\); the new numerator is the quantity in (1) divided by \(g\). Indeed the second factor is coprime to \(d\). The state with denominator 1 is absorbing for the stopping-time calculation. The three original maps have respectively
\[
(A,B,c)=(0,d+r,0),\quad(d,r-d,1),\quad(d,r,0).
\]
Their ordinary rational orbits starting at \(x\ge2\) stay in that range, and the formal integer-termination order agrees with their actual order. For the broader class we study the formal denominator dynamics, without any positivity or real orbit growth requirement.

Fix \(M>1\), with factorization \(M=\prod_{p\mid M}p^{e_p}\). Let
\(\mathbb Z_M=\varprojlim \mathbb Z/M^k\mathbb Z\cong\prod_{p\mid M}\mathbb Z_p\)
be the profinite numerator space. Its unit subset \(U_M\) consists of elements whose reduction modulo \(M\) is a unit. Equip it with Haar probability conditioned on \(U_M\). Define the formal iteration on a pair \((d,a)\) with \(a\in U_d\) by (1): \(r\) is the integer representative of its residue modulo \(d\), \(q=(a-r)/d\in\mathbb Z_d\); \(g\) is the gcd of the residue \(\ell\bmod d\) with \(d\). Division by \(g\) is only required on the prime-adic coordinates retained in \(d'\), where it is well-defined. The denominator is a divisor of the initial one throughout. Let \(M_n\) be the denominator after \(n\) steps, with \(M_0=M\), and let \(T=\min\{n:M_n=1\}\).

**Theorem 1 (joint exact law).** For the Haar initial law, the entire denominator path has the distribution
\[
 M_n\ \overset{\rm law}{=}\ \prod_{p\mid M}p^{(e_p-\sum_{j=1}^n G_{p,j})_+}, \tag{2}
\]
simultaneously at all \(n\ge0\), where the \(G_{p,j}\) are independent nonnegative integer geometric variables with \(\Pr(G_{p,j}\ge k)=p^{-k}\) for \(k\ge0\). Therefore the stopping order \(T\) is distributed as
\[
 T=\max_{p\mid M}T_p,\qquad
 T_p\ \overset{\rm law}{=}\ 1+F_p,\qquad
 \Pr(F_p=k)=\binom{k+e_p-1}{e_p-1}p^{-e_p}(1-1/p)^k \quad(k\ge0), \tag{3}
\]
with independent \(F_p\). Here \(F_p\) counts failures before the \(e_p\)-th success in Bernoulli trials of success probability \(1/p\). In particular, for \(n\ge1\),
\[
 \Pr(T\le n)=
 \prod_{p\mid M}\sum_{k=0}^{n-1}\binom{k+e_p-1}{e_p-1}p^{-e_p}(1-1/p)^k . \tag{4}
\]
For each prescribed finite path this is also the limiting law obtained by uniformly sampling reduced ordinary integer numerators \(a\ge2M\) up to an increasing upper bound. All dependence on the branch coefficients has disappeared.

Let \(P\) denote the largest prime divisor of \(M\), \(E=e_P\), and \(\lambda=1-1/P\). For fixed \(M\) the exact tail is
\[
 \Pr(T>n)\sim \frac{P^{1-E}}{(E-1)!}\, n^{E-1}\lambda^n. \tag{5}
\]
For an ordinary numerator \(a\ge2M\) in any of the three maps, let \(T(a/M)\) denote its actual stopping order. Consequently the possible ordinary counterexamples obey the unconditional fixed-denominator bound
\[
 \#\{2M\le a\le X:(a,M)=1,\ T(a/M)=\infty\}
 =O_M\!\left(X^{\alpha_M}(\log X)^{E-1}\right),
 \quad \alpha_M=1+\frac{\log(1-1/P)}{\log M}. \tag{6}
\]
This strengthens a zero-density conclusion for the Moreira map, but no lower bound on the cardinality of ordinary rational counterexamples is asserted.

**Theorem 2 (exact exceptional Hausdorff mass).** On \(\mathbb Z_M\) use the explicit ultrametric
\[
 d_M(a,b)=M^{-\max\{k\ge0:a\equiv b\bmod M^k\}},\qquad d_M(a,a)=0 .
\]
Let \(\mathcal E_M\subset U_M\) be the profinite infinite-order set. With the Hausdorff measure convention using \((\operatorname{diam} A)^s\) as covering cost (no normalizing constants),
\[
 \boxed{\displaystyle
 \dim_H\mathcal E_M=\alpha_M,\qquad
 \mathcal H^{\alpha_M}_{d_M}(\mathcal E_M)
   =\frac{\varphi(M)}{M(1-1/P)} .} \tag{7}
\]
The same exponent is its lower and upper box-counting dimension. When \(M=2\), the exponent is zero and the set consists of exactly one \(2\)-adic numerator, with counting measure one. The result concerns this specific \(M\)-adic metric, not arbitrary products of differently scaled local metrics or the Euclidean rational exceptional set. In fact the subset retaining the original \(P\)-adic denominator valuation forever is Ahlfors regular in this metric and carries all the critical-dimensional Hausdorff measure; the rest is a countable union of strictly lower-dimensional strata.

**Theorem 3 (primorial extremes, marked law).** Fix a positive integer \(a_0\), and set
\[
 M_y=\prod_{p\le y}p^{a_0},\qquad
 L_y=\log y+(a_0-3)\log\log y-\log((a_0-1)!).
\]
For \(T^{(y)}\) with the Haar denominator-\(M_y\) numerator law,
\[
 \Pr\!\left(\frac{T^{(y)}}{y}-L_y\le s\right)
 \longrightarrow \exp(-e^{-s})\qquad(s\in\mathbb R). \tag{8}
\]
Convergence holds in every fixed positive absolute moment and hence
\[
 \mathbb E\,T^{(y)}=y(L_y+\gamma+o(1)),\qquad
 \operatorname{Var}(T^{(y)})\sim \frac{\pi^2}{6}y^2 ,
\]
where \(\gamma\) is Euler's constant.

In the independent-prime realization (2)–(3), the marked point process
\[
 \sum_{p\le y}\delta_{(T_p/y-L_y,\,(y-p)\log y/y)}
 \ \Longrightarrow\ {\rm PPP}(e^{-s-u}\,ds\,du)
       \quad\text{on }\mathbb R\times[0,\infty). \tag{9}
\]
In particular, choose among the primes attaining the maximum any deterministic tie rule and call it \(P_y^*\). Then
\[
 \left(\frac{T^{(y)}}{y}-L_y,\,
       \frac{(y-P_y^*)\log y}{y}\right)
 \Longrightarrow (G,U), \tag{10}
\]
where \(G\) is standard Gumbel, \(U\) is exponential of mean one, and they are independent. Ties at the maximum have probability tending to zero. The prime marks can also be read directly from actual denominator paths as the last prime to disappear.

For ordinary numerators, (8)–(10) hold with the same weak limits if for each \(y\) one samples uniformly from the reduced integer numerators \(2M_y\le a\le X_y\), with
\[
 \liminf_{y\to\infty}\frac{\log X_y}{y^2\log y}>a_0. \tag{11}
\]
This is a sufficient sampling scale, not a claim of necessity or a distributional assertion for uniformly sampled rationals of bounded usual height. The moment statement of (8) is for the Haar/limiting numerator distribution; it does not follow automatically for finite \(X_y\), for which a possible ordinary infinite-order numerator has not been ruled out.

## 2. The exact CRT transition and history precision

Given a Haar unit numerator at current denominator \(d\), conditional on its residue \(r\bmod d\), the quotient \(q=(a-r)/d\) is Haar in \(\mathbb Z_d\). Translation by the fixed \(c_{d,r}\) preserves that law, so \(\ell\) is Haar and its prime coordinates are independent. Fix the residue-gcd \(g\mid d\). At a prime \(p\) retained in \(d'=d/g\), the exponent \(v_p(g)\) is strictly less than \(v_p(d)\), so conditional on \(g\), the exact value of \(v_p(\ell)\) is \(v_p(g)\). Consequently the \(p\)-adic coordinate of \(z=\ell/g\) is Haar among \(p\)-adic units. The factors of \(g\) at other primes are units at \(p\) and do not change this normalized Haar law. Independence of prime coordinates persists since the gcd conditions are separate prime-coordinate conditions. The normalized \(z\) on the retained primes is thus Haar in \(U_{d'}\).

The reduced numerator map is now
\[
 y=z(B_{d,r}+A_{d,r}gz). \tag{12}
\]
For each retained prime this polynomial is a bijective isometry of \(\mathbb Z_p\) preserving units and their Haar law. In fact the difference between its values at \(z,z'\) is
\[
 (z-z')\big(B_{d,r}+A_{d,r}g(z+z')\big),
\]
whose second factor is a \(p\)-adic unit. It is bijective modulo \(p\) because its reduction is multiplication by \(B_{d,r}\); the isometry implies bijectivity modulo every \(p^k\) by injectivity on the finite quotient, and hence on the inverse limit. Thus \(y\) is again Haar among units, even given the current \(r,g\). The same holds inductively after any prescribed finite history of residues and denominator transitions of positive measure. The conditional numerator law depends only on the current denominator; it is always fresh Haar there.

The conditional loss of \(p\)-adic denominator exponent is \(\min(v_p(\ell),v_p(d))\). Haar measure gives \(\Pr(v_p(\ell)\ge j)=p^{-j}\), independently at distinct primes. The preceding freshness property at every step proves the full independent-loss realization (2), with independent geometric variables at every step even after a prime is absorbed (the unused variables may be generated freely). This is an exact path statement, stronger than a recurrence for one stopping-time marginal. It generalizes the gcd-chain marginal observation [ACM, §6] and identifies all three source dynamics through (1),(12).

We also give the precise finite-residue precision argument for the class (1), since division by a gcd can use additional digits. Suppose two initial numerators have the same residue and denominator histories up to some step. At a prime still retained, if \(e_i=v_p(d_i)\) is the current exponent and \(e_{i+1}=e_i-v_p(g_i)>0\) the next one, the valuation of their numerator difference changes exactly by
\[
 v_p(a_{i+1}-\widetilde a_{i+1})
  =v_p(a_i-\widetilde a_i)-e_i-(e_i-e_{i+1}). \tag{13}
\]
For identical coordinates this uses the extended valuation \(\infty\). The two divisions incur the displayed losses; the map (12) has unit difference quotient. The sum of such precision losses through \(i\) steps is
\[
 \sum_{j=0}^{i-1}e_j+e_0-e_i
 \le i e_0+e_0-e_i . \tag{14}
\]
In particular if initial numerators are congruent modulo \(M^{n+1}\), then at step \(i<n\) their precision at every prime still retained is at least \((n-i)e_0+e_i\ge2e_i\). This determines the common \(r_i\) and common \(q_i\bmod d_i\), hence the same gcd \(g_i\) and next denominator. This proves the induction establishing the finite history. At step \(n\) the remaining numerator has at least \(e_n\) digits of precision at each retained prime, so its residue \(r_n\bmod d_n\) is fixed as well. Thus all denominator paths through time \(n\) are determined by the initial residue modulo \(M^{n+1}\). No assertion that each individual digit loss is bounded by \(e_0\) was needed.

The same exact congruence information holds for ordinary integer inputs and their corresponding profinite points, by construction. The \(U_M\) unit cylinders modulo \(M^{n+1}\) are equidistributed among reduced integer numerators in the long-interval limit, since they are ordinary congruence classes of a fixed period. This proves the stated limiting law for any finite history.

## 3. Stopping orders, fixed-denominator tails, and ordinary counts

To interpret (2), for a fixed prime generate an infinite sequence of Bernoulli trials with success probability \(1/p\); the successive numbers of successes before each failure are independent geometric variables with the specified tails \(p^{-k}\). Thus the first step at which at least \(e_p\) successes have been accumulated equals one plus the number of failures before the \(e_p\)-th success. The negative-binomial mass in (3) follows by requiring the last trial to be that success, with \(e_p-1\) successes and \(k\) failures before it. This immediately proves (3),(4), independently at the different primes. The order probabilities at a prime-power denominator were already explicitly computed by [ACM, Corollary 2.4] for approximate squaring; (3) agrees with that result.

For fixed \(p,e_p\), write \(\lambda_p=1-1/p\). The survival probability after \(n\) steps is
\[
 Q_p(n):=\Pr(T_p>n)
       =\sum_{k=n}^{\infty}\binom{k+e_p-1}{e_p-1}p^{-e_p}\lambda_p^k
       \sim \frac{p^{1-e_p}}{(e_p-1)!}n^{e_p-1}\lambda_p^n. \tag{15}
\]
Indeed put \(k=n+j\), divide the sum by \(n^{e_p-1}\lambda_p^n\), and apply dominated convergence to the geometric series in \(j\); the binomial polynomial contributes \(1/(e_p-1)!\), and \(\sum_{j\ge0}\lambda_p^j=p\). A constant times \((1+j)^{e_p-1}\lambda_p^j\) is a summable dominating function. Since \(\lambda_p\) increases strictly with p, among the finitely many prime factors of \(M\) the largest prime \(P\) has the unique largest exponential tail rate. All the others are negligible compared with \(Q_P(n)\). The independent max tail \(1-\prod_p(1-Q_p(n))\) is bounded below by \(Q_P(n)\) and above by \(\sum_p Q_p(n)\), proving (5).

By §2 the event \(T>n\) is a union of precisely
\(\varphi(M)M^n\Pr(T>n)\)
unit cylinders modulo \(M^{n+1}\); these sets have equal conditioned Haar measure. Take \(n=\lfloor\log_M X\rfloor-1\) for large \(X\). Each possible ordinary infinite-order numerator is in one of the surviving classes at that depth, and each class contains at most \(1+X/M^{n+1}\) eligible integers up to \(X\). Hence their count is
\[
 \le (1+X/M^{n+1})\varphi(M)M^n\Pr(T>n)
 =O_M(X n^{E-1}\lambda^n).
\]
The chosen \(n\) differs from \(\log_M X\) by a bounded amount, giving exactly (6). The classical power-saving phenomenon for approximate squaring was established by [LS, Theorem 2]; this calculation additionally gives the precise tail rate and its polynomial prefactor from the CRT order law. No upper bound here implies that the integer intersection of the exceptional set is empty.

## 4. Full exponent survival and exact Hausdorff measure

The set \(\mathcal E_M\) is the decreasing intersection of finite-time survival events, all of which are clopen unit-cylinder unions by §2. In particular it is compact. The number of level-\((n+1)\) cylinders in the finite-time survivor is, by (5), asymptotic to a positive constant times
\(n^{E-1}(M\lambda)^n\).
This gives at once the upper Hausdorff and upper box-counting dimension \(\alpha_M\). For the critical-dimensional Hausdorff measure we need finer structure than that polynomial prefactor.

Fix \(p\mid M\), with original exponent \(e=e_p\). Let \(R_p\subset U_M\) be the set retaining that full denominator exponent \(e\) at every step, not merely retaining some positive exponent. This is a closed subset of \(\mathcal E_M\). We prove it has an exact homogeneous branching structure: there are \(\varphi(M)\) allowed initial unit cylinders modulo \(M\), and thereafter every allowed depth-\((n+1)\) cylinder has exactly
\[
 b_p=M(1-1/p) \tag{16}
\]
allowed children modulo \(M^{n+2}\). At the given depth the condition is full \(p\)-retention through \(n\) steps. By §2 the entire previous history and the next residue \(r_n\bmod d_n\) are fixed within the cylinder. Since \(p\) has never lost exponent during those steps, \(v_p(d_i)=e\) and \(v_p(g_i)=0\) for each preceding step. By (13), for two numerators in this cylinder their current \(p\)-coordinate difference has valuation exactly \(v_p(a-\widetilde a)-ne\). Varying the next initial \(p^e\)-digit over its possibilities therefore bijectively varies \(a_n\) modulo \(p^{2e}\) over the \(p^e\) lifts of the fixed residue modulo \(p^e\). This statement is independent of the new digits at the other primes: all coefficients in the previous update path and \(r_n\) are fixed, and the \(p\)-coordinate calculation uses only the initial \(p\)-coordinate once those constants are fixed.

Full retention at the next step amounts to \(\ell_n=(a_n-r_n)/d_n+c_{d_n,r_n}\) being a \(p\)-adic unit. Among the \(p^e\) possible lifts just described, exactly \(p^{e-1}\) give its residue zero modulo \(p\). All other prime-coordinate extensions are unrestricted. Their number is \(M/p^e\), giving (16). Each allowed cylinder has at least one allowed descendant at every further level. By nested compactness each has an actual point of \(R_p\), so the branching is exact for the terminal infinite set, not just for a finite-depth approximation.

Put \(\alpha_p=\log b_p/\log M\). If \(b_p>1\), the uniform probability assigning equal mass to every initial unit branch and then equal mass to its \(b_p\) children gives every depth-\(k\) cylinder meeting \(R_p\) mass \(1/(\varphi(M)b_p^{k-1})\). This probability is well-defined by the consistent cylinder measures. Any such cylinder has ambient diameter \(M^{-k}\). Since every cylinder has at least two distinct descendants at the next level, its intersection with the set has that exact diameter as well. The depth-\(k\) cylinders cover \(R_p\) with total \(\alpha_p\)-cost
\[
 \varphi(M)b_p^{k-1}M^{-k\alpha_p}=\frac{\varphi(M)}{b_p}.
\]
Conversely a nonempty subset of the ambient space of diameter \(M^{-k}\) is contained in one depth-\(k\) cylinder, by the ultrametric. Its uniform mass on \(R_p\) is at most
\[
 \frac{b_p}{\varphi(M)}(\operatorname{diam} A)^{\alpha_p}.
\]
Single points have mass zero because \(b_p>1\). The same inequality for arbitrary sufficiently small covers gives the reverse Hausdorff measure inequality by summing mass. Thus
\[
 \dim_H R_p=\alpha_p,\qquad
 \mathcal H^{\alpha_p}_{d_M}(R_p)=\varphi(M)/b_p. \tag{17}
\]
The uniform cylinder probabilities are comparable to the corresponding radius powers for all radii, with constants depending on \(M,p\); this also proves Ahlfors regularity in the metric. If \(b_p=1\), then \(M=p=2\): each initial unit class has a unique infinite branch. There is one point, and (17) holds with the zero-dimensional measure interpreted as counting.

The choice \(p=P\) maximizes \(\alpha_p\) strictly over the prime divisors of \(M\), because \(1-1/p\) increases strictly with \(p\). Hence (17) supplies the lower dimension and lower critical mass in (7) and, by exact branching counts, the lower box-counting dimension. It remains to show that the other infinite-order points carry zero Hausdorff measure at \(\alpha_M\), not merely that their measure in the ambient Haar law is zero.

## 5. Strict dimension separation of the other eventual-denominator strata

Along any infinite-order path the denominator is a nonincreasing sequence of divisors of \(M\), and never equals 1. Therefore it is eventually constant at some \(d>1\) dividing \(M\). Fix this denominator and one finite history leading to it. The history can specify every residue \(r_i\) and gcd \(g_i\) in that prefix. There are only finitely many such choices for each finite prefix length, so the entire exceptional set is covered by countably many strata of this kind whose tails have denominator exactly \(d\) forever. Each prescribed finite prefix event \(B\) is clopen by the residue argument. Empty prefix events can be omitted; every nonempty one is of positive Haar measure because it is a union of open cylinders.

Write \(f_p=v_p(d)>0\) for the primes retained in \(d\); the original exponents are still denoted \(e_p=v_p(M)\). Put
\[
 c_d=\min_{p\mid d}e_p/f_p\ge1,\qquad
 \lambda_d=\varphi(d)/d.
\]
We claim that this stratum has Hausdorff dimension at most
\[
 \beta_d=1+\frac{c_d\log\lambda_d}{\log M}. \tag{18}
\]
To see this, take depth-\(k\) initial cylinders for \(k\) larger than the precision needed to determine \(B\). By (13)–(14), on the prescribed path from initial denominator \(M\) to current denominator \(d\), the current numerator has precision at least \(e_p k-C_p\) at each retained prime \(p\), with \(C_p\) a constant depending only on the finite prefix. Choose
\[
 n_k=\lfloor c_d k-C\rfloor-1
\]
for a fixed sufficiently large \(C\) so that \(f_p(n_k+1)\le e_p k-C_p\) for every retained prime. Then constant-\(d\) survival for a further \(n_k\) steps is fully determined inside the initial depth-\(k\) cylinder, by applying §2 to the current numerator and denominator \(d\). Since the current numerator is Haar conditional on the exact prefix \(B\), the probability of these \(n_k\) subsequent unchanged-denominator steps is exactly \(\lambda_d^{n_k}\): each step retains all local valuations with probability \(\prod_{p\mid d}(1-1/p)\), and the current numerator law remains Haar conditional on the previous transition. It follows that \(B\) intersected with this finite continuation is precisely a union of
\[
 \varphi(M) M^{k-1}\Pr(B)\lambda_d^{n_k}
\]
initial depth-\(k\) cylinders, under the conditioned Haar measure. This covers the eventual-\(d\) stratum, with cardinality \(O_{M,B}(M^{k\beta_d})\). Taking \(k\to\infty\) proves (18). This bound uses exact residue precision within a fixed prefix; coefficients or path lengths are not asserted uniform across arbitrary prefixes, which is unnecessary for the countable Hausdorff union.

If \(d\ne P^E\), then \(\beta_d<\alpha_M\). Indeed if \(d\) has any prime divisor smaller than \(P\), then \(\lambda_d<1-1/P\) and \(c_d\ge1\); the logarithm is negative, giving strict inequality in (18). The remaining possibility \(d=P^f\) with \(f<E\) has \(\lambda_d=1-1/P\) but \(c_d=E/f>1\), also giving strict inequality. If the eventual denominator equals \(P^E\), the \(P\)-valuation could never have dropped from its original exponent, so this stratum is contained in \(R_P\). Consequently \(\mathcal E_M\setminus R_P\) is contained in a countable union of sets of Hausdorff dimension strictly smaller than \(\alpha_M\). (When \(M=2\), there are no such strata.) Every one has zero \(\alpha_M\)-dimensional Hausdorff measure, and countable subadditivity yields
\[
 \mathcal H^{\alpha_M}_{d_M}(\mathcal E_M\setminus R_P)=0 .
\]
Together with (17) this proves the exact critical measure of (7), as well as all dimension assertions. For \(M\) a single prime power, the largest-dimensional full-retention fractal has precisely the dimension established earlier by Lagarias–Sloane for their approximate squaring escape sets [LS, Corollary 2]; their \(p\)-adic diameter uses a different scale convention (all radii \(p^{-k}\) rather than the block metric \(M^{-k}\)), which gives the same dimension but need not give the same critical measure. The present metric and exact measure formula are specified literally.

## 6. Primorial-power extremes and their arithmetic marks

We now prove the genuinely growing-denominator limit. Set \(a=a_0\), \(L=\log y\), \(L_y\) as above, and \(n=\lfloor y(L_y+s)\rfloor\), for fixed real \(s\). The exponent \(e_p\) in (3) equals \(a\) for all \(p\le y\). Its survival tail also has the binomial form
\[
 Q_p(n)=\Pr(T_p>n)
  =\sum_{j=0}^{a-1}\binom{n+a-1}{j}
         p^{-j}(1-1/p)^{n+a-1-j}. \tag{19}
\]
Indeed \(F_p\ge n\) precisely when fewer than \(a\) successes have occurred in the first \(n+a-1\) Bernoulli trials. At primes near \(y\) the leading term of this finite sum has \(j=a-1\). Write
\[
 u_p=\frac{(y-p)L}{y}.
\]
Uniformly for \(0\le u_p\le R\) for any fixed finite \(R\), we have
\[
 \frac np=L_y+s+u_p+o(1),\qquad n/p^2=o(1),\qquad n/p\sim L.
\]
Consequently the term \(j=a-1\) in (19) dominates the smaller \(j\)'s (if \(a=1\), it is the only term), and the binomial and exponential approximations give uniformly
\[
 Q_p(n)=(1+o(1))\,
 \frac{(n/p)^{a-1}}{(a-1)!}e^{-n/p}
 =(1+o(1))\,\frac{L^2}{y}\, e^{-s-u_p}. \tag{20}
\]
In the last equality use
\(e^{-L_y}=y^{-1}L^{3-a}(a-1)!\).
All constants and the floor error in \(n\) are thus explicit; this is the reason for the logarithmic correction \( (a-3)\log\log y\).

By the prime number theorem with its classical error term, for bounded real \(0\le u<v\),
\[
 \frac{L^2}{y}\#\left\{p\le y:u<u_p\le v\right\}\longrightarrow v-u. \tag{21}
\]
The interval length is \((v-u)y/L\), and its endpoints are \(y-O(y/L)\), so the logarithmic density is asymptotic to \(1/L\). For example the classical estimate \(\pi(x)=\operatorname{Li}(x)+O(xe^{-c\sqrt{\log x}})\) makes the endpoint errors negligible compared with \(y/L^2\). It also gives the uniform upper bound \(O(y/L^2)\) on the number of primes in any interval of length \(y/L\) within \([y/2,y]\), since the logarithms of all its endpoints are comparable to \(L\). No unproved short-interval prime theorem is used.

Combining (20),(21) by finite subdivisions or Riemann sums gives
\[
 \sum_{\substack{p\le y\\ u<u_p\le v}}Q_p(n)
   \longrightarrow e^{-s}\int_u^v e^{-z}\,dz . \tag{22}
\]
The same formula holds for \(0\le u_p\le v\); the potential prime exactly at \(y\) has negligible contribution by (20).

For completeness the tail \(u_p>R\) is rigorously controlled. From (19), for all \(p\ge2\) and \(n\) large,
\[
 Q_p(n)\le C_a(1+n/p)^{a-1} e^{-n/p}. \tag{23}
\]
Indeed each term has its polynomial factor bounded by a constant times \((1+n/p)^j\) and its exponential factor bounded by \(e^{-n/p}\) times a constant depending only on \(a\). For \(p\le y/2\) and fixed \(s\), \(n/p\ge2(L_y+s)-O(1)\); the function on the right is decreasing for sufficiently large argument. The total of (23) over those primes is \(O_a(y(1+L)^{a-1}e^{-2L_y-2s})=o(1)\). For \(p\ge y/2\) divide the primes into the unit bins \(j\le u_p< j+1\). In such a bin,
\[
 n/p\ge L_y+s-O(1/y)+j/2,\qquad n/p\le C(1+L)
\]
for fixed \(s\) and sufficiently large \(y\). This uses
\(1/(1-j/L)\ge1+j/L\) and \((L_y+s)/L\to1\).
The estimate (23) is therefore at most \(C_{a,s}L^2 y^{-1}e^{-j/2}\); each bin contains at most \(C y/L^2\) primes by (21)'s uniform upper bound. Summing bins beyond \(R\) yields
\[
 \limsup_{y\to\infty}\sum_{p:u_p>R}Q_p(n)
      \le C_{a,s}e^{-R/2}.
\]
Thus (22) extends to the full prime range:
\[
 \sum_{p\le y}Q_p(n)\longrightarrow e^{-s},\qquad
       \max_{p\le y}Q_p(n)\longrightarrow0. \tag{24}
\]
The second conclusion follows directly from (23) since \(n/p\ge L_y+s-O(1/y)\), so the maximum is \(O_{a,s}(L^2/y)\).

The \(T_p\) are independent. The probability that there is no exceedance is \(\prod_{p\le y}(1-Q_p(n))\); the logarithm is \(-\sum_p Q_p(n)+o(1)\) by (24). This proves (8), with the correct centering and scaling. More generally (22) for two score thresholds and their difference shows that for any bounded score interval \((s_1,s_2]\) and bounded mark interval \((u,v]\), the expected number of points in the corresponding rectangle tends to its integral against \(e^{-s-z}\,ds\,dz\). The maximum contribution of any one prime tends to zero, by (24) at \(s_1\). On any finite collection of disjoint rectangles, compute the joint generating function: each independent prime contributes one point in at most one rectangle, so the product over primes has factors of the form \(1+\sum_i(t_i-1)p_{p,i}\). The logarithmic quadratic error vanishes, because the maximum total individual probability tends to zero and the total sums remain bounded. Consequently the joint counts converge to independent Poisson counts with the stated means. This also proves vague point-process convergence (9), for example by approximating a continuous compactly supported nonnegative test function uniformly by rectangle step functions and using the expected count bound. Rectangles adjoining mark zero have the same conclusion, because the limiting mark law has no atom at zero.

For the maximum and its mark, (8) bounds the probability that the maximum score lies outside a large fixed score interval, and the bin tail argument preceding (24) bounds the probability that any point above a fixed lower score threshold has mark larger than \(R\). On the resulting compact rectangle, the limiting Poisson process has almost surely no pair of points with equal score and no points on the chosen boundary lines. The maximum and its mark are therefore continuous functions of the point configuration there whenever the rectangle contains the maximum. Removing the truncations proves their joint convergence and also that maximum ties have probability tending to zero. For the limiting intensity, the mark conditional law at any score has density \(e^{-u}\,du\), independent of score; the largest score has the standard Gumbel distribution from the void probability \(\exp(-\int_s^\infty e^{-z}\,dz)\). Thus the largest point's mark is independent exponential of mean one, proving (10).

## 7. Uniform tails and all fixed moments

We give explicit tails to justify that the weak Gumbel law yields the asserted moments, rather than assuming uniform integrability.

First let \(s\ge0\) and \(n=\lfloor y(L_y+s)\rfloor\). For \(p\ge y/2\) in bin \(j\le u_p<j+1\) the same bounds as above hold uniformly over such \(s\), now with
\[
 n/p\ge L_y+s-O(1/y)+j/2,\qquad n/p\le 2(L_y+s).
\]
The bin prime count remains at most \(C y/L^2\). Using (23) and summing the bins gives
\[
 \sum_{p\ge y/2} Q_p(n)
     \le C_a(1+s/L)^{a-1}e^{-s}.
\]
For \(p\le y/2\) use the decreasing-tail bound in (23) evaluated at \(2(L_y+s)-O(1)\); multiplying by at most \(y\) primes gives at most a constant times \((1+s/L)^{a-1}e^{-2s}\) for all sufficiently large \(y\), since its prefactor at \(s=0\) tends to zero. Altogether the union bound gives, uniformly in sufficiently large \(y\) and \(s\ge0\),
\[
 \Pr(T^{(y)}/y-L_y>s)\le C_a(1+s)^{a-1}e^{-s}. \tag{25}
\]

For the left tail put \(0\le s\le L_y/2\), \(n=\lfloor y(L_y-s)\rfloor\), and only use primes with \(0\le u_p\le1\). For large \(y\) these primes satisfy \(n/p\ge L/3\), \(n/p\le L_y-s+C\), and \(n/p^2=O(L/y)\), all uniformly in this range of \(s\). The single term \(j=a-1\) of (19) bounds their \(Q_p(n)\) below by
\[
 c_a L^{a-1}e^{-L_y+s}=c'_a (L^2/y)e^s .
\]
This follows from the usual finite-degree binomial estimate and
\((1-1/p)^{n+O(1)}=\exp(-n/p+O(n/p^2+1/p))\)
uniformly here. The number of these primes is bounded below by a positive multiple of \(y/L^2\) by (21). Hence the independent void probability is at most \(\exp(-c_a e^s)\). For \(L_y/2<s\le L_y\), monotonicity bounds the left tail by its value at \(L_y/2\), which is at most \(\exp(-c_a e^{s/2})\). Beyond \(L_y\) the left tail is zero because the order is positive. Thus uniformly for sufficiently large \(y\),
\[
 \Pr(T^{(y)}/y-L_y<-s)\le \exp(-c_a e^{s/2})
                        \qquad(s\ge0). \tag{26}
\]
Integer floors or strict versus weak inequalities can only improve these bounds or require an \(O(1/y)\) change of the threshold, which is harmless for the stated constants.

Equations (25),(26) imply uniform integrability of every fixed positive power of the absolute centered-scaled order by the elementary tail integration formula. Therefore (8) implies convergence of all such moments, and of all signed integer moments. The standard Gumbel variable \(G\) has mean \(\gamma\) and variance \(\pi^2/6\), as follows for example from \(G=-\log E\) for an exponential variable \(E\) of mean one and the first two logarithmic derivatives of the gamma function. This proves all stated moment conclusions.

## 8. Finite ordinary numerator sampling

For completeness, the profinite extreme laws transfer to large finite ordinary samples in the regime (11), with the distinction concerning moments stated above. Fix a finite set of scaled-score thresholds. To determine all prime disappearance times up through the largest relevant integer time \(N_y\), it suffices to know the numerator residue modulo \(M_y^{N_y+1}\) by §2. Here \(N_y=y(L_y+O(1))+O(1)\) for the thresholds used on any compact score region. The primorial-power relation and the classical prime number theorem give
\[
 \log M_y=a_0\sum_{p\le y}\log p=(a_0+o(1))y,\qquad
 N_y+1=(1+o(1))y\log y .
\]
The period of all these events therefore has logarithm
\((a_0+o(1))y^2\log y\).
Within a complete period each unit cylinder appears equally often. In any interval of integers of length \(X\), the number of incomplete period fragments at its ends is at most two; each contains at most the number of units in one full period. Consequently, conditionally on units, the total variation distance of the sampled residue law from its Haar law is \(O(M_y^{N_y+1}/X)\) whenever this ratio tends to zero. This comparison does not require a lower bound on \(\varphi(M_y)/M_y\), because both sample and boundary counts are restricted to unit representatives of the same period. The initial exclusion of \(a<2M_y\) only changes the interval length by \(O(M_y)\).

Condition (11) makes that error tend to zero for every finite set of thresholds in a compact score region. It follows that the joint counts in bounded score-and-mark rectangles, as well as the maximum distribution and the truncated maximum's mark, have the same weak limits. For the maximum and mark remove the truncations using fixed thresholds first, then the Haar tail controls in §6 and the total variation approximation at those fixed thresholds. An ordinary path that never terminates is included in the event of exceeding every finite upper threshold; the bound at any fixed large scaled threshold still applies. Thus its probability is negligible in the limiting weak law without assuming that such paths do not exist. This proves the finite-sampling statement for (8)–(10). It does not imply finite moments for the discrete samples, and no such assertion is needed.

## 9. Scope and references

[C] André Carvalho, *Rational dynamics of a prime-representing map*, arXiv:2605.21802, actual https://arxiv.org/pdf/2605.21802 . Conjecture 1.1, Remark 2.3, Theorems 3.1, 4.4 and Corollary 4.5. The source's exact residue recurrence and fixed-denominator density-one order theorem are explicitly credited.

[ACM] Assis Azevedo, Maria Carvalho and António Machiavelo, *Dynamics of a quasi-quadratic map*, J. Difference Equ. Appl. 20 (2014), 1–16, DOI 10.1080/10236198.2013.805754, actual https://arxiv.org/pdf/1210.0042 . Theorem 2.3, Corollary 2.4 (prime-power formula), §5 p-adic exceptional construction and §6 printed p.11 (random gcd denominator chain with exactly the same marginal stopping-order law), including their final observation for the floor map. In particular the random gcd-chain principle is not first introduced here.

[LS] Jeffrey C. Lagarias and Neil J. A. Sloane, *Approximate squaring*, Experimental Math. 13 (2004), 113–128, actual https://arxiv.org/pdf/math/0309389 . Conjectures 1 and 3, Theorem 2 power-saving bounds and congruences, Theorem 3 limiting stopping-order laws, Theorems 4–5 and Corollary 2 in §4 p-adic equal-branching exceptional sets and exact prime-power dimension with measure bounds. Those constant-prime-power escape results are distinct from, and precede, the composite \(M\)-adic full-infinite-order Hausdorff measure computation here. Their use of weak self-similar cylinder trees is a direct classical antecedent of the branching argument.

Moreira's rational finite-order conjecture, as well as the analogous approximate squaring conjectures, remain unresolved by this work. Positive-dimensional profinite exceptional sets do not establish that their ordinary integer intersections are nonempty. The main new conclusions are the complete path law for the common unit-affine-quadratic class, arithmetic separation of full-valuation and reduced-denominator fractal strata with exact critical measure for every \(M\), and marked extreme limits for increasing primorial-power denominators.


## Exact finite diagnostic

The companion Python 3 standard-library script enumerates every unit residue cylinder at each of \(M=2,\ldots,12\) and depths \(n=1,2,3\), for all three maps. It computes the literal integer numerator/denominator updates and entire finite denominator histories, verifies their frequencies against the random-gcd transition chain using exact rational arithmetic, and verifies the independent negative-binomial maximum CDF. The script also compares histories and residue-gcd data on numerator shifts by the entire period and counts full-prime-retention children separately for **every** allowed parent cylinder (not only in aggregate).

Exact replay, exit code zero:
\[
\begin{array}{lr}
\text{map/modulus/depth cases}&99\\
\text{enumerated exact residue classes}&112938\\
\text{shifted history checks}&112938\\
\text{full-prime parent branching checks}&8319
\end{array}
\]
These finite checks do not test the analytic prime-number-theorem asymptotics, decide whether an ordinary positive rational orbit has infinite order, or replace the Hausdorff measure proof.
