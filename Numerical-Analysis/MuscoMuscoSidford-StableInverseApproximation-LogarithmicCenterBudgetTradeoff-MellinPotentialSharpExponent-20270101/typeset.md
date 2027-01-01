# Stable inverse approximation: matching logarithmic center-budget threshold for the half-power up to logarithms

Blake Stone — 1 January 2027

## Abstract

Musco, Musco and Sidford established fixed-positive-power polynomial degree lower bounds for stable approximation of the inverse function on a union of narrow spectral intervals, and proposed raising the exponent to one half. The exact formulation IE-56 with a fixed \(O(\log^2\kappa)\) budget is disproved in our companion paper. We establish the complementary constructive lower-bound tradeoff: for fixed \(b>1\), writing \(L=\log\kappa\), there are \(D_b,C_b,c_b>0\) such that for every integer \(M\) between \(C_b L^2\) and \(L^3\) one can choose \(M\) spectra with condition parameter at most \(\kappa\), whose radius-\(\kappa^{-b}\) intervals require degree at least
\[
 c_b\frac{\sqrt\kappa}{L}\exp\!\left(-D_b\frac{L^3}{M}\right)
\]
to approximate \(1/x\) to the specified absolute error. In particular, a large enough fixed multiple of \(\log^2\kappa\) achieves every fixed exponent strictly below \(1/2\), \(O(\log^3\kappa/\log\log\kappa)\) centers suffice for \(\sqrt\kappa\) up to logarithms, and \(O(\log^3\kappa)\) centers give a lower bound of order \(\sqrt\kappa/\log\kappa\). The proof refines the original potential method by using exact geometric-cell masses and a Mellin integral whose strictly positive margin is balanced against the single-cell logarithmic self-loss. We also strengthen our Brownian logarithmic-shell obstruction to the matching necessary budget: summing disjoint good axis-contact windows gives a uniform upper degree of order $\sqrt\kappa(M+1)L\exp[-d_bL^3/(M+L^2)]$. In consequence the precise order of the center budget required for any half-power lower bound up to a fixed logarithmic loss is $\Theta(L^3/\log L)$. We credit the original potential-function and continuous half-power antecedents; the contributions are the two discrete budget tradeoffs and their matching threshold order.

## 1. Precise problem and main result

Let \(\kappa>1\), \(a=\kappa^{-1}\), \(L=\log\kappa\), and \(\eta=\kappa^{-b}\) with a fixed real \(b>1\). Given centers \(\lambda_i\in[a,1]\), define
\[
 E=\bigcup_{i=1}^M[\lambda_i-\eta,\lambda_i+\eta].
 \qquad \text{(1)}
\]
The stable inverse approximation problem asks how large a degree is forced by requiring a real polynomial \(p\) to satisfy
\[
 \max_{x\in E}|p(x)-1/x|<1/6.
 \qquad \text{(2)}
\]

Musco–Musco–Sidford [1, actual arXiv:1708.07788v2, Theorem 3, Lemma 12, and §7] proved that for some fixed exponent \(c\ge1/5\) and \(M=O(\log\kappa\log(1/\eta))\) carefully selected spectral centers, the degree is \(\Omega(\kappa^c)\). In the discussion after Corollary 4 and Appendix D, the authors propose that a nearly half-power lower bound might follow from a refined potential argument. Their continuous-domain Theorem 28 proves the half-power up to a logarithm by such a potential argument on \([a,1]\). Their discrete proof and continuous density idea are genuine antecedents of ours, not new results here.

The current numerical-linear-algebra problem inventory [2], entry IE-56 (checked 30 December 2026), makes the proposed strengthening precise with \(\eta=\kappa^{-4}\), \(M=O(\log^2\kappa)\), and a lower bound of order \(\sqrt\kappa\) up to arbitrary fixed powers of the logarithm. Our separate earlier paper [3] proves that this formulation is false: for each fixed center-budget constant \(C\) and \(b>1\), every union with \(M\le C L^2\) admits a polynomial satisfying (2) of degree \(O_{C,b}(\kappa^{1/2-\delta_{C,b}}L^3)\) for some fixed \(\delta_{C,b}>0\). Here we ask the constructive complementary question: how does increasing the logarithmic budget recover the half-power exponent?

**Theorem 1 (quantitative center-budget lower bound).** For every fixed \(b>1\), there are constants \(C_b,D_b,c_b>0\) and \(\kappa_0(b)\) such that for every \(\kappa\ge\kappa_0\) and every integer \(M\) satisfying
\[
 C_b L^2\le M\le \lfloor L^3\rfloor ,
 \qquad \text{(3)}
\]
there exist exactly \(M\) distinct centers in \([a,1]\) whose intervals (1) are disjoint and contained in \([a,1]\), for which every real polynomial satisfying (2) has degree at least
\[
 c_b\,\frac{\sqrt\kappa}{L}\exp\!\left(-D_b\frac{L^3}{M}\right).
 \qquad \text{(4)}
\]
The constants are uniform over all \(\kappa,M\) in this range. We need no integrality or dyadic hypothesis for the condition parameter or interval centers.

**Corollary 2.** For each fixed \(b>1\):
1. Given any fixed \(0<c<1/2\), there is a fixed \(C=C(b,c)\) such that at most \(C L^2\) centers force degree \(\Omega_{b,c}(\kappa^c)\).
2. A budget \(M=\lceil L^3/\log L\rceil\) suffices (for all sufficiently large \(\kappa\)) to force a lower bound \(\Omega_b(\sqrt\kappa/L^{1+D_b})\), i.e. the half-power up to logarithms.
3. A budget \(M=\lfloor L^3\rfloor\) suffices to force a lower bound \(\Omega_b(\sqrt\kappa/L)\), the same order as the original continuous potential proof of [1, Theorem 28].

The usual Chebyshev residual construction on the full interval \([a,1]\) also gives a uniform degree \(O(\sqrt\kappa L)\) for absolute error \(1/6\) on any subset, so the latter two statements attain the full interval's degree scale up to logarithms. We make no claim that the log loss for absolute error is optimal.

The complementary upper result, Theorem 5 and Corollary 6 below, proves that the budget order $\Theta(L^3/\log L)$ is also necessary for a half-power lower bound with fixed logarithmic loss. In particular this paper is not a positive solution of the false literal IE-56 formulation, nor a proof about actual finite-precision CG iteration counts (the separate IE-55 question).

## 2. The continuous Mellin margin

For \(0<c<1\) put
\[
 I(c)=\int_0^\infty y^{-1-c}\log|1-y|\,dy .
\]
The integral is absolutely convergent: the integrand behaves in absolute value as \(O(y^{-c})\) at zero, has an integrable logarithmic singularity at one, and is \(O(y^{-1-c}\log y)\) at infinity.

We need only the following quantitative form of the continuous Mellin cancellation.

**Lemma 3.** If \(1/4\le c<1/2\), then
\[
 I(c)\ge16(1/2-c).
 \qquad \text{(5)}
\]

*Proof.* Integrate by parts separately on \((0,1-\epsilon)\) and \((1+\epsilon,\infty)\), using the antiderivative \(-y^{-c}/c\) of the weight. The end terms at zero and infinity vanish. The two internal boundary terms have difference \(O_c(\epsilon|\log\epsilon|)\), so vanish as \(\epsilon\downarrow0\). Since the derivative of the logarithm is \(1/(y-1)\), this yields
\[
 I(c)=\frac1c\operatorname{PV}\int_0^\infty
                   \frac{y^{-c}}{y-1}\,dy
      =\frac1c\int_0^1
                   \frac{y^{c-1}-y^{-c}}{1-y}\,dy .
 \qquad \text{(6)}
\]
For the last equality substitute \(y\mapsto1/y\) in the part above one; the transformed excluded endpoint is \(1/(1+\epsilon)\), while the lower part ended at \(1-\epsilon\). Their difference is \(O(\epsilon^2)\) at distance \(O(\epsilon)\) from one, so the discrepancy of these two truncated singular integrals is \(O_c(\epsilon)\) and goes to zero. The difference integrand in (6) has an integrable limit at one.

Writing \(\delta=1/2-c>0\), the numerator in the last integral is
\[
 y^{-1/2}\bigl(y^{-\delta}-y^\delta\bigr)
    =2y^{-1/2}\sinh(\delta\log(1/y))
    \ge 2\delta y^{-1/2}\log(1/y) .
\]
Since \(1/(1-y)\ge1\) on \((0,1)\) and
\(\int_0^1y^{-1/2}\log(1/y)\,dy=4\), we have \(I(c)\ge8\delta/c\ge16\delta\), proving (5). \(\square\)

The corresponding continuous potential on \([a,1]\) satisfies, uniformly for every \(r\in[a,1]\),
\[
 \begin{split}
 \int_a^1 x^{-1-c}\log|1-x/r|\,dx
 &\ge r^{-c} I(c)-B L\\
 &\ge16\delta r^{-c}-B L, \qquad c\in[1/4,1/2),\quad L\ge1 ,
 \qquad \text{(7)}
 \end{split}
\]
for an absolute constant \(B\). Indeed the full integral over \(x\in(0,\infty)\) equals \(r^{-c}I(c)\) by scaling. The omitted part \(0<x<a\le r\) is nonpositive. The omitted upper tail is bounded above by
\[
 \int_1^\infty x^{-1-c}\log(1+x/r)\,dx
 \le\int_1^\infty x^{-1-c}(\log x+L+\log2)\,dx
 =c^{-2}+c^{-1}(L+\log2)\le B L .
\]
This establishes (7). At \(c=1/2\), the Mellin integral is zero by (6); the positive margin \(\delta r^{-c}\) for \(c<1/2\) will be used to absorb the discretization loss.

## 3. Geometric centers and a uniform discrete potential estimate

Let \(M\) be an integer satisfying (3), where \(C_b\) is to be chosen below. Define
\[
 h=L/M,\qquad
 s_j=-L+(j-\tfrac12)h,\qquad \lambda_j=e^{s_j},
 \quad j=1,\ldots,M .
 \qquad \text{(8)}
\]
The log-cells \(J_j=[s_j-h/2,s_j+h/2]\) partition \([-L,0]\) up to endpoints. The smallest center is \(ae^{h/2}\), the largest \(e^{-h/2}\). In our range \(L^{-2}\le h\le1/(C_b L)\), hence for large \(L\), \(h\le1/8\) and
\[
 \eta/a=\kappa^{-(b-1)}\ll_b h,\qquad
 \sup_{x\in[\lambda_j-\eta,\lambda_j+\eta]}
                          |\log x-s_j|\le h/4
 \qquad \text{(9)}
\]
uniformly in all \(j,M\). For example the closest lower endpoint is at distance at least \(a h/2\) from \(a\) before subtracting \(\eta\); the upper endpoint similarly has distance at least \(h/4\) from one for \(h\le1\). Successive centers differ by at least \(a(e^h-1)\ge a h\). Thus for sufficiently large \(\kappa\) the intervals of (1) are disjoint and contained in \([a,1]\), as claimed.

For each \(c\in[1/4,1/2)\), put exact masses
\[
 w_j=\int_{J_j}e^{-cs}\,ds,\qquad
 W=\sum_{j=1}^M w_j
      =\int_{-L}^0 e^{-cs}\,ds
      =(\kappa^c-1)/c .
 \qquad \text{(10)}
\]
Let \(\nu\) be the finite positive measure of mass \(W\) obtained by placing mass \(w_j\) uniformly on the interval \([\lambda_j-\eta,\lambda_j+\eta]\). Explicitly its \(j\)-th component is \(w_j(2\eta)^{-1}1_{[\lambda_j-\eta,\lambda_j+\eta]}(x)\,dx\). The continuous comparison measure on \([a,1]\) is \(x^{-1-c}\,dx\); its log-cell masses are precisely the same \(w_j\).

We now prove the crucial estimate with an error uniform both in the root location and in the budget.

**Lemma 4 (uniform discretization).** For \(b>1\) there is \(A_b<\infty\) such that, uniformly for \(r\in[a,1]\), \(c\in[1/4,1/2)\), and all large \(\kappa\) in our budget range,
\[
 \int_E\log|1-x/r|\,\nu(dx)
 \ge \int_a^1 x^{-1-c}\log|1-x/r|\,dx
                      - A_b h L\,r^{-c}.
 \qquad \text{(11)}
\]

*Proof.* Put \(t=\log r\in[-L,0]\), and write \(K(v)=\log|1-e^v|\). Under log coordinates the continuous potential is
\(\sum_j\int_{J_j} e^{-cs}K(s-t)\,ds\). The discrete component of mass \(w_j\) is
\[
 w_j A_j(r),\qquad
 A_j(r)=\frac1{2\eta}\int_{\lambda_j-\eta}^{\lambda_j+\eta}
                       \log|1-x/r|\,dx .
\]
The integrals are finite even if the root lies in an interval.

First treat the nearby cells with \(|s_j-t|\le2h\). At most five such cells occur because their centers have separation \(h\). Each has \(w_j\le B_1 h r^{-c}\), since \(|s-t|\le(5/2)h\) on its log-cell and \(c\le1/2\), with numerical \(B_1\). Its continuous contribution is nonpositive: for \(|s-t|\le(5/2)h\le5/16\), one has \(|1-e^{s-t}|<1\). For the discrete contribution we use the simple universal interval estimate
\[
 \frac1{2\eta}\int_{\lambda-\eta}^{\lambda+\eta}\log|x-r|\,dx
       \ge \log\eta-1 .
 \qquad \text{(12)}
\]
The minimum occurs at \(r=\lambda\). To verify it, shift the integration to \([-\eta,\eta]\) and write \(u=r-\lambda\). The integral is an even continuous function of \(u\); for \(u>0\) away from the two endpoints its derivative is \(\log((u+\eta)/|u-\eta|)\ge0\). Its value at zero divided by \(2\eta\) is \(\log\eta-1\). This proves (12), including at endpoints by continuity. Since \(r\le1\),
\[
 A_j(r)\ge \log\eta-1-\log r \ge -b L-1.
\]
Thus the cumulative nearby-cell loss relative to the continuous potential is at most \(5B_1(bL+1)h r^{-c}\).

For a far cell \(|s_j-t|>2h\), all arguments between \(s-t\) for \(s\in J_j\) and \(\log x-t\) for \(x\) in its corresponding interval have the same strict sign. By (9), their differences from \(s_j-t\) are at most \(h/2\). The derivative
\[
 K'(v)=\frac{e^v}{e^v-1}
\]
for \(v\ne0\) obeys the numerical bounds
\[
 |K'(v)|\le B_2
 \begin{cases}
 |v|^{-1},&0<|v|\le2,\\
 1,&v>1,\\
 e^v,&v<-1,
 \end{cases}
 \qquad \text{(13)}
\]
with any overlap interpreted as taking either of the valid upper bounds after enlarging \(B_2\). In effect each inequality holds on its indicated domain. For any \(s\in J_j\), every intermediate argument \(v\) in the mean-value comparison differs from \(s-t\) by at most \(h\), and both have absolute value comparable within a fixed factor, since \(|s_j-t|>2h\). In the far positive or negative tail their exponential factors are also comparable. Define the explicit envelope
\[
 H(v)=
 \begin{cases}
 1/|v|+1,&0<|v|\le2,\\
 1,&v>2,\\
 e^v,&v<-2.
 \end{cases}
\]
There is a numerical \(B_3\) so that the mean-value difference between \(K(\log x-t)\) and \(K(s-t)\) is at most \(B_3 h H(s-t)\) for every such far cell and every \(x,s\) in those intervals and cells, respectively. The constants cover the harmless transition between the domains in (13). Integrate first over the probability-uniform \(x\) and then with the mass density \(e^{-cs}\) over \(J_j\). This gives
\[
 \left|w_j A_j(r)-\int_{J_j} e^{-cs} K(s-t)\,ds\right|
 \le B_3 h\int_{J_j}e^{-cs}H(s-t)\,ds.
 \qquad \text{(14)}
\]
The far cells are contained in \(\{|s-t|\ge h\}\) because each cell has half-length \(h/2\). Their total error is consequently at most
\[
 B_3 h r^{-c}
           \int_{\{|v|\ge h\}} e^{-cv} H(v)\,dv
 \le B_4 h r^{-c}(1+\log(1/h)).
 \qquad \text{(15)}
\]
The last integral estimate is uniform in \(c\in[1/4,1/2)\): near zero the bounded exponential factor gives the logarithm from \(1/|v|\); for \(v>2\) the integral is controlled by \(e^{-v/4}\), and for \(v<-2\) by \(e^{v/2}\). In our budget range \(h\ge L^{-2}\), hence \(\log(1/h)\le2\log L\le2L\) for \(L\ge1\). Combining the nearby-cell loss and (15) proves (11) with \(A_b\) depending only on \(b\). All constants in this proof are independent of the unknown root \(r\), of \(M\), and of \(c\) in the specified range. \(\square\)

The significant feature is that the loss in the few potentially singular cells is \(O_b(hL r^{-c})\), *not* multiplied by the whole number of cells. Exact log-cell masses guarantee cancellation of the zeroth-order approximation error elsewhere. The use of intervals of actual width \(2\eta\) rather than point masses is essential to (12).

## 4. Choice of exponent and polynomial lower bound

Take \(D_b\ge\max(1,A_b/16+1)\). Choose \(C_b\ge \max(8D_b,1)\) in (3) and define
\[
 \delta=D_b h L = D_b L^2/M,\qquad
 c=\tfrac12-\delta .
 \qquad \text{(16)}
\]
Then \(0<\delta\le1/8\), so \(c\in[1/4,1/2)\) and all preceding uniform estimates apply. Equations (7) and (11) give, for every \(r\in[a,1]\),
\[
 \int_E\log|1-x/r|\,\nu(dx)
 \ge (16\delta-A_b hL)r^{-c}-B L
 \ge -B L .
 \qquad \text{(17)}
\]
In this calculation the strictly positive term from the Mellin margin absorbs exactly the possible logarithmic singularity loss of the discrete interval near the root. In particular no uncontrolled first-order discretization error is multiplied by the degree.

Since \(c\ge1/4\), for large \(\kappa\) its mass (10) satisfies
\[
 W\ge \kappa^c/2
       =\tfrac12\sqrt\kappa
          \exp(-D_b L^3/M).
 \qquad \text{(18)}
\]
For example \(\kappa^c-1\ge\kappa^c/2\) once \(\kappa^{1/4}\ge2\), and \(1/c\ge1\). Hence the probability measure \(\nu/W\) gives each positive real root in the spectral span a log-potential of at least
\[
 -\frac{B L}{W}.
 \qquad \text{(19)}
\]

For completeness we justify that positive real roots in \([a,1]\) are enough to consider. This is the classical root reduction already used by [1, Claim 13] and we do not claim it as new. Suppose \(q\) is a real polynomial with \(q(0)=1\). Factor it over \(\mathbb C\) normalized at zero. A real negative root contributes \((1-x/r)\ge1\) for positive \(x\), and may be removed without increasing the magnitude there. A complex conjugate pair of roots with inverse roots \(u\pm iv\) contributes
\[
 (1-ux)^2+v^2x^2\ge (1-ux)^2.
\]
Replacing by the squared real factor (or by one if \(u=0\)) preserves the constant term and cannot increase the magnitude at any real \(x\), while the degree does not increase. If the resulting real root is negative, remove it as above. A positive real root \(r<a\) can be moved to \(a\), since for \(x\ge a\), \(0\le x/a-1\le x/r-1\). A positive real root \(r>1\) can be moved to one, since for \(x\le1\), \(0\le1-x\le1-x/r\). Thus \(q\) can be replaced by a real polynomial \(\widetilde q\) of no larger degree, with \(\widetilde q(0)=1\), all roots in \([a,1]\), and \(|\widetilde q(x)|\le|q(x)|\) on all of \([a,1]\). Degree zero is harmless in this assertion.

Suppose now a polynomial \(q(0)=1\) satisfies \(\max_{x\in E}|q(x)|\le1/3\). The replacement does too; write it as
\(\widetilde q(x)=\prod_{\ell=1}^{d}(1-x/r_\ell)\), where \(r_\ell\in[a,1]\), repeated according to multiplicity, and \(d\le\deg q\). Its log magnitude is integrable against \(\nu\) (each isolated logarithmic singularity is integrable on these positive-length intervals). Therefore (17) and linearity yield
\[
 -\log3
 \ \ge\frac1W\int_E\log|\widetilde q(x)|\,\nu(dx)
 \ =\frac1W\sum_{\ell=1}^{d}
             \int_E\log|1-x/r_\ell|\,\nu(dx)
 \ \ge -d\, B L/W .
\]
It follows that any such normalized polynomial must have
\[
 \deg q\ge d\ge \frac{\log3}{B}\frac W L
        \ge \frac{\log3}{2B}
             \frac{\sqrt\kappa}{L}\exp(-D_b L^3/M).
 \qquad \text{(20)}
\]

If \(p\) satisfies (2), put \(q(x)=1-xp(x)\). It is real, \(q(0)=1\), and \(E\subset[a,1]\) implies \(\max_E|q|<1/6<1/3\). Its degree is at most \(\deg p+1\). Thus (20) applies. The right side of (20) tends uniformly to infinity in the budget range: by (16)–(18) it is bounded below by a numerical positive multiple of \(\kappa^{3/8}/L\). The loss of one in the degree is absorbed by decreasing the constant \(c_b\) and increasing the common \(\kappa_0(b)\). This proves (4).

The lower-bound construction is fully explicit in the center coordinates (8), independent of the polynomial. The weights \(\nu\), which are only auxiliary to proving the lower bound, do not change the selected spectral intervals or the approximation norm. The estimate holds uniformly over *every* polynomial in the source criterion.

## 5. Consequences of the budget formula

First fix \(c_0\in(0,1/2)\). Choose a fixed constant \(C\ge C_b\) so large that \(D_b/C<\tfrac12(1/2-c_0)\). For sufficiently large \(\kappa\), \(M=\lceil C L^2\rceil\) is in (3). Equation (4) gives a lower bound at least a constant times
\[
 \kappa^{\,1/2-D_b/C}/L .
\]
Since \(1/2-D_b/C>c_0\), this is \(\Omega_{b,c_0}(\kappa^{c_0})\). This proves the first assertion of Corollary 2. Thus the fixed-budget exponent can approach one half arbitrarily closely as its constant is made large, while the earlier upper theorem [3] shows that no such *fixed* constant yields exactly the half-power up to logarithms. These two statements are consistent and distinguish the quantifiers.

Next choose \(M=\lceil L^3/\log L\rceil\). It lies in (3) for all sufficiently large \(\kappa\): \(L/\log L\to\infty\), and \(L^3/\log L<L^3-1\) eventually. Then
\[
 \exp(-D_b L^3/M)\ge e^{-D_b\log L}=L^{-D_b}.
\]
This gives the second assertion of Corollary 2. Finally with \(M=\lfloor L^3\rfloor\), the exponential factor in (4) is at least \(e^{-2D_b}\) for large \(L\), proving its third assertion.

As a standard point of comparison, set \(q_d(x)=T_d((2x-1-a)/(1-a))/T_d(-(1+a)/(1-a))\), where \(T_d\) is the ordinary Chebyshev polynomial. It has \(q_d(0)=1\), and its norm on \([a,1]\) is at most \(2\exp(-d\operatorname{arcosh}((1+a)/(1-a)))\). The inverse hyperbolic cosine here is \(\log((1+\sqrt a)/(1-\sqrt a))\ge2\sqrt a\). Choosing \(d=O(\sqrt\kappa L)\) makes the residual \(<a/6\); \((1-q_d)/x\) is then a polynomial meeting (2) on the whole interval. We include this familiar calculation only to compare powers; it is not a new Chebyshev result.

The preceding lower bound proves sufficiency of a larger budget. We now establish the matching necessary order, extending the Brownian mechanism of [3] uniformly to growing budgets.

## 6. The matching necessary budget: quantitative logarithmic-shell gain

We now strengthen the fixed-budget obstruction of [3] quantitatively, using **all** sufficiently lightly occupied contact windows in each good shell rather than just one. Its elementary Brownian and potential-theory setup is recalled so that the dependence on \(M\) is explicit and uniform. The sharp \(\log^3\kappa/\log\log\kappa\) budget order follows by combining the resulting upper bound with Corollary 2.

**Theorem 5 (uniform complementary upper bound).** Fix \(b>1\). There exist constants \(A_b',d_b>0\) such that for all sufficiently large \(\kappa\) and every choice of \(1\le M\le L^3\) centers in \([a,1]\), with \(\eta=\kappa^{-b}\), the corresponding union (1) admits a real polynomial satisfying (2) of degree at most
\[
 A_b'\sqrt\kappa\,(M+1)L
         \exp\!\left(-d_b\frac{L^3}{M+L^2}\right).
 \qquad \text{(21)}
\]
No inter-center separation is required. All constants in this upper bound depend only on \(b\), not on \(M\), including when \(M\) varies with \(\kappa\).

**Corollary 6 (exact order of the center budget for the half-power up to logs).** Fix \(b>1\).
- There exist families with \(M=O_b(L^3/\log L)\) centers whose inverse-approximation degree is bounded below by \(\sqrt\kappa\) divided by a fixed power of \(L\).
- Conversely, for any fixed \(D\ge0\) and \(u>0\), if along arbitrarily large \(\kappa\) a family of centers forces every polynomial satisfying (2) to have degree at least \(u\sqrt\kappa/L^D\), then along those \(\kappa\), necessarily \(M\ge c_{b,D,u}L^3/\log L\), for some positive constant.

In particular the required center-budget order for such a half-power lower bound, with a fixed logarithmic loss, is exactly
\[
 \boxed{\Theta(L^3/\log L)
     =\Theta\!\left(\frac{\log^3\kappa}{\log\log\kappa}\right).}
 \qquad \text{(22)}
\]
The hidden lower constant may depend on the fixed logarithmic-loss exponent. If one asks instead for a specific sharper log loss, we do not determine the optimal constant or the exact smallest integer budget. The fixed \(O(L^2)\) case remains negative exactly as proved in [3].

### 6.1. Uniform local cylinder estimate

Write \(g_E\) for the Green function of the complement of (1) with pole at infinity. We show
\[
 g_E(0)\ge c_b'\kappa^{-1/2}
                \exp\!\left(d_b\frac{L^3}{M+L^2}\right)
 \qquad \text{(23)}
\]
with fixed \(c_b',d_b>0\). Throughout this proof reduce \(d_b\), if needed, to at most \(1/4\). All estimates below are for large \(L\), uniformly over \(M\le L^3\).

Use the logarithmic cylinder \((s,\theta)\in\mathbb R\times(\mathbb R/2\pi\mathbb Z)\) with \(z=e^{s+i\theta}\). By conformal invariance, planar Brownian first-hitting probabilities on annuli correspond to the cylinder Brownian hitting probabilities, up to time change, exactly as established in [3, §2.1]. The absorbing set is \({\cal A}=\{(s,0):e^s\in E\}\). Each logarithmic obstacle is within \(\ell=2\exp(-(b-1)L)\) of its log center \(\sigma_i=\log\lambda_i\) along the axis, by the logarithm's mean-value estimate. Even with overlapping intervals we count these centers with multiplicity as an upper bound for the number of obstacles.

Put \(h(\theta)=\sin(\theta/2)\) on \([0,2\pi]\), periodically continued, and \(\rho=e^{-1/2}\). The angular killed heat semigroup on the open strip \((0,2\pi)\) satisfies
\(\mathbb E_\theta[h(\Theta_t);\zeta>t]=e^{-t/8}h(\theta)\), where \(\zeta\) is first exit. For longitudinal Brownian motion independently first hitting a level distance \(d>0\) to the right, its Laplace transform at \(1/8\) is \(e^{-d/2}\). Thus the exact full-slit weighted survival to the next level is \(e^{-d/2}h(\theta)\), as in [3, Eq. (9)]. In particular all unit longitudinal shells have transfer at least \(\rho h\) for the actual absorbing set, including when the Brownian trajectory backtracks. We will establish the uniform pointwise stronger bound
\[
 K_sh\ \ge\left(\rho+\frac{\epsilon_b}{1+H}\right)h
 \quad\text{for every shell }[s,s+1]
       \text{ containing at most }H L\text{ centers},
 \qquad \text{(24)}
\]
where \(K_s\) is the actual killed first-hitting transition to longitudinal level \(s+1\), \(H=1+4M/L^2\), and \(\epsilon_b>0\) is fixed while \(H\) may vary. If the initial angular position is zero the right side vanishes and the inequality is immediate. We may assume \(0<\theta<2\pi\).

Choose
\[
 J=\max\left(2,\left\lceil\frac{2000H}{b-1}\right\rceil\right),
 \qquad R=\frac1{10J}.
 \qquad \text{(25)}
\]
The candidate centers \(c_j=s+1/4+(j-1/2)/(2J)\) have disjoint enlarged real intervals \([c_j-2R,c_j+2R]\) strictly inside \((s+1/4,s+3/4)\): the separation is \(1/(2J)>4R\) and the outer margins are \(1/(4J)>2R\). As the shell contains at most \(H L\) centers and these enlarged intervals are disjoint, at least \(J/2\) of them contain at most \(2HL/J\) centers each, by summing the counts (strictly more than \(J/2\) above that threshold would exceed \(HL\)). Retain all such candidate disks, not just one. The choice (25) gives \(J\le C_b'(1+H)\le C_b''(1+L)\) for \(M\le L^3\). Therefore \(R\ge c_b''/(1+L)\), and uniformly in all these budgets, for large \(L\),
\[
 \ell<R,\qquad \log(3R/\ell)\ge \tfrac12(b-1)L.
 \qquad \text{(26)}
\]
This follows since \(\log(3R/\ell)=(b-1)L+\log(3R/2)\) and \(\log R\ge-\log(1+L)-O_b(1)\). These estimates are the reason one may now allow a varying shell-density bound \(H\).

For each retained center \(c_j\), use its local flat disk of radius \(R\) centered at \((c_j,0)\), its axis-start interval \(I_j=[c_j-R/4,c_j+R/4]\), and its upper exit arc \({\cal U}_j=(c_j,0)+R\{(\cos\varphi,\sin\varphi):\pi/4\le\varphi\le3\pi/4\}\). The original elementary hitting estimates of [3, §2.2] remain uniform at this possibly shrinking radius; we check their constants explicitly. The unrestricted disk exit probability through \({\cal U}_j\), from every \(x\in I_j\), is at least \(1/8\) by the scale-free disk Poisson kernel. The only actual obstacles meeting the disk have center in its enlarged interval, by \(\ell<R\). Each is contained in the disk of radius \(\ell\) about its own real-axis center \(\sigma_i\). Before leaving the disk at \(c_j\), the probability of hitting that small obstacle is at most its hitting probability before leaving the disk of radius \(3R\) about \(\sigma_i\). For a start at distance \(d>\ell\), this is \(\log(3R/d)/\log(3R/\ell)\), by the annulus formula; for \(d\le\ell\) it is at most one, also bounded by that ratio. Averaging this bound over \(I_j\), of length \(R/2\), gives at most
\[
 \frac{2}{R\log(3R/\ell)}
    \int_{-3R}^{3R}\log(3R/|v|)\,dv
 =\frac{12}{\log(3R/\ell)}
 \le\frac{24}{(b-1)L}
 \qquad \text{(27)}
\]
per obstacle, by (26). This includes starts on the obstacle, where the probability is one. The union bound over the at most \(2HL/J\) obstacle centers in this disk's enlarged interval gives an averaged hit probability at most
\[
 \frac{48H}{J(b-1)}\le48/2000<1/16.
\]
If \(v_j(x)\) is its probability from \((x,0)\) to exit through the upper arc without hitting an actual obstacle, then
\[
 \int_{I_j}v_j(x)\,dx\ \ge R/32 .
 \qquad \text{(28)}
\]
All constants in (26)–(28) are uniform in the varying \(R\). In particular no fixed-distance bound for hitting an exponentially small obstacle is applied to starts at an unknown distance; the explicit average (27) is used.

As in [3, Eq. (20)], the first angular strip exit, restricted to times in \((1,2]\) and longitudinal survival in the fixed interval \((s-1,s+1)\), has its longitudinal-position law dominating \(c_*h(\theta)\,dx\) on \([s+1/4,s+3/4]\), with a numerical \(c_*>0\) independent here of the disks, \(H\), and \(R\). This follows directly from independent Brownian coordinates: probability of angular survival to time 1 is at least \(e^{-1/8}h(\theta)\); from any surviving angular location the probability to exit in the next unit time is at least \(\Pr(B_1\ge2\pi)>0\); and on the fixed longitudinal interval the killed density at times in \([1,2]\) is uniformly positive for the indicated terminal positions. The latter follows from the unconstrained Gaussian density and the Brownian bridge staying within \(1/8\) of its straight interpolation, exactly as justified in [3]. This aggregate first-exit law handles either end of the strip, because both correspond to the same cylinder axis. It is a lower bound on a density over the *entire fixed central half-shell*, so restriction to each shrinking \(I_j\) simply contributes that interval's length, and no additional density factor depends on \(R\).

Whenever the first exit lands in \(I_j\), allow the path to follow the actual-obstacle-avoiding disk exit event in (28). At its upper exit arc the angle is in \([R/\sqrt2,R]\), and the longitudinal first coordinate is between \(s\) and \(s+1\). Following the full-slit surviving event from that point to \(s+1\) gives expected angular weight at least \(\rho\sin(R/(2\sqrt2))\ge c_0 R\), where \(c_0>0\) is numerical since \(R\le1/20\). This continuation may move longitudinally backwards, but cannot meet any actual obstacle: all full-slit surviving paths avoid the entire axis after that arc exit.

By the strong Markov property at the first angular exit and disk exit, restriction to this one retained disk contributes at least \(c_* c_0 R^2 h(\theta)/32\) to the weighted transfer. The trajectories for different retained disks are **disjoint** because they have their first angular exit in disjoint intervals \(I_j\). They are also disjoint from the baseline full-slit survival trajectories, since each has hit the axis before reaching the next longitudinal boundary. The disk stages themselves stay inside the present longitudinal shell, so this first exit truly occurs before the target event. Their histories might subsequently intersect, but they remain disjoint as events distinguished by the first angular exit; no spatial independence of subsequent paths is needed. Summing over at least \(J/2\) retained disks, the extra transfer contribution is at least
\[
 c_1 J R^2 h(\theta)=\frac{c_1}{100J}h(\theta)
                  \ge \frac{\epsilon_b}{1+H}h(\theta)
 \qquad \text{(29)}
\]
for a positive constant depending only on \(b\), by (25). We can decrease \(\epsilon_b\) to ensure \(\epsilon_b\le(1-\rho)/2\) and \(\epsilon_b/\rho\le1\). Adding the baseline transfer proves (24).

### 6.2. Multiplication and polynomial upper bound

Use initial longitudinal radius \(s_0=-L-\log 2\) and end after \(m=\lceil L+\log4\rceil\) unit shells, reaching radius between \(2\) and \(2e\). The initial physical circle of radius \(a/2\) is obstacle-free and has uniform angle for Brownian motion started at zero. The number of shells having more than \(H L\) centers is at most \(M/(HL)\le L/4\) by \(H=1+4M/L^2\). Thus at least \(m/2\) shells satisfy (24) for large \(L\). Every other shell satisfies the baseline estimate \(K_sh\ge\rho h\). The absorbing-set first-hitting kernels compose by the strong Markov property at consecutive longitudinal level hits; they are positive linear operators on nonnegative angular functions, so these pointwise inequalities multiply from right to left regardless of any longitudinal backtracking. Continuity of Brownian paths ensures that the successive first-hitting levels are ordered. For the initial uniform angle average \(2/\pi\) of \(h\), the probability to hit the outer radius before any obstacle is at least
\[
 \frac2\pi\rho^m
   \left(1+\frac{\epsilon_b}{\rho(1+H)}\right)^{m/2}
 \ge c_2\kappa^{-1/2}
        \exp\!\left(c_3(b)\frac{L}{1+H}\right)
 \ge c_2\kappa^{-1/2}
        \exp\!\left(c_4(b)\frac{L^3}{M+L^2}\right).
 \qquad \text{(30)}
\]
Here \(\log(1+u)\ge u/2\) for \(0\le u\le1\); the constants are fixed, and \(m=L+O(1)\), \(1+H=2+4M/L^2\). The inequalities hold uniformly for the entire admitted range of \(M\).

The Green-function Dirichlet representation on the outer disk, using the continuous zero value of \(g_E\) on the finite closed interval union, gives \(g_E(0)\ge\log(4/3)\) times this survival probability for all large \(\kappa\). This is the same comparison with the disk of radius \(1+\eta\) and outer-circle Green lower bound as in [3, Eq. (28)]. It proves (23), with constants depending only on \(b\).

Finally use the same actual residual Totik–Widom theorem [4, Theorem 3.10] invoked in [3]: the degree-\(d\) residual polynomial \(q\) normalized by \(q(0)=1\) satisfies
\[
 \|q\|_E\le2e^{\operatorname{PW}(E,0)-d g_E(0)} .
 \qquad \text{(31)}
\]
The finite-pole Parreau–Widom value is \(\operatorname{PW}(1/E)\). The reciprocal set is contained in \([1/2,2\kappa]\) for large \(\kappa\), consists of at most \(M\) intervals and contains an interval of length at least \(2\eta\). Thus its capacity is at least \(\eta/2\), and its Green function on each of its at most \(M-1\) bounded gaps is at most \((b+1)L+\log4\) by the equilibrium-measure logarithmic representation. This argument, which does not require any lower separation between centers, was explicitly established in [3]. Hence
\(\operatorname{PW}(E,0)\le C_b M L\).
Choose the integer degree
\[
 d=\left\lceil A_b'\sqrt\kappa (M+1)L
           \exp\!\left(-d_b\frac{L^3}{M+L^2}\right)
                       \right\rceil ,
 \qquad \text{(32)}
\]
enlarging its constant so that (23),(31) imply \(\|q\|_E<a/12\) for all sufficiently large \(\kappa\). This is possible uniformly since \(d\,g_E(0)\ge A_b' c_b'(M+1)L\); the extra \(+1\) in the budget term pays the \(L+\log24\) needed for the desired residual size. The power factor in (32) is growing uniformly (choose \(d_b\le1/4\)), so rounding the degree can be absorbed in the constant. As before \(p=(1-q)/x\) is a real polynomial of degree at most \(d-1\), and its approximation error on \(E\subset(a/2,2]\) is strictly less than \(1/6\). This proves (21).

### 6.3. The necessary and sufficient budget order

Corollary 2 already gives the sufficient order with \(M=\lceil L^3/\log L\rceil\) and a fixed loss exponent \(1+D_b\). Conversely, assume a family forces minimum degree at least \(u\sqrt\kappa/L^D\) for fixed \(u>0,D\ge0\). If \(M>L^3\), then the asserted necessary lower budget is automatic. Otherwise compare with (21), using \(M+1\le2L^3\) for large \(L\), to get
\[
 \frac{u}{2A_b'}L^{-(D+4)}
     \le \exp\!\left(-d_b\frac{L^3}{M+L^2}\right).
\]
Taking logarithms implies
\[
 M+L^2\ \ge\
   \frac{d_b L^3}{(D+4)\log L+\log(2A_b'/u)} .
 \qquad \text{(33)}
\]
Because \(L^3/\log L\) dominates \(L^2\), this gives \(M\ge c_{b,D,u}L^3/\log L\) for all sufficiently large \(\kappa\) along the asserted family. This proves the necessity uniformly in every choice of centers, hence (22).

More quantitatively, throughout \(C_bL^2\le M\le L^3\) the lower (4) and upper (21) give the same dependence \(\sqrt\kappa\,\exp[-\Theta_b(L^3/M)]\) up to polynomial factors in \(L\) and constants in the exponent (replace \(M+L^2\) by a constant multiple of \(M\) in this range). We do not determine those constants sharply. The matching order (22) is the precise additional conclusion enabled by summing disjoint axis-contact intervals. It does not change the separate, already proved negative fixed-budget statement [3].

## References and scope

[1] C. Musco, C. Musco and A. Sidford, *Stability of the Lanczos Method for Matrix Function Approximation*, arXiv:1708.07788v2 (18 November 2024), https://arxiv.org/pdf/1708.07788. Actual Theorem 3, Lemma 12, §7.2–7.5 (including Claim 13), the discussion after Corollary 4, and Appendix D, Theorem 28. The weighted log-root-potential lower bound, root restriction, fixed-power lower bound and continuous half-power up to a log are expressly credited. Our discrete log-cell and variable exponent choice are refinements of that method.

[2] A. Townsend, *Open Problems in Numerical Linear Algebra*, IE-56, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/linear-systems-and-elimination/IE-56/README.md, directly consulted 1 January 2027, exact editor's formulation and literature status of 30 December 2026. Its fixed-\(O(L^2)\) hypothesis is not replaced silently in the present discussion.

[3] B. Stone, *Narrow spectral clusters cannot force square-root polynomial degree: a logarithmic-cylinder obstruction to Musco–Musco–Sidford's proposed strengthening*, 1 January 2027, companion manuscript, https://github.com/blakestone-x/math/blob/4ce6de0d56bdc2119fa78661d77a3158ff5bd46a/Numerical-Analysis/MuscoMuscoSidford-StableInverseApproximation-SparseSpectralIntervals-StrictSubSquareRootUpper-IE56-20270101/paper.md. This proves the strictly smaller uniform upper exponent for each fixed \(O(L^2)\) center-budget constant, using planar Brownian motion and finite-gap residual polynomials. All negative conclusions about the literal IE-56 target rely on that already separate proof, not on the lower bounds here.

[4] J. S. Christiansen, B. Simon and M. Zinchenko, *Asymptotics of Chebyshev Polynomials, V. Residual Polynomials*, Ramanujan J. 61 (2023), 251–278, arXiv:2008.09669, https://arxiv.org/pdf/2008.09669, actual Theorem 3.10 and equations (3.14)–(3.17), (3.22) and (3.26). The finite-gap residual Totik–Widom bound is imported exactly, as in [3].

The direct primary [1] Appendix D and its proposed discretization direction were read and credited. The present claims are the explicit discrete tradeoffs (4),(21) and their matching center-budget order (22) for a half-power lower bound with a fixed logarithmic loss, not a first use of Mellin potentials and not a claim to give actual finite-precision conjugate-gradient lower bounds. The exact optimal exponent coefficient and constants in the center-budget threshold remain open. Direct current searches through January 1, 2027, and independent raw catalogue scans (WRS 14,045 and AIRR 5,212 records, including the source ID, moving logarithmic interval budgets and stability aliases) found no matching discrete threshold theorem. The complete proof including the multiwindow upper bound passed two independent cold mathematical reconstructions, specifically the Mellin identity and clipping, geometric masses, shrinking disk transfer, disjoint event summation, residual polynomial theorem and necessity inversion. No discrepancies found. The full latest own-repository tree at 4ce6de0d56bdc2119fa78661d77a3158ff5bd46a yielded only the separately credited negative parent [3]. The root independently reconstructed the complete lower and matching upper arguments, with no discrepancy. Internal mathematical audits passed; no external certification is claimed.
