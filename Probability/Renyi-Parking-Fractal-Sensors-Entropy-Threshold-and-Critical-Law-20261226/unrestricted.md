# Full-street comparison at arbitrary noise amplitude

Independent proof check, 26 December 2026. The fixed-list screening argument in the manuscript passes this check. The result below strengthens the informative case by bounding the discrepancy at all amplitudes and for all list sizes. The argument uses the quantitative local approximation in the [imperfect-observation study](../Renyi-Parking-Imperfect-Observation-Bayes-Recovery-and-Pixel-Alignment-20261226/README.md). These are proposed mathematical proofs.

## 1. Check of the screening proof

The labels must remain in their original spatial order, even if the measured positions are very far from the street. With this convention the coarse digits can be disclosed and subtracted exactly. They are independent of all parking variables and all remaining noise digits. The resulting experiment is precisely the smaller-amplitude experiment with independent extra information. For a fixed list size and a fixed positive cutoff, the phase argument gives the desired upper bound.

In the informative case let $k(x)=1/(x_1+x_2)$ on the open positive quadrant and zero elsewhere. Write $r=x_1+x_2$ there. Let $Y_n=x+aB^nD$, let $\pi_n$ be the one-point rate posterior evaluated at $Y_n$, and let $p_R(Y_n)=\pi_n((0,R])$. All mark tests are taken at the current finite parameters.

* The fractional moment bound for $\pi_n((U,\infty))$ follows from the discarded-scale estimate in Section 2 below. For $r\le R$ and $U\ge C R$, all corrections using only the fine digits through depth $\lfloor\log_B U\rfloor-C'$ have rate at most $U$. The exceptional cases near a coordinate axis have integrable negative powers under $k(x)dx$.
* For retention at the upper boundary of $(0,R]$ one must omit a small neighborhood of $r=R$ as well as the axes before asserting a positive uniform numerator. Exhaustion by compact subsets of the open triangle does this. On an interior compact a fixed extra matching prefix has uniformly positive mass. The denominator is tight by summability of its fine-end expansion. The excluded boundary has zero signal measure.
* Conditional on a Poisson mark, the true and posterior rates can be made independent draws from the same law. This yields the stated identity exchanging rates at most $R$ with those above $U$. All integrals involving an indicator of rates at most $R$ are finite. Actual large-rate contamination needs only a one-triple marginal estimate, so overlap of the errors among neighboring triples causes no problem.
* In the street nonpeak bound, the omitted physical free lengths below $L^{-4}$ cost $O(L^{-3}\log L)$ after scaling and summing over the street. On the remaining domain the ratio to $k(x)$ is at most $Cr\log^2 L/L$. Splitting at $\sqrt L$ works because the posterior exchange estimate above $\sqrt L$ beats every power of $\log L$.
* For fixed $U$ the true widths with their splits can be retained in the active-gap approximation itself. Triples of retained centers are disjoint except on an event of probability tending to zero. Attaching their independent noise by a Markov kernel preserves the TV estimate even with arbitrarily large shifts. The kernel need not be continuous, and TV convergence of positions in their original spatial order is unnecessary. A rule on the multiset can carry indices as labels. Unobserved true rates are used to bound the error and are never revealed by this rule.
* When the actual target is a conditional law of clocks given the true layout, replacing the clocks beyond the cutoff window by empty symbols and replacing the other laws by independent clocks must be justified in mean conditional TV. The peak argument from the companion study does this. It allows testing any reported probability law, including the product decoder on a subset of labels. Extra false retained points can be deleted in the comparison whenever the probability of any such point is negligible.

## 2. A quantitative improvement without a hard screen

Suppose $B>3$, $0<p<1$, and $\delta=\log B-H>0$, where $H$ is the entropy of the digit $Z$ of $D$. Denote its positive atom probabilities by $p_v$ and their minimum by $p_{\min}$. Let

$$
 \psi(s)=\mathbb E[(Bp_Z)^{-s}],\qquad
 \beta=\frac{|\log p_{\min}|}{\log B}.
$$

Fix $0<s<1$ so small that $s\beta<1$ and $\psi(s)<1$. The latter is possible because $\psi'(0)=-\delta$. Put $\eta=-\log_B\psi(s)>0$. In a coupling of a fine experiment at amplitude $aB^m$ and a noisier one at amplitude $aB^n$, $0\le m\le n$, $1\le a\le B$, use

$$
 Y_j=x+aD^0+a\sum_{i=1}^j B^{i-1}Z_i,\qquad
 P_j=\prod_{i=1}^j p_{Z_i},\qquad
 S_j=-\log P_j-j\log B .
$$

The digit sequence and $D^0$ are independent. The unnormalized rate measure at $Y_j$ divided by $P_j$ is $\Lambda_j$, with mass $L_j$ and posterior $\pi_j$. Its successive increments are nonnegative, since the matching digit recovers the preceding measure. For the two experiments write

$$
 \pi_n=\theta\pi_m+(1-\theta)\rho,\qquad
 \theta=\frac{L_m}{L_n}
  =\frac{P_n}{P_m}\frac{m_m(Y_m)}{m_n(Y_n)}.
$$

Here $m_j$ is the Poisson observed intensity density at amplitude $aB^j$. In particular $\theta$ is a function of $Y_m$ and the additional coarse digits alone. This measurability is essential in the next exchange of the true and posterior rates.

For $R\ge1$ write $\bar\pi_j$ for the distribution in which rates above $R$ are sent to a single absent symbol. If $B^m\ge C R$ then

$$
 \int k(x)\,\mathbb E\,d_{\rm TV}(\bar\pi_m,\bar\pi_n)\,dx
 \le \frac{C}{1-\psi(s)} R^{1+s} B^{-\eta m}. \tag{1}
$$

To see this, let $b_j=\pi_j((0,R])$. The mixture identity bounds the clipped TV distance by $(1-\theta)b_m+b_n-\theta b_m$. Both $b_j$ integrate to $R$ under the coupled intensity. Since the additional coarse digits are independent of the entire fine experiment, the integral of the displayed bound is

$$
 2\int k(x)\,\mathbb E[(1-\theta)b_m]\,dx
 =2\int_{r\le R} k(x)\,\mathbb E[1-\theta]\,dx . \tag{2}
$$

On $r\le R$ put $h(x)=\min(1,x_1,x_2)$. Matching enough digits in the residual error $D^0$ to within $h(x)/(2a)$ gives $L_0\ge c h(x)^\beta/R$. Indeed the chosen cylinder has mass at least $c h(x)^\beta$ and the corrected rate is at most $R+1$. From the separated shells at levels $j>m$,

$$
 1-\theta
 \le\min\left\{1,\frac{C R}{h(x)^\beta}
                          \sum_{j=m+1}^n e^{S_j}\right\}.
$$

Use $\min(1,t)\le t^s$, subadditivity of the power $s$, and $\mathbb E e^{sS_j}=\psi(s)^j$. The integral of $h(x)^{-s\beta}$ against $k(x)\,dx=dr\,dV$ over $r\le R$ is at most $C R$, because both $\int_0^1 u^{-s\beta}du$ and $\int_0^1\min(V,1-V)^{-s\beta}dV$ are finite. This proves (1). The estimate is zero when $m=n$, regardless of the restriction on $R$.

## 3. Summing over actual labels

Let $\widehat Y_m$ be the full fine street photograph obtained by granting the $n-m$ coarsest bits of each car's error. Let $F^+$ consist of this fine image and those bits. Let $F$ be the original noisy photograph. In particular $F$ is determined by $F^+$. The adjacent gap shifts in any one triple have exactly the coupling just used, with $Y_m,Y_n$ obtained from the corresponding two images. No joint independence across actual triples is used in (3) below.

For each interior index use the two clipped one-point posteriors of (1) as functions of its marks. At the two wall indices use the absent symbol in both. Write $Q_m,Q_n$ for the respective products across indices. They are comparison kernels. The actual posterior need not factor. By product TV, the expected discrepancy is bounded by a sum of one-site expectations. The three-car bound on the summed intensity in $x$ coordinates is

$$
 C k(x)+\frac C L
 (1+|\log(x_1/A)|)(1+|\log(x_2/A)|),\qquad 0<x_i<A .
$$

This is the integrated triple bound of the companion paper including the two end strips. In the second term omit $x_i/A<L^{-4}$ at cost $O(L^{-3}\log L)$. Else the entire bound is at most $C(1+\log L)^2 k(x)$ because $r\le2A$. As a result,

$$
 \mathbb E\,d_{\rm TV}(Q_m,Q_n)
 \le C L^{-3}\log L+
 C(1+\log L)^2(1-\psi(s))^{-1}R^{1+s}B^{-\eta m}. \tag{3}
$$

Only the left side of (3) uses street variables. Equation (2) is applied under Poisson intensity after domination. Treating the actual street rate as a fresh draw from the Poisson posterior would be unjustified.

## 4. Decision consequence

Let $0<\gamma<1/2$ and choose $m=\min(n,\lfloor\log_B(L^\gamma/a)\rfloor)$ for large $L$ and $\lambda=aB^n\ge1$. Set $R=C_0(1+\log L)^2$ with $C_0$ large. When $n>m$, $B^m\asymp L^\gamma$, so (1) and (3) apply. When $n=m$ there is no discrepancy. Write $\Delta_m=(1+aB^m)^2(1+\log L)^{10}/L$.

The following details explain how to use the comparison kernels.

1. Under $F^+$, the conditional law of all the clipped true rates, treating the wall indices as absent, differs from $Q_m$ in expected TV by $O(\Delta_m)$. Apply the local posterior lemma in the companion paper at the reduced amplitude with measured window $W=C_1(R+aB^m)$. It lies below $\sqrt L/(1+\log L)^3$ for large $L$, and outside the window a bounded displacement makes the true rate and every compatible posterior rate larger than $R$. The extra disclosed bits are independent of the reduced problem. Clipping selected rates is a contraction.
2. For the last index, use independent clocks at the clipped true rates, assigning no winner if none remain. The replacement of the actual objective by this one costs $O(\Delta_m)$ uniformly in the list size. One way to see this is to use the peak bound on the exact window $r\le R$. By conditional time domination and the exact small-rate approximation, the probability of a winner outside the window is $O(R^2(1+\log L)^6/L)$ plus a term smaller than $L^{-2}$ for $C_0$ large. For example compare the maximum with time $1/(10\log L)$ in scaled units. Wall labels with $r\le R$ cost $O(R/L)$. For the conditional history target at fixed $\tau>0$, the expected nonempty tail is at most $C_\tau (R+1)e^{-\tau R}$ by the linear small-rate bound. Together with the same peak and wall errors this costs $O_\tau(\sqrt{\Delta_m})$ in expected affinity.
3. The bounded score of **any** action for this clipped independent-clock problem depends only on the clipped rates. For the list, take its conditional chance of capturing the winner. For history, take its affinity with the product of censored clocks at the clipped rates. Step 1 and (3) permit replacing the conditional law given $F^+$ by $Q_n$ at the sum of the corresponding TV costs. The latter kernel is $F$-measurable. Conditional optimization based on it therefore gives the same optimum with $F$ or $F^+$. For lists a maximizing action is obtained by sorting the conditional winning probabilities. For affinity use the normalized square of the conditional mean square root. This bounds the extra value of all disclosed bits by twice the uniform replacement cost.
4. The smaller-amplitude street optima differ from the smaller-amplitude Poisson optima by the known $O(\Delta_m)$ and $O_\tau(\sqrt{\Delta_m})$ bounds. To compare the two Poisson problems, freely attach independent coarse digits to the fine marked process, retaining each point's label. Condition on the fine marks and the additional digits. The fine clipped posterior is exactly a product. Apply the same argument with (1) in place of (3), plus the exponentially small clipping costs. Products on countably many points are covered by summing the single-site TV discrepancies, whose integral is finite. The clipped kernels put probability one on finitely many nonabsent sites since their expected counts are $R$.

Consequently for fixed informative $B,p$ and fixed $\tau>0$, uniformly over $\lambda\ge1$ and positive integers $K$,

$$
 \begin{aligned}
 |S_{L,K}-\mathcal S_K(\lambda)|&\le
 C\big[L^{2\gamma-1}(1+\log L)^{10}
      + L^{-\gamma\eta}(1+\log L)^{4+2s}\big],\\
 |A_L(A\tau)-\mathcal A(\lambda,\tau)|&\le
 C_\tau\big[L^{\gamma-1/2}(1+\log L)^5
      +L^{-\gamma\eta}(1+\log L)^{4+2s}\big].
 \end{aligned}
$$

The constants can include $(1-\psi(s))^{-1}$. Taking $\gamma=1/(2+\eta)$ in the first bound and $\gamma=1/(2+2\eta)$ in the second gives powers $L^{-\eta/(2+\eta)}$ and $L^{-\eta/(2+2\eta)}$ up to logarithms. The argument works for arbitrary growth of the exact real noise amplitude, with the spatial labels preserved.

There is also a moving-base consequence for fixed $p$ with $B_*>3$. As $\delta=\log B-H\downarrow0$, take $s=\delta/\sigma^2$. Then $1-\psi(s)\sim\delta^2/(2\sigma^2)$ and $\eta\sim\delta^2/(2\sigma^2\log B_*)$. Other constants can be kept uniform by choosing $B$ in a compact neighborhood of $B_*$ and $s\beta<1/2$. For instance with $\gamma=1/4$, if $\delta^2\log L/\log\log L\to\infty$, the discrepancies are $o(\delta)$ at any amplitude. Thus the sharp onset equivalents apply under this condition and $\delta\sqrt n\to\infty$, even for superpolynomial noise amplitudes.
