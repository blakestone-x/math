# Publication revision verification

The exact proof body was independently reviewed in the source versions listed in the two audit receipts. A fresh root comparison of reviewed and final source confirms mathematical argument unchanged; edits are attribution, prior-art scope, bibliography and explicit statement of what is not claimed. Unified diff follows.

```diff
--- /tmp/q82-delta0.tex	2026-12-24 18:03:54.685435556 -0600
+++ /tmp/q82-delta1.tex	2026-12-24 18:03:54.761598392 -0600
@@ -39,7 +39,7 @@
  \mathbb E_{T_n}\operatorname{Var}(K\mid T_n)\le \frac{n}{4}(1+\lambda)^2.
 \]
 \end{theorem}
-This is a mode-location theorem, not a proof of unimodality. Including $k=0$ in the maximum makes no difference for $\lambda=1$ and $n\ge2$, since $x_1=n>x_0$.
+This is a mode-location theorem, not a new proof of the already-established unimodality of forests. Including $k=0$ in the maximum makes no difference for $\lambda=1$ and $n\ge2$, since $x_1=n>x_0$.
 
 \section{Empirical fringe law, by exact Cayley counting}
 Root $T_n$ at vertex 1 for convenience. The fringe subtree $T_{n,v}$ consists of $v$ and all its descendants, with root $v$. Let $H$ be a fixed finite unordered rooted tree shape, $h=|H|$ and $a(H)$ the order of its rooted automorphism group. For $v\ne1$ and $n>h+1$, count the event $T_{n,v}\cong H$: choose $h-1$ other fringe labels from $[n]\setminus\{1,v\}$; there are $(h-1)!/a(H)$ rooted bijective labelings of $H$ on these labels with root $v$; choose an arbitrary tree on the remaining $n-h$ labels, and choose one of its $n-h$ vertices as the parent of $v$. This constructs each qualifying tree exactly once. Hence
@@ -130,9 +130,15 @@
 Fix $\eta>0$. Every individual atom with $|k-\mu_n|\ge\eta n$ has mass at most the whole Chebyshev tail $\eta^{-2}n^{-1+\delta}$. Since $\delta<1/3$, we have $-1+\delta<-(1+\delta)/2$. For all sufficiently large $n$, this upper bound is strictly less than the lower bound on a modal atom. Thus no mode can lie at distance at least $\eta n$ from $\mu_n$ on the high-probability variance event. Combining this with $\mu_n/n\to q(\lambda)$ in probability proves the theorem, simultaneously for all modes at the specified $\lambda$.
 
 \section{Scope and prior art}
-The theorem answers the exact 2020/2025 mode concentration question and provides a deterministic expression for its normalized location. It applies to every positive fixed activity, not just the uniform independent-set law. It does not assert an exact finite-$n$ mode, Gaussian fluctuations of modes, log-concavity of coefficients, or unimodality. The partition recursion, weighted forest count and Poisson Galton--Watson fringe law are classical; their complete short derivations have been included to make the argument self-contained. A citation/title search on 24 December 2026 found Heilman's question and the progress of Basit--Galvin (arXiv:2006.12562, \emph{On the independent set sequence of a tree}) on ranges of monotonic coefficients, but no direct prior mode concentration theorem. Priority is provisional pending direct problem repositories and more recent literature. No formal verification or independent peer review is asserted in this draft.
+The theorem answers the exact 2020/2025 mode concentration question and provides a deterministic expression for its normalized location. The more general (and logically different) unimodality question has meanwhile been solved for every finite forest by Zhang--Li (Zenodo DOI:10.5281/zenodo.22999166, 27 September 2026) and Li--Vallier--Zhang, arXiv:2610.07943 (6 October 2026), Theorem 1.1, the latter accompanied by a Lean development. Fang--Lu--Nevo--Yao--Zheng, arXiv:2609.20961, Theorem 1.2 and Section 9, had previously proved eventual forest unimodality and strict log-concavity for fixed positive density through $17\beta(F)/25$; Levit, arXiv:2610.22098, Theorem 1.3, completes the strict prefix from rank one through that fraction. Li--Vallier--Zhang, Section 2.2, Lemma 2.2, also uses a general conditional binomial mixture. These global unimodality, prefix log-concavity, and binomial-fiber results precede the present work. They do not identify the normalized limiting mode of the random labeled tree, its individual-coefficient entropy, or its strict exponential improvement over path counts. It applies to every positive fixed activity, not just the uniform independent-set law. It does not assert an exact finite-$n$ mode, Gaussian fluctuations of modes, log-concavity of coefficients, or unimodality. The classical empirical fringe law is due to Aldous and is stated for conditioned Galton--Watson trees in Janson, arXiv:1312.1211, Theorem 1.2. In particular, Ralaivaosaona--Sileikis--Wagner, arXiv:1810.00467, Section 6.1 equations (34)--(38), use exactly the toll $U_H(0)$ and prove a stronger central limit theorem for the unweighted logarithmic total number of independent sets (Theorem 10), including uniform labeled trees through Poisson conditioning. We do not claim novelty for this pressure at unit activity, or for the underlying additive recursion. The weighted forest count and the other classical ingredients are rederived for self-containedness. A citation/title search on 24 December 2026 found Heilman's question and the progress of Basit--Galvin (arXiv:2006.12562, \emph{On the independent set sequence of a tree}) on ranges of monotonic coefficients, but no direct prior mode concentration theorem. Priority is provisional pending direct problem repositories and more recent literature. No formal verification or independent peer review is asserted in this draft.
 \begin{thebibliography}{9}
 \bibitem{Heilman} S. Heilman, \emph{Independent Sets of Random Trees and Sparse Random Graphs}, Journal of Graph Theory (2025), DOI:10.1002/jgt.23225, Question 8.2; arXiv:2006.04756v1, Question 1.22.
 \bibitem{BasitGalvin} A. Basit, D. Galvin, \emph{On the independent set sequence of a tree}, arXiv:2006.12562.
+\bibitem{RSW} D. Ralaivaosaona, M. \v{S}ileikis, S. Wagner, \emph{A central limit theorem for almost local additive tree functionals}, arXiv:1810.00467, Section 6.1 and Theorem 10, DOI:10.1007/s00453-019-00622-4.
+\bibitem{Janson} S. Janson, \emph{Asymptotic normality of fringe subtrees and additive functionals in conditioned Galton--Watson trees}, arXiv:1312.1211, Theorem 1.2, DOI:10.1002/rsa.20568.
+\bibitem{FLNYZ} Fang, Lu, Nevo, Yao, Zheng, \emph{Unimodality of Independence Polynomials for Sufficiently Large Forests}, arXiv:2609.20961.
+\bibitem{Levit} Levit, \emph{Barrier Log-Concavity of Large Forests}, arXiv:2610.22098.
+\bibitem{ZL} T. Zhang, W. Li, \emph{Unimodality of Forest Independence Polynomials}, Zenodo DOI:10.5281/zenodo.22999166, 27 September 2026.
+\bibitem{LVZ} W. Li, K. Vallier, T. Zhang, \emph{Unimodality of Forest Independence Polynomials}, arXiv:2610.07943, 6 October 2026.
 \end{thebibliography}
 \end{document}

```
