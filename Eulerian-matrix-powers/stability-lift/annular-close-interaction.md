# Exact middle sign in the unweighted Eulerian-square annulus

**Scope.** This is one effective local sign theorem, not the full annular count. It applies for every integer \(n\ge1121\) and every real \(v\) in \([\sqrt{3n}-1,n/11]\), including arbitrarily close pairs, subject to the explicit phase and product hypotheses below. It supplies neither outer signs nor ordering of successive event groups. In particular it does not, by itself, extend the verified consecutive rows.

## 1. Statement and conventions

Let \(A(n,x)\) be the shifted Eulerian triangle (\(1\le x\le n\)), \(E_n(X)=\sum_x A(n,x)X^x\), \(P_n(X)=\sum_x A(n,x)E_x(X)\), and \(U_n(Z)=Z^nP_n(1/Z)\). Put \(I=I(v),H=H(v)\) for the unique physical solution
\[
 n/I=v+\log H,\qquad H=(n+1-I)/v .
\]
Choose integers \(k,l\) with \(|k-I|,|l-H|\le1\); put \(p=n+1-k,\sigma=1/l\), and write
\[
 \eta=n\log(1+1/k)-v-\log l,\qquad
 \theta=p\log(1+1/l)-v .
\]
For \(j\ge1-k,s\ge1-l\), let
\[
 a_j=(1+j/k)^n e^{-j(v+\log l)},\qquad b_s=(1+s/l)^p e^{-sv}.
\]
Let \(f=\sum_j(-1)^j a_j\), \(g=\sum_s(-1)^s b_s\). These are the two frozen one-dimensional factors, using the lower-index corner \((k,l)\) as their positive magnitude reference, so \(a_0=b_0=1\), \(a_1=e^\eta,b_1=e^\theta\). Write \(W(x,y)=x^ny^{n+1-x}e^{-v(x+y-2)}\).

**Theorem.** If \(|\eta|,|\theta|\le1/3\) and \(fg\le0\), then
\[
 \frac{U_n(-e^{-v})}{(-1)^{k+l-2}W(k,l)}
 < -\frac1{60l}.
\]
In particular, this handles either exact individual model zero (including coincident zeros) as long as both log-equality phases stay in the box. It also handles any point between the two model zeros where the two frozen factors cross once and in the same orientation; that orientation condition implies \(fg\le0\). The theorem does not assert existence/uniqueness of a particular nearby model zero, nor assert that any pair definition automatically lies in this box.

## 2. Uniform physical saddle and Eulerian error

Throughout, \(v>1.7\sqrt n\) and \(v>56.9\), \(n/v<.59\sqrt n\), \((n+1)/v<.591\sqrt n\). Also \(\log(.591\sqrt n)\le v/16\), by the bound at \(n=1121\) and differentiation with respect to \(\sqrt n\). A direct description of the saddle is to maximize the logarithm \(\Phi=\log W\) in \(y>0\) at \(y=H_x=(n+1-x)/v\), for \(1\le x\le n\). With \(\Psi(u)=u-1-\log u\), this gives
\[
 \Phi(x,y)=F(x)-(n+1-x)\Psi(y/H_x),\qquad
 F'(x)=n/x-v-\log H_x,\quad
 F''(x)=-n/x^2+1/(n+1-x).
\]
On \(x\le n/2\), \(F''\le -n/(2x^2)\). At \(x=10\) the derivative is positive since \(n/10-v\ge n/110\) while \(\log H_x\le v/16\le n/176\). At \(x=n/v\) the derivative is negative since \(H_x>10\); the latter follows from \(n/v\ge11\), \(n/v^2<1/2.89\). Thus \(10<I<n/v\), \(10<H\le(n+1)/v\); from the two equations \(I<H\) because \(\log H>1\). The near-range identities used below are
\[
 F(x)-F(I)\le-(n/2)\Psi(x/I)\quad(x\le n/2),\qquad
 \frac{n}{I}\le \frac{17}{16}v,\quad \frac{n}{H}\le \frac{33}{32}v.
\]
The first comes by integrating the second-derivative inequality at the critical point \(I\). The other two use the saddle equations and \(I<.59\sqrt n\).

Taylor's theorem around \((I,H)\) gives the signed-reference logarithmic loss \(R=\Phi(I,H)-\Phi(k,l)\le .132v\). Indeed the magnitudes of the second derivatives along the segment are bounded by \(n/(I-1)^2,\ n/(H-1)^2,\ 1/(H-1)\) for its two diagonal and its mixed derivatives. The first two are at most \((17/16)(10/81)v\) and \((33/32)(10/81)v\), respectively, and the mixed derivative contributes at most \(1/9\). Also, writing \(A=n/I^2\ge2.89\), the same argument gives \(R<1.5A\), because both diagonal magnitudes are bounded by \((100/81)A\). We use the two different upper bounds in distinct estimates.

For positive integers in the triangular domain \(x+y\le n+1\), the pure-power sum at \(-e^{-v}\) replaces each factor of the actual reversal by the corresponding power. The exact Eulerian inequality used is
\[
 0\le u^N-A(N,u)\le (N+1)(u-1)^N
 \quad(1\le u\le N).
\]
For example the Worpitzky identity \(u^N=\sum_{j\le u}A(N,j)\binom{N+u-j}{N}\) proves both bounds: for \(j<u\) the binomial is at most \(N+1\) times the corresponding one for \(u-1\). On the local region \(x\le2I,\ y\le2H_x\), each relative error is at most \((n+1)e^{-v/2}\), so the product error is at most \(2(n+1)e^{-v/2}W(x,y)\). Outside it the product error is at most \(W(x,y)\).

The total pure weight divided by \(W(I,H)\) is at most \(36\). Indeed, on \(x\le n/2\) the outer profile is bounded by \(\exp[-(n/2)\Psi(x/I)]\); for \(x\le2I\) this is a Gaussian with coefficient at least \(2.89/16\) in \((x-I)^2\), using \(\Psi(u)\ge(u-1)^2/8\) on \(0<u\le2\). The sum of a translated unit-peak Gaussian on the integer lattice is at most its integral plus one, by unimodality. For \(x>2I\) up to \(n/2\), the extra geometric tail is less than 1 since \(\Psi(2)>.3\), \(\Psi'(u)\ge1/2\) for \(u\ge2\), and \(n/(4I)\ge v/4\). Hence the outer profile sums to less than 7. The conditional \(y\) profile for each such \(x\) likewise sums to less than 5, since the Gaussian coefficient is \(v^2/(8(n+1-x))\ge2.89/8\) and its far tail ratio is at most \(e^{-v/2}\). For \(x>n/2\) in the triangular domain, \(W(x,y)\le n^{2n}e^{-v(n/2-2)}\le e^{-n}\), because \(2\log n\le v/4\) at \(n=1121\) and thereafter by differentiation. Since \(W(I,H)\ge W(1,1)=1\), this last portion contributes less than 1.

Every cell outside the stated local region, including \(x>n/2\), is at most \(e^{-.15n}W(I,H)\): the marginal profile when \(x>2I\), or the conditional penalty when \(y>2H_x\) and \(x\le n/2\), suffices. Consequently the difference between the normalized actual and pure-power values has absolute value at most
\[
 72(n+1)e^{-.368v}+n^2 e^{-.15n+.132v}<\frac1{700l}.
\]
For the inequality, use \(l\le(5/8)\sqrt n\) and \(v\ge\sqrt{3n}-1\) in the first term, and \(v\le n/11\) in the second; the resulting upper bounds after multiplication by \(l\) decrease for all \(n\ge1121\). The supplied checker bounds the two endpoint contributions by .00133 and .0000001, respectively.

## 3. The cancelled interaction tail

At \(x=k+j,y=l+s\), the exact pure weight divided by \(W(k,l)\) is \(a_jb_s C(j,s)\), where \(C=(1+s/l)^{-j}\). Subtracting \(fg\) gives the signed weights \(a_jb_s(C-1)\) in the valid triangular domain, and the missing-product weights \(-a_jb_s\) outside that domain. For all valid \(j,s\),
\[
 l|C-1|\le |j|\,l|\log(1+s/l)|(1+C)\le 4|j|s^2(1+C).
\]
For \(l+s\ge l/2\), the log factor is at most \(2|s|\); otherwise \(l<2|s|\), \(l+s\ge1\), so it is at most \(l\log l\le 2|s|\log(2|s|)\le4s^2\). This inequality bounds the tails after cancellation, **relative to \(1/l\)**, instead of bounding the two signed factors separately with uncontrolled absolute errors.

Here are quantitative details giving a \(10^{-8}/l\) upper bound on the total discarded signed interaction magnitude. For the joint pure terms on \(x\le2I,\ y\le2H_x\) use the Gaussian estimates from §2. Since \(H_x-H=-(x-I)/v\) and \(v^2\ge(256/289)n A\), the combined penalty from the peak is at least
\[
 \frac{A}{19}[(x-I)^2+(y-H)^2].
\]
Indeed the outer term contributes \(A(x-I)^2/16\); the inner term contributes at least \((32/289) A(y-H_x)^2\), and \((y-H_x)^2\ge (y-H)^2/2-(x-I)^2/v^2\).

For the separable positive weights \(a_jb_s\), their continuous peak coordinates are \(\widehat I=n/(v+\log l)\) and \(\widehat H=p/v\). One has \(|\widehat I-I|<.04\), \(|\widehat H-H|<.02\): use \(|\log(l/H)|\le1/(H-1)\), \(I/v\le1/2.89\), and \(|k-I|\le1\). The normalizing loss from this peak is again \(<1.5A\), by Taylor's theorem with distances at most 1.04 and 1.02 and both second derivatives at most \((100/81)A\) in magnitude. The same Gaussian estimate on \(x\le2\widehat I,\ y\le2\widehat H\) holds around this new peak with coefficient at least \(A/10\) in each variable: \(n/(8\widehat I^2)\ge A/[8(1+.04/10)^2]\), while \(p/(8\widehat H^2)=v^2/(8p)\ge(32/289)A\).

Thus, for either joint or separable weights in their respective regions, put \(Z=(|j|-2)_+^2+(|s|-2)_+^2\). When \(\max(|j|,|s|)\ge25\), the weights divided by the reference are at most \(\exp(1.5A-AZ/19)\le e^{-3Z/40}\), since \(A\ge2.89\) and \(Z\ge529\). Set \(T=\sum_{m\in\mathbb Z}(1+m^2)\exp[-3(|m|-2)_+^2/40]\) and \(T_{25}\) its part with \(|m|\ge25\). The direct estimates \(T<10000,\ T_{25}<10^{-14}\) follow from \(\sum_{|m|\le24}(1+m^2)=9849\) and
\[
 T_{25}\le \frac{2\cdot626\, e^{-1587/40}}{1-2e^{-69/20}}<10^{-14}.
\]
For this last display use \((23+r)^2\ge529+46r\) and \(1+(25+r)^2\le626\cdot2^r\). The two elementary exponential bounds used here are independently checked in the source. Thus the scaled discarded local tail of the interaction, counting both weights and both ways to leave the square, is at most \(16TT_{25}<1.6\cdot10^{-9}\).

The finite joint terms outside their Gaussian region contribute at most \(4n^5e^{-.135n}\) to the scaled tail by the bound \(e^{-.15n}\) from §2 and \(1.5A\le.015n\). For the product weights outside their Gaussian region, a direct geometric bound gives \(4(3n)^4 e^{-.279n}\) after the normalization and any polynomial weight of total degree \(\le3\), before the factor 4 in the interaction inequality. In detail, the one-dimensional relative peak factors are \(e^{-n\Psi(x/\widehat I)}\) and \(e^{-p\Psi(y/\widehat H)}\). Beyond twice their respective centers use \(\Psi(2)>.3\) and slope at least \(1/2\); both centers satisfy \(2\widehat I,2\widehat H<n\), the adjacent tail ratio is at most \(e^{-v/2}<1/4\), and \(p\ge.982n\). Each full degree-\(m\) weighted sum with weight at most \((x+n)^m\), \(m\le3\), is bounded by \((3n)^{m+1}\); its far part by \(2(3n)^m e^{-.294n}\). This follows by splitting at twice the center and using \((3n+r)^m\le(3n)^m2^r\). The factor \(e^{.015n}\) accounts for peak normalization. Missing product cells \(x+y\ge n+2\) lie outside this region and add at most an extra factor \(l\le n\) in the same estimate. Both the finite and product combined bounds decrease in \(n\ge1121\) and are each certified less than \(10^{-11}\) at the endpoint. The asserted total \(10^{-8}/l\) follows.

## 4. The exact finite core calculation

The phase inequalities improve the right-hand proximity to \(k\le I+1/5\), \(l\le H+3/20\). If \(k\ge I\), then \(n/k-n/I\ge\eta+\log(l/H)\ge-1/3-1/9\) and \(k/I\le1.1\), giving \(k-I\le (4/9)(1.1)/2.89<1/5\). If \(l\ge H\), then \(v(l-H)\le l/3+1\) by the definition of \(\theta\); the previous bounds \(l\le(n+1)/v+1\) and \(v\ge1.7\sqrt n\) yield \(l-H<3/20\). Put \(\alpha=n/k^2,\ \beta=p/l^2\). Using \(n/v\ge11\) and \(p\ge.982 n\), the rounding estimates give \(\alpha,\beta\ge11/4\): the lower bounds are \(2.89/(1+.2/11)^2\) and \(2.89(.982)/(1+1/1121+.15/11)^2\), respectively. Also \(k,l\ge10,\ p\ge1000\); the \(|j|,|s|\le24\) core fits in \(x+y\le n+1\) whenever the coordinates are positive.

For any \(k\ge10\), the log-weight normalized by \(\eta j\), divided by \(\alpha\), is bounded above by \(L(j)\), where
\[
 L(j)=-j(j-1)/2\quad(j\le0),\qquad
 L(j)=-\sum_{t=1}^{j-1}\frac{400t}{21(21+2t)}\quad(j\ge1).
\]
For \(j=-q\le0\), the successive adjacent differences of \(x\mapsto\log x\), including the difference between the first left and right ratios, differ by at least \(1/k^2\) in magnitude: explicitly the first uses \(-\log(1-1/k^2)\), then each successive second difference to the left is at least this large. For \(j>0\), \(r=1/k\), the negative of each normalized adjacent log difference for step \(t\ge1\) is
\[
 t\int_0^1[(1+ur)(1+(t+u)r)]^{-1}\,du
 \ \ge\ \frac{t}{(1+r/2)(1+(t+1/2)r)}.
\]
The inequality follows by convexity of the integrand and Jensen's inequality. Bound \(r\le1/10\). This same \(L\) applies to the \(b\) weights.

The negative \((1,1)\) contribution is exactly \(-e^{\eta+\theta}/[(1+\sigma)l]\). Discard every other negative core contribution. Divide the remaining terms by the magnitude of this contribution. Core cells with \(j s=0\) contribute nothing; other cells can make a positive contribution precisely when the parity of \(j+s\) is even for mixed signs, odd for equal signs. For equal signs, \(l|C-1|\le |js|\) by the Bernoulli inequality or a one-derivative bound. For \(j=-q<0,\ s>0\), \(l|C-1|\le q s C\) and \(C=(1+s/l)^q\le e^{q s/10}\). For \(j>0,\ s=-q<0\), \(l|C-1|\le j q C\). Absorb \(C\) by replacing \(p\log(1-q/l)\) by \((p-j)\log(1-q/l)\) and paying \(j q\log(1+1/l)\le j q/10\) for the linear normalizing term. The same \(L(s)\) estimate holds with \(p-j\ge(39/40)p\), valid because \(p\ge1000,\ j\le24\). Therefore each surviving ratio is at most
\[
 \frac{11}{10}|js|\exp\left(
 \frac{|j-1|+|s-1|}{3}+\frac{11}{4}L(j)+dL(s)+\frac{|js|}{10}\mathbf 1_{js<0}
 \right),
 \quad
 d=\begin{cases}429/160& j>0,\ s<0,\\11/4&\text{otherwise.}\end{cases}
\]
The provided exact checker sums this estimate over the full square, including formally invalid indices as extra nonnegative contributions. There are 1152 cells; their sum is less than \(955/1000\). The checker uses rational exponents only and upward dyadic bounds for each exponential, based on \(e^z\le(1-z/M)^{-M}\) for \(z\le0\), \(M=2^{16}\), repeated outward integer squaring, and \(e^{-40}<2^{-56}\) for a preliminary large-argument peel. No floating point data are premises. The recorded upward sum is .954435.

Finally, \(e^{\eta+\theta}\ge e^{-2/3}>1/2\) (for example \(\log 2=2\operatorname{atanh}(1/3)>2/3\)). Thus the retained negative margin exceeds \((45/1000)(5/11)/l\). Subtract \(10^{-8}/l\) for the cancelled tail and \(1/(700l)\) for Eulerian replacement and use \(fg\le0\); the strict margin still exceeds \(1/(60l)\).

**Replay.** Copy the companion source as `verify_annular_interaction.js` and run `node verify_annular_interaction.js`. The receipt is deterministic and independent of every finite Eulerian row certificate. This is a locally normalized sign test only; to infer annular real-root counts, still establish boundaries with the appropriate outer signs, in-order assignment of all events to separated tests, and the endpoint match.
