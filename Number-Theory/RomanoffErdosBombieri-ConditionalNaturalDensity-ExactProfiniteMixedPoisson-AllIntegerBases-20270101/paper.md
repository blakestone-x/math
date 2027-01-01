# A conditional mixed-Poisson law for Romanoff representations and Bombieri's density conjecture

January 1, 2027. Candidate proof for independent audit.

## Abstract

For any fixed integer base $g\ge2$, let $R_g(n)$ count the representations $n=p+g^a$ with $p$ prime and $a\ge1$. Romanoff proved positive lower density in 1934; Erdős asked for existence of the natural density. Romani's numerical work and Bombieri's finite local model predicted the limit, and Del Corso–Del Corso–Dvornicich–Romani (2020) derived the finite-model formulas from heuristic assumptions, explicitly leaving the coincidence of actual upper and lower density unresolved. We prove a conditional structural answer under a precisely stated uniform Hardy–Littlewood prime-tuple hypothesis in fixed progressions. The full count, jointly with all fixed residue information of $n$, converges to a Poisson variable conditional on a Haar profinite residue, with a parameter given by a convergent sieve martingale. This answers Bombieri's density identification conditionally, gives every representation frequency and every fixed progression, and works for all integer bases. The martingale convergence in every finite $L^s$, effective finite-model approximation, and any subsequential joint arithmetic law's conditional first moment are unconditional. The classical 1950 Erdős all-moment upper bounds and their recent Ding–Li generalization are credited; our proof recovers the fixed-base bounds as an ingredient. No unconditional existence of the Romanoff natural density is claimed.

## 1. Primary question, hypotheses, and result

Fix $g\ge2$. Write $r_g(n)=\#\{a\ge1:n-g^a\text{ is prime}\}$. Using $a\ge0$ instead changes the count on a set of density zero (shifted primes), so the choice has no limiting effect. The historical question, for $g=2$, is the existence of a natural density of $n$ with $r_2(n)>0$; see Erdős's 1981 discussion [E1, p.72, §2]. Bombieri's conjectural identification of this density with a decreasing limit of finite congruence models is precisely described in [DCR, §2, B1–B2], which also says the actual upper and lower densities are not proved equal.

The conditional hypothesis used here is as follows. For every fixed $m\ge1$, modulus $M\ge1$, and integer residue $c\bmod M$, uniformly over distinct shifts $b_1,\ldots,b_m$ from $\{g^a:a\ge1,\ g^a\le X/(\log X)^2\}$ assume
\[
 \#\{X<n\le2X:n\equiv c\bmod M,\ n-b_i\text{ prime for all }i\}
 =\frac{X}{(\log X)^m}\big(S_{M,c}(\mathbf b)+o_{g,m,M}(1)\big). \tag{HL}
\]
The $o(1)$ is an absolute, not relative, uniform error. The series is the usual prime-tuple singular series with the additional residue restriction:
\[
 S_{M,c}(\mathbf b)=\frac1M
 \prod_{p\mid M}\frac{\prod_i {\bf1}_{c\not\equiv b_i\bmod p}}{(1-1/p)^m}
 \prod_{p\nmid M}\frac{1-\nu_p(\mathbf b)/p}{(1-1/p)^m},
 \quad
 \nu_p(\mathbf b)=\#\{b_i\bmod p\}. \tag{1}
\]
Indeed this is the local density of a uniform residue in the given progression avoiding every shift modulo each prime, divided by the independent prime normalization. Formula (1) includes prime powers in the modulus through $1/M$. At inadmissible tuples the zero series is appropriate: a prime dividing one of the forms identically forces that form to equal the prime, and for these small shifts and $n>X$ this is impossible for any fixed obstructing prime once $X$ is large. We state (HL) as a uniform conjectural assumption, not as a consequence of the ordinary fixed-shift Hardy–Littlewood conjecture or GRH. An averaged version with the sum of absolute errors over the displayed exponent tuples $o(X)$ also suffices; the proof only uses that weaker averaged assertion. All unconditional assertions below require neither version.

Let $U$ be Haar uniform on $\widehat{\mathbb Z}$, the compact inverse limit of $\mathbb Z/M\mathbb Z$, so all residues at pairwise coprime moduli are independent uniform. Let $P_y=\prod_{p\le y}p$ and $v_y=\prod_{p\le y}(1-1/p)$. The exponent pattern $g^a\bmod P_y$ is purely periodic for positive $a$: each component with $p\mid g$ is identically zero, and each remaining component is periodic with multiplicative order $o_p(g)$. Define $L_y=\operatorname{lcm}_{p\le y,\ p\nmid g} o_p(g)$, with the empty lcm equal to one, and
\[
 W_y(U)=\frac1{v_y L_y}\sum_{a=1}^{L_y}
 {\bf1}_{\gcd(U-g^a,P_y)=1}. \tag{2}
\]
The expression means a function of $U\bmod P_y$.

**Theorem.** For every fixed integer $g\ge2$:

(a) The random variables $W_y$ are a nonnegative mean-one martingale in the increasing filtration of residues modulo primes up to $y$. They converge almost surely and in every finite $L^s$ ($s\ge1$) to a finite $W=W^{(g)}\ge0$ with mean one. There is a constant $C_g$ such that for $y\ge 3$,
\[
 0\le \mathbb E W^2-\mathbb E W_y^2
       \ll_g \frac{(1+\log\log y)^{C_g}}{\log y}. \tag{3}
\]
The essential supremum of $W$ is infinite. These are unconditional statements.

(b) Under (HL), for every fixed modulus $M$, residue $c$, and integer $j\ge0$,
\[
 \lim_{X\to\infty}\frac1X\#\{1\le n\le X:n\equiv c\bmod M,\ r_g(n)=j\}
   =\mathbb E\!\left[
   {\bf1}_{U\equiv c\bmod M}\,
     e^{-\lambda(U)}\frac{\lambda(U)^j}{j!}\right],
 \qquad \lambda(U)=W(U)/\log g. \tag{4}
\]
In particular the natural density of Romanoff numbers (integers representable in at least one way) exists under (HL) and is
\[
 \boxed{d_g=\mathbb E(1-e^{-W/\log g})}. \tag{5}
\]
The full finite moment limits also exist, with the mixed factorial moments determined by $\lambda(U)$. Thus the limit is not a single Poisson law, because $W$ is nonconstant and even has unbounded essential support.

(c) The finite-model densities $d_{g,y}=\mathbb E(1-e^{-W_y/\log g})$ are unconditionally well-defined, nonincreasing in $y$, and converge to the right side of (5), with
\[
 0\le d_{g,y}-\mathbb E(1-e^{-W/\log g})
 \le \frac{ \mathbb E W^2-\mathbb E W_y^2}{2(\log g)^2}. \tag{6}
\]
The right side in (3) is an effective vanishing bound: a sieve-independent error bound in terms of $g$ and $y$ is given below. Every coefficient in (4), conditional on a fixed residue class, has the corresponding effective approximation by replacing $W$ with $W_y$, once all prime divisors of $M$ are included; finite prime-power lifts can be averaged exactly.

(d) Unconditionally, $\sup_X X^{-1}\sum_{n\le X}r_g(n)^m<\infty$ for each fixed positive integer $m$; the base-two statement is classical [E0]. If $\mathcal L(R,U)$ is any subsequential joint weak limit of $(r_g(N_X),N_X)$ with $N_X$ uniform on $[1,X]\cap\mathbb N$ and the second coordinate in $\widehat{\mathbb Z}$, then
\[
                 \mathbb E(R\mid U)=W(U)/\log g. \tag{7}
\]
Thus even without the prime-tuple hypothesis all potential limiting arithmetic laws have exactly the same conditional first moment. We do not assert that they have the same conditional distribution without (HL).

For $g=2$ and squarefree $Q=P_y$, $\varphi(Q)$ is a multiple of $L_y$. Consequently $W_y=Q\,\#\{1\le a\le\varphi(Q):\gcd(U-2^a,Q)=1\}/\varphi(Q)^2$. Negating $U$ gives exactly the $\gamma_Q$ used in [DCR, B1–B2]; the uniform density formula is unchanged by negation. The known model formulas are not claimed as new. The assertion here is their conditional transfer to the actual primes, the full residue-joint law, and the unconditional control of the model limit. With $g=2$ even $U$ has $W=0$ (the prime 2 constraint), so $d_2$ is density among all positive integers, not conditional density among odds; the latter is $2d_2$.

## 2. Romanoff weighted order series

For squarefree $d$ coprime to $g$ let $o_d$ denote the multiplicative order of $g$ modulo $d$, and set $o_1=1$. For every fixed $A>0$,
\[
 \sum_{\substack{d\ {\rm squarefree}\\(d,g)=1}}
          \frac{A^{\omega(d)}}{d o_d}<\infty. \tag{8}
\]
We give an elementary quantitative version. If $o_d\le T$, each prime divisor of $d$ divides
\[
 B_T=\prod_{1\le h\le\lfloor T\rfloor}(g^h-1),
 \qquad \log B_T\le C_g T^2 .
\]
For $T\ge2$, splitting its prime factors at $T^3$,
\[
 \sum_{p\mid B_T}p^{-1}
 \le \sum_{p\le T^3}p^{-1}
       +\frac{C_g T^2}{T^3\log(T^3)}
 \le \log\log T+C_g'. \tag{9}
\]
The last bound follows from the elementary Mertens bound for reciprocal primes; one may use explicit constants, or bound the reciprocal sum by standard explicit Mertens inequalities. The large-prime count follows since each such prime contributes $\log(T^3)$ to $\log B_T$. Hence
\[
 \sum_{o_d\le T} A^{\omega(d)}/d
 \le\prod_{p\mid B_T}(1+A/p)
 \le C_{g,A}(1+\log T)^A. \tag{10}
\]
By dyadic decomposition in $o_d$, for $H\ge2$ this gives
\[
 \sum_{o_d\ge H}\frac{A^{\omega(d)}}{d o_d}
 \le C_{g,A}'\frac{(1+\log H)^A}{H}. \tag{11}
\]
All constants can be computed from (9) with any effective reciprocal-prime bound; no information on the distribution of multiplicative orders is needed. In particular if all prime factors of a nontrivial $d$ exceed $y$, then $d>y$ and $d\mid g^{o_d}-1$, so $o_d>\log_g y$.

Let $a,b$ be independent uniform in $\{1,\ldots,L\}$ and use a zero value for the diagonal in the following averages. For squarefree $d$ coprime to $g$, $d\mid g^a-g^b$ iff $o_d\mid a-b$ when $a\ne b$. The number of ordered distinct $(a,b)$ with this property is at most $L^2/o_d$: for each $h>0$ divisible by $o_d$ there are $2(L-h)$ pairs, and the sum of this decreasing arithmetic progression is bounded by $L^2/o_d$ (compare its positive terms to the integral from zero). This exact bound is zero when $o_d\ge L$. Thus for every fixed $A>0$,
\[
 \sup_L\frac1{L^2}\sum_{a\ne b\le L}
     \prod_{\substack{p\mid g^{|a-b|}-1\\p>y}}(1+A/p)\ll_{g,A}1,
 \tag{12}
\]
and replacing the product by product minus 1 gives a bound
\[
 \ll_{g,A} \frac{(1+\log\log y)^A}{\log y}\quad(y\to\infty). \tag{13}
\]
Expand the product over squarefree $d$; nonempty configurations contain only primes $>y$, so (11) applies with $H=\max(2,\log_g y)$, adjusting constants for bounded $y$. For a fixed $s\ge1$ the same tail conclusion holds for the $s$-th power minus 1: replace $A$ by $A_s$ satisfying $(1+A/p)^s\le1+A_s/p$ for every $p\ge2$. These estimates are versions of the familiar Romanoff order-sum argument; the purpose here is the explicit uniform tail for arbitrary fixed powers.

## 3. Averaged singular-series tail including residue cylinders

Fix $m\ge1$, and a residue cylinder $C=\{U\equiv c\bmod M\}$. Write $\mathbf a=(a_1,\ldots,a_m)$ and $b_i=g^{a_i}$. Define for each real cutoff $y$ containing all prime divisors of $M$
\[
 S^{(y)}_{M,c}(\mathbf b)=
  \frac1M \prod_{p\mid M}
        \frac{\prod_i{\bf1}_{c\not\equiv b_i\bmod p}}{(1-1/p)^m}
  \prod_{\substack{p\le y\\p\nmid M}}
        \frac{1-\nu_p/p}{(1-1/p)^m}. \tag{14}
\]
For the following uniform estimate we sum only ordered tuples of distinct exponents, always with normalization $L^m$, not the falling factorial. We claim
\[
 \sup_{L\ge1}\frac1{L^m}\sum_{\substack{1\le a_i\le L\\a_i\ {\rm distinct}}}
       \left|S_{M,c}(\mathbf b)-S^{(y)}_{M,c}(\mathbf b)\right|
       \longrightarrow0\qquad(y\to\infty). \tag{15}
\]
Moreover both absolute quantities on their own have uniformly bounded averages (uniformly in $y$ sufficiently large).

For $p>2m$ the local factor for distinct shifts (distinct as integers, not necessarily mod $p$) is positive and has logarithm
\[
 \log(1-\nu_p/p)-m\log(1-1/p)
       =(m-\nu_p)/p+O_m(p^{-2}).
\]
Here $m-\nu_p\le\sum_{i<j}{\bf1}_{p\mid b_i-b_j}$. For $p>g$ the latter divisibility is equivalent to $p\mid g^{|a_i-a_j|}-1$. All primes at most $\max(2m,g,\max_{p|M} p)$ have local factors that are nonnegative and bounded by a constant depending on $m,M,g$. Local zeros cause no difficulty: if a truncated product is zero the full product is also zero. For sufficiently large $y$, let
\[
 G_y(\mathbf a)=\prod_{i<j}\ 
       \prod_{\substack{p>y\\p\mid g^{|a_i-a_j|}-1}}(1+A_m/p).
\]
Choosing a fixed $A_m$ sufficiently large, the ratio of the full to the truncated product (when nonzero) is bounded between $\exp(-C_m/y)$ and $\exp(C_m/y)G_y(\mathbf a)$. This follows from the log formula, $\sum_{p>y}p^{-2}\ll1/y$, and $e^{1/p}\le1+A_m/p$. Thus the absolute ratio error is at most $C_m/y+e^{C_m/y}(G_y-1)$ up to enlarging constants.

For uniformity over all tuples, choose $y_0>\max(2m,g,\max_{p|M}p)$. Both full and truncated series are bounded above by a fixed constant times $G_{y_0}$, using the same local estimate and summing the $O_m(p^{-2})$ errors. By Hölder over the finitely many $\binom m2$ pairs and (12) at arbitrarily large fixed powers, $G_{y_0}$ is bounded in every fixed finite $L^s$ for the normalized sum over distinct tuples. More explicitly the sum over the unused $a_i$ has at most $L^{m-2}$ choices, so the average of a pair function is bounded by the pair average on distinct $(a,b)$. This justifies Hölder even on the distinct-tuple domain with total mass at most one. Also $G_y-1\to0$ uniformly in every fixed finite $L^s$ for these tuple averages. To see this, expand $\prod_{\ell=1}^J H_\ell-1$ as the telescoping sum $\sum_{\ell=1}^J(H_\ell-1)\prod_{i<\ell}H_i$, where $H_i$ are the pair products. Hölder with exponent at most $J$ for each product and (13) for $(H_\ell-1)^r\le H_\ell^r-1$ gives the claim. For $m=1$ there are no pairs and the ratio is identically one away from $M$. Combining these bounds by Cauchy–Schwarz with the bound for the truncated series proves (15), and the uniform boundedness also follows.

For $m=2$ and $M=1$, there is just one pair. The second-moment difference can use a sharper bound than Cauchy–Schwarz: for $p$ above a fixed $y_0$, the series is bounded by $C\prod_{p>y_0,p\mid g^{|a-b|}-1}(1+A/p)$. The difference of full and truncated series is bounded by $C/y$ times that product plus
\[
 C\left(\prod_{p>y_0,p\mid g^{|a-b|}-1}(1+A/p)\right)
    \left(\prod_{p>y,p\mid g^{|a-b|}-1}(1+A/p)-1\right).
\]
Even plain Cauchy–Schwarz would give a vanishing order with $\sqrt{\log y}$ denominator. For the stated stronger (3), expand the displayed two products jointly. Every monomial has a squarefree union $d$ with a prime $>y$; for each prime the total coefficient after combining the two expansions is at most $(2A+A^2)/p$, since a doubly selected prime contributes $A^2/p^2$. The total contribution after averaging is bounded by (11) with that new fixed weight and $H=\max(2,\log_g y)$. Thus
\[
 \sup_L L^{-2}\!\sum_{a\ne b\le L}
             |S_{1,0}-S^{(y)}_{1,0}|
 \ll_g (1+\log\log y)^{C_g}/\log y. \tag{16}
\]
The bound holds also if one or both products are truncated at any larger cutoff, by the same expansion. This last argument avoids a loss of the tail exponent.

## 4. Martingale, exact model moments, and its approximation

If $y'<y$ then $L_{y'}\mid L_y$. Conditional on all residues modulo primes up to $y'$, and for each exponent, the expectation of every new coprimality indicator is exactly $1-1/p$, independently for the new prime residues. Averaging over $a=1,\ldots,L_y$ repeats each earlier exponent class equally often. The normalization in (2) therefore gives $\mathbb E(W_y\mid\mathcal F_{y'})=W_{y'}$ where $\mathcal F_{y'}$ is the sigma-field of residues modulo $P_{y'}$, including $\mathbb EW_y=1$. This is the required martingale.

For finite $y$ containing the prime factors of $M$, CRT gives the exact moment identity
\[
 \mathbb E({\bf1}_{C} W_y^m)
 =\lim_{L\to\infty} L^{-m}\!\sum_{\mathbf a\in[1,L]^m}
                      S^{(y)}_{M,c}(g^{a_1},\ldots,g^{a_m}). \tag{17}
\]
Indeed independently uniform exponents modulo $L_y$ generate the finite moment of (2); uniform exponents up to $L$ converge in distribution to these classes. Averaging the residue indicator and the local avoidance indicators by CRT yields (14), including the exact $1/M$ factor for the cylinder. This works for prime powers in $M$ because the coprimality constraints depend only on mod-$p$ residues, and a given lift of $c\bmod M$ has mass $1/M$.

For fixed finite $y$, repeated exponent tuples can be deleted in (17) at error $O_{m,y,M}(1/L)$; the summand is bounded there independently of the exponents. Thus the uniformly bounded averages in §3 give $\sup_y\mathbb EW_y^m<\infty$ for each positive integer $m$ by first taking $L\to\infty$ for each $y$. Boundedness in larger integer $L^m$ implies martingale convergence almost surely and in all finite $L^s$. This proves (a) except the refinement (3) and unbounded support. From (15), (17), and $L^m$ convergence, the full ordered distinct-tuple average satisfies
\[
 \lim_{L\to\infty}L^{-m}\!\sum_{\mathbf a\in[1,L]^m\ {\rm distinct}}
                    S_{M,c}(g^{a_1},\ldots,g^{a_m})
            =\mathbb E({\bf1}_{C}W^m). \tag{18}
\]
Take a fixed cutoff first, then let it grow using the uniform tail. In the case $m=2$, (16) and (17) give (3) (the martingale additionally supplies the nonnegative sign); alternatively compare two finite cutoffs and take the larger one to infinity.

For the unbounded essential supremum, consider the positive-probability finite cylinder where $U\equiv0\bmod p$ for every $p\le y$ not dividing $g$, and $U\equiv1\bmod p$ for every $p\le y$ dividing $g$. Every exponent survives the finite sieve, so $W_y=v_y^{-1}$. This tends to infinity by divergence of reciprocal primes. Since $W_y=\mathbb E(W\mid\mathcal F_y)$, a finite essential upper bound on $W$ would bound all the $W_y$, a contradiction.

The function $f(w)=1-e^{-w/\log g}$ is concave on $[0,\infty)$. Conditional Jensen yields the monotonicity of $d_{g,y}$ and its upper-bound direction relative to $\mathbb Ef(W)$; dominated convergence gives its limit. Taylor's theorem and $|f''|\le1/(\log g)^2$ give the quadratic error (6) because $\mathbb E(W-W_y\mid\mathcal F_y)=0$ and $\mathbb E(W-W_y)^2=\mathbb E W^2-\mathbb E W_y^2$. For $f_j(w)=e^{-w/\log g}(w/\log g)^j/j!$, the second derivative is bounded on $[0,\infty)$ for every fixed $j$ (a polynomial times a decreasing exponential). The same Taylor estimate gives
\[
 |\mathbb E[{\bf1}_C(f_j(W)-f_j(W_y))]|
 \le \tfrac12\|f_j''\|_\infty\,\mathbb E(W-W_y)^2. \tag{19}
\]
For a cylinder with prime-power moduli, justify the conditional cancellation by extending $\mathcal F_y$ to include $U\bmod M$ once all its prime factors are included. Higher digit lifts of each independent prime-adic residue are independent of the mod-$p$ coordinates; $W$ is measurable in the latter, so the conditional mean formula still holds. This proves all the stated model approximation claims, unconditionally.

## 5. Arithmetic transfer: upper moments, conditional factorial moments

We use a standard fixed-dimension upper-bound sieve for distinct integer shifts $b_i\in[1,2X]$ in an interval of length $X$, uniform in the shifts. It gives
\[
 \#\{X<n\le2X: n-b_i\hbox{ is prime for all }i\}
 \ll_m \frac{X}{(\log X)^m}S_{1,0}(\mathbf b)+O_m(X^\eta),
 \tag{20}
\]
where any one sufficiently small fixed $\eta>0$ (e.g. $1/(10m)$) suffices. The standard bound is applied to values with all prime factors larger than $X^\eta$; there is an additive $mX^\eta$ bound on the remaining prime-value exceptions, since for each shift and each prime $\le X^\eta$ there is at most one possible $n$. For clarity, the uniform sieve hypotheses are the usual dimension-$m$ bound $\nu_p\le m$, CRT remainder at most $\nu(d)\le m^{\omega(d)}$ for squarefree moduli, and Euler product comparison: $(1-\nu_p/p)/(1-1/p)^m\ge1-O_m(p^{-2})$ for $p>2m$, so the dimension bound constant is uniform. An exact local obstruction can be handled simply: such a prime is at most $m$, and forces one of the small prime exceptions; otherwise the sieve product up to $X^\eta$ is bounded by a constant times its full singular-product normalization because the omitted factors have lower product at least $1-O_m(X^{-\eta})$. The fundamental lemma or standard Selberg upper-bound sieve at a fixed small power cutoff gives (20), with the level chosen a sufficiently small fixed power of $X$ to absorb the sum of these CRT errors. This is the classical upper-sieve ingredient in Erdős's all-moment argument and the recent Ding–Li theorem.

Write $(r)_m=r(r-1)\cdots(r-m+1)$. For any $n\le2X$ all contributing exponents satisfy $a\le B_X=\lfloor\log_g(2X)\rfloor$. Summing (20) over ordered distinct such exponents and using the bounded series average of §3 gives
\[
 \sum_{X<n\le2X}(r_g(n))_m\ll_{m,g} X,
\]
since $B_X=O_g(\log X)$ and the accumulated small-prime error is $O_g(X^\eta(\log X)^m)=o(X)$. The ordinary integer powers are fixed linear combinations of falling factorials with nonnegative Stirling coefficients. Summing the resulting bounds over dyadic blocks proves the all-moment assertion of (d), in particular all moment uniform-integrability estimates below.

Now put $A_X=\lfloor\log_g(X/(\log X)^2)\rfloor$ and let $r^-_g(n)$ count only the exponents $1\le a\le A_X$ on $X<n\le2X$. The number of excluded exponents is $O_g(\log\log X)$. For each, $\#\{X<n\le2X:n-g^a\text{ prime}\}\le\pi(2X)\ll X/\log X$, so
\[
 \Pr_{X<n\le2X}(r_g(n)\ne r^-_g(n))
                 \ll_g\log\log X/\log X=o(1). \tag{21}
\]
Since $0\le r_g^-\le r_g$ and higher moments are uniformly bounded, Cauchy–Schwarz shows that replacing $r_g^-$ by $r_g$ in every fixed moment, including a cylinder restriction, changes its average by $o(1)$. For instance the difference of their $m$th falling factorials is bounded by $r_g(n)^m$ times the indicator in (21), and the $2m$th moment is uniformly bounded.

Under (HL), expanding the falling factorial on the retained exponents gives
\[
 \begin{split}
 \frac1X\!\!\sum_{\substack{X<n\le2X\\n\equiv c\bmod M}}
         (r_g^-(n))_m
 &=\frac{1}{(\log X)^m}\!
      \sum_{\mathbf a\in[1,A_X]^m\ {\rm distinct}} S_{M,c}(g^{a_1},\ldots,g^{a_m})
       +o(1)\\
 &\longrightarrow (\log g)^{-m}\mathbb E({\bf1}_C W^m).
 \end{split} \tag{22}
\]
The accumulated normalized uniform error is $o(1)$ because $A_X=O_g(\log X)$; the second line uses (18) and $A_X/\log X\to1/\log g$. The weaker averaged error assumption stated after (HL) is exactly enough. The case $m=0$ is ordinary CRT equidistribution. By (21) the same limit holds for $r_g$.

To pass the dyadic block limit to $1\le n\le X$, for any fixed $J$ split the upper portion into intervals $(X/2^j,X/2^{j-1}]$, $1\le j\le J$. Their normalized masses are $2^{-j}$, and for each fixed $j$ (22) applies as $X\to\infty$ (integer rounding of endpoints is negligible using the bound $r_g(n)\ll_g\log n$). The remaining lower portion has contribution $O_{m,g}(2^{-J})$ by the full interval moment bounds. Now let $J\to\infty$. We obtain
\[
 \lim_{X\to\infty}\frac1X\sum_{\substack{n\le X\\n\equiv c\bmod M}}
          (r_g(n))_m =\mathbb E({\bf1}_C\lambda(U)^m)
         \quad (m\ge0). \tag{23}
\]

Unconditionally (23) holds for $m=1$. One can either use the fixed-modulus prime number theorem in arithmetic progressions instead of (HL) in (22), or argue directly: for all retained shifts, $n-b$ has a prime-count window with endpoints $X-b$ and $2X-b$. Both are $X$-scale and the window length is exactly $X$, and the fixed-modulus PNT gives a uniform absolute $o(X/\log X)$ error over $b\le X/(\log X)^2$. The normalized main term is $1/\varphi(M)$ if $(c-b,M)=1$ and zero otherwise, exactly (1) at $m=1$. The same truncation and summation argument proves the first moment assertion.

## 6. Conditional uniqueness without a global moment-determinacy hypothesis

It is not appropriate to assume a priori that an unbounded mixed-Poisson law is determined by its unconditional moments. Instead use the full joint local residue information. Let $N_X$ be uniform on the first $X$ positive integers, regarding it also as an element of $\widehat{\mathbb Z}$. The laws of $(r_g(N_X),N_X)$ are tight on $\mathbb N_0\times\widehat{\mathbb Z}$: the first coordinate has uniformly bounded first moment, the second is compact metrizable. Along any subsequence a further subsequence converges weakly, say to $(R,U)$. The second coordinate is Haar because every finite congruence cylinder has the uniform limiting mass. For any fixed finite cylinder $C$ and $m$, its indicator is continuous in the second coordinate, as is the falling factorial function in the discrete first coordinate; uniform integrability from §5 permits passing (23) to the limit:
\[
        \mathbb E({\bf1}_C(R)_m)
          =\mathbb E({\bf1}_C\lambda(U)^m).
\]
The cylinders form an algebra generating the Borel sigma-field of the profinite group. A monotone-class argument for the finite measures on that sigma-field identifies their Radon–Nikodym conditional expectations. Thus, simultaneously for all $m\ge0$ (discard a countable union of null sets),
\[
               \mathbb E((R)_m\mid U)=\lambda(U)^m
                         \quad\text{a.s.} \tag{24}
\]
Unconditionally the same argument for $m=1$ proves (7).

For almost every fixed $U=u$, the conditional probability on $\mathbb N_0$ then has factorial moments $\lambda(u)^m$, with $\lambda(u)$ finite. This uniquely identifies a Poisson distribution. An elementary proof requiring no determinacy theorem: for $t\ge0$, expand $(1+t)^R=\sum_{m\ge0}(R)_m t^m/m!$ and use monotone convergence to obtain the conditional expectation $e^{\lambda(u)t}$. The probability-generating function is therefore finite for every positive real argument, hence entire by its nonnegative coefficients; the identity theorem (or uniqueness of the moment-generating function near zero) identifies it with $\exp(\lambda(u)(z-1))$. In particular the conditional point probabilities are $e^{-\lambda(u)}\lambda(u)^j/j!$. This identifies the entire subsequential joint distribution; all subsequences have the same possible limit, and (4) follows.

The global moment issue is avoided precisely because the Poisson parameter is finite and fixed after conditioning on $U$, for which the factorial moment argument is elementary. We have not used Carleman's condition for $W$ or for an unconditional mixture. Positivity of the right side of (5) follows from $W\ge0$ and $\mathbb EW=1$, and for $g=2$ its upper bound strictly below $1/2$ follows already from Jensen on the odd cylinder; no stronger numerical density estimate is claimed here.


## 6.1. Unconditional conditional factorial-moment bounds

One can sharpen (7) without the hypothetical prime-tuple formula. There exist constants $K_m<\infty$ depending only on the positive integer $m$ such that every subsequential joint arithmetic law as in (d) satisfies
\[
            \mathbb E((R)_m\mid U)\le K_m\lambda(U)^m
                   \quad\text{a.s.} \tag{25}
\]
In particular every such law obeys
\[
 \Pr(R>0\mid U)=0\quad\text{on }\{\lambda=0\},\qquad
 \Pr(R>0\mid U)\ge\frac{\lambda}{1+K_2\lambda}>0
                   \quad\text{on }\{\lambda>0\}. \tag{26}
\]
(The upper bound $\Pr(R>0\mid U)\le\min(1,\lambda)$ also follows from the exact mean.) Thus all the possible subsequential conditional representation supports agree on the local parameter's positivity set. This is not an unconditional identification of the numerical conditional probabilities, nor does it assert they equal a Poisson law.

Here the independence of the upper-sieve leading constant from the conditioning modulus is important. Fix any cylinder $C$ with modulus $M$. Replace the interval variable by $n=c+Mk$, where $k$ runs through an integer interval of length $X/M+O(1)$. If some $p\mid M$ divides $c-b_i$, a prime value $n-b_i$ must equal $p$, allowing at most one $n$ for that shift. Likewise if some $p\nmid M$ has $\nu_p=p$, the prime tuple must contain the small prime $p\le m$, giving at most $m$ exceptional values. In either inadmissible case $S_{M,c}=0$ and the additive small-prime exception suffices. Otherwise all factors at $p\mid M$ are nonzero, and the sieve on $k$ has no forbidden residues at these primes and has exactly $\nu_p$ forbidden residues at each $p\nmid M$, since multiplication by $M$ is invertible there. Its CRT residue remainders are at most $m^{\omega(d)}$, independently of $M$. The dimension-$m$ Euler product condition for this sieving system holds with a constant depending only on $m$: omitted prime factors are one, and for the others $\nu_p\le m$ and $\nu_p<p$; the finitely many $p\le2m$ and the summable $O_m(p^{-2})$ error for $p>2m$ give a common bound. Take the upper sieve level and cutoff small fixed powers of $X$ depending only on $m$ as in (20); for each fixed $M$ the interval length tends to infinity proportionally to $X$ and all sufficiently large $X$ contain every prime divisor of $M$ below cutoff. The sieve main term is bounded by a dimension-dependent constant times
\[
 \frac{X}{M}\prod_{\substack{p\le X^\eta\\p\nmid M}}
      (1-\nu_p/p).
\]
The exact ratios of this product to $\prod_{p\le X^\eta}(1-1/p)^m$ introduce the factors $(1-1/p)^{-m}$ at $p\mid M$ and the other normalized local factors at $p\nmid M$. The omitted primes $>X^\eta$ in the full singular product contribute a product at least $1-O_m(X^{-\eta})$, because $\nu_p\le m$ and each ratio is at least $1-O_m(p^{-2})$. Mertens's product bound then yields
\[
 \#\{X<n\le2X:n\equiv c\bmod M,\ n-b_i\ {\rm all\ prime}\}
 \le K_m'\frac{X}{(\log X)^m}S_{M,c}(\mathbf b)
       +O_{m,M}(X^{\eta'}),\tag{27}
\]
with some fixed $\eta'<1$ and $K_m'$ independent of $M,c,g$, as $X\to\infty$ for every fixed $M$. The additive error includes the small-prime exceptions and the CRT remainder total from the upper sieve at its fixed small-power level. The \(O(1)\) interval-length correction can be absorbed in this error. Uniformity in a growing modulus is neither claimed nor needed: $M$ is held fixed at the arithmetic limit, while the leading constant is the same for all fixed $M$.

Sum (27) over the retained exponent tuples from §5, use (18), remove the terminal exponent truncation by the unconditional all moments and (21), and sum dyadic blocks as before. Because the modulus is fixed at every such limit, this gives
\[
 \limsup_{X\to\infty}X^{-1}
       \sum_{\substack{n\le X\\ n\equiv c\bmod M}}(r_g(n))_m
       \le K_m'\mathbb E({\bf1}_C\lambda(U)^m).
\]
Passing to any subsequential joint limit uses the same uniform integrability as in §6. For that limit the displayed measure inequality holds for every residue cylinder with the same constant; it extends from their finite disjoint unions to the generated Borel sigma-field by monotone class. This is equivalent to (25) with $K_m=K_m'$. With $m=1$ we retain the stronger exact conditional mean (7). Consequently $\mathbb E(R^2\mid U)\le\lambda+K_2\lambda^2$. Conditional Cauchy–Schwarz applied to $R{\bf1}_{R>0}$ yields (26) when $\lambda>0$; the zero-mean case follows from nonnegativity. This establishes the entirely unconditional statement.

## 7. Prior scope

[E0] P. Erdős, *On integers of the form $2^k+p$ and some related problems* (1950), author archive https://www.renyi.hu/~p_erdos/1950-07.pdf . Classical Romanoff upper-moment treatment and forbidden arithmetic progression. The exact fixed-$k$ all-moment assertion is already explicitly attributed to this work by [DL, §2, lines119–122 in arXiv HTML], and is not a novelty claim. The order-sum argument is likewise classical; our proof includes the needed weighted uniform tails.

[E1] P. Erdős, *On some problems in number theory*, Séminaire Delange–Pisot–Poitou, Paris 1979–80, Prog. Math. 12 (1981), 71–75, Zbl448.10003, actual author bibliography metadata and author archive https://combinatorica.hu/~p_erdos/1981-13.pdf , primary indexed scan printed p.72, §2, states Romanoff's positive lower density followed by the unanswered question of existence of density. The current indexed text explicitly has this question.

[R] Francesco Romani, *Computations concerning primes and powers of two*, Calcolo 20(3) (1983), 319–336. Primary institutional record https://arpi.unipi.it/handle/11568/3696 explicitly describes numerical extrapolation and Bombieri's probabilistic model. This model predates our work. Jan-Christoph Schlage-Puchta's Nov5 2013 response to Stanley Yao Xiao's MathOverflow question https://mathoverflow.net/questions/146923/the-density-of-numbers-of-the-form-p-2k/146926 likewise attributes the conjectural whole representation law to Romani; no first heuristic or conjecture claim is made.

[DCR] G. M. Del Corso, I. Del Corso, R. Dvornicich, F. Romani, *On computing the density of integers of the form $2^n+p$*, Math. Comp. 89 (2020), 2365–2386, DOI 10.1090/mcom/3537, primary institutional postprint https://arpi.unipi.it/retrieve/6dc16573-c3e8-401d-918c-f1459b822767/p2k-final.pdf . The actual indexed pp.3–4 explicitly say the coincidence of actual lower and upper density is unresolved, assume existence in §2, and state Bombieri's (B1) and (B2) for a generic modeled sequence $T_Q$ under heuristic major-arc assumptions. The finite squarefree model parameter $\gamma_Q$ and its mixed-Poisson factorial moment/density formula are exactly our $W_y$ in the base-two primorial case, after negating the residue. P.11 evaluates the same $\gamma_Q$ by Ramanujan sums; p.12 computes finite-model approximations; p.20 explicitly disclaims rigorous bounds from empirical extrapolation. They report Bombieri conjectures the modeled densities decrease to the actual density and the representation frequencies agree. That finite model, its motivation and its heuristic interpretation are prior. Our result proves the actual density and full conditional distribution from the specifically stated uniform prime-tuple hypothesis, proves unconditionally the finite congruence martingale converges in every finite moment with quantitative error, and does not assume in advance the existence of the arithmetic density. The institutional postprint full-file curl was blocked by a browser interstitial; the actual text of those pages/equations was read from its indexed primary PDF page extracts, and the official metadata checked.

[DL] Yuchen Ding and Liangxun Li, *On a conjecture on Romanoff type sumsets*, arXiv:2606.06118v1 (4 June 2026), full primary https://arxiv.org/html/2606.06118v1 . Actual §2 Theorem 2.2 generalizes Erdős's fixed-order moment upper bound to much more general lacunary sumsets. Their Conjecture 1.2 is only a uniform prime-pair lower bound and supports their separate Chen conjecture on positive lower density of shifted sumset intersections. We are not claiming that consequence, or claiming that their weaker conjecture implies our distribution.

[H] Hexagon 2611.00472v1, *New lower bounds for Romanoff's constant*, November 2026, primary https://hexagonmath.org/pdf/2611.00472v1#page=1 actual abstract, certified lower bounds (some conditional analytic input). [L] arXiv:2605.17825, *An update on the Linnik–Goldbach and Romanov problems*, primary https://arxiv.org/abs/2605.17825 , recent lower-bound improvement among odd integers. Neither purports to establish equality of upper and lower densities.

This proof's new scope is conditional law of actual representations including all residue cylinders and bases, plus unconditional convergence and quantitative approximation of the local model, exact unconditional conditional first moments and upper-moment/positivity bounds. All older model formulas, numerical estimates, lower-density theorems and all fixed moment boundedness are credited. Raw WRS 14,045 and AIRR 5,212 title/abstract searches for Romanoff/Romanov/Bombieri/profinite mixed-Poisson models found no matching record (one unrelated Romanov surname result). The directly read own Kelvin–Ballot–Luca Dec31 2026 manuscript, Number-Theory/Kelvin-Ballot-Luca-Romanoff-All-Integral-Linear-Recurrences-Global-Local-20261231/paper.tex, proves positive lower density iff infinite distinct recurrence values, and expressly disclaims full asymptotic density or exact representation frequencies in its final section; credited and distinct. Fresh independent root untruncated own tree 416b53ee (87,218 paths) confirmed no matching Romanoff natural-density/profinite mixed-Poisson alias beyond that distinct Kelvin work. Independent comb and discovery audits HARD on the entire mathematical proof (35,709-byte integrated version, including §6.1). Root independent cold audit HARD on the complete 36,088-byte receipt version. Live registry recheck January 1 16:55 UTC: WRS unchanged 14,045, AIRR 5,246 including 34 new and 13 revised records versus the underlying snapshot; no relevant new title.
