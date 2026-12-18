# Separable derangements have sharp inverse-square logarithmic density

Let \(q_n\) be the probability that a uniform separable permutation of length \(n\) has no fixed point. There are constants \(0<c<C<\infty\) such that
\[
 \frac{c}{(\log n)^2}\le q_n\le\frac{C}{(\log n)^2}
\]
for all sufficiently large \(n\). All logarithms are natural. This identifies the exact decay order; it does not show that \(q_n(\log n)^2\) converges.

## Statement and scope

Let a finite unsigned Schröder tree T (ordered, internal degrees at least two) receive critical Boltzmann probability ρ^{|T|}/s, where |T| is its number of leaves, ρ=3−2√2 and s=1−1/√2. Put an alternating sign on its internal vertices, starting with either fixed root sign. Interpret positive nodes as direct sums and negative nodes as skew sums; a leaf is the singleton permutation. Let h_±(d) be the probability that some point of the resulting permutation has value minus position d. With natural logarithm, as |d|→∞,
$$
h_\pm(d) \sim \frac{1}{2\kappa c_G\sqrt{|d|}\log |d|}, \qquad \kappa=2\sqrt2-2,\quad c_G=\frac{1}{\sqrt{1-\rho^2}\sqrt{2\pi}}.
$$
The same analysis below establishes the sharp order of the finite conditioned derangement ratio, not its asymptotic multiplicative constant.

## Source and previous scope

Dougherty-Bliss, Galván, Polley and Shuster, [Enumerating separable derangements](https://arxiv.org/html/2608.27583v1), formulate the conditioned ratio and summarize previous bounds. The public Davis [limit proof](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/proof/), [power-law refutation](https://itsdavis.com/solved-conjectures/results/separable-derangements-asymptotic/proof/) and [logarithmic bounds](https://itsdavis.com/solved-conjectures/results/separable-derangements-limit/logarithmic-bounds/) should be checked and credited for all inputs. Those public notes state the order of the Boltzmann occupation and bound the conditioned ratio between unspecified inverse powers of log n. Here the first is sharpened to an exact equivalent and the second to matching bounds with exponent 2. We do not claim the first proof that the ratio vanishes or a first proof of the occupation order. These exact public sources were checked on 2026-12-18 UTC; no wider priority assertion is made.

## Inputs (notations matched to the cited notes)

The critical offspring law is p_0=ρ/s, p_1=0, p_k=s^{k−1} for k≥2. For the displacement shift law ν of a negative spine step (at size-biased arity k, select the continuation index uniformly and use the sum of right sibling sizes minus the sum of left sibling sizes), let G=Σ_{j≥0}ν^{*j}. The stated Green expansion is G(d)=c_G |d|^{-1/2}+O(|d|^{-1}), and G is positive, bounded and even. To check normalization: if q(θ)=S(ρe^{iθ}) with S(z)=(1+z−√(1−6z+z²))/4, then q(θ)=s−c0 e^{−iπ/4}√θ+O(θ) for θ↓0, c0=√(1−ρ²)/4. By the explicit formula ν̂=1/|1−q|²−1, 1−ν̂(θ)=a√|θ|+O(|θ|) with a=4c0. The Fourier coefficient of the singular term a^{-1}|θ|^{-1/2} is (a√(2π))^{-1}|d|^{-1/2}, using the even cosine integral and 1/(2π) inversion; the O(|d|^{-1}) remainder is justified in the cited limit proof.

Set W(d)=Σ_{k≥2}p_k[k h_-(d)−1+(1−h_-(d))^k]. Then the cited recurrences give h_+=2p_0 G−G*W and sum W=2p_0, and for d≠0 h_−=h_++W. Their sharp order (logarithmic bounds, equation (1)) gives h_±(d) ≍ |d|^{-1/2}(log |d|)^{-1}. The functions are even (inversion of the permutation preserves the root type and changes the sign of displacement), so W is even. The Taylor estimate
W(d)=κ h_-(d)^2+O(h_-(d)^3), κ=Σ_{k≥2}p_k k(k−1)/2=s/(1−s)^3=2√2−2,
uses the finite sum of third factorial moments; the Taylor remainder is uniform on [0,1]. In particular W(d) ≍ 1/(|d|(log |d|)^2). These are the only cited analytic inputs.

## Exact equivalent

For positive integers r≥3 write A(r)=Σ_{|e|>r}W(e), which is comparable to 1/log r by integral comparison. We first show
$$
h_+(r)=G(r)A(r)+O\big(r^{-1/2}(\log r)^{-2}+r^{-1}\big).
$$
Indeed subtract the stated leading term from the saturated Green representation. This gives
$$
\sum_{|e|\le r}W(e)[G(r)-G(r-e)]-\sum_{|e|>r}W(e)G(r-e).
$$
For 1≤|e|≤r/2, pair the terms at ±e. Taylor expansion of the leading Green power around r gives
|G(r)-(G(r-e)+G(r+e))/2|≤ C(e²r^{-5/2}+r^{-1}).
The summed error is O(r^{-1/2}(log r)^{-2}+r^{-1}), since Σ_{1≤e≤r/2} e²W(e)=O(r²/(log r)²) by splitting at √r, and W is summable. The term e=0 vanishes exactly. For r/2<|e|≤2r use W(e)≤C/(r(log r)²). The G(r) terms total O(r^{-1/2}(log r)^{-2}), and the G(r−e) terms have that order too by Σ_{|f|≤3r}G(f)≤C√r. For |e|>2r use G(r−e)≤C|e|^{-1/2} and sum C|e|^{-3/2}(log |e|)^{-2}. This proves the estimate. Each error is o(G(r)A(r)), so h_+(r)~c_G A(r)/√r. Also W(r)=o(h_+(r)) by the two-sided orders, giving the same equivalent for h_−.

Therefore W(r)~κ c_G² A(r)^2/r. Evenness gives A(r−1)−A(r)=2W(r), and A(r−1)/A(r)→1 by the order estimates. Hence
$$
\frac1{A(r)}-\frac1{A(r-1)}=\frac{2W(r)}{A(r)A(r-1)}\sim \frac{2\kappa c_G^2}{r}.
$$
Summing from any fixed positive starting index (sandwich the summands between (1±ε) times their equivalents) gives 1/A(r)~2κ c_G² log r. Substitute above and use evenness.


## Finite lower bound: two macroscopic branchings and a quantitative hazard

Reuse the exact finite two-macro-branch construction in §§2–3 of the cited asymptotic-refutation proof, changing its small-history probability estimate. In that construction take $J=\lfloor\delta\sqrt n\rfloor$ with $\delta>0$ a sufficiently small fixed constant; choose $j_1\in[J+1,2J]$ and $j_2\in[3J+1,4J]$ independently of the small histories. Use the negative-root shape. The first $j_1-1$ negative records are ordinary independent records, so their partial displacements before the first macro level have exactly the walk law used above. Write $P(d)=\sum_{k\ge2}k p_k(1-h_-(d))^{k-1}$, the conditional probability that all side children at one positive record miss the required displacement $d$. As in the cited argument, $P$ is bounded below by an absolute positive constant ($1-h_-$ is bounded below by the singleton or two-leaf witness, and the spine arity-two event has positive mass). Taylor expansion using the finite arity moments, together with that lower bound, gives uniformly
$$-\log P(d)=2\kappa h_-(d)+O(h_-(d)^2).$$
For $j\ge1$, $\mathbb E[h_-(S_j)^2]\le C j^{-2}\|h_-\|_2^2$ by the local probability bound, and $\|h_-\|_2<\infty$ by the occupation order. 

Let $B$ be a condition on the negative records requiring their total side size to be at most $n/400$. For any negative history in $B$, the independent positive records exclude all early hits with conditional probability $e^{-H}$. Given these exclusions and the negative history, positive records still have independent sizes with the original tail bounds enlarged by at most the uniform inverse lower bound for $P$. By taking $\delta$ smaller, their total side size is at most $n/400$ with conditional probability at least $9/10$, uniformly. For a negative size-truncation event $B$ of probability bounded below, write $H=\sum_{j<j_1}-\log P(-S_j)$. Thus the admissible small-history probability is at least
$0.9\Pr(B)\mathbb E[e^{-H}\mid B]\ge0.9\Pr(B)\exp(-\mathbb E[H\mid B])$, by conditional Jensen. The endpoint argument below chooses a suitable $B$.


All deterministic admissibility conditions in the original §3 are unchanged: at the first prescribed negative level insert the right sibling of size \(a\in[n/8,n/6]\); at the second, use the binary split into sizes \(n-L-a-t\) and \(t\in[12n/25,n/2]\). The right child at the second split must miss the line of displacement \(n-L-t-2a-S_0\), where \(S_0\) is the sum of the small negative shifts. All other side subtrees are excluded geometrically or by the early no-hit condition, as in the cited proof. For each admissible history with $L$ small side leaves, the sum of empty-line fractions over all pairs of allowable sizes is bounded below by $c n^2$, by equation (10) of the cited asymptotic-refutation proof. For each pair the product of the three unconstrained subtree counts divided by $s_n$ is at least $c' n^{-3}\rho^L$; multiplying by its actual empty-line fraction and summing gives at least $c''n^{-1}\rho^L$. The pair of macro levels is unique in a resulting tree: along the largest-child path they are the only two specified levels before and including $j_2$ with a side subtree of size at least $n/8$; all earlier small side sizes total at most $n/200$. The $J^2$ choices of levels hence multiply the probability by $cJ^2/n$ bounded below by a positive constant for fixed $\delta$. Averaging over the negative root sign costs $1/2$. This is exactly the density transfer of the cited proof, with the improved admissible-history probability substituted.

## Endpoint refinement: the lower bound $q_n\ge c(\log n)^{-2}$

We prove the lower bound at exponent 2 by a quantitative occupation estimate and by conditioning early and late parts of the negative record sizes separately.

**Quantitative occupation.** The additive Green error in the exact equivalent section is a relative $O(1/\log r)$ error compared to $c_G A(r)/\sqrt r$, by $A(r)\asymp1/\log r$. Also $h_-(r)-h_+(r)=W(r)$ makes a smaller relative error, and the Taylor expansion for $W$ gives
$$W(r)=\frac{\kappa c_G^2 A(r)^2}{r}\big(1+O(1/\log r)\big).$$
The ratio $A(r)/A(r-1)$ is $1+O(1/(r\log r))$ by the rough orders. Inverting the tail difference now gives $1/A(r)-1/A(r-1)=2\kappa c_G^2/r+O(1/(r\log r))$. Summing yields
$$h_-(d)=\frac{1}{2\kappa c_G\sqrt{|d|}\log |d|}
\left(1+O\!\left(\frac{\log\log |d|}{\log |d|}\right)\right).$$
The same holds for $h_+$.

**Quantitative fractional moment.** Use $a=\sqrt{1-\rho^2}$. For large $k$, Fourier inversion gives
$$\nu^{*k}(0)=\frac{2}{\pi a^2 k^2}+O(k^{-3}).$$
Indeed, $\widehat\nu(t)$ is real, strictly positive near zero, and uniformly of absolute value less than one away from zero. Near zero let $u=\sqrt{|t|}$, so that $\log\widehat\nu(t)=-au+O(u^2)$. The pointwise difference between the $k$th power and $e^{-kau}$ is bounded by $Cku^2 e^{-cku}$ on a fixed small interval, by the mean-value theorem for the exponential with both exponent arguments at most $-cku$. The even Fourier integral has measure $2u\,du/\pi$. Thus the error integrals are $O(k^{-3})$ and the main term is as stated. Symmetry and Tonelli give $\mathbb E G(S_j)=\sum_{k\ge j}\nu^{*k}(0)=2/(\pi a^2 j)+O(j^{-2})$. Since
$$G(d)=c_G(1+|d|)^{-1/2}+O((1+|d|)^{-1}),$$
the local supremum bound $Cj^{-2}$ gives an expected error $O(j^{-2}\log j)$ on splitting at $|d|=j^2$ (the larger values contribute $O(j^{-2})$ by total probability). Consequently
$$j\,\mathbb E(1+|S_j|)^{-1/2}=4c_G+O(\log j/j).$$

For the quantitative occupation expectation, restrict first to $j^2/(\log j)^4\le |d|\le j^2(\log j)^4$. There the quantitative equivalent yields
$$h_-(d)=\frac{(1+|d|)^{-1/2}}{4\kappa c_G\log j}
\big(1+O(\log\log j/\log j)\big).$$
The lower complementary interval can be split at $j$: its expected occupation is $O(j^{-3/2})$ for $|d|\le j$ by $h_-(d)\le C(1+|d|)^{-1/2}$ and the local supremum bound, and $O(j^{-1}(\log j)^{-3})$ for $j<|d|<j^2/(\log j)^4$ by summing $Cj^{-2}|d|^{-1/2}/\log j$. The upper complementary interval contributes $O(j^{-1}(\log j)^{-3})$ by the pointwise upper envelope and total probability. The same two estimates apply to the fractional-moment integrand divided by $\log j$, using the smaller bound there. Consequently
$$\mathbb E h_-(S_j)=\frac1{\kappa j\log j}
+O\!\left(\frac{\log\log j}{j(\log j)^2}\right).$$
The error is summable. In particular the expected sum of all occupied positive-step side trees is $2\log\log H+O(1)$, and, using again the summable squared-occupation correction, the unconditional survival hazard through $j_1-1$ has expectation $2\log\log n+O(1)$ when $j_1\asymp\sqrt n$. The hazard from $j_0=\lfloor n^{1/4}\rfloor$ up to $j_1-1$ has expected value $O(1)$, since $\log\log j_1-\log\log j_0=O(1)$ and the sum of all the errors is finite.

**Conditioning without a multiplicative hazard penalty.** Write the pre-macro hazard $H=\sum_{j<j_1}-\log P(-S_j)=H_E+H_L$ by splitting summands at $j_0$ (include $j=j_0$ in $H_E$ so it is measurable with respect to the first $j_0$ negative records). Choose the side-size event $B=B_E\cap B_L$ requiring the first $j_0$ ordinary negative records to have total side size $\le n/800$, and separately requiring the remaining negative small records to have total side size $\le n/800$. The two conditions are independent. The same critical size-tail bound yields $\Pr(B_E^c)=O(j_0/\sqrt n)=O(n^{-1/4})$, and with a fixed suitably small $\delta$, $\Pr(B_L)\ge9/10$. Since $H_E$ is independent of $B_L$ jointly with $B_E$, it follows that $\mathbb E[H_E\mid B]\le\mathbb E H_E/(1-O(n^{-1/4}))$. For $H_L$ use $\mathbb E[H_L\mid B]\le\mathbb E H_L/\Pr(B)=O(1)$. Thus $\mathbb E[H\mid B]\le2\log\log n+C$ uniformly in the chosen macro levels. The positive side-size truncation and conditional Jensen explained above now give admissible-history probability at least $c\exp(-2\log\log n)=c(\log n)^{-2}$. The exact two-macro count transfers this to the finite permutation.


## Matching upper bound: $q_n\asymp(\log n)^{-2}$

We prove the finite conditioned upper bound by a superharmonic test function for the killed size-biased displacement walk. This identifies the logarithmic power, not a limiting multiplicative constant. Combine with the endpoint lower bound above. This improves both unspecified exponents in the cited Davis logarithmic bracket.

### Jump and logarithmic generator estimates

With $a=\sqrt{1-\rho^2}$, the Puiseux expansion of the real even transform gives
$$\nu(k)=A|k|^{-3/2}+O(|k|^{-2}),\qquad A=\frac{a}{2\sqrt{2\pi}},\qquad |k|\to\infty.$$
To justify it, subtract $-a\eta(t)|t|^{1/2}$ with a smooth even cutoff equal to 1 near zero. The rest is smooth off zero and its local expansion is $1+b_1|t|+O(|t|^{3/2})$ with convergent one-sided Puiseux series to justify termwise derivatives. The second distributional derivative of the remainder is a finite signed measure (possible finite jump at zero of the first derivative, integrable $O(|t|^{-1/2})$ second derivative otherwise), so its coefficients are $O(|k|^{-2})$. For the leading term integrate once by parts in the positive-half cosine integral; the remaining leading sine integral is $a/(2\pi |k|)$ times $\int_0^\infty t^{-1/2}\sin(|k|t)\,dt$. Replacing the cutoff version with the displayed integral costs $O(|k|^{-2})$, since the away-from-zero difference vanishes near zero, tends to zero at infinity, and has integrable derivative. The other cutoff derivative term also costs $O(|k|^{-2})$. Rescaling and $\int_0^\infty t^{-1/2}\sin t\,dt=\sqrt{\pi/2}$ give the stated coefficient.

Let $\ell(x)=\log(2+|x|)$, $J\sim\nu$ and $\Delta=\ell(x+J)-\ell(x)$. For $|x|\to\infty$,
$$\mathbb E\Delta=b|x|^{-1/2}+O(|x|^{-1/2-\gamma}),\qquad \mathbb E\Delta^2=O(|x|^{-1/2}),\qquad
b=2\pi A=\frac1{2c_G},$$
for example with $\gamma=1/32$. By evenness it suffices to prove this for integer $x>0$. For the first estimate, pair positive and negative $k$. For $k\le x/2$ the paired log difference has magnitude at most $C(k/x)^2$ by Taylor's theorem on the positive half-line. For $x/2<k\le2x$ the individual differences have magnitude at most $C+\log^+(x/(2+|x-k|))$, and for $k>2x$ at most $C+\log(k/x)$. Consequently the $O(k^{-2})$ kernel error sums to $O(x^{-1})$: on the middle interval use $\sum_{|j|\le x}\log^+(x/(2+|j|))=O(x)$ by elementary integral comparison. The same division, bounding *individual* small increments by $Ck/x$, middle squared-log sums by $O(x)$, and the large log-squared tail by integration, gives the second moment estimate from $\nu(k)\le C(1+|k|)^{-3/2}$.

For the first moment's main kernel, rescale $u=k/x$; multiplying by $\sqrt{x}$ gives the Riemann sum of $A u^{-3/2}\log|1-u^2|$ with mesh $1/x$, except that the two numerator log factors are actually $1+u+2/x$ and $|1-u|+2/x$, and denominator $(1+2/x)^2$. Write $\varepsilon=x^{-1/8}$ and exclude $u<\varepsilon$, $|u-1|<\varepsilon$, $u>\varepsilon^{-1}$. Both true sums and limiting integrals from these intervals are $O(\varepsilon^{1/2}\log x)$: use the small paired Taylor bound, the middle individual-log bound (there are $O(\varepsilon x+1)$ terms each $O(\log x)$), and the large paired logarithmic bound with integrable $u^{-3/2}(1+\log u)$. The corresponding exact integrals satisfy the same order by integrating the log singularity. On the remaining intervals, replacement of the regularized logs by the limiting expression contributes $O(x^{-1}\varepsilon^{-3/2})$ after summing: each log error is bounded by $C/(x\varepsilon)$ and the average of $u^{-3/2}$ for $u\ge\varepsilon$ is $O(\varepsilon^{-1/2})$. The limiting integrand's supremum and derivative are $O(x^{1/2})$ there: derivative terms are bounded by $C(\varepsilon^{-5/2}\log x+\varepsilon^{-5/2})$. Therefore the ordinary Riemann error over intervals of total length at most $x^{1/8}$, allowing partial mesh cells at their endpoints, is $O(x^{-3/8})$. This proves the claimed generator remainder with $\gamma=1/32$.

For its constant, integration by parts on the separated intervals $(0,1-\delta)$ and $(1+\delta,\infty)$, then continuation to $\delta\downarrow0$, gives
$$\int_0^\infty u^{-3/2}\log|1-u^2|\,du
=4\,\mathrm{PV}\int_0^\infty\frac{u^{1/2}}{u^2-1}\,du
=2\int_0^1\frac{t^{-3/4}-t^{-1/4}}{1-t}\,dt =2\pi.$$
Boundary terms at zero and infinity vanish; the two near-one boundary terms cancel in the limit, as their difference is $O(\delta|\log\delta|)$ up to an $O(\delta)$ term. Substituting $t=u^2$ and reflecting the above-one half by $t\mapsto 1/t$ gives the middle-to-final expression; cutoffs after transforms differ from symmetric by $O(\delta^2)$, which changes the principal value by $O(\delta)$. Finally let $t=s^4$, obtaining $\int_0^1(t^{-3/4}-t^{-1/4})/(1-t)dt=4\int_0^1(1+s^2)^{-1}\,ds=\pi$. Thus no special-function integral is needed.

### Killing and a superharmonic function

The survival probability at a positive level at displacement $x$ is the $P(x)$ above, and the next negative increment is independent of that positive record. The killed transition is $Kf(x)=P(x)(\nu*f)(x)$ (survive at $x$, then move). We have $0<P(x)<1$ for every integer $x$, and uniformly
$$\frac1{P(x)}-1=\frac{2b}{\sqrt{|x|}\,\ell(x)}\left(1+O\!\left(\frac{\log\ell(x)}{\ell(x)}\right)\right),$$
by the quantitative occupation estimate, the arity expansion $1/P-1=2\kappa h_-+O(h_-^2)$, and $b=1/(2c_G)$. Let $V_0(x)=g(\ell(x))$, where $g(t)=t^2+D t\log t$ with fixed positive $D$ to be chosen. Since $t\ge\log2$ and $g''$ is bounded on that range, the two log-generator estimates give
$$\nu*V_0(x)-V_0(x)\le b|x|^{-1/2}\big[2\ell+D(\log\ell+1)+O_D(1)\big].$$
If $D$ is greater than twice the constant in the negative error of the displayed asymptotic for $1/P-1$, then, for large enough $|x|$,
$$(1/P(x)-1)V_0(x)\ge b|x|^{-1/2}\big[2\ell+(2D-C)\log\ell+o(\log\ell)\big],\qquad 2D-C>D.$$
Thus $KV_0(x)\le V_0(x)$ outside a finite interval. Adding one sufficiently large constant handles all remaining $x$ because $P(x)<1$ (and each $\nu*V_0(x)$ is finite by the jump tail), while preserving the preceding inequality and making $V=V_0+\mathrm{const}$ strictly positive. In particular $V(x)\asymp\log^2(2+|x|)$.

Start the walk at $x$, mark it permanently dead if a killing occurs, and put the process $V$ equal to zero after death. This nonnegative process is a supermartingale by $KV\le V$. Let $\tau_R$ be the first alive arrival at $|S|\ge R$. Optional stopping at $\tau_R\wedge H$ (define $\tau_R=\infty$ if there is no alive arrival) bounds $\Pr(\tau_R\le H\mid x)\le V(x)/\inf_{|y|\ge R}V(y)$. If instead it remains inside the interval and alive through $H$ steps, at each visited state the kill probability is at least $c/(\sqrt R\log R)$ for large $R$ by the occupation lower bound and the side-child law. Thus the probability of this event is at most $\exp(-cH/(\sqrt R\log R))$ by iterated conditioning. Choosing $R=H$ proves survival through $H$ successive positive levels is $O((\log H)^{-2})$ from $x=0$, and from the first unconditioned negative-walk state as well since $\mathbf E V(J)<\infty$. The latter is the appropriate initial position when the root sign is negative. The starting root can thus have either sign with equal estimate.

### Exact finite transfer

Use $H=\lfloor n^{1/4}\rfloor$ and record the $O(H)$ full spine steps including *all* off-spine children at each of the first $H$ positive levels. The probability that their total side size $L$ is more than $n/3$ under the independent infinite law is $O(H/\sqrt n)=O(n^{-1/4})$ by the stated (O(T^{-1/2})) side-size tail and the elementary truncation-and-union estimate of the cited two-macro proof. For each record with $L\le n/3$, the deepest residual subtree has more leaves than all recorded siblings, so the record is realized exactly by arbitrary substitution of that residual subtree along the finite largest-child spine. Its finite probability is $s_{n-L}/s_n\ge(1-C/n)\rho^L$ by the original uniform Schröder coefficient expansion. Under the infinite law, the event that there is a hit in one of the positive-level side trees is the complement of surviving these $H$ positive levels. Its intersection with $L\le n/3$ thus has probability at least $1-C(\log H)^{-2}-O(n^{-1/4})$. The exact per-record lower bound transfers this lower bound for a genuine finite hit with a multiplicative factor $1-C/n$. Hence $q_n\le C'(\log n)^{-2}$. Together with the exact lower endpoint this pins down the logarithmic exponent 2, not the limiting constant or monotonicity.
