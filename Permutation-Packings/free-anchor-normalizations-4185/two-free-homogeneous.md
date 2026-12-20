# Both free anchors admit a compact law in the homogeneous endpoint model

**Scope.** This accompanies the one-free-anchor obstruction, but models only the leading homogeneous two-free-anchor integral near one endpoint. It is not a theorem on either full physical weight or the raw overlap-one conjecture. The gamma-ratio criterion used below is classical; see [Karp–Prilepkina](https://arxiv.org/abs/1501.05388).

For \(a\ge0\), \(c\ge2\) integer, integrate \(0<x_0<\cdots<x_{n+1}<D\) with \(x_j^a\) at every anchor except the last, and with each consecutive gap contributing its \((c-1)\)st power divided by \((c-1)!\). Call the result \(Q_n\). Let
\[
 C_n=\frac{(c(n+1)+1)!\,Q_n}{(c+1)!\,Q_0},\qquad
 U=(c/(c+a))^cD^{c+a}.
\]
Then \(C_n\) is the moment sequence of a probability distribution on \([0,U]\) for every such \(a,c,D\).

Indeed put \(d=c+a\). First integrate the left anchor alone against the first kernel, to get \(\Gamma(a+1)y^d/\Gamma(d+1)\). Then each inserted anchor contributes a beta multiplier
\[
 \int_0^y x^{ds+a}(y-x)^{c-1}/(c-1)!\,dx
 =y^{d(s+1)}\frac{\Gamma(ds+a+1)}{\Gamma(ds+a+c+1)}.
\]
For \(s=1,\ldots,n\) multiply these factors, then integrate \(y^{d(n+1)}\) to get the terminal divisor \(d(n+1)+1\). Applying Gauss multiplication to \(\Gamma(cn+c+2)\) and rewriting the terminal divisor as a gamma ratio, we get \(C_n/U^n=F(n)/F(0)\), where
\[
 F(s)=\frac{\prod_{t\in \alpha}\Gamma(s+t)}
 {\prod_{t\in\beta}\Gamma(s+t)},\quad
 \alpha=(1+1/d,\ 1+2/c,\ldots,2+1/c),\quad
 \beta=(1+(a+1)/d,\ldots,1+(a+c)/d=2,\ 2+1/d).
\]
The independently normalized exponential factors cancel. For positions \(2,\ldots,c\) one has \(\alpha_j=1+j/c\le1+(a+j)/d=\beta_j\). At the first and last positions \(\alpha_1\le\beta_1\le\beta_{c+1}\le\alpha_{c+1}\), with advantageous interval of length \(a/d\) dominating the adverse length \(a/(cd)\). Since \(t\mapsto e^{-ut}\) decreases, for every \(u>0\) the first exponential difference is at least the absolute last difference (integrate \(u e^{-ut}\) on the two intervals). Thus \(v(u)=\sum_\alpha e^{-\alpha_j u}-\sum_\beta e^{-\beta_j u}\ge0\).

The log ratio is
\[
 \log(F(s)/F(0))=-\int_0^\infty (1-e^{-su})\frac{v(u)}{u(1-e^{-u})}\,du.
\]
This follows by integration of the usual digamma difference formula, or the cited classical gamma-ratio theorem. The nonnegative intensity density is integrable against \(\min(1,u)\), by \(v(u)=O(u)\) at zero and exponential decay at infinity. Accordingly the ratio is the Laplace transform of a nonnegative random variable \(Y\): e.g. take a Poisson random measure with this intensity and sum its atoms (the small-atom sum has finite expectation). Hence \(C_n=\mathbb E(Ue^{-Y})^n\). For \(a=0\) the paired gamma lists coincide, giving a point mass.

This competes with the one-free-anchor obstruction in exactly the same homogeneous boundary regime. The left endpoint integration introduces the extra favorable gamma term. It does not control the analogous full physical model \(f=x^a(1-x)^b\), left \(x^a\), terminal \((1-y)^b\), where no beta recursion of this form is available.

**Prior-art boundary.** For integer a this homogeneous model at D=1 also corresponds exactly, up to fixed factors, to an overlap-one pattern whose last letter is its maximum (b=0). [BKS Proposition 5.2](https://arxiv.org/html/2611.12829v1) already gives the raw enumeration and its Stieltjes law by reversal/complement; no claim is made to either. The stronger compact *factorial-divided* law above follows by applying the classical gamma criterion to that special model; BKS does not state it in Proposition 5.2. [Davis's six-letter transfer](https://itsdavis.com/solved-conjectures/results/blitvic-kammoun-steingrimsson-overlap-one/six/) proves compact positivity at c=3 for the different two-sided weight x(1-x), with matching factorial scale there (after the index shift). His third-order analytic criterion is not cited as new and is not used here. This homogeneous calculation also holds at c≥4 and real a≥0, and is best presented as a comparison law, not a raw counting breakthrough.


## Sharp left-weight threshold in the homogeneous family

More generally, give the leftmost anchor weight \(x_0^A\) for a real \(A\ge0\), but keep the \(n\) internal weights \(x_j^a\) and last weight \(1\); use the same factorial and support normalization. There is a compact moment law **if and only if**
\[
 A\ge A_*=\frac{a(c+1)}{2c}.
\]
In fact below this threshold there is no Stieltjes moment law. To verify, redo the first integral with exponent \(A\), giving a constant times \(y^{A+c}\); iteration denominators in step \(j\ge1\) are \(\prod_{i=1}^{c}(dj+A+i)\); the terminal integration gives denominator \(dn+A+c+1\). Thus \(C_n/U^n=F(n)/F(0)\), with numerator shift list \(\alpha=(r,1+2/c,\ldots,2+1/c)\), denominator list \(\beta=(1+(A+1)/d,\ldots,1+(A+c)/d,r+1)\), and \(r=(A+c+1)/d\). The sum difference is
\[
 \sum\beta-\sum\alpha=\frac{c A-a(c+1)/2}{d}.
\]
If \(A<A_*\), Stirling's ratio asymptotics give \(C_n/U^n\asymp n^{(a(c+1)/2-cA)/d}\to\infty\), while \(C_n^{1/n}\to U\). A representing probability law would be supported in \([0,U]\) by the root bound, a contradiction.

If \(A_*\le A\le a\), the displayed lists are sorted increasingly. The first prefix sum difference \(\sum_{j=1}^k(\beta_j-\alpha_j)\) is \(a/d\) for \(k=1\); for \(2\le k\le c\) it is
\[
 \frac{a}{d}+\sum_{j=2}^k\frac{cA-aj}{cd}.
\]
It is concave as a discrete function of \(k\), with value at \(c\) at least \(a(c+1)/(2cd)\) (evaluate at \(A_*\)). The final prefix difference is the nonnegative sum difference above. Therefore \(\sum(t-\alpha_j)_+\ge\sum(t-\beta_j)_+\) for all real \(t\): each side is the maximum over \(k\) of \(kt\) minus its sorted prefix sum, taking the empty prefix too. Integrating this inequality against \(u^2e^{-ut}\,dt\) yields \(v(u)\ge0\) for \(u>0\). If \(A\ge a\) the original pair argument works: the first positive interval has length \(a/d\); all middle differences are positive or zero; if the last interval is adverse its length is at most \(a/(cd)\) and its exponents lie later than the first interval. Thus \(v(u)\ge0\) also throughout this range, and the same Lévy measure construction applies. This is a sharp threshold for a homogeneous model, not for the physical two-sided weights.

**Independent cold audit.** A separate reviewer reconstructed the beta and gamma formulas, the exact constants, and the moment-law arguments. The audit passed. This is internal verification, not external peer review. Run `node check.cjs` for the three rational obstruction witnesses and 315 exact prefix checks at the homogeneous threshold; the checks are not proof dependencies.
