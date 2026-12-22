# The exact left-edge two-cycle family and microscopic shadowing

Use integer-space laws of [4311](../4311-finite-height-boundary-barrier/theorem.md): a particle has mean \(1/4\) children at \(x+1\), and mean \(1\) at \(x-1\). In this note the left edge, not the right edge, is placed near zero. For a probability mass function supported on one space-time parity, write \(H(x)\) for its upper tail at integer \(x\). The deterministic mean-offspring and rightmost-mass truncation map is
\[
 (\mathcal F H)(x)=\min\{1,H(x-1)/4+H(x+1)\}.
\]
It sends one parity support to the other. It is the same for both laws and does not assume independence between siblings.

**Theorem A (classification).** Every exact period-two orbit of this deterministic map with each phase supported on a single parity and with finite lower support endpoints, after translation and choice of phase, has even-phase mass \(E_j\) at \(2j\), and odd-phase mass \(O_j\) at \(2j+1\), \(j\ge0\), where
\[
 E_j=(a+bj)4^{-j}\quad(j\ge1),\qquad E_0=a/3+b/9,\qquad
 O_j=(a/2+bj/2+b/4)4^{-j}\quad(j\ge0),
\]
and the parameters satisfy
\[
 b>0,\quad 2a/3+5b/9=1,\quad -b/3<a\le b/6.
\]
Conversely every such pair defines an exact orbit with respective lower endpoints 0 and 1. The omitted boundary \(a=-b/3\) has \(E_0=0\), and describes the end of the adjacent translated and phase-swapped family. This is a continuum, not a uniquely pinned discrete left-edge profile.

**Proof.** Reproduction cannot lower the minimum by more than one; truncation cannot lower the minimum further. Apply this to both directions of a period-two orbit: the two minima differ by at most one, and opposite parities force difference exactly one. Translate and choose the smaller endpoint as even phase at zero. Sites strictly above the retained minimum receive their entire offspring count, so for \(j\ge1\),
\[
 E_j=O_{j-1}/4+O_j,\qquad O_j=E_j/4+E_{j+1}.
\]
For \(j\ge2\), elimination gives \(E_{j+1}-E_j/2+E_{j-1}/16=0\), whose repeated root is \(1/4\), giving the stated form at \(j\ge1\). The \(E_1\) equation determines \(O_0=a/2+b/4\). Normalizing each phase with \(\sum_{j\ge1}4^{-j}=1/3\) and \(\sum_{j\ge1}j4^{-j}=4/9\) gives the stated normalization and \(E_0\). Positivity at the minimum gives \(a>-b/3\); retention in the odd phase requires the children above the eliminated site \(-1\) have total \(5/4-E_0\ge1\), or \(E_0\le1/4\), which is equivalent to \(a\le b/6\). These bounds and normalization force \(b>0\) and positivity of all displayed masses. Conversely all nonminimum masses satisfy the offspring recurrence, and the available mass at each minimum is sufficient: odd clips exactly \(1/4-E_0\) at 1 after removing \(E_0\) at \(-1\); even clips \(1/4\) at 0. This proves the map equations and the converse.

In the affine tilted interior the count density \(2^x p(x)=(b/2)x+a\) holds in either phase at \(x\ge2\) on its respective parity. Writing \(r=2a/b\), the allowed \(r\) lies in \((-2/3,1/3]\), \(b=9/(5+3r)\); the extrapolated zero is at \(-r\). The mass profiles are monotone in tail order within this range: the derivatives of each \(E_j\), \(j\ge1\), and \(O_j\), \(j\ge1\), with respect to \(r\) are negative, from the factors \(5/2-3j\) and \(1/2-3j/2\) (the latter after factoring the positive common denominators). The tails at or below the minimum are one. The boundary continuity follows by direct substitution and shifting by one with phase swap; no claim that a stationary random cutoff must choose a particular \(r\).

**Exact deterministic trim flux.** Per unit population mass, the even-to-odd weighted loss is \(E_0/2+2(1/4-E_0)=1/2-3E_0/2\); the odd-to-even weighted loss is \(1/4\). Thus the total two-step additive mass discarded is \(3/4-3E_0/2=b/4\), exactly half the slope \(b/2\) of the tilted affine count. These finite trim weights are meaningful although the total tilted mass of the infinite deterministic wave is infinite.

## Theorem B (actual finite population, prepared starts)

Fix an interior phase parameter \(-2/3<r<1/3\). For either finite branching-selection law of [4311](../4311-finite-height-boundary-barrier/theorem.md), initialize \(N\) particles by taking the phase tail counts to be \(\lfloor NH(x)\rfloor\), i.e. the differences of consecutive integer tail counts give the multiplicities. For \(L=\log_2N\) and \(T\le L^2/(300\log L)\), for every fixed finite set of integer coordinates the empirical upper tails converge uniformly over all \(t\le T\), in probability, to the deterministic alternating profile. With probability tending to one the exact two alternating minima hold throughout, and the normalized additive mass trimmed in each complete two-step interval starting in the even phase equals \(b/4+o(1)\), uniformly. The initialized particles are in the left-edge frame; this is not a statement about arbitrary stationary starts.

**Proof.** Given any configuration, each threshold's offspring count is a sum of \(N\) independent bounded variables in \([0,8]\). Its conditional expected normalized value is \(H_N(x-1)/4+H_N(x+1)\). Selection clips the tail at one, since there are at least \(N\) children. There are at most \(2N+1\) distinct patterns as the integer threshold varies. Conditional Hoeffding followed by a union bound over these patterns and over the \(T\) transitions shows that, with probability tending to one, all one-step errors from applying \(\mathcal F\) are at most \(\delta=C\sqrt{\log N/N}\), uniformly, for fixed sufficiently large \(C\). The same event can be taken before clipping for the offspring tails. No assumption on prior positions is used.

Denote deterministic and actual tails at time \(t\) by \(H_t,\widehat H_t\). Put \(h=\lfloor L/4\rfloor\) and \(D_t(x)=2^x|\widehat H_t(x)-H_t(x)|\). The map's pointwise clipping is 1-Lipschitz, hence for \(|x|<h\),
\[
 D_{t+1}(x)\le \tfrac12(D_t(x-1)+D_t(x+1))+2^h\delta .
\]
At the left boundary \(D_t(-h)\le2^{-h}\). At the right boundary \(D_t(h)\le M(t)/N+O(h+1)\), where \(M(t)\) is the total additive mass of the unrestricted initial trees: the tail of either deterministic phase is at most \(C(1+x)2^{-x}\) for \(x\ge0\). Because the initializing tail is floored, its maximum occurs at most \(L+O(\log L)\), its tails are never above the exact profile, and summing weighted tails up to that maximum gives \(M(0)/N=O(L^2)\). The unrestricted mass is a nonnegative martingale; its maximum divided by \(N\) is at most \(L^4\) with probability \(1-O(L^{-2})\). Finally \(D_0(x)\le2^h/N\) on the strip by the rounding bound.

Iterate the inequality with a simple symmetric random walk stopped at \(\pm h\) (the finite-discrete Duhamel formula). At any fixed \(|x|\le C_0\) and any time \(t\le T\), the contribution of all initial errors is bounded by \(2^h/N\); that of per-step errors by \(T2^h\delta\); that of the left boundary by \(2^{-h}\); and that of the right boundary by \(O(L^4)\) times the probability that the simple walk reaches either boundary within \(T\) steps. The latter probability is at most \(2\exp[-(h-C_0)^2/(2T)]\) by the maximal exponential inequality. For the specified \(T\) this is \(O(L^{-9+o(1)})\), and all four terms vanish. This proves the uniform local tail comparison.

For both phases, the deterministic expected offspring tail at the intended minimum strictly exceeds one, by \(1/4-E_0>0\) when entering odd phase and \(1/4\) when entering even phase. The offspring tail at the next site of that parity is strictly below one, by the positive mass at the intended minimum. Uniform comparison at these finitely many coordinates and the already controlled pre-clipping errors enforce both strict inequalities in the actual process. By parity and induction the minimum is the desired one at every step. Thus trimming takes place only at \(-1,1\) on even-to-odd transitions and at 0 on odd-to-even transitions, with multiplicities given by the corresponding empirical offspring tails and their excess over one. Their normalized masses converge uniformly to the deterministic values. The flux assertion follows.

## Context and limitations

For comparison see Bérard and Gouéré's [discrete front/selection analysis](https://arxiv.org/abs/0811.2782) and their [killed branching random walk survival theorem](https://doi.org/10.1214/EJP.v16-861). A targeted search on 2026-12-22 did not identify this exact parity-dependent two-cycle and finite prepared-start shadow statement in those sources; a comprehensive priority claim is not made. Classification, the comparison by the clipped mean map, and concentration were independently reconstructed; the stopped-walk estimate was independently checked. This result gives both models a family of potential microscopic left edges and demonstrates persistent distinct phases on almost diffusive blocks from prepared starts. It does not show that typical stationary random configurations land near these profiles, and does not determine the random phase selection or the fine stationary speed.
