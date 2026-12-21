# Exact branching-selection slowdown when heavy family tails dominate

## Abstract

Heavy offspring families can change the leading speed correction in branching selection even when the tilted displacement has an exponential moment. When the marked family-mass tail is regularly varying and decays more slowly than the classical inverse-square scale, the speed deficit is asymptotic to the marked tail evaluated at \(\log N\). The lower bound comes from discarding siblings that can never affect selection. The matching upper bound maintains an explicit deterministic particle profile using a truncated offspring kernel; it permits arbitrary dependence among siblings.

## Theorem

Use the branching-selection model and assumptions of [4259](../4259-leading-law-tail-criterion/theorem.md): each parent independently produces a finite nonempty displacement family \((X_i)_{i=1}^J\) with \(1<\mathbb EJ<\infty\), and the \(N\) rightmost children survive. Write \(\psi(t)=\log\mathbb E\sum_i e^{tX_i}\). Assume \(\psi\) is finite near the positive tilt \(\theta\), \(\psi(\theta)=\theta\psi'(\theta)\), and the negative part of the best child displacement is square-integrable. Put
\[
 v=\psi'(\theta),\quad Y_i=\theta(v-X_i),\quad B=\sum_i e^{-Y_i},\quad
 Q(G)=\mathbb E\sum_i e^{-Y_i}G(\text{family},i),\quad
 K=\frac{\pi^2 Q(Y^2)}2>0 .
\]
In particular \(Q\) is a probability measure, \(QY=0\), and \(Q\) has a two-sided exponential moment in \(Y\). Let \(v_N\) be the speed, \(L=\log N\), and \(F(t)=Q(\log B>t)\).
 
1. If \(F\) is eventually positive and regularly varying at infinity, and \(t^2F(t)\to\infty\), then
\[
 \theta(v-v_N)\sim F(L).
\]
Here regular variation means \(F(at)/F(t)\to a^\rho\) for some real \(\rho\) and every \(a>0\). In particular the answer is \(c(\log N)^{-p}\) for \(F(t)\sim c t^{-p}\), \(0<p<2\). The theorem also permits index \(-2\) with a slowly diverging multiplier, and index \(0\) with a tail tending to zero.
2. If \(F(t)\sim c t^{-2}\) with \(c>0\), then
\[
 K+c\ \le\ \liminf_{N\to\infty} L^2\theta(v-v_N)
 \ \le\ \limsup_{N\to\infty} L^2\theta(v-v_N)
 \ \le\ (K^{1/3}+c^{1/3})^3 .
\]
We do not determine the exact critical coefficient in part 2.

## Bounds inherited from exact sibling truncation

Censor each family to its \(N\) rightmost displacements. This does not change the selected locations. If \(q_N\) is the expected deleted exponential mass, the first-moment estimate gives \(\theta(v-v_N)\ge-\log(1-q_N)\). For \(M=C\log L\) with \(C\) large, [4259, (1)](../4259-leading-law-tail-criterion/theorem.md) sandwiches \(q_N\) between \((1-e^{-M})F(L+2M)\) and \(F(L-M)\), up to exponentially small marked-jump errors and the immaterial choice of strict or weak cutoffs. Regular variation and monotonicity imply \(q_N\sim F(L)\) in both cases (squeeze the cutoff between \((1-\eta)L\) and \((1+\eta)L\), then send \(\eta\) to zero). In part 2, [4259, (3)](../4259-leading-law-tail-criterion/theorem.md) adds the strip cost \(K/L^2+o(L^{-2})\). These give the stated lower bounds.

## A dominated strip with deterministic counts

Work in scaled coordinates centered by \(\theta v\) each step, so original jumps are \(-Y_i\). Let \(h=L^{-5}\) and choose \(M=C\log L\) so \(Q(|Y|>M)=o(L^{-10})\). The strip width \(w\) is a multiple of \(h\). Fix \(\epsilon>0\) and use the following parameters:
\[
\begin{array}{c|c|c|c}
 &w\ \text{(up to rounding)} & T & a\\ \hline
 1& L\big(L^2F(L)\big)^{-1/4} &L-2w-2M-100\log L &(1+\epsilon)F(L)\\
 2& \alpha L,\quad 0<\alpha<1 &L-w-2M-100\log L &
 L^{-2}\big(c/(1-\alpha)^2+K/\alpha^2+\epsilon\big).
\end{array}
\]
In part 1, \(w=o(L)\), \(w\gg M\) (indeed \(w\gtrsim\sqrt L\)), and \(w^{-2}=o(F(L))\). All limits are for \(N\to\infty\) with \(\epsilon,\alpha\) fixed where applicable.

The virtual population drops families with \(\log B>T\) and drops individual children with \(|Y_i|>M\). A retained family's child count is at most \(U=\lceil e^{T+M}\rceil\). Set \(m\) equal to the expected retained exponential mass and \(q=1-m\), so \(|q-F(T)|\le Q(|Y|>M)\). In part 1, \(q\sim F(L)\); in part 2, \(q\sim c((1-\alpha)L)^{-2}\). For \(j=1,2\), the absolute \(j\)th marked moments removed are \(O(q\log^j(1/q))\): truncate \(|Y|\) at a sufficiently large fixed multiple of \(\log(1/q)\), and bound the remainder by the exponential moment.

A proposed success translates the strip origin by \(-a\). Relative to that new origin round the jump from the old particle node down to \(Z=h\lfloor(a-Y)/h\rfloor\). Let \(\mu\) be the expected counting measure of retained \(Z\) jumps. At tilt 1, \(\int e^Z\mu(dZ)=e^a m(1+O(h))\), and the normalized exponentially tilted jump has mean \(O(a+q\log(1/q)+h)\) and second moment tending to \(QY^2\). Uniform higher moments, including a fixed positive two-sided exponential moment about this tilted law, follow by writing \(e^{\kappa Z+Y}=e^{\kappa a+(1-\kappa)Y+O(h)}\) for \(\kappa\) near 1. Retained tilted measures converge to the original marked law of \(-Y\) on this smaller exponential neighborhood.

Let \(r=\pi/w\), \(b=a+q\log(1/q)+h+r^2\). There is a \(\kappa=1+O(b)\) solving
\[
 \int e^{\kappa Z}\sin(rZ)\,\mu(dZ)=0.
\]
At \(\kappa=1\) the left side divided by \(r\) is \(O(b)\), from the linear sine approximation. Its derivative divided by \(r\) is uniformly positive near 1, because it approaches a strictly positive tilted second moment there; the cubic remainder is bounded by the exponential neighborhood. At this root the real coefficient \(\lambda=\int e^{\kappa Z}\cos(rZ)\,\mu(dZ)\) satisfies
\[
 \log\lambda=a+\log m-K/w^2+O(h)+o(w^{-2})+O(b^2).
\]
In fact the change in the log mass between 1 and \(\kappa\) is \(O(b^2)\) by the small normalized mean at 1 and the uniform second-derivative bound. Cosine expansion under the normalized tilted law costs \(r^2[QY^2+o(1)]/2+O(r^4)\). It follows that \(\lambda\ge1+d S\) for all large \(N\), for \(d>0\) depending on \(\epsilon\), where \(S=F(L)\) in part 1 and \(S=L^{-2}\) in part 2. Here \(b^2=o(S)\). Also \(\kappa=1+o(1)\) in part 1, and \((\kappa-1)w=o(1)\) in part 2.

At the interior nodes \(x_j=jh\), \(1\le j<w/h\), use \(f_j=e^{-\kappa x_j}\sin(r x_j)>0\). The unrestricted forward convolution at node \(x_j\) evaluates the profile at \(x_j-Z\). The sine addition formula gives exactly \(\lambda f_j\) on the full sine profile using the zero sine integral above. Clipping the profile to zero outside the strip only increases this convolution: every reachable omitted position lies within \(M+|a|+h\) of the strip endpoints, where the omitted sine is nonpositive. Define \(n_j=\lfloor N f_j/\sum_i f_i\rfloor\), so \(n=\sum_j n_j\le N\). Since \(\sum f_i\le C'/h\) and \(\sin(r x_j)\ge 2h/w\), the minimum \(n_{\min}\) is at least \(c_0Nh^2e^{-\kappa w}/w-1\) for an absolute \(c_0>0\) and all sufficiently large \(N\). The mean offspring count at node \(x_j\) is at least \(\lambda n_j-\mathbb EJ\): the floor loss at a given target sums at most one copy of the mass of each distinct jump, whose total is at most \(\mathbb EJ\). The mean is therefore \(\ge(1+dS/2)n_j\) for large \(N\).

At a fixed target node the child count is a sum of independent parent contributions each in \([0,U]\). A multiplicative lower-tail bound gives probability at most \(\exp(-c_1 S^2 n_j/U)\) of fewer than \(n_j\) children, with \(c_1>0\). This bound follows from exponential Markov and \(e^{-t x/U}\le1-(1-e^{-t})x/U\) for \(0\le x\le U\), and does not require independence within a family. From the lower bound on \(n_{\min}\), its ratio to \(U\) is \(\ge e^{w/2}\) in part 1 and \(\ge L^{80}\) in part 2, for all sufficiently large \(N\). There are only polynomially many nodes in \(L\). In both cases, since \(S\gtrsim L^{-2}\), the probability \(P_{\mathrm f}\) of any deficient node is \(o(N^{-b_0})\) for every fixed \(b_0>0\).

## Rank domination, failures, and speed

Initialize the virtual profile below all the true particles. At every step the \(n\) rightmost true particles are matched in sorted order to the \(n\) virtual particles, whose locations they dominate. Use the same original family on each pair, sampled independently across true parents. At success, the virtual rounded offspring needed for the new profile are individually dominated by distinct true children. Keeping the \(N\) rightmost true offspring preserves rank domination of those virtual counts.

If any target bin is deficient, take one best original child from each of the \(n\) **matched** true parents. They are distinct individuals even if locations coincide. Their minimum position is at least the old virtual origin plus \(D_{\min}\), the minimum of the best original centered displacements over these matched parents. Reset the origin by \(D_{\min}-w\), and use the same profile at that origin, necessarily dominated by the top \(n\) true children. Conditionally on the past, by Cauchy–Schwarz,
\[
 \mathbb E[\mathbf 1_{\mathrm f}(D_{\min})^-]
 \le \sqrt{P_{\mathrm f}\,N\,\mathbb E[((\max_i(-Y_i))^-)^2]}.
\]
This does not assume independence from the failure event. The deterministic translation and the failure reset give expected virtual progress per step at least \(-a-o(S)\), uniformly in history. The actual maximum dominates the virtual origin. For each fixed \(N\) take expectations and divide by the number of generations, then use convergence of the expected speed as in [4259](../4259-leading-law-tail-criterion/theorem.md) and [4238](../4238-unbounded-light-tail-upper/theorem.md). Thus \(\theta(v-v_N)\le a+o(S)\).

Letting \(\epsilon\downarrow0\) finishes part 1. For part 2 also minimize \(K/\alpha^2+c/(1-\alpha)^2\); the minimizer is \(\alpha=K^{1/3}/(K^{1/3}+c^{1/3})\), and the stated upper bound follows.

## Context and verification

[Bérard and Gouéré, arXiv:0811.2782v3](https://arxiv.org/abs/0811.2782) provide the classical rank-coupling framework and a light-tail asymptotic for their model. [Mallein, arXiv:1503.03762v2](https://arxiv.org/abs/1503.03762), Theorem 1.1 and (1.9), supplies the Gaussian-spine leading constant in the opposite, negligible marked-family-tail regime (credited in 4259). The targeted literature check on December 21, 2026 distinguished heavy jumps from heavy weighted family mass. No priority assertion. A separate internal audit reconstructed the tilted kernel and sine clipping, concentration, matched-parent reset, and regular-variation comparison. This is an analytical proof in the stated model, not a simulation or an externally reviewed result.
