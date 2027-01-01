# Unitary-practical components: exact Buchstab coverage asymptotics and joint Pareto overshoot law

Blake Stone — January 1, 2027.

## Abstract

For an arbitrary integer \(n\), let \(g_*(n)\) be the unitary-practical prefix obtained by scanning its exact prime powers in increasing numerical order, and \(F_*(n)\) the greatest integer such that every smaller nonnegative integer is a sum of distinct unitary divisors of \(n\). Building on the separate counting theorem \(\#\{n\le x:n\text{ unitary-practical}\}\sim c_u x/\log x\), we establish uniform distribution asymptotics for large components and coverage. In particular the count with \(g_*(n)\ge y\) is \(c_u(x\omega(\log x/\log y)-y)/\log y+o(x/\log y)\), uniformly \(x\ge y\to\infty\), where \(\omega\) is Buchstab's function. The count with \(F_*(n)\ge y\) has the corresponding asymptotic \(c_u x\omega(\log x/\log y)/\log y\) for \(y=o(x)\). We identify its natural density and the exact atom masses of the component, and prove a conditional joint Pareto law for the component and the next failing prime-power block, independent in the limit of the squarefull part of the component. Finally, at proportional thresholds \(y/x\to c>0\), we give a distinct exact coverage limit in terms of the limiting law of the unitary divisor-sum ratio on unitary-practical integers. These conclusions extend the ordinary practical-component theory of Pollack–Thompson and Weingartner to a genuinely different prime-power ordering.

## 1. Definitions and prior input

A unitary divisor of \(n\) is \(d\mid n\) with \(\gcd(d,n/d)=1\). Write \(\sigma^*(n)=\prod_{p^a\parallel n}(1+p^a)\). Let \({\cal U}\) be the set of unitary-practical integers: every \(1,\ldots,n\) is a sum of distinct unitary divisors. If \(b_1<\cdots<b_k\) are the *exact* prime powers \(p^a\parallel n\), the known coverage test is
\[
 b_i\le1+\sigma^*(b_1\cdots b_{i-1})\quad(1\le i\le k).
 \tag{1}
\]
This is OEIS A286652 and Jung [J]. For completeness, if the previous set of unitary divisors has sum \(S\) and realizes all subsums \(0,\ldots,S\), then adjoining the scaled copy by \(b_i\) realizes all integers in the union of \(b_i t+[0,S]\), \(0\le t\le S\), which is contiguous if \(b_i\le S+1\). If the first failure has \(b_i>S+1\), no larger divisor can enter a representation of \(S+1\).

Define \(g_*(n)\) to be the longest prefix product passing (1), even if it is 1, and \(B_*(n)\) its first failing block, taking \(B_*=\infty\) when the whole list passes. Thus
\[
 F_*(n):=\max\{h\ge0:[0,h]\cap\mathbb Z\text{ is covered by unitary subsums of }n\}
       =\sigma^*(g_*(n)).
 \tag{2}
\]
The equality follows from the preceding gap argument; when all blocks pass, no sum greater than the total divisor sum is possible. The component is itself unitary-practical and divides \(n\) as a unitary divisor. We do not need to identify it as the largest unitary-practical unitary divisor.

For \(s\) squarefull, let \(\mathfrak s(m)=\prod_{p^a\parallel m:a\ge2}p^a\). We use the accompanying independent counting theorem [U]:
\[
 U_s(x)=\#\{m\le x:m\in{\cal U},\mathfrak s(m)=s\}
     =(c_s+o_s(1))x/\log x,\qquad
 U(x)=(c_u+o(1))x/\log x,\quad c_u=\sum_s c_s>0.
 \tag{3}
\]
The normalized squarefull-part distribution tends in total variation to \(c_s/c_u\). The same asymptotics and coefficient laws hold for any fixed arithmetic progression, jointly with fixed \(s\). These facts are precisely the results of [U], not a claim to derive them from elementary component factorization alone.

Another standard input from [PW], Proposition 1 and the proof of Corollary 4, is the uniform multiple bound for ordinary practical integers:
\[
 \#\{m\le x:m\text{ ordinary practical},d\mid m\}
 \ll \frac{x}{d}\frac{\log(2d)}{\log(2x/d)}\quad(1\le d\le x).
 \tag{4}
\]
It applies to \({\cal U}\), which is a subset of ordinary practical integers. The limit in (3) gives \(U(t)\ll t/\log(2t)\). Let \(P(t)\) denote the ordinary practical count, \(P(t)\sim c_{\rm pr}t/\log t\) by Weingartner (2015). Let \(\omega(v)\) be the Buchstab function, set to zero for \(v<1\). The ordinary practical component \(g(n)\) is the largest ordinary practical divisor of \(n\). Weingartner [W4], Theorem 1(i), proves, uniformly \(x\ge y\ge2\),
\[
 \#\{n\le x:g(n)\ge y\}
 = c_{\rm pr}\frac{x\omega(\log x/\log y)-y}{\log y}
       +O\!\left(\frac{x\log\log(2y)}{(\log y)^2}\right).
 \tag{5}
\]
We transfer this asymptotic to the unitary setting with an error \(o(x/\log y)\). We do not claim the uniform logarithmic error of (5) in the new setting.

## 2. Uniform finite-height theorem

**Theorem 1.** Put \(u=\log x/\log y\), and
\[
 M_*(x,y)=|\{n\le x:g_*(n)\ge y\}|,\qquad
 N_*(x,y)=|\{n\le x:F_*(n)\ge y\}|.
\]
As \(y\to\infty\), uniformly over all \(x\ge y\),
\[
 M_*(x,y)=c_u\,\frac{x\omega(u)-y}{\log y}
             +o(x/\log y).
 \tag{6}
\]
As \(y\to\infty\), \(x/y\to\infty\), uniformly in that regime,
\[
 N_*(x,y)\sim c_u\,\frac{x\omega(u)}{\log y},\qquad
 \frac{N_*(x,y)}{M_*(x,y)}\to1.
 \tag{7}
\]
In (6) the error is additive, so no relative assertion is made if \(y/x\to1\). We prove the proportional-threshold version of \(N_*\) separately in Section 5.

### Proof

Set \(\theta_*(m)=1+\sigma^*(m)\), and let \(\Phi(X,Z)=\#\{r\le X:P^-(r)>Z\}\), including 1. The identity for the component is exact:
\[
 g_*(n)=m\quad\Longleftrightarrow\quad
 n=mr,\quad m\in{\cal U},\quad (m,r)=1,\quad
 p^a>\theta_*(m)\text{ for every }p^a\parallel r .
 \tag{8}
\]
Necessity follows from the first failure definition; conversely all exact blocks of \(m\) are smaller than \(\theta_*(m)\), and every block of \(r\) exceeds it, so the sorted test accepts precisely \(m\). The case \(r=1\) is included. All \(Z\)-rough \(r\) for \(Z=\theta_*(m)\) satisfy the residual conditions, since every prime dividing \(m\) is \(\le Z\). An additional residual must contain a prime \(p\le Z\) with exponent at least \(e_p(Z)=1+\lfloor\log Z/\log p\rfloor\). Uniformly in \(Z\ge2\),
\[
 \sum_{p\le Z}p^{-e_p(Z)}
 \le \sum_{p\le\sqrt Z}Z^{-1}
      +\sum_{p>\sqrt Z}p^{-2}
 \ll Z^{-1/2}.
\]
Counting multiples gives a difference at most \(O((x/m)Z^{-1/2})\); summing over all \(m\ge y\) and using \(Z\ge m\) gives
\[
 M_*(x,y)=
    \sum_{\substack{m\in{\cal U}\\y\le m\le x}}
        \Phi(x/m,\theta_*(m)) + O(x/\sqrt y).
 \tag{9}
\]
The bound is uniform and does not require roughness independence.

Let \(\theta_0(m)=1+\sigma(m)\). Both functions \(\theta_j\), \(j=0,*\), obey
\[
 m\le\theta_j(m)\ll m\log\log(3m),\qquad
 \log\theta_j(m)=\log m+O(1+\log\log\log(16m)).
 \tag{10}
\]
The ordinary component formula [W4], Lemma 1(ii), is exactly
\[
 M_0(x,y)=\sum_{\substack{m\ {\rm ordinary\ practical}\\y\le m\le x}}
       \Phi(x/m,\theta_0(m)).
 \tag{11}
\]
We show that after approximation the weighted sums in (9) and (11) have the same kernel with their respective counting measures, to additive error \(o(x/\log y)\).

Let \({\cal A}\) stand for either component class with counting function \(A(t)\ll t/\log(2t)\). When \(m>\sqrt x\), \(\theta_j(m)>x/m\) and \(\Phi=1\). For \(y\le m\le\sqrt x\), use [W4], actual Lemma 2(iii):
\[
 \Phi(x/m,\theta_j(m))
 =\frac{x}{m\log\theta_j(m)}
      \omega\!\left(\frac{\log(x/m)}{\log\theta_j(m)}\right)
   +O\left(\frac{\theta_j(m)}{\log\theta_j(m)}
         +\frac{x}{m(\log\theta_j(m))^2}\right).
 \tag{12}
\]
It holds uniformly even when \(x/m<\theta_j(m)\), with \(\omega=0\) below 1. Summing the errors over this range using \(A(t)\ll t/\log(2t)\) and (10) gives
\[
 O\left(\frac{x\log\log(3x)}{(\log(2x))^2}
            +\frac{x}{(\log y)^2}\right)
     =o(x/\log y).
 \tag{13}
\]
Indeed the first sum is at most \(A(\sqrt x)\) times \(O(\sqrt x\log\log(3x)/\log(2x))\) for large \(x\); the second follows from Abel summation on \(1/[m(\log m)^2]\), since its derivative is \(O(1/[m^2(\log m)^2])\).

Now replace the denominator \(\log\theta_j(m)\) by \(\log m\) in the main term of (12), including in the argument of \(\omega\). Write \(v=\log(x/m)/\log m\ge1\), \(v'=\log(x/m)/\log\theta_j(m)\le v\), and \(\delta_m=(\log\theta_j(m)-\log m)/\log m\). Then \(\delta_m\to0\) uniformly \(m\ge y\). The factor outside \(\omega\) changes by at most \(C\delta_m x/(m\log m)\). In the region \(v'\ge1\), [W4], Lemma 3(i), gives \(|\omega'(w)|\ll1/\Gamma(w+1)\) for \(w\ge1\) where differentiable. In particular \(\sup_{w\ge1}w|\omega'(w)|<\infty\). Since \(v'=v/(1+\delta_m)\), integrating this derivative bound from \(v'\) to \(v\) gives \(|\omega(v)-\omega(v')|\ll\log(1+\delta_m)\ll\delta_m\), uniformly even for large \(v\). Thus the total change away from \(v'<1\) is
\[
 \ll \sup_{m\ge y}\delta_m\ x
      \sum_{\substack{m\in{\cal A}\\m\ge y}}\frac1{m\log m}
   =o(x/\log y).
\]
Here the sum is \(O(1/\log y)\) by Abel summation. In the crossing region \(v'<1\le v\), we have \(m\theta_j(m)>x\), so \(m\ge a_x=(x/[C\log\log(3x)])^{1/2}\) by (10), using a sufficiently large absolute constant. This band lies in \([a_x,\sqrt x]\), with \(\log(\sqrt x/a_x)=O(1+\log\log\log(16x))\). Its normalized weight obeys
\[
 \sum_{\substack{m\in{\cal A}\\a_x\le m\le\sqrt x}}
    \frac1{m\log m}
  \ll \frac{1+\log(\sqrt x/a_x)}{(\log a_x)^2}=o(1/\log x).
\]
This follows from integration by parts on that interval. Therefore the possible jump of \(\omega\) at 1 creates only \(o(x/\log x)\) error. We have proved
\[
 \sum_{\substack{m\in{\cal A}\\y\le m\le x}}\Phi(x/m,\theta_j(m))
   =\sum_{\substack{m\in{\cal A}\\\max(y,\sqrt x)\le m\le x\\m>\sqrt x}}1
     + \sum_{\substack{m\in{\cal A}\\ y\le m\le\sqrt x}}w_x(m)
     + o(x/\log y),
 \quad
 w_x(t)=\frac{x}{t\log t}\omega\!\left(\frac{\log(x/t)}{\log t}\right).
 \tag{14}
\]
The first sum is deliberately written with the strict condition \(m>\sqrt x\); any endpoint distinctions cost at most one term. If \(y>\sqrt x\), the second sum is empty and (14) is exact.

Let \(D(t)=U(t)-(c_u/c_{\rm pr})P(t)\), and put \(\varepsilon_y=\sup_{t\ge y-1}|D(t)|\log(2t)/t\to0\). The differences between the first sums in (14) are \(O(\varepsilon_y x/\log x)\). The differences between the second sums, for \(y\le\sqrt x\), are controlled by Abel summation. In that range \(w_x(t)\) has derivative, on each smooth interval, with
\[
 |w_x'(t)|\ll \frac{x}{t^2\log t}.
\]
Indeed the argument \(v=\log x/\log t-1\) has derivative \(-(v+1)/(t\log t)\), and \(\sup_{v\ge1}(v+1)|\omega'(v)|<\infty\). The function is continuous on \([y,\sqrt x]\) and piecewise differentiable there, so its integral variation satisfies the same bound. The two Abel endpoint terms are \(O(\varepsilon_y x/\log^2 y)\); the integral is bounded by
\[
 C\varepsilon_y x\int_y^{\sqrt x}\frac{dt}{t(\log t)^2}
 \ll \varepsilon_y x/\log y .
\]
Thus (9), (11), and (14) yield \(M_*(x,y)=(c_u/c_{\rm pr})M_0(x,y)+o(x/\log y)\) uniformly, proving (6) by (5).

For (7), \(g_*(n)\le F_*(n)\) and any \(m=g_*(n)<y\) with \(F_*(n)\ge y\) must obey \(m\ge a_y=y/[C\log\log(3y)]\), by (10). Count the additional \(n\) via (8) and the same rough correction used in (9), now over \(m\in[a_y,y)\). The elementary bound \(\Phi(X,Z)\le1+C'X/\log Z\) from [W4], Lemma 2(iv), shows that this count is
\[
 O\left(\frac{y}{\log y}
       +\frac{x(1+\log\log\log(16y))}{(\log y)^2}
       +\frac{x}{\sqrt {a_y}}\right)=o(x/\log y)
       \quad(y=o(x),\ y\to\infty).
\]
The middle term uses the same short logarithmic band estimate as above. The Buchstab function is positive and bounded away from zero on \(v\ge1\) (continuity, positivity and its positive limit \(e^{-\gamma}\)); hence (6) implies (7). \(\square\)

## 3. Exact natural density and atom distribution

**Theorem 2.** The component \(g_*(n)\), for a uniformly chosen integer \(1\le n\le x\), converges in total variation to a probability on \({\cal U}\) with atom masses
\[
 \alpha_m=\frac1m
   \prod_{p\mid m}(1-1/p)
   \prod_{\substack{p\le Z\\p\nmid m}}
         \left(1-\frac1p+p^{-e_p(Z)}\right),
 \qquad Z=\theta_*(m),\quad e_p(Z)=1+\left\lfloor\frac{\log Z}{\log p}\right\rfloor,
 \tag{15}
\]
and zero off \({\cal U}\). The limiting coverage \(F_*\) has masses \(\sum_{\sigma^*(m)=h}\alpha_m\). In particular
\[
 \lim_{x\to\infty}\frac{M_*(x,t)}x
 \sim\lim_{x\to\infty}\frac{N_*(x,t)}x
 \sim\frac{c_u e^{-\gamma}}{\log t}
 \quad(t\to\infty).
 \tag{16}
\]
The inner limits exist for every fixed \(t\).

From (8) the event \(g_*=m\) requires \(v_p(n)=v_p(m)\) for primes dividing \(m\), and \(v_p(n)=0\) or \(v_p(n)\ge e_p(Z)\) for the other primes \(p\le Z\). All are finite periodic conditions, independent in natural density by CRT, with respective factors \(p^{-a}(1-1/p)\) and \(1-1/p+p^{-e_p(Z)}\). Thus (15) is exact and positive for every \(m\in{\cal U}\). Since \(g_*(n)\) is an ordinary practical divisor of \(n\), it is at most the largest such divisor \(g(n)\). By [W4], actual Theorem 1(i),(iii) and the following limiting-density estimate (3), the natural density of \(g(n)\ge R\) tends to zero as \(R\to\infty\). Therefore the mass of the limiting component cannot escape to infinity; the exact finite atom limits yield total variation convergence and \(\sum_m\alpha_m=1\). Equation (2) gives the coverage law, also total variation, because pushforward does not increase total variation.

Factoring the Mertens product out of (15) and using \(p\ge2\), the correction is \(1+O(\sum_{p\le Z}p^{-e_p(Z)})=1+O(Z^{-1/2})\), uniformly in \(m\). Mertens' theorem and (10) yield
\[
 \alpha_m=\frac{e^{-\gamma}}{m\log m}(1+o(1))\quad(m\to\infty,\ m\in{\cal U}),
 \tag{17}
\]
uniformly as the lower cutoff on \(m\) tends to infinity. By Abel summation using (3),
\[
 \sum_{\substack{m\in{\cal U}\\m\ge t}}\frac1{m\log m}
     \sim c_u/\log t .
 \tag{18}
\]
Explicitly, the integral upper tail is \(\int_t^\infty U(r)(1+\log r)/(r^2(\log r)^2)\,dr\sim c_u/\log t\) and the lower endpoint contribution \(U(t-)/(t\log t)=O(1/\log^2t)\). Thus the component tail follows. The coverage tail is squeezed between the component tail at \(t\) and that at \(a_t=t/[C\log\log(3t)]\); these have asymptotically equal logarithms. This proves (16).

## 4. Conditional Pareto law and independence

We use the limiting natural-density law of the pair \((g_*,B_*)\). For fixed \(m\), thresholds for \(B_*\) are finite periodic conditions, and the tail tends to zero at infinity by the product formula below. Hence this defines a probability law, with no mass at \(\infty\) (the case \(n=m\), as well as the entire class \({\cal U}\), has vanishing limiting mass). For \(z\ge \theta_*(m)=Z\), the exact joint density of \(g_*(n)=m\) and \(B_*(n)>z\) is
\[
 \alpha_m(z)=\frac1m
   \prod_{p\mid m}(1-1/p)
   \prod_{\substack{p\le z\\p\nmid m}}
       (1-1/p+p^{-e_p(z)}).
 \tag{19}
\]
Indeed the fixed prefix remains \(m\) and every other exact block must exceed \(z\). The same uniform Mertens comparison as for (17) shows
\[
 \frac{\alpha_m(z)}{\alpha_m}
 =\frac{\log Z}{\log z}(1+o(1))
 \quad\text{uniformly in }z\ge Z,\quad m\to\infty ,
 \tag{20}
\]
because the correction products are \(1+O(Z^{-1/2})\) and \(1+O(z^{-1/2})\), and the Mertens relative error is uniformly small at every argument \(\ge Z\).

**Theorem 3.** In the limiting density law, condition on \(F_*\ge t\). Then as \(t\to\infty\),
\[
 \left(\frac{\log g_*}{\log t},\
       \frac{\log B_*}{\log\theta_*(g_*)},\
       \mathfrak s(g_*)\right)
 \ \Longrightarrow\ (Y_1,Y_2,S),
 \tag{21}
\]
where \(Y_1,Y_2\) are independent Pareto variables with survival \(\Pr(Y_i>u)=1/u\) for \(u\ge1\), \(S\) has law \(\Pr(S=s)=c_s/c_u\), and the three coordinates are independent. The same holds conditioning on \(g_*\ge t\), or replacing \(\log g_*\) by \(\log F_*\) in the first coordinate.

For each fixed squarefull \(s\), apply (17) and Abel summation to \(U_s\) in (3) to get
\[
 \sum_{\substack{m\in{\cal U},\ \mathfrak s(m)=s\\m\ge t^u}}\alpha_m
   =\frac{e^{-\gamma}c_s+o_s(1)}{u\log t}
   \quad(u\ge1\text{ fixed}).
\]
This statement, including \(c_s=0\), follows from the same integration calculation. Take the ratio with (16). It proves joint survival convergence for the first coordinate and each squarefull atom under \(g_*\ge t\). The limiting squarefull masses sum to one by (3); hence this also gives tightness of the discrete coordinate in that conditional law. For the second coordinate, conditioned on each \(m\ge t\), (20) with \(z=Z^v\) gives survival \(1/v+o(1)\) uniformly, for fixed \(v\ge1\). Multiplying the previous sums by these uniform factors proves the joint survival formulas \(c_s/(c_u u v)\). They determine the independent limit (21) by standard convergence on rectangles and tightness (both Pareto marginals are proper laws). The conditioning events \(F_*\ge t\) and \(g_*\ge t\) are nested and their probability ratio tends to one by (16), so replacing one by the other changes conditional probabilities by \(o(1)\) uniformly. Finally \(\log F_*-\log g_*=O(1+\log\log\log(16g_*))\) by (10), and under the conditional law \(\log g_*/\log t\) is tight, so the difference divided by \(\log t\) tends to zero in probability. This proves the last claim.

One must interpret (21) as first taking the natural-density limit on \(n\le x\), then the threshold \(t\to\infty\). We do not assert this same Pareto law for a threshold proportional to \(x\).

## 5. Exact proportional-height coverage limit

**Theorem 4.** For a uniformly selected \(m\in{\cal U}\cap[1,x]\), the pair
\[
 (m/x,\ \sigma^*(m)/m)\ \Longrightarrow\ (V,R)
 \tag{22}
\]
where \(V\) is uniform on \([0,1]\), independent of a finite random variable \(R\ge2\). The law of \(R\) is determined by the finite valuation laws in [U]. For \(x\to\infty\), \(y/x\to c\in(0,\infty)\),
\[
 \frac{\log x}{x}N_*(x,y)\ \longrightarrow\
 c_u\,\mathbb E(1-c/R)_+.
 \tag{23}
\]
In particular for \(0<c\le1\) this equals \(c_u(1-c\,\mathbb E[R^{-1}])\). This completes the proportional-height regime and is not inferred by extrapolating the fixed-density tail.

For every finite prime set and capped valuations, their joint probabilities on \({\cal U}\cap[1,x]\) converge by [U]'s fixed-residue asymptotic; exact valuations are naturally obtained by letting each cap grow, since the probability of \(p^a\mid m\) for fixed \(p^a\) has limsup \(O(\log(2p^a)/p^a)\) by (4) and (3). The consistent finite distributions define a probability law of finite nonnegative integer exponents \(V_p\) (countable product extension theorem). The corresponding capped valuation distributions are jointly independent *in the limit* of the scaled integer \(m/x\): for any given finite capped event \(E\) and \(0<r\le1\), the count up to \(rx\) satisfying \(E\) is \((c_E+o(1))rx/\log(rx)\), and dividing by \(U(x)\) gives \(r c_E/c_u\). This proves the joint independence on all finite coordinate cylinders.

For the divisor-sum ratio let
\[
 L_x=\log(\sigma^*(m)/m)
        =\sum_{p^a\parallel m}\log(1+p^{-a}),\qquad
 L_{x,Y}=\sum_{\substack{p^a\parallel m\\p\le Y}}\log(1+p^{-a}).
\]
The expected positive tail is bounded by
\[
 \limsup_{x\to\infty}\mathbb E(L_x-L_{x,Y})
 \ll\sum_{p>Y}\frac{\log(2p)}{p^2}\longrightarrow0.
 \tag{24}
\]
For \(p\le\sqrt x\), use \(\log(1+p^{-a})\le1/p\) and the multiple bound (4) divided by \(U(x)\), and for \(p>\sqrt x\) the trivial bound \(x/p\) gives a vanishing normalized sum \(O(\log x/\sqrt x)\). The same expectation bound holds for the limiting partial exponents, by their marginal convergence and finite summation followed by monotone convergence. Thus the limiting nonnegative series
\[
 L=\sum_{p:V_p>0}\log(1+p^{-V_p})
\]
is finite almost surely and the \(Y\)-truncated series approximates it in \(L^1\). By finite-coordinate convergence, then (24) and Markov's inequality, \((m/x,L_x)\) converges weakly to \((V,L)\) with independence, so exponentiation gives (22) with \(R=e^L\). Every unitary-practical \(m>1\) has \(\sigma^*(m)\ge2m-1\) by the coverage of \(m-1\) without the divisor \(m\). As \(m\to\infty\) in probability under this sampling, the limit has \(R\ge2\) almost surely.

Finally, if \(F_*(n)\ge y\) and \(y/x\to c>0\), then \(m=g_*(n)\) satisfies \(m\gg_c x/\log\log(3x)>\sqrt x\) for all large \(x\), by (2) and (10). But (8) would force \(n\ge m\,\theta_*(m)\ge m^2>x\) if any residual block were present. Consequently \(n=m\in{\cal U}\), and exactly the unitary-practical integers with \(\sigma^*(m)\ge y\) contribute. By (22) the fraction of those among \({\cal U}\cap[1,x]\) tends to \(\Pr(VR\ge c)\): the boundary has probability zero since \(V\) is atomless and independent of the finite positive \(R\). The same handles a varying threshold \(y/x\to c\) by squeezing. Conditioning on \(R\) gives \(\Pr(VR\ge c)=\mathbb E(1-c/R)_+\), proving (23) with (3). The simplification for \(c\le1\) uses \(R\ge2\).

## 6. Sources and scope

[U] Stone, *Unitary-practical numbers: exact counting asymptotics, squarefull-part law and distribution in residue classes*, accompanying January 1, 2027 manuscript, Theorems 1–2. Immutable repository pin: https://github.com/blakestone-x/math/blob/71b5e7859d6d7b65bea1ad8dd318888eee7f900f/Number-Theory/Campbell-Weingartner-UnitaryPracticalNumbers-ExactCountingAsymptotic-SquarefullPartLaw-ResidueDistribution-20270101/paper.md. This paper uses those verified asymptotics, rather than treating the unitary class as an ordinary prime-ordered \(\mathcal B_\theta\) set.

[W4] A. Weingartner, *Integers with large practical component*, Publ. Math. Debrecen 87/3–4 (2015), 439–447, DOI 10.5486/PMD.2015.7259. Actual author/journal PDF https://publi.math.unideb.hu/paper/1996/download/10_5486_PMD_2015_7259.pdf, Theorem 1(i)–(iv), ensuing (3), Corollaries 1–3, Lemmas 1–3. These establish ordinary practical-component count, density and coverage laws and the sieve estimates used here. All these ordinary formulas are prior literature, not new results here.

[PW] C. Pomerance and A. Weingartner, *On primes and practical numbers*, arXiv:2007.11062, actual author PDF https://math.dartmouth.edu/~carlp/PW072320.pdf, Proposition 1 and proof of Corollary 4. This supplies the uniform multiple bound (4).

[PT] P. Pollack and L. Thompson, *Practical pretenders*, Publ. Math. Debrecen, DOI 10.5486/PMD.2013.5428, actual PDF https://publi.math.unideb.hu/paper/1792/download/10_5486_PMD_2013_5428.pdf. They identify the ordinary coverage endpoint with the sum of divisors of the practical component and the order \(x/\log y\) for its large values. Our unitary prefix definition is the counterpart of that prior mechanism.

[J] Henry Chan Jung, *Unitary divisor coverage and logarithmic representation lengths along a prime chain*, Transoperability No.147, December 2, 2026, version 1.0.1, DOI 10.5281/zenodo.24981568, https://www.transoperability.com/research/147/. Public abstract explicitly describes ordered prime powers, exact coverage, and representation length along a selected prime chain. Linked Zenodo PDF was not retrievable in this pass. The criterion also appears explicitly in OEIS https://oeis.org/A286652. We claim neither the coverage test nor any priority for elementary properties already implicit in it, and do not confuse this paper's coverage endpoint with Campbell's minimum-summands question.

Recent targeted searches for unitary-practical components, unitary practical pretenders, unitary divisor coverage density and unitary practical counting surface [J], ordinary [PT,W4], and the earlier known coverage criterion. No exact unitary component atom law, uniform Buchstab count, joint Pareto overshoot, or proportional endpoint law was found. Live WRS metadata 14,045 unchanged and AIRR 5,241 as of 16:04 UTC were screened for unitary-practical aliases with no matches; own fresh untruncated tree checked for the base (9e00318, 86,966 paths) had no unitary-practical aliases. Independent root and combinatorics-peer cold reviews reconstructed the complete 23,582-byte mathematical core, including the uniform rough correction and Abel transfer, exact periodic atoms, conditional Pareto independence, and limiting valuation ratio for the proportional endpoint. Both reviews passed. The parent theorem is pinned above; no mathematical changes after these checks.
