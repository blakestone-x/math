# Exact separation cutoff and two independent extreme-value scales for the random-to-below shuffle

January 2, 2027 — mathematical proof, independently cold-reconstructed by three research lanes.

## 1. Statement and precise prior scope

The random-to-below shuffle on a deck of \(n\ge2\) cards chooses one of the \(n\) positions uniformly, removes its card, and reinserts it uniformly at one of the positions at or below its former position (including the former position). This is the model of Darij Grinberg and Nadia Lafrenière [GL], *The one-sided cycle shuffles in the symmetric group algebra*, Algebraic Combinatorics 7(2) (2024), 275–326, DOI 10.5802/alco.346, §15. Let \(X_t\) be the deck after \(t\) integer shuffles, initially in a fixed order. Uniform measure \(\pi\) on the \(n!\) decks is stationary: every step applies an independent random permutation of positions, so the kernel is doubly stochastic. By relabeling cards the separation distance is independent of the starting deck:
\[
 \operatorname{sep}_n(t)=1-\min_{y\in S_n}\Pr(X_t=y)/\pi(y).
\]
The bookmark strong stationary time \(\tau_n\) of [GL, Theorems 15.1–15.2] puts a bookmark above the initially bottom card, and stops when every card lies below that bookmark. It increases the number of cards below by one at a successful insertion. The original source computes
\[
 \mathbb E\tau_n=n\sum_{i=2}^n \frac{1}{i(H_n-H_{i-1})},
 \qquad H_m=\sum_{i=1}^m i^{-1}.
\]
Their Conjecture 15.8 (printed p.323) asked whether this is at least \(n\log n+n\log\log n\) at every integer \(n\ge2\).

**Exact prior, prominently credited.** Zixuan He [H], *The mean bookmark strong stationary time for random-to-below shuffling: an exact lower bound*, WRS-P006922-v1 dated December 10, 2026, actual primary text and PDF linked below, Theorem 1, already proves strict inequality for all \(n\ge2\) with effective positive excess. We do not claim the first mean conjecture solution, the first bookmark SST, its optimality, or the ordinary halting-state principle. Our new theorem concerns the sharp separation **distribution**, including a two-scale independent extreme correction and a uniform first-order error term.

All logarithms are natural and \(\gamma_{\rm E}=\lim_m(H_m-\log m)\) is Euler's constant. A standard Gumbel variable \(G\) has distribution \(F(x)=\exp(-e^{-x})\), density \(f(x)=\exp(-x-e^{-x})\). Let \(Y=-\log J\), where \(J\) is a Gamma variable of shape 2 and rate 1, independent of \(G\); its mean is \(\gamma_{\rm E}-1\).

**Theorem 1.** On a common probability space there exist versions of the bookmark times for all \(n\ge2\) (their marginal laws are exactly those of the shuffle) and independent \(G,Y\) as above such that for every fixed \(1\le q<\infty\),
\[
 \left\|\frac{\tau_n}{n}-\log n-\log\log n-G
              -\frac{Y}{\log n}\right\|_{L^q}
          =O_q((\log n)^{-2}).                                      \tag{1}
\]
This is a coupling of the stopping-time **marginals**; no assertion about the natural simultaneous coupling of card shuffles for different deck sizes is made.

In particular,
\[
 \frac{\mathbb E\tau_n}{n}
 =\log n+\log\log n+\gamma_{\rm E}
        +\frac{\gamma_{\rm E}-1}{\log n}+O((\log n)^{-2}),            \tag{2}
\]
and the centered first-scale stopping times converge to a Gumbel in every finite absolute moment (under this coupling in every finite \(L^q\)). The second scale is independent, explicitly log-Gamma, not merely a variance bound.

**Theorem 2.** The source's optimality observation in §15.4 makes the exact identity
\[
                 \operatorname{sep}_n(t)=\Pr(\tau_n>t)              \tag{3}
\]
valid for every integer \(t\ge0\). In consequence the random-to-below shuffle has separation cutoff at \(n(\log n+\log\log n)\), with window \(n\) and Gumbel survival profile. More precisely, uniformly in real \(x\) with \(t_n(x)=\lfloor n(\log n+\log\log n+x)\rfloor\ge0\),
\[
 \operatorname{sep}_n(t_n(x))
 =1-F(x)+\frac{\gamma_{\rm E}-1}{\log n} f(x)
                    +O((\log n)^{-4/3}).                            \tag{4}
\]
This is an absolute-error, all-\(x\) estimate, stronger than pointwise cutoff. For every fixed \(0<\eta<1\), the separation mixing time \(t_{\rm sep}(\eta)=\min\{t:\operatorname{sep}_n(t)\le\eta\}\) satisfies
\[
 \frac{t_{\rm sep}(\eta)}{n}
 =\log n+\log\log n
   -\log[-\log(1-\eta)]
   +\frac{\gamma_{\rm E}-1}{\log n}
   +O_\eta((\log n)^{-4/3}).                                       \tag{5}
\]
No total-variation lower bound or total-variation cutoff assertion is made from separation alone.

## 2. Exact strong stationary time, independent waiting times and halting criterion

We recall the precise finite model to avoid a possible off-by-one error. Index deck positions from bottom to top. Initially the bookmark has one card below it. If there are \(i-1\) cards below, a card at position \(j\ge i\) is chosen with probability \(1/n\); it has \(j\) possible positions below or including its old position, and exactly \(i\) of them increase the number of cards below the bookmark. The agreement in [GL, §15.2 footnote 8] is that insertion in the bookmark space counts as below. Therefore the transition probability of climbing to the next bookmark level is
\[
 p_{n,i}=\frac{i}{n}\sum_{j=i}^n\frac1j,\qquad i=2,\ldots,n.
                                                                         \tag{6}
\]
These are the source's exact parameters on printed pp.319–320. Conditioned on the entire past before a shuffle, success has this probability whenever the current bookmark level is \(i-1\). It depends only on the level, not the deck labels or positions of the already mixed cards. Because the underlying shuffle choices are independent between steps, the waiting time at each level is geometric on \(\{1,2,\dots\}\) with success probability (6), including its final successful step. By the same conditional-law statement at each entrance time and the strong Markov property of the iid shuffle instructions, these waiting times are mutually independent. Consequently
\[
              \tau_n\ \stackrel{d}{=}\ \sum_{i=2}^n V_{n,i},
       \qquad V_{n,i}\sim\operatorname{Geom}(p_{n,i})\text{ independent}. \tag{7}
\]
This strengthens the source's explicit mean formula by retaining its level waiting-time law and independence, a standard consequence of that actual construction.

For clarity, the bookmark SST property itself is prior [GL, Theorem 15.1]. It can also be verified directly. Given the bookmark history and the deck above it, the initial single card below is trivially in uniform relative order. A move entirely above leaves the below part unchanged; a move entirely below is a position permutation independent of its labels, preserving uniformity. A move from above to below introduces the selected card at a position uniformly distributed among the \(i\) insertion positions in the new below deck, conditional on making that successful insertion. Thus it inserts a specified new card uniformly into a uniformly ordered deck of \(i-1\) old cards, producing a uniform order of the enlarged deck. There is no move from below to above. The arbitrary label history can be represented by conditioning on the chosen positions, which do not depend on below labels, except that for a successful insertion its precise below position is left uniform (and on a move within below the realized position permutation preserves uniformity). Induction gives uniform below order conditional on the required history, in particular the final full deck is uniform conditional on \(\tau_n\). The iid future instructions preserve this uniformity at all later times. This is precisely the source SST, not a new discovery.

As pointed out by [GL, §15.4, printed p.323], until \(\tau_n\) the initially bottom card remains below the bookmark; there is at least one card above the bookmark until it reaches the top. Thus any deck with the original bottom card at the top is a halting state: it cannot occur before \(\tau_n\). No assertion that this card never moves inside the mixed part is needed.

For any deck \(y\) and time \(t\), the strong stationary property implies
\[
 \Pr(X_t=y,\tau_n\le t)
       =\sum_{s\le t}\Pr(\tau_n=s)\pi(y)
       =\pi(y)\Pr(\tau_n\le t).
\]
All remaining probability is nonnegative, and for a halting deck it is zero. Taking the minimum ratio over decks gives (3) exactly. This is the standard halting-state identity for an optimal SST, spelled out to specify the separation rather than total-variation metric. The source used the halting criterion to discuss optimality; we use it to compute the exact profile via (7).

## 3. Refined deterministic mean

Put \(\ell=\log n\), \(u_i=H_n-H_{i-1}\), and \(w_i=(i u_i)^{-1}\) for \(2\le i\le n\). Thus \(p_{n,i}=1/(n w_i)\), and \(S_n=\mathbb E\tau_n/n=\sum_{i=2}^n w_i\). Notice \(u_{i+1}=u_i-1/i=u_i(1-w_i)\), \(u_n=1/n\), \(w_n=1\). For \(g(w)=-\log(1-w)-w\), summing the exact logarithmic identity over \(i=2,\dots,n-1\) yields
\[
             S_n=\log(n u_2)+1-\sum_{i=2}^{n-1}g(w_i).              \tag{8}
\]
This telescoping formula replaces a delicate two-endpoint Riemann sum by a summable correction.

Let \(m=\lfloor n/2\rfloor\), and split indices into the high-position side \(j=n-i+1\le m\), and the low-position side \(2\le i\le n-m\), so each index belongs to exactly one side. For the low side \(u_i\ge c>0\) by integral comparison and, for \(i\le\sqrt n\), \(u_i\ge \ell/2\) because \(\sum_{r=i}^n r^{-1}\ge\log((n+1)/i)\). Therefore \(w_i\le C/(i\ell)\) for \(i\le\sqrt n\) and \(w_i\le C/i\) on the remaining low side. Their maximum tends to zero. Since \(0\le g(w)\le Cw^2\) for \(0\le w\le1/2\),
\[
       \sum_{\rm low}g(w_i)=O(\ell^{-2})+O(n^{-1/2})=O(\ell^{-2}).
                                                                         \tag{9}
\]
Here and throughout all asymptotic estimates concern sufficiently large \(n\); small deck sizes are not needed for (1)–(5).

For the high side \(i=n-j+1\) with \(1\le j\le m\), bound
\[
 j/n\le u_i\le j/i,\qquad
 i u_i=j+O(j^2/n),\qquad
                w_i=\frac1j+O(1/n).                              \tag{10}
\]
For the middle identity, \(0\le j-i u_i=\sum_{r=i}^n (r-i)/r\le j(j-1)/(2i)=O(j^2/n)\) as \(i\ge n/2\). Also \(i u_i\ge ij/n\ge j/2\); dividing the difference proves the last bound with an absolute constant. In particular \(w_{n-j+1}\le2/j\) and, for \(j\ge2\), it stays bounded away from 1 uniformly: for \(j=2,3\) this follows from (10) with fixed \(j\), and for \(j\ge4\) use \(2/j\le1/2\). Since \(g'(w)=w/(1-w)\), the mean value theorem gives
\[
 \left|\sum_{j=2}^{m}g(w_{n-j+1})-\sum_{j=2}^{m}g(1/j)\right|
          \le \frac Cn\sum_{j=2}^m j^{-1}=O(\ell/n).               \tag{11}
\]
The baseline sum telescopes exactly:
\[
 \sum_{j=2}^{m}g(1/j)
  =\sum_{j=2}^{m}\Bigl(\log\frac j{j-1}-\frac1j\Bigr)
  =\log m-H_m+1=1-\gamma_{\rm E}+O(1/m).
\]
Combine (8)–(11) to find
\[
               S_n=\log(n(H_n-1))+\gamma_{\rm E}
                               +O(\ell^{-2}).
\]
The elementary integral bound \(H_n=\ell+\gamma_{\rm E}+O(1/n)\) and Taylor expansion of the logarithm now give (2). This is an asymptotic calculation with explicit deterministic remainder, not a reproof of the exact finite inequality in [H].

## 4. Quantitative coupling of the two endpoints

Take two independent iid sequences of mean-one exponential variables \((E_j)_{j\ge1}\), \((E'_i)_{i\ge2}\). For each \(n\), represent the independent geometricals in (7) via
\[
 V_{n,i}=
 \begin{cases}
 \left\lceil E_{n-i+1}/[-\log(1-p_{n,i})]\right\rceil,&n-i+1\le m,\\
 \left\lceil E'_i/[-\log(1-p_{n,i})]\right\rceil,&2\le i\le n-m .
 \end{cases}                                                       \tag{12}
\]
If \(0<p<1\), the ceiling of \(E/[-\log(1-p)]\) has exactly the required geometric law because its survival probability at integer \(t\ge0\) is \((1-p)^t\). The parameters in (6) are all at most a fixed \(p_*<1\) for sufficiently large \(n\), in fact \(p_{n,i}\le 1/e+1/n\): by \(\sum_{j=i}^n1/j\le1/i+\log(n/i)\), we have \(p_{n,i}\le1/n+(i/n)\log(n/i)\). In particular no singular ceiling case arises for large \(n\).

For a fixed \(q\ge2\), the centered ceiling error in \(V_{n,i}/n\) has \(L^q\) norm at most \(2/n\). All such centered errors at distinct indices are independent because their exponential variables are distinct. Also uniformly \(0<p\le p_*\),
\[
 \left|\frac1{n[-\log(1-p)]}-\frac1{np}\right|\le C/n,              \tag{13}
\]
since \(p\mapsto1/[-\log(1-p)]-1/p\) is bounded on that interval with finite limit at zero. Thus the centered difference of \(V_{n,i}/n\) from \(w_i\) times its corresponding exponential has \(L^q\) norm \(O_q(1/n)\). More explicitly, for \(Z\) the respective exponential,
\[
 \left\|\frac{V_{n,i}-\mathbb EV_{n,i}}n-w_i(Z-1)\right\|_q
                   \le C_q/n.
\]
Again these summands are independent and mean zero over \(i\). By Rosenthal's inequality for independent centered variables (or the even-moment expansion for the next larger even integer), their sum has \(L^q\) norm \(O_q(n^{-1/2})\). For the latter direct argument, if the L^{2k} norms are all ≤C/n then each surviving word in the 2kth moment contains at most k distinct indices, making its sum O_k(n^k n^{-2k}); this also proves all finite q via monotonicity. We will use the standard consequence that independent centered multiples of exponentials with deterministic coefficients \(a_i\) have sum L^q norm ≤\(C_q(\sum a_i^2)^{1/2}\) for q≥2. This follows from Rosenthal and \(\sum|a_i|^q\le(\sum a_i^2)^{q/2}\), or the analogous finite even-moment expansion. Both extend to square-summable series by completeness.

### 4.1. High side: the ordinary Gumbel fluctuations

By (10), for \(1\le j\le m\),
\[
 |w_{n-j+1}-1/j|\le C/n.
\]
Therefore the high-side centered sum in (12) is within \(O_q(n^{-1/2})\) in L^q of \(\sum_{j=1}^m (E_j-1)/j\), combining (13), the coefficient bound and the centered independent sum estimate. The tail \(\sum_{j>m}(E_j-1)/j\) has L^q norm \(O_q(m^{-1/2})\), since \(\sum_{j>m}j^{-2}=O(1/m)\). Hence the high part is
\[
                G-\gamma_{\rm E}+O_{L^q}(n^{-1/2}),                \tag{14}
\]
where
\[
           G=\gamma_{\rm E}+\sum_{j=1}^\infty(E_j-1)/j.             \tag{15}
\]
The law of (15) is standard Gumbel: the maximum \(M_m\) of \(m\) independent Exp(1) variables has law \(\sum_{j=1}^m E_j/j\) by the independent exponential spacings of their order statistics (follow the minimum and use the memoryless property recursively). Its centered maximum \(M_m-\log m\) has distribution \((1-e^{-x}/m)^m\) for each fixed x and all sufficiently large m, tending to \(F(x)\). On the series side \(H_m-\log m\to\gamma_{\rm E}\) and the centered sum converges in L^q. This proves the identification, including all moment finiteness.

### 4.2. Low side: the smaller independent log-Gamma fluctuations

For \(2\le i\le\sqrt n\), since \(u_i\ge\ell/2\) and \(|\ell-u_i|=|\ell-H_n+H_{i-1}|\le C(1+\log i)\),
\[
       \left|w_i-\frac1{i\ell}\right|
             \le \frac{C(1+\log i)}{i\ell^2}.                     \tag{16}
\]
For \(\sqrt n<i\le n-m\) the coarser bound \(|w_i-1/(i\ell)|\le C/i\) follows from \(u_i\ge c>0\). Their squared sums satisfy
\[
 \sum_{i=2}^{n-m}\left|w_i-\frac1{i\ell}\right|^2
 \le \frac{C}{\ell^4}\sum_{i=2}^{\infty}
             \frac{(1+\log i)^2}{i^2}+C\sum_{i>\sqrt n}i^{-2}
 =O(\ell^{-4}).
\]
Taking into account (13), the centered low side is thus within \(O_q(\ell^{-2})\) of \(\ell^{-1}\sum_{i=2}^{n-m}(E'_i-1)/i\); extending the latter sum to infinity costs \(O_q(n^{-1/2}/\ell)\). We have shown
\[
           \text{low centered sum}
            =\frac{Y-(\gamma_{\rm E}-1)}{\ell}
                           +O_{L^q}(\ell^{-2}),                    \tag{17}
\]
where
\[
          Y=(\gamma_{\rm E}-1)+\sum_{i=2}^\infty(E'_i-1)/i.          \tag{18}
\]
To identify this law, the second largest \(M'_k\) of \(k\) iid Exp(1) variables has distribution \(\sum_{i=2}^k E'_i/i\), again by the independent spacings (omit the final spacing of rate one). Its shifted distribution at x is the probability that at most one of the k iid variables exceeds \(\log k+x\), which equals, for large k,
\[
 (1-e^{-x}/k)^k+e^{-x}(1-e^{-x}/k)^{k-1}
              \ \longrightarrow\ e^{-e^{-x}}(1+e^{-x}).
\]
For \(J\sim\operatorname{Gamma}(2,1)\), the density \(u e^{-u}{\bf1}_{u>0}\) has tail \((1+u)e^{-u}\). Thus the displayed limit is exactly \(\Pr(-\log J\le x)\). The convergent series and \(H_k-1-\log k\to\gamma_{\rm E}-1\) give (18). Independence of \(G,Y\) follows from the independent two sequences in (12), not from an unproved independence of two limiting functionals of a single sequence.

Finally write the normalized \(\tau_n\) as its mean plus the centered high and low parts. Substituting (2), (14) and (17) gives (1) for every \(q\ge2\), and for \(1\le q<2\) by norm monotonicity. We have not only determined the two scales in distribution, but constructed their coupling with an error smaller than either one. All fixed absolute moments of the first centered scale converge to those of \(G\); (1) also gives L^q convergence of the second-scale difference \(\ell(\tau_n/n-\ell-\log\ell-G)\) to \(Y\) in this explicit coupling. In particular no theorem about a particular shuffle path simultaneously for all n is implied.

## 5. Uniform separation profile and its correction

Let \(Z_n=\tau_n/n-\ell-\log\ell\) and \(Z=G+Y/\ell\) on the coupling above. The Gumbel density \(f\) and its derivative are bounded on the real line: writing \(v=e^{-x}>0\), \(f=ve^{-v}\), and \(f'=v(v-1)e^{-v}\). Because \(G,Y\) are independent, \(Z\) also has a density bounded by \(\sup f\), uniformly in n (it is a convolution with a probability measure). For any \(\delta>0\), the coupling bound and the density bound give
\[
 \sup_x|\Pr(Z_n\le x)-\Pr(Z\le x)|
 \le \Pr(|Z_n-Z|>\delta)+2\delta\sup f
 \le C\ell^{-4}/\delta^2+C\delta .
\]
Taking \(\delta=\ell^{-4/3}\) proves a uniform O(\(\ell^{-4/3}\)) comparison. (With higher L^q estimates the exponent can approach two, but the displayed bound suffices for the first correction.) The unbounded Y has finite second moment by (18). Taylor's theorem with bounded \(f'\) gives uniformly in x
\[
 \Pr(Z\le x)=\mathbb E F(x-Y/\ell)
        =F(x)-\frac{\gamma_{\rm E}-1}{\ell}f(x)+O(\ell^{-2}).
\]
Combining with the exact (3) and the comparison proves (4): flooring the evaluation time changes the real argument by at most \(1/n\), absorbed by the bounded derivatives of F and f. This establishes the actual separation cutoff and its uniform leading correction, not merely a probabilistic profile of an arbitrary upper-bounding SST. The same identity shows the first-order correction to be nonzero, since \(\gamma_{\rm E}-1\ne0\).

For a fixed \(\eta\in(0,1)\), write \(x_\eta=-\log[-\log(1-\eta)]\). The density \(f(x_\eta)>0\). The formula (4) first implies that the normalized location of the mixing time converges to \(x_\eta\), by strict monotonicity of the limiting survival function and monotonicity of the tail probability. On a fixed neighborhood of \(x_\eta\), the derivative \(f\) is bounded below by some positive constant. Evaluate (4) at \(x=x_\eta+(\gamma_{\rm E}-1)/\ell\pm K\ell^{-4/3}\) with large enough constant K depending on \(\eta\). Taylor expansion at \(x_\eta\) shows that the \(\ell^{-1}\) terms cancel and the two deviations bracket \(\eta\) strictly for sufficiently large n. The monotonicity of separation in (3) and floor error ≤1/n give (5).

The separation law and its correction also apply to the inverse shuffle law (the walk with inverse permutation increments) as a statement about separation for inverse increment products: if a random walk on the group has iid increments \(\xi_t\), the inverse of their ordered product has the distribution of the ordered product of iid inverses, by reversal of the independent increments. Taking the minimum probability over permutations is unchanged by inversion. This is a direct consequence, not a new assertion about the geometry of a differently normalized shuffle.

## 6. Exact sources and current scope

[GL] Darij Grinberg and Nadia Lafrenière, *The one-sided cycle shuffles in the symmetric group algebra*, Algebraic Combinatorics 7(2) (2024) 275–326, DOI 10.5802/alco.346, actual primary PDF https://numdam.org/item/10.5802/alco.346.pdf . Printed p319 §15.2 Theorem 15.1 and footnote 8 specify the bookmark strong stationary time, p320 §15.3 exact geometric success probabilities and Theorem 15.2 mean, p323 §15.4 initial bottom card halting criterion. Conjecture 15.8 here is the exact finite lower mean bound and is already answered by [H]. We explicitly credit the source for the bookmark, its waiting times, and optimality observation.

[H] Zixuan He, *The mean bookmark strong stationary time for random-to-below shuffling: an exact lower bound*, WRS-P006922-v1, 10 December 2026, actual primary text https://worldresearchstate.com/research/papers/WRS-P006922/v/1/text.txt and PDF https://worldresearchstate.com/research/papers/WRS-P006922/v/1/paper.pdf . Theorem 1 proves the strict mean bound uniformly all n≥2, with positive excess constants. Actual abstract and proof concern the mean via convex sum and rational finite certificate, not a separation distribution or second-scale limit. No first Conjecture 15.8 claim.

Classical SST/separation identity and halting states: Aldous–Diaconis strong stationary times and standard Markov-chain mixing theory. See e.g. Aldous–Fill, *Reversible Markov Chains and Random Walks on Graphs*, Chapter 9 §1, https://www.stat.berkeley.edu/~aldous/RWG/Book_Ralph/Ch9.S1.html . Classical exponential spacings, Gumbel and Gamma laws are acknowledged; the contribution is the exact two independent endpoint geometry and quantitative separation profile for this particular nonuniform shuffle clock, not discovery of these distributions.

Current direct searches random-to-below / somewhere-to-below / one-sided cycle shuffle and separation cutoff/Gumbel/bookmark waiting-time distributions return [GL] and its FPSAC poster, standard unrelated top-to-random cutoff accounts, and no exact random-to-below profile counterpart. The direct raw January 2 registry gate at WRS 14,045 and AIRR 5,383 records under these title and abstract aliases returns WRS-P006922 (known mean), P003843 (algebra stable relations), P003841 (Jordan defect), P003646 (commutator nilpotency), P003622 (algebra presentation/radical), P003621 (Hecke commutator bounds); none claims the stochastic separation profile. The actual complete, untruncated canonical repository subtrees at main 603e8e96f0e675d881c69df4f03da2f6dbf84e01 — Probability 14,317 entries, Combinatorics 3,605 and Group-Theory 702 — have no Grinberg-Lafrenière shuffle, random-to-below, somewhere-to-below or one-sided cycle shuffle alias. No claim of exhaustive worldwide priority, external peer review or formal Lean certification is made.

Independent mathematical cold reconstruction: three reviews reproduced the bookmark waiting-time analysis, asymptotic telescope and endpoint couplings, and smoothing/quantile bounds; no gap found. This is not external peer review.
