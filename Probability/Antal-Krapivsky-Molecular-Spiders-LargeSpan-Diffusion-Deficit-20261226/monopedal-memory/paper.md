# First-departure memory: exact leading MSD correction in d=1,2 and planar range second-order coefficient

26 December 2026. Two independent cold mathematical and primary-source audits passed. Exact frozen audit source SHA256: c13f2c36304f4ef43edc3a8becdf631ea67510008b414f16e427df6bd1c0ccde. Priority remains provisional; no external peer review or complete formal verification claimed. Primary Antal–Krapivsky, *Molecular spiders on a plane*, PRE85 061927 (2012), DOI10.1103/PhysRevE.85.061927, arXiv:1204.6429v2, §V.A pp7–8 Eqs(22)–(23). Source explicitly says these fitted correction forms lack theoretical justification. We prove actual one-leg process MSD next coefficient in d=1 and 2, and planar range next coefficient. We do not prove the distinct multi-pedal memory corrections Eq(24) or the one-dimensional constant correction of mean range Eq(23). This is same source research program, not separate inflated count.

Rate convention is important: 2012 text p7 lines715–717 literally assigns rate 1 to fresh substrate and r to visited product, while subsequent lines say r<1 is easier product detachment and that slower fresh sites reduce displacement; these are reversed relative to that intended physical picture and the cited 2007 primary arXiv:0705.2596 §I and §II.A, which unambiguously define per-direction rate r on first departure and 1 on previously visited sites. We use the actual intended slowdown \(r=\text{fresh}/\text{old}\), with old rate one. The result holds for every \(r>0\), including opposite convention acceleration, hence also describes the literal 2012 rate assignment by rescaling old rate and inverse ratio, as specified below. No accepted erratum claim.

Prior explicitly credited: 2007 Antal–Krapivsky exact 1D cover-time first two moments/leading range, and observation fixed memory irrelevant at leading order recurrent d (their §V proposes 2D). Classical unmodified planar range expansion from F. van Wijland, S. Caser, H. J. Hilhorst, J.Phys.A30 (1997) 507, DOI10.1088/0305-4470/30/2/017, arXiv:cond-mat/9609018, direct Eqs(4.22),(4.24) p14 and source's Eq(13), gives baseline numerical constant; no priority claim for that constant or random-walk range LLN. Ordinary SRW recurrence and time-change arguments are classical. The distinct contribution is the explicit memory-dependent second coefficients, in particular rigorous expectation comparison of a terminal random clock with deterministic time shifts at the smaller \(t/\log^2t\) scale. Conventional searched source/title/random-walk first-visit slowdown corrections and direct paper sources; no identical planar formula found. Specialist comprehensive priority unverified. Live exact source gate 1204.6429 absent before program, parent aware of publication hold. No physical experiment claim.

## 1. Statement

Let \(X_t\) be nearest-neighbor walk on \(\mathbb Z^d\), starting at 0, with per-available-direction rate \(r>0\) during the interval from its first arrival at a site until its first departure, and rate one from that site on every later visit. Here all sites initially fresh and each leg jump direction remains uniform; the one-legged particle has no exclusion constraint. Write \(c=r^{-1}-1>-1\). Let \(\mathcal R_t\) be the distinct sites visited by time t, count starting site. For fixed r:
\[
 \boxed{\begin{array}{ll}
 d=1:& E|X_t|^2=2t\left(1-\dfrac{2c}{\sqrt{\pi t}}+o(t^{-1/2})\right),\\[1mm]
 d=2:& E|X_t|^2=4t\left(1-\dfrac{\pi c}{\log t}+o(1/\log t)\right).
 \end{array}} \tag{1}
\]
In \(d=2\),
\[
 \boxed{\displaystyle
 E\mathcal R_t=
 \frac{4\pi t}{\log t}
 \left(1-\frac{\log32+\gamma-1+\pi c}{\log t}
 +o(1/\log t)\right), }\tag{2}
\]
where \(\gamma\) is Euler's constant. These are the exact source Eq(22) coefficients \(a_1(r)=2(r^{-1}-1)/\sqrt\pi\), \(a_2(r)=\pi(r^{-1}-1)\), and planar Eq(23) coefficient \(c_2(r)=\log32+\gamma-1+\pi(r^{-1}-1)\) with leading \(D=1,A_2=4\pi\), under intended old-rate-one convention. Both memory adjustments are positive for \(r<1\) and monotone in slowdown, as expected. At r=1 recover the exact unmodified MSD and prior range. If old rate is \(b>0\), fresh \(a>0\), replace r by \(a/b\) and t by bt in (1),(2). Thus literal printed 2012 assignment a=1,b=r_printed<1 yields \(D=b\) and memory correction \(c=b/a-1<0\), corresponding to fresh acceleration relative to old, not intended slowdown.

## 2. Exact clock coupling and baseline estimates

Let \(W_s\) be ordinary continuous-time SRW of per-direction rate one, with total jump rate \(\lambda=2d\), and ordinary range \(R_s\). Let \(F_s\) be its indicator that the currently occupied site is still on its initial holding interval (never yet departed), and \(A_s=\int_0^s F_u\,du\). Let \(D_s\) denote number of completed first departures from distinct sites. All visited sites except possibly the currently occupied first-arrival site have already been departed. Thus
\[
 D_s=R_s-F_s,\qquad M_s=D_s-\lambda A_s
\]
is a compensated counting martingale, with predictable bracket \(\lambda A_s\). At jump instants choose the right-continuous convention for the indicator after the jump, and its predictable left-limit in the compensator; the Lebesgue integral is unaffected. Genuine fresh time is measured in the baseline process.

Define continuous strictly increasing clock \(T(s)=s+c A_s\), slope \(1+c=r^{-1}\) on fresh intervals and one otherwise, and let \(\tau_t=T^{-1}(t)\). It is a bounded stopping time in the baseline filtration for deterministic t: \(\{\tau_t\le s\}=\{T(s)\ge t\}\), with \(\min(1,r)t\le\tau_t\le\max(1,r)t\). Scaling the duration of each first-arrival exponential holding time by r^{-1} changes the rate from \(\lambda\) to \(\lambda r\) exactly, keeps the independent uniform next-step choice, leaves all later holds unmodified. Hence
\[
 X_t=W_{\tau_t},\qquad\mathcal R_t=R_{\tau_t},\qquad \tau_t=t-c A_{\tau_t} .\tag{3}
\]
The standard SRW martingale \(|W_s|^2-\lambda s\) and bounded stopping give exact identity
\[
 E|X_t|^2=\lambda E\tau_t=\lambda(t-c E A_{\tau_t}).\tag{4}
\]

In dimension 2 write \(s_* =s/\log s\) (for large s). We use the baseline facts
\[
 E R_s=\frac{4\pi s}{\log s}
   \left(1-\frac{C_0}{\log s}+O(\log^{-2}s)\right),\qquad
 C_0=\log32+\gamma-1,\quad
 R_s/s_*\to 4\pi\ \text{in every finite }L^p .\tag{5}
\]
First assertion exact prior: van Wijland–Caser–Hilhorst Eqs(4.22),(4.24) for a discrete n-step square SRW give \(E R_n^{\rm disc}=\pi n/\log(8n)[1-(\gamma-1)/\log(8n)+O(\log^{-2}n)]\). Continuous baseline rate4 is independent rate-four Poissonization: \(N_s\sim{\rm Pois}(4s)\), and \(|R_{N_s}^{\rm disc}-R_{\lfloor4s\rfloor}^{\rm disc}|\le |N_s-\lfloor4s\rfloor|\) in the common path, expectation O(√s), negligible compared with \(s/\log^3s\). Expanding the deterministic expression yields (5) exactly. The second assertion follows from classical planar range LLN plus moments, or Section 4 of our marked-range companion specialized to one type one site. The necessary high moments can also be proved directly by ordering first hitting times as there: \(\mathbb E R_s^p\le p!(\mathbb E R_s)^p\) for integer p≥1. Translation invariance and the strong Markov property justify this elementary bound; first-hit time ties may be overcounted harmlessly. Thus for every finite p, \(\|R_s\|_p\le C_p(1+s)/\log(2+s)\).

By compensated count BDG, \(\|M_s\|_p=O_p(\sqrt s+1)\) for each fixed finite p≥1, using jumps bounded by one and compensator bounded by \(\lambda s\) (or optional bracket bounded by the total rate-\(\lambda\) Poisson jump count). Consequently in d=2
\[
 A_s/s_*=(D_s-M_s)/(4s_*)\to\pi
       \quad\text{in every finite }L^p,\qquad
 \|A_s\|_p\le C_p(1+s)/\log(2+s). \tag{6}
\]
At bounded s the bound is adjusted by a constant.

In dimension 1, ordinary range is max−min+1, and Donsker plus Poissonization, with moments from martingale maximal inequalities, gives
\[
 E R_s/\sqrt s\to 4/\sqrt\pi,\qquad \|R_s\|_p=O_p(\sqrt s+1).
\]
Indeed the variance-two Brownian motion has expected maximum \(2/\sqrt\pi\) at time one and by symmetry range twice that. The compensator identity gives \(E A_s=(E R_s-E F_s)/2\sim(2/\sqrt\pi)\sqrt s\). The same crude bound for \(M_s\) proves \(\|A_s\|_p=O_p(\sqrt s+1)\). No concentration of \(A_s/\sqrt s\) around a deterministic constant is asserted in d=1.

## 3. Inverse clock and the MSD corrections

For any fixed r>0, \(\tau_t\) is deterministically between positive constant multiples of t, and \(|t-\tau_t|=|c|A_{\tau_t}\le |c|A_{\max(1,r)t}\). By the preceding recurrent-dimension estimates, this is \(o_P(t)\), so \(\tau_t/t\to1\) in probability.

In d=2, monotonicity of A and the event \((1-\epsilon)t\le\tau_t\le(1+\epsilon)t\), plus (6) at these deterministic times, imply \(A_{\tau_t}/(t/\log t)\to\pi\) in probability after sending \(\epsilon\downarrow0\). The domination by \(A_{\max(1,r)t}\) and (6) give every finite Lp convergence, by higher moment uniform integrability. Thus (4) proves the second line (1), and more precisely
\[
 \frac{\tau_t-t}{t/\log t}\to-\pi c\qquad\text{in every finite }L^p .\tag{7}
\]
For d=1 similar comparison is needed only in expectation, not concentration. On \((1-\epsilon)t\le\tau_t\le(1+\epsilon)t\), compare A to those two deterministic times. The complementary expectation divided by √t tends to zero by uniform high moments of \(A_{\max(1,r)t}/\sqrt t\) and event probability tending to zero. Consequently \(EA_{\tau_t}/\sqrt t\) lies asymptotically between \((2/\sqrt\pi)\sqrt{1\pm\epsilon}\); send ε↓0. Equation (4) gives the first line (1).

These arguments also imply ordinary leading Brownian diffusion invariance under fixed memory in d=1,2 if desired (uniform inverse clocks on compact times from monotonicity); no need for that claim to prove the displayed results.

## 4. Localized random-clock replacement at second-order range scale

A plain convergence statement (7) does NOT directly justify replacing the random time in \(\mathbb E R_{\tau_t}\) at order \(t/\log^2t\), since the random time and path are dependent. We give a localized argument.

Let \(s_t=t/\log t\), \(b_t=t/\log^2t\), \(a=\pi|c|\), \(H_t=|\tau_t-t|\). If \(c=0\), the range is exactly baseline and nothing remains. Otherwise the sign of \(\tau_t-t\) is the sign of \(-c\), fixed. By (7),
\[
 H_t/s_t\to a \text{ in probability},\qquad
 \sup_{t\ {\rm large}} E[(H_t/s_t)^p]<\infty
 \quad\text{for every fixed finite }p. \tag{8}
\]
Also \(H_t\le C_r t\) deterministically. For c>0 define \(Y_t(h)=R_t-R_{t-h}\), \(0\le h\le t\). For c<0 define \(Y_t(h)=R_{t+h}-R_t\), \(h\ge0\). Each is nonnegative increasing in h, and for deterministic h its absolute value is bounded by the distinct sites in the corresponding interval of length h considered alone. By strong Markov at deterministic interval start and translation invariance, this interval count has the distribution of baseline \(R_h\). Thus (5) and its moment bound yield, for every fixed p,
\[
 \|Y_t(h)\|_p\le C_p(1+h)/\log(2+h).
 \tag{9}
\]
In particular, for \(h\) between \(s_t\) and \(C_r' t\), the right side is \(O(h/\log t)\) uniformly (for c>0 use h≤t). For \(h=C s_t\) with fixed C>0, the same \(O(C b_t)\) bound holds asymptotically; h=0 trivial.

For deterministic \(h=\alpha s_t\), \(\alpha\ge0\) fixed, the difference of the baseline expansion at t and t±h gives
\[
 E Y_t(\alpha s_t)=4\pi\alpha\,b_t+o(b_t). \tag{10}
\]
Indeed \(g(t)=t/\log t\) has \(g'(t)=1/\log t+O(\log^{-2}t)\), the change in \(t/\log^2t\) is \(O(h/\log^2t)=o(b_t)\), and each baseline remainder \(O(t/\log^3t)=o(b_t)\). The deterministic sign is accounted by Y's definition.

We now prove \(E Y_t(H_t)/b_t\to4\pi a\). First control very long possible shifts: fix \(M>\max(1,a+1)\), decompose \(H_t>M s_t\) according to \(H_t\in(h_j,h_{j+1}]\), \(h_j=2^j M s_t,\ j\ge0\). Terms with \(h_j>C'_r t\) are empty; truncate the upper endpoint to the deterministic bound (and to t in the backward case). By monotonicity, Cauchy–Schwarz, (9) and Markov with any fixed p>2 in (8),
\[
 \begin{aligned}
 E[Y_t(H_t){\bf1}_{H_t>M s_t}]
 &\le \sum_{j:\,h_j<C'_r t}
   \|Y_t(\min(h_{j+1},C'_rt))\|_2\,\Pr(H_t>h_j)^{1/2}\\
 &\le C_p b_t\sum_{j\ge0}(2^j M)^{1-p/2}
   \le C'_p b_t M^{1-p/2}.
 \end{aligned}
 \tag{11}
\]
For the backward case choose \(C'_r=1\); forward choose a fixed upper bound at least max(1,r−1), so the displayed uniform moment estimate applies. No independence between the clock event and interval range was used. For the deterministic comparison \(Y_t(a s_t)\), its expectation on the same tail event is at most \(\|Y_t(a s_t)\|_2\Pr(H_t>M s_t)^{1/2}=O(b_t M^{-p/2})\) (or zero if a=0).

Now on the event \(H_t\le M s_t\) but \(|H_t-a s_t|>\epsilon s_t\), both Y-values are bounded by \(Y_t(Ms_t)\) for fixed M, and (8),(9) give expectation of their difference in absolute value \(o(b_t)\). On the remaining event \(|H_t-a s_t|\le\epsilon s_t\), the absolute difference \(|Y_t(H_t)-Y_t(a s_t)|\) is at most
\[
 Y_t((a+\epsilon)s_t)-Y_t((a-\epsilon)_+s_t).
\]
Its expectation is \(O(\epsilon b_t)+o(b_t)\) by (10). Combining with (11), first \(t\to\infty\), then \(M\to\infty\), then ε↓0 yields
\[
 E|Y_t(H_t)-Y_t(a s_t)|=o(b_t).
\]
Equation (10) therefore proves the desired normalized expectation limit. Finally
\[
 E(R_{\tau_t}-R_t)=-\operatorname{sgn}(c)\,E Y_t(H_t)
   =-4\pi^2 c\,t/\log^2t+o(t/\log^2t).
\]
Add the prior expansion (5) and use the exact range identity in (3) to obtain (2).

This proof deals with fixed r, either slowdown or acceleration; constants in all moment bounds may depend on r. It does not prove the source's distinct multi-leg memory law or a joint limit in r→0, nor the one-dimensional constant range correction. No claim of full Eq(23) beyond the planar one-leg case.
