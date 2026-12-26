# Maximal cycle connectivity on the larger failure scale for growing dependence

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [larger-prior-audit.md](larger-prior-audit.md), [larger-geometry-audit.md](larger-geometry-audit.md). Frozen pre-status SHA-256 54634436ea62cc7cb51abf6e2efac0cd1674c6fa8ba36f648cebe5a1aec6fc97. Historical candidate wording describes pre-audit state. Priority provisional; no external peer review or full Lean proof claim. See [priority review](priority-screen.md). The nondegenerate larger-failure-scale limit assumes growing k as stated, not fixed k.

Candidate companion, same Day–Falgas–Ravry–Hancock source arXiv:1909.13771v2 §11.5 Problem11.22 (maximal k-independent cycle connectivity). Exact finite optimization remains open. Earlier fixed-k critical-window and sublinear-k lower-profile proofs are unchanged. No separate named-solve count or claim first priority.

Let F_{k,C_n}(p) be the source supremum connectivity probability over k-independent spanning subgraphs of the n-cycle with each edge's open probability at most p. k-independence means random configurations on any edge sets of cyclic index distance strictly exceeding k are independent, as in source Def1.1. Here n≥3 and 1≤k≤n−1. Independent augmentation of originally closed edges as needed preserves k-independence, produces equal open marginal p, and can only raise connectivity. Thus supremum is unchanged by restricting to equality, including p=0,1 with trivial endpoint conventions.

**Theorem (finite bracket).** For m=floor(n/(k+1)) and M=ceil(n/(k+1)),
\[
p^M\ \le F_{k,C_n}(p)\ \le \min\{1,\ p^m/(1-m/n)\}.
\tag{1}
\]
For sequences k_n→∞ and p_n→1, this gives the uniform relative asymptotic
\[
F_{k_n,C_n}(p_n)=(1+o(1))\,p_n^{\lfloor n/(k_n+1)\rfloor}
\tag{2}
\]
whenever 1≤k_n≤n−1, with no additional rate requirement on p_n. In particular when k_n=o(n), the genuine nondegenerate maximum-connectivity window is n(1−p_n)/(k_n+1)→a finite, and F→e^{-a}. If that ratio tends to∞, F→0; moreover (2) remains a relative asymptotic even in this vanishing regime provided p_n→1. The simpler critical window n(1−p_n)=O(1) at growing k gives F→1, consistent with the previous companion. For fixed k≥1 and any fixed p∈(0,1),
\[
\lim_{n\to\infty}n^{-1}\log F_{k,C_n}(p)=\frac{\log p}{k+1}.
\tag{3}
\]
This also identifies an exponential rate for the source maximum far away from the near-complete window.

**Proof.** For lower bound partition n consecutively numbered edges into M blocks of length≤k+1. Independently for each block declare every edge open with probability p and every edge closed otherwise. Each edge has open marginal p. Any two k-distant edge sets cannot meet the same block since cyclic distance between any two indices in one block at most k; the involved independent block variables are disjoint. Thus measure is k-independent. All blocks being open has probability p^M and ensures connectivity. Some configurations with a closed singleton block are also connected, but ignoring them only weakens lower bound.

For upper bound take set A of m edges at indices 1,1+(k+1),...,1+(m−1)(k+1). Consecutive spacings k+1 and wrap spacing n−(m−1)(k+1)≥k+1. All these edge variables jointly independent by inductively applying the source independence condition to one selected edge and union of others. Every deterministic cyclic translate A+r likewise has m independent equal-marginal edges. Now pick r uniformly at random, independently of entire graph configuration. Let S be total closed edges. Conditional on S=0, no edge in A+r is closed; conditional on a graph configuration with S=1, its unique closed edge lies in A+r with probability exactly m/n because each edge is contained in exactly m of the n translates (counted with multiplicity). For S≥2 ignore any additional feasible events. Unconditionally,
\[
p^m = \Pr(\text{all edges in }A+r\text{ open})
\ge \Pr(S=0)+(1-m/n)\Pr(S=1)
\ge (1-m/n)\Pr(S\le1).
\]
Cycle connectivity equivalent S≤1. Divide by positive 1−m/n≥1/2, and maximize. No rotation invariance or averaging of probability measures asserted: translation only selects an independent random test set, not constructs a mixed k-independent measure. This matters since the source discusses asymmetry of extremizers.

For p>0 divide (1) by p^m:
\[
p^{M-m}\le F/p^m\le(1-m/n)^{-1}.
\]
M−m∈{0,1}; if k→∞ then m/n≤1/(k+1)→0, and p→1 makes both bounds→1. This gives relative error regardless of the magnitude of p^m. For k=o(n), m∼n/(k+1)→∞. If a_n=n(1−p_n)/(k_n+1)→a finite, p_n→1 automatically and m log p_n=−(1+o(1))a_n, hence e^-a. If a_n→∞ then p^m≤e^{-m(1-p)}→0 and upper applies even if p does not tend1. For fixed k,p, log(1) yields m logp+O_{k,p}(1), since ceiling difference≤1, and n^-1 normalization gives (3). ∎

The proof is an elementary source-specific bound via rotating an independent edge pack and synchronizing contiguous blocks. It uses no novelty claim for independence, periodic blocking or averaging; scope exact bracket and consequences only. The previous fixed-k near-complete asymptotic gives sharper constant in its p=1−c/n window; this stronger relative theorem intentionally concerns growing k. The source's Problem11.22 is broader (all finite n,k,p), still open. Conventional exact-source/name search found earlier cited results but no matching larger-scale relative asymptotic; priority provisional.
