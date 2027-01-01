# Prime-factor rank density: exact multiplicative mode localization and Gaussian peak profile

January 1, 2027. Proof draft for independent audit.

## Abstract

Let \(d_k(p)\) be the natural density of integers whose \(k\)-th smallest distinct prime factor is the prime \(p\). Erdős's 1979 proposed maximizing scale was **already corrected** by Erdős and Tenenbaum (1989, Corollary 5), who obtained a detailed logarithmic expansion for the maximizing prime and maximum density, and a multiplicative saddle-point approximation (Theorem 1). We refine the *location of all maximizing primes* much further: for an explicit monotone implicit saddle center \(w_k\sim k/\log k\),
\[
 \boxed{p_k^*=\exp(w_k-1)(1+o(1)),}
\]
uniformly for every choice of maximizing prime. In addition the density curve on the log-scale window \(\log p=w_k+s\sqrt{w_k}\) has asymptotically Gaussian ratio \(e^{-s^2/2}\) to the maximum, uniformly for bounded \(s\), with complete fixed-level peak localization. The implicit multiplicative location is substantially more precise than a fixed-order expansion of \(\log p_k^*\). We also rederive the prior saddle height in this special regime from a short Bernoulli Fourier argument. The separate unimodality classification was completed by Cambie and Wang–Crapis and is credited. No first historical-scale correction, first saddle estimate, or first unimodality claim is made.

## 1. Source and precise statements

The actual primary scan [E, printed p.75, third PDF page] states \(p_1^{(n)}<\cdots<p_{\nu(n)}^{(n)}\) for consecutive prime factors on p.74, then defines the density \(d_v(p)\) of integers \(n\) whose \(v\)-th prime factor is \(p\). It says the typical scale is \(\exp\exp v\) but the maximum is assumed for
\[
 e^{v(1-\varepsilon)}<p<e^{v(1+\varepsilon)}.
\]
The printed exponent is directly visible in the page image; this is not an OCR conjecture. The author then explicitly suggests more precise estimates. We work with the distinct-prime interpretation, the same as the modern Problem 690 and Cambie and Wang–Crapis. The correction of this historical displayed scale was already explicitly made by Erdős and Tenenbaum [ET, Corollary 5, p.420, (1.19)–(1.20)], and recalled in Tenenbaum's later survey [T, p.11]. They obtain a substantially sharper log expansion than the first-order historical statement; their Theorem 1 is a full multiplicative saddle approximation in a large parameter range. We do not claim to correct the scale first. The new goal here is to resolve its fine location in *multiplicative prime units*, and give the normalized Gaussian peak profile.

Put \(r=k-1\) and define
\[
 h(w)=\sum_{q\le e^w\atop q\ {\rm prime}}\frac{w}{q-1+w},
 \qquad w_k=\inf\{w\ge1:h(w)\ge r\}. \tag{2}
\]
Asymptotic statements below are for \(k\to\infty\), so the trivial small \(k\) convention does not matter. Denote
\[
 D_k=\max_{p\ {\rm prime}}d_k(p),\qquad
 F_x(z)=\prod_{q<x\atop q\ {\rm prime}}\left(1+\frac{z-1}{q}\right),
 \qquad
 A_k=\frac{e^{-w_k}w_k^{-(k-1)}F_{e^{w_k}}(w_k)}{\sqrt{2\pi k}}. \tag{3}
\]
The strict cutoff \(q<x\) in the finite product is convenient; changing the endpoint at a prime \(x=e^{w_k}\) changes \(A_k\) by \(1+o(1)\).

**Theorem.** For all sufficiently large \(k\), (2) is finite, with
\[
 w_k=\frac{k}{\log k-2\log\log k+
                  O(\log\log k/\log k)}. \tag{4}
\]
The maximum is attained, and
\[
 D_k\sim A_k,\qquad
 \log D_k=-k\log k+k\log\log k+k+o(k). \tag{5}
\]
For every fixed \(T<\infty\), uniformly for primes with
\(|s_k(p)|\le T\), where \(s_k(p)=(\log p-w_k)/\sqrt{w_k}\),
\[
 \frac{d_k(p)}{D_k}=\exp(-s_k(p)^2/2)+o(1). \tag{6}
\]
All choices of maximizing prime have \(s_k(p_k^*)\to0\) uniformly (equivalently, the supremum of its absolute value over all maximizers tends to zero). In fact the stronger main conclusion is
\[
 \boxed{\log p_k^*=w_k-1+o(1),\quad
        p_k^*/e^{w_k-1}\longrightarrow1.} \tag{1}
\]
 More generally for fixed \(0<\rho<1\), the set of primes with \(d_k(p)\ge\rho D_k\) lies in
\[
 |s_k(p)|\le\sqrt{2\log(1/\rho)}+o(1), \tag{7}
\]
and, for every fixed \(\eta>0\), all primes with
\(|s_k(p)|\le\sqrt{2\log(1/\rho)}-\eta\) satisfy that inequality for all sufficiently large \(k\) (vacuous when the right side is negative). The result describes a peak profile and exact implicit localization, not exact monotonicity; fluctuations between neighboring primes are compatible with [C, WC]. Formulas (4) and (5) are included to normalize the new theorem and are weaker, at the logarithmic expansion level, than [ET, Corollary 5].

## 2. Exact Bernoulli generating function and a standard local lemma

For each prime \(q<p\) let \(B_q\) be independent Bernoulli variables with success probability \(1/q\). The finite Chinese remainder theorem identifies the limiting distribution of which of these primes divide an integer, independently also of divisibility by \(p\). Consequently
\[
 d_k(p)=\frac1p\,\Pr\bigg(\sum_{q<p}B_q=r\bigg)
       =\frac1p[z^r]F_p(z). \tag{8}
\]
The coefficient identity holds even at the zero-probability small cutoffs. For a positive parameter \(w>1\), tilt each Bernoulli by its factor \(w^{B_q}\). Under the tilted product law the success probabilities are
\[
 a_q(w)=\frac{w}{q-1+w}.
\]
Writing \(N_{p,w}\) for the sum of these independent tilted variables, with cutoff \(q<p\), gives the exact identity
\[
 d_k(p)=p^{-1}w^{-r}F_p(w)\Pr(N_{p,w}=r). \tag{9}
\]
No approximation about simultaneous divisibility of infinitely many primes is used. For every fixed \(k\), some prime \(p\) makes (8) positive, whereas \(d_k(p)\le1/p\to0\); hence the maximum is attained.

We use the following elementary triangular-array local estimates. For a finite sum \(N\) of independent Bernoulli variables (arbitrary parameters in \([0,1]\)), write its mean \(\mu\) and variance \(V\). As \(V\to\infty\),
\[
 \sup_{j\in\mathbb Z}\Pr(N=j)\le (1+o(1))(2\pi V)^{-1/2}, \tag{10}
\]
and whenever \(|j-\mu|=o(\sqrt V)\),
\[
 \Pr(N=j)\sim(2\pi V)^{-1/2}. \tag{11}
\]
Both statements are uniform as specified, depending only on \(V\) and the standardized centering error, not on the number of variables. A short proof follows. For a Bernoulli \(B\) of mean \(a\),
\[
 |\mathbf E e^{itB}|^2=1-4a(1-a)\sin^2(t/2).
\]
The modulus of the centered characteristic function of \(N\) is therefore bounded by \(e^{-2V\sin^2(t/2)}\). In a fixed neighborhood of zero its log is
\[
 \log\mathbf E e^{it(N-\mu)}=-Vt^2/2+O(V|t|^3).
\]
Indeed the centered third absolute moment of each Bernoulli is at most its variance, Taylor's theorem gives a uniform cubic remainder, and expanding the logarithm of \(1+O(a(1-a)t^2)\) retains the same bound after summation. The continuous log branch at zero suffices. Fourier inversion on \([-\pi,\pi]\) with \(u=t\sqrt V\), using \(\sin(|t|/2)\ge |t|/\pi\), bounds the absolute integral by the Gaussian integral asymptotically, by dominated convergence on the expanding domain. This proves (10). With the phase \(e^{-i(j-\mu)t}\) tending to one at each fixed \(u\), the same dominated convergence without taking absolute value gives (11). This proof also justifies the asserted uniformity.

## 3. The monotone center and evaluation of its variance

We need only classical unconditional prime estimates. In particular Dusart [D, Theorem 6.10, printed p.10] gives
\[
 \sum_{q\le x}\frac1q=\log\log x+B_1+O((\log x)^{-2}) \quad(x\to\infty). \tag{12}
\]
The endpoint convention \(q<x\) differs by at most \(1/x\), which can be absorbed. PNT, or the standard upper bound \(\pi(x)\ll x/\log x\), also gives \(\sum_{q>x}q^{-2}\ll1/(x\log x)\) by partial summation.

The function \(h\) in (2) is strictly increasing, right-continuous for \(w\ge1\), and tends to infinity. For the last assertion, split its sum at \(q=w\). Primes at most \(w\) contribute \(O(w/\log w)\). For \(q>w\),
\[
 \frac{w}{q-1+w}=\frac{w}{q}+O(w^2/q^2).
\]
The summed error is \(O(w/\log w)\). Applying (12) at \(e^w\) and at \(w\) yields
\[
 h(w)=w\big(\log w-\log\log w+O(1/\log w)\big). \tag{13}
\]
This tends to infinity. Between the discrete cutoff events \(w=\log q\), each existing summand is continuous increasing. At a cutoff the single newly entering summand is at most \(Cwe^{-w}\) for large \(w\). Thus at the first crossing \(w=w_k\to\infty\),
\[
 h(w)=r+O(we^{-w}). \tag{14}
\]
This handles possible jumps without imposing an exact root on a discontinuous function. Combining (13) and (14), first \(w\sim k/\log k\) by monotone inversion, then \(\log w=\log k-\log\log k+o(1)\). Substituting once gives \(k/w=\log k-2\log\log k+o(1)\); substituting this into \(\log w\) improves the \(o(1)\) error to \(O(\log\log k/\log k)\). The difference \(k-r=1\) costs \(1/w\) and is negligible. This proves (4).

From now on \(w=w_k\). For primes \(p\) with \(y=\log p\in[cw,Cw]\) for fixed \(0<c<C<\infty\), define
\[
 \mu(p)=\sum_{q<p}a_q(w), \qquad
 V(p)=\sum_{q<p}a_q(w)(1-a_q(w)).
\]
By (12)–(14), uniformly in this range,
\[
 \begin{split}
 \mu(p)-r
   &= w\log(y/w)+o(1),\\
 V(p)&=k+O_{c,C}(w)+O(w/\log w)\sim k. \tag{15}
 \end{split}
\]
For the first line compare the sums with cutoffs \(p\) and \(e^w\), whose differing primes are all at least \(e^{\min(c,1)w}\). Replacing \(a_q(w)\) there by \(w/q\) incurs total error \(O(w^2 e^{-\min(c,1)w})\), and (12) gives error \(O_{c,C}(1/w)\) after multiplying by \(w\). The endpoint and (14) contribute \(o(1)\). This gives the stated signed formula in either cutoff order. For the variance, subtract \(\sum a_q(w)^2=O(w/\log w)\), because the small primes contribute at most \(\pi(w)\) and the others are bounded by \(O(w^2\sum_{q>w}q^{-2})\). This proves the second line.

For an explicit reference prime, choose \(p_0\) immediately to the right of \(e^w\) within relative distance \(O(w^{-2})\). Dusart [D, Proposition 6.8, p.8] supplies such a prime for sufficiently large \(w\); equivalently any short interval theorem strong enough to give \(\log p_0=w+o(1)\) at that rate suffices. Then \(s_k(p_0)=o(1)\), and (15) gives \(\mu(p_0)-r=o(1)\). Equations (9) and (11) will identify its value to relative precision, not just logarithmic accuracy.

## 4. Uniform peak envelope and exact profile

Let \(x_0=e^w\) and write \(F_0=F_{x_0}(w)\). For every fixed \(c>0\), **uniformly over all primes** \(p\) with \(y=\log p\ge cw\), not imposing any upper bound on \(y\), we have
\[
 \log F_p(w)-\log F_0=(w-1)\log(y/w)+o(1). \tag{16}
\]
To see this, the differing primes are at least \(e^{\min(c,1)w}\), and
\[
 \log(1+(w-1)/q)=(w-1)/q+O(w^2/q^2).
\]
The total error over the entire infinite range above that threshold is exponentially small. Formula (12), including the uniform bound at the two endpoints, contributes \(O_c(1/w)\). This proves (16), including \(y<w\) where the difference is negative. The use of \(w-1\), not \(w\), matters for a relative approximation; on the bounded peak window their difference multiplied by \(\log(y/w)\) is \(o(1)\).

By (9), (11), (15) and (16) applied at \(p_0\),
\[
 d_k(p_0)\sim A_k. \tag{17}
\]
For a general prime with \(y\ge cw\), (9) and (16) give
\[
 \frac{d_k(p)}{A_k}
 =\sqrt{2\pi k}\,\exp\big(\Phi_w(y)+o(1)\big)\Pr(N_{p,w}=r),
 \qquad
 \Phi_w(y)=-(y-w)+(w-1)\log(y/w). \tag{18}
\]
The error in the exponential is independent of how large \(y\) becomes.

First exclude primes far outside a compact log-ratio range. For \(y\ge cw\) but \(y/w\) outside a fixed compact interval \([c,C]\) on the high side \(y/w>C>1\), the strictly negative function \(1-t+\log t\) at \(t=y/w\ge C\) yields \(\Phi_w(y)\le-c_Cw\), since \(-\log t\le0\) for \(t\ge C\). The trivial probability cap 1 in (18) makes this ratio tend uniformly to zero. For \(y<cw\) choose one fixed \(c\in(0,e^{-2})\). Monotonicity of the finite product gives \(F_p(w)\le F_{e^{cw}}(w)\), and (16) applies at this real cutoff as well (same proof). Using \(p^{-1}\le1\) and the probability cap 1,
\[
 \log(d_k(p)/A_k)
 \le \tfrac12\log(2\pi k)+w+(w-1)\log c+o(1)\to-\infty. \tag{19}
\]
Thus neither extreme can contain any fixed positive fraction of the maximum, by (17).

On the remaining compact log-ratio range, (10) and (15) give
\[
 \sqrt{2\pi k}\Pr(N_{p,w}=r)\le1+o(1)
\]
uniformly. Therefore
\[
 \frac{d_k(p)}{A_k}\le (1+o(1))e^{\Phi_w(y)}. \tag{20}
\]
The strictly concave \(\Phi_w\) is maximized over \(y>0\) at \(y=w-1\), where its value is \(1+(w-1)\log(1-1/w)=O(1/w)\). Equations (17), (19), (20) prove \(D_k\sim A_k\).

On the compact range, the second derivative \(\Phi_w''(y)=-(w-1)/y^2\) is bounded above by \(-c'/w\), with \(c'>0\) fixed. Taylor's theorem from its real maximum now bounds \(\Phi_w(y)\le O(1/w)-c'(y-w+1)^2/(2w)\). Combined with (20) and \(D_k/A_k\to1\), this forces all maximizing primes to satisfy \(s_k(p_k^*)=o(1)\), and all fixed-positive-fraction primes to satisfy \(|s_k(p)|=O_\rho(1)\). It does not claim they form a consecutive interval in the fine prime index.

For bounded \(|s_k(p)|\le T\), expansion of (18)'s log profile yields \(\Phi_w(y)=-s_k(p)^2/2+o(1)\) uniformly. The first line of (15) gives \(|\mu(p)-r|=O_T(\sqrt w)=o(\sqrt k)\); thus (11) and the second line of (15) show
\[
 \sqrt{2\pi k}\Pr(N_{p,w}=r)=1+o(1)
\]
uniformly here. Substituting into (18) and using \(D_k\sim A_k\) proves (6). Together with the just-established boundedness of the fixed-positive-fraction window this proves both assertions of (7). This proves the preliminary \(o(\sqrt w)\) localization needed below. It already recovers the old scale \(\log p_k^*\sim k/\log k\).

## 5. Leading logarithmic height

The product in (3) can be estimated simply when only additive \(o(k)\) accuracy is required. For \(q\le w\), at most \(\pi(w)\) terms each at most \(\log(1+w)\) contribute \(O(w)=o(k)\). For \(w<q<e^w\) expand the logarithm as in (16) (now with summed error \(O(w/\log w)\)). Hence
\[
 \log F_0=(w-1)(\log w-\log\log w)+O(w)=k+o(k)
\]
by (13)–(14). From (4), \(\log w=\log k-\log\log k+o(1)\). Taking logarithms in \(D_k\sim A_k\) and using \(w=o(k)\), \(r=k-1\), gives the second formula in (5). The product form (3) itself retains full multiplicative precision, unlike this simplified leading logarithm.

## 6. From the Gaussian peak to multiplicative localization of the maximizing prime

The previous result places all maximizing primes in \(|\log p-w|<\sqrt w\), for all sufficiently large \(k\), indeed in a little-o window. We now compare the density with a smooth coefficient interpolation at accuracy \(o(1/w)\) in *relative density*. This is needed because a bounded displacement from the true center changes the density only by order \(1/w\); the weaker prior multiplicative saddle approximation by itself does not resolve this scale.

### 6.1. Polynomial interpolation by a positive Poisson factor

Refine (12) to
\[
 \sum_{q\le x}\frac1q=\log\log x+B_1+O((\log x)^{-4}). \tag{21}
\]
For example Dusart [D, Theorem 5.2, pp.4–5] gives \(\vartheta(x)=x+O(x/(\log x)^4)\) for all sufficiently large \(x\). Partial summation against \(1/(t\log t)\) gives the integral formula for the reciprocal-prime sum. The error in its endpoint term is \(O((\log x)^{-5})\), and the tail of the error integral is \(O(\int_x^\infty dt/(t(\log t)^5))=O((\log x)^{-4})\); the limit constant is the same \(B_1\) as in (12). This proves (21) unconditionally. No prime-gap distribution hypothesis enters.

Fix a real baseline \(y_b=w-2\sqrt w>0\) (for large \(k\)), \(x_b=e^{y_b}\), and the interval \(I=[w-\sqrt w,w+\sqrt w]\). For \(y\in I\) put
\[
 t(y)=\log(y/y_b)>0,\qquad
 H_y(z)=F_{x_b}(z)\exp((z-1)t(y)),\qquad
 L_y=e^{-y}[z^r]H_y(z). \tag{22}
\]
The exponential is the probability generating function of a Poisson variable with mean \(t(y)\), so all coefficients in \(H_y\) are nonnegative. In particular the relevant coefficients of orders \(r,r-1,r-2\) are positive for large \(k\). We compare \(L_y\) with \(d_k(p)\) when \(p\) is prime, \(y=\log p\in I\).

Uniformly in \(y\in I\), (21) and the uniform complex Taylor bound for primes \(q\ge x_b\) imply, on the circle \(|z|=w\),
\[
 F_{e^y}(z)=H_y(z)(1+E_y(z)),\qquad
                   \sup_{y\in I,\,|z|=w}|E_y(z)|=O(w^{-3})=o(1/w).
 \tag{23}
\]
Indeed the extra product consists exactly of \(q\in[x_b,e^y)\), each factor \(1+(z-1)/q\) with \(|z-1|/q\ll we^{-y_b}\). Its principal logarithm equals \((z-1)\sum1/q+O(w^2\sum_{q\ge x_b}q^{-2})\). Over both endpoints, (21) gives \(\sum1/q=t(y)+O(w^{-4})\). The endpoint conventions cost at most \(2/x_b\), negligible. Thus the logarithmic error is \(O(w^{-3})\) uniformly in complex argument. This is a factorization, not division by a potentially zero base polynomial: at any zero of \(F_{x_b}\), both products vanish and the extra-product error \(E_y\) is still well defined.

Under tilt by \(w\), \(H_y(z)\) is the generating function of an independent Bernoulli sum over \(q<x_b\) with probabilities \(a_q(w)\), plus an independent Poisson variable with mean \(w t(y)\). Denote that total by \(\widetilde N_y\). Its mean and variance are
\[
 \widetilde\mu_y=r+w\log(y/w)+o(1),\qquad
 \widetilde V_y\sim k
 \tag{24}
\]
uniformly on \(I\). The proof is exactly the cutoff comparison in (15), now at the real baseline \(x_b\) with the Poisson contribution \(w\log(y/y_b)\) added. This gives \(|r-\widetilde\mu_y|=O(\sqrt w)=o(\sqrt k)\). The Fourier local lemma (10)–(11) remains valid for an independent Poisson term: its centered characteristic has log \(\lambda(e^{it}-1-it)\) for mean \(\lambda\), with variance \(\lambda\), central cubic remainder \(O(\lambda|t|^3)\), and absolute factor \(e^{-2\lambda\sin^2(t/2)}\). Thus the same proof applies with total variance \(\widetilde V_y\).

Cauchy's coefficient formula in (23) shows
\[
 \left|[z^r]F_{e^y}(z)-[z^r]H_y(z)\right|
 \le O(w^{-3})\,w^{-r}H_y(w)
       \frac1{2\pi}\int_{-\pi}^{\pi}
        \left|\frac{H_y(we^{i\theta})}{H_y(w)}\right|d\theta
 \ll w^{-3}\frac{w^{-r}H_y(w)}{\sqrt k}. \tag{25}
\]
The integral is a tilted characteristic absolute integral, bounded by the same Gaussian estimate as (10). The coefficient \([z^r]H_y(z)\sim w^{-r}H_y(w)/\sqrt{2\pi k}\) uniformly by (11),(24). Dividing (25) therefore proves the desired interpolation:
\[
                      d_k(p)/L_{\log p}=1+o(1/w)
          \qquad(\log p\in I), \tag{26}
\]
uniformly. We have used (23) on the full complex circle, not just a pointwise real generating relation.

### 6.2. The adjacent mass difference and the exact smooth score

For a sum \(N\) of independent Bernoulli variables and an independent Poisson variable, of mean \(\mu\) and variance \(V\to\infty\), we claim the following uniform bound for every integer \(j\):
\[
 |\Pr(N=j-1)-\Pr(N=j)|
                       \ll (1+|j-\mu|)V^{-3/2}. \tag{27}
\]
As in §2 let \(\phi(\theta)=\mathbf E e^{i\theta(N-\mu)}\). On a fixed small neighborhood of zero its log has real quadratic term \(-V\theta^2/2\) and remainder \(O(V|\theta|^3)\), so
\[
 |\phi(\theta)|\le e^{-cV\theta^2},\qquad
 |\operatorname{Im}\phi(\theta)|\le C V|\theta|^3e^{-cV\theta^2}.
\]
The second estimate follows by bounding the sine of the imaginary part of the local log by its magnitude; this argument also works when \(V|\theta|^3\) is large. Outside the neighborhood the modulus is \(e^{-c'V}\). Put \(d=j-\mu\). Fourier inversion of the adjacent difference has integrand \(\phi(\theta)e^{-id\theta}(e^{i\theta}-1)\). The integral is real, and on the central neighborhood its real part is bounded in absolute value by
\[
 C e^{-cV\theta^2}
 \big(\theta^2+V|\theta|^4+|d|\theta^2\big).
\]
Here \(|\cos\theta-1|\le C\theta^2\), \(|\sin\theta|\le|\theta|\), and the imaginary part of \(\phi(\theta)e^{-id\theta}\) is bounded by \(|\operatorname{Im}\phi(\theta)|+|d\theta||\phi(\theta)|\). Integrating each term gives \(O((1+|d|)V^{-3/2})\). The exponentially small outer integral is harmless. This proves (27), including the cancellation that would be lost by bounding \(|e^{i\theta}-1|\) alone.

Apply (27) to (24) at \(j=r\). Formula (11) gives the denominator uniformly asymptotic to \(1/\sqrt{2\pi k}\). Thus for
\[
 R(y)=\frac{[z^{r-1}]H_y(z)}{[z^r]H_y(z)}
     =w\frac{\Pr(\widetilde N_y=r-1)}{\Pr(\widetilde N_y=r)}
\]
we have
\[
 R(y)=w+O\!\left(\frac{1+|y-w|}{\log w}\right)\qquad(y\in I), \tag{28}
\]
since \(w/k\asymp1/\log w\) and, by (24), \(|\widetilde\mu_y-r|\ll1+|y-w|\) throughout \(I\). Differentiating the analytic generating function in (22) gives the exact score
\[
 \frac{d}{dy}\log L_y
   =-1+\frac{R(y)-1}{y}
   =\frac{w-1-y+O((1+|y-w|)/\log w)}{y}. \tag{29}
\]
Coefficient differentiation is legitimate directly from the exponential product, whose Taylor coefficients are finite sums of differentiable functions of \(t(y)\).

### 6.3. Maximizers in the prime grid

Let \(y_*=w-1\). We know already by §4 that every maximizing prime has \(y=\log p\in I\). Fix any sufficiently small positive \(\varepsilon\), say \(0<\varepsilon<1/2\). For \(|y-y_*|\ge\varepsilon\), the error in (29) is \(O((2+|y-y_*|)/\log w)=o(|y-y_*|)\) uniformly on that subset, as \(w\to\infty\). Hence for all sufficiently large \(k\), \(L_y\) is strictly decreasing on \(y\ge y_*+\varepsilon\) within \(I\), and strictly increasing on \(y\le y_*-\varepsilon\) within \(I\).

Choose a prime \(p_*\) immediately to the right of \(e^{y_*}\) within relative distance \(O(w^{-2})\) by [D, Proposition 6.8]. Then \(z_*=\log p_*=y_*+O(w^{-2})\). Integrating (29) from \(z_*\) to \(y_*+\varepsilon\), using \(y=w+O(1)\) on this segment, gives
\[
 \log L_{y_*+\varepsilon}-\log L_{z_*}
                  =-\varepsilon^2/(2w)+o_\varepsilon(1/w).
\]
Integrating backwards to \(y_*-\varepsilon\) gives the same deficit. The monotonicity on the farther portions then bounds, uniformly for \(y\in I\) with \(|y-y_*|\ge\varepsilon\),
\[
 L_y/L_{z_*}\le \exp(-\varepsilon^2/(3w))
\]
once \(k\) is sufficiently large. The \(o(1/w)\) relative error in (26) is strictly smaller than this fixed-\(\varepsilon\) deficit. It follows that every prime in that set has \(d_k(p)<d_k(p_*)\) for all sufficiently large \(k\). Since all maximizers lie in \(I\), none can have \(|\log p_k^*-y_*|\ge\varepsilon\). As \(\varepsilon>0\) was arbitrary, this proves (1). It sharpens the global log-scale prior, and is stronger than the preliminary Gaussian localization, while making no claim about equality between adjacent prime-grid indices or uniqueness.

## 7. Prior scope and exact source attribution

[E] Paul Erdős, *Some unconventional problems in number theory*, Astérisque 61 (1979), 73–82. Direct PDF https://www.renyi.hu/~p_erdos/1979-21.pdf , printed pp.74–75 (PDF pages 2–3). The actual rendered page 75 was visually checked for the displayed \(e^{v(1\pm\varepsilon)}\) maximizing scale and surrounding text; p.74 explicitly uses increasing distinct primes. This is the historical statement **already corrected in [ET]**. The typical scale, consecutive divisor question, and unrelated density statements are not revised.

[ET] P. Erdős and G. Tenenbaum, *Sur les densités de certaines suites d'entiers*, Proc. London Math. Soc. (3) 59 (1989), 417–438, DOI 10.1112/plms/s3-59.3.417. Actual author-archive PDF https://combinatorica.hu/~p_erdos/1989-36.pdf directly read: Theorem 1, Eq. (1.12), pp.418–419, supplies a full multiplicative saddle-point formula with \(\rho=\rho(k-1,p)\) solving Eq. (1.8); Corollary 5, printed p.420, Eqs. (1.19)–(1.20), explicitly calls the old \(\log p\sim k\) a *lapsus* and gives several terms of the corrected logarithmic peak location and height expansions. Its proof, printed pp.428–429, Eqs. (3.8)–(3.15), obtains a maximizing score relation at error \(O(y/R)\) with \(R\asymp(\log k)^2\) and then the expansion, not the \(o(1)\) log-location relative to the implicit center here. The old saddle approximation and logarithmic expansion are therefore antecedents, and our coarser (4) and logarithmic part of (5) are not priority claims. The multiplicative height in (3) is the prior saddle formula specialized to the near-diagonal center, independently recovered by the simple tilt argument. Our additional conclusions are the full Gaussian peak ratio, fixed-level localization, and especially (1), whose implicit center precision is much finer than the old fixed-order expansion; §6 supplies the stronger interpolation needed to resolve it.

[T] Gérald Tenenbaum, *Some of Erdős' unconventional problems in number theory, thirty-four years later*, https://tenenb.perso.math.cnrs.fr/PPP/Erdos-100.pdf , actual pp.9–11 (especially p.11) reproduces the 1979 statement and explicitly credits [ET] for correcting the maximizing scale, including the same sharper expansions. The 2013 survey is clear that the scale correction was already accomplished.

[C] Stijn Cambie, *Resolution of Erdős' problems about unimodularity*, Journal of Number Theory, DOI/publisher entry https://www.sciencedirect.com/science/article/abs/pii/S0022314X25002483 , preprint arXiv:2501.10333. The ordinary density recurrence and cases \(1\le k\le3\) unimodal, \(4\le k\le20\) not unimodal, are credited.

[WC] Shouqiao Wang and Davide Crapis, *A Complete Answer to Erdős Problem 690 Discovered by the Multiscalar Fields System*, arXiv:2605.08542v1, 8 May 2026. Actual Theorem 1.1, Corollary 1.2 and §§2–3 directly read at https://arxiv.org/html/2605.08542v1 . This work completes non-unimodality for every \(k\ge4\), proving a strict descent followed by later ascent via an exact first-difference test and prime-gap constructions. It explicitly identifies the same distinct-prime density and its exact recurrence (8). We do not claim any unimodality result as new. The directly viewed contents and full-text maximum keyword check did not state the corrected maximizing scale or Gaussian peak asymptotic. Current Erdős Problems sources continue to reproduce the historical \(e^{(1+o(1))k}\) maximizing scale (e.g. https://erdosproblems.ai/wiki/problems/arithmetic_functions/E0690 ), underscoring the need to distinguish this correction from the already-completed classification.

[D] Pierre Dusart, *Estimates of some functions over primes without R.H.*, arXiv:1002.0442v1, https://arxiv.org/pdf/1002.0442 , actual Proposition 6.8 (printed p.8, relative interval \(1/(25\log^2x)\)) and Theorem 6.10 (printed p.10, two-sided explicit reciprocal-prime estimate). Also actual Theorem 5.2, pp.4–5, supplies the \(O(x/(\log x)^4)\) Chebyshev function estimate used in §6. All directly checked; no RH dependency. The prime number theorem and elementary Bernoulli Fourier inversion are classical ingredients.

Fresh exact current searches on maximizing-prime scale, mode, Erdős 690, ordinal prime factor density and Wang–Crapis initially returned the historical assertion and unimodality literature. Broadened author- and French-title searches then recovered the decisive classical [ET] and [T] antecedents above, which are fully credited. No extra matching multiplicative argmax localization or explicit Gaussian peak-profile theorem was located in those searches. Raw WRS 14,045 and AIRR 5,212 title/abstract filters for Erdős 690, Crapis, and rank prime-density mode/maximizing/unimodality returned zero; the later AIRR 29-entry increment was independently scanned today and unrelated. Own untruncated local path list 86,734 had no such aliases, confirmed separately by root fresh tree. Independent comb and discovery cold audits HARD on the Gaussian core and the complete §6 multiplicative-localization delta (27,524-byte mathematical version). Root independent cold audit HARD on the complete 27,570-byte receipt version. This is a scoped priority assessment, not an absolute guarantee.
