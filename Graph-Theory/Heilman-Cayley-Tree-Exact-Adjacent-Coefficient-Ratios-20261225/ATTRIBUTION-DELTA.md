# Publication revision verification

The exact proof body was independently reviewed in the source versions listed in the two audit receipts. A fresh root comparison of reviewed and final source confirms mathematical argument unchanged; edits are attribution, prior-art scope, bibliography and explicit statement of what is not claimed. Unified diff follows.

```diff
--- /tmp/ratio-delta0.tex	2026-12-24 18:03:55.873518537 -0600
+++ /tmp/ratio-delta1.tex	2026-12-24 18:03:55.955875331 -0600
@@ -8,7 +8,7 @@
 \begin{document}
 \maketitle
 \begin{abstract}
-For a uniform labeled tree, we identify the asymptotic ratio of consecutive independent-set counts, uniformly over every compact interval of densities below the limiting independence ratio. In particular, with high probability the entire positive coefficient sequence is strictly increasing up to any fixed linear distance below a deterministic mode density and strictly decreasing above the corresponding distance. Earlier partial-unimodality results controlled fixed initial and terminal fractions; this result leaves an arbitrarily small proportional window. Full unimodality and log-concavity remain open. The proof uses the quenched pressure and exact coefficient entropy from the companion Heilman Question 8.2--8.3 results, and exponential control of available independent leaves supplied by a positive density of disjoint pendant stars.
+For a uniform labeled tree, we identify the asymptotic ratio of consecutive independent-set counts, uniformly over every compact interval of densities below the limiting independence ratio. In particular, with high probability the entire positive coefficient sequence is strictly increasing up to any fixed linear distance below a deterministic mode density and strictly decreasing above the corresponding distance. The exact limiting ratio profile is finer than the subsequently established unimodality of every finite forest. We credit that earlier global result and do not claim a new unimodality resolution. Log-concavity of all deterministic trees is known false. The proof uses the quenched pressure and exact coefficient entropy from the companion Heilman Question 8.2--8.3 results, and exponential control of available independent leaves supplied by a positive density of disjoint pendant stars.
 \end{abstract}
 \section{Statement}
 Let $T_n$ be uniform on labeled trees on $[n]$, $x_k(T_n)$ the number of independent sets of size $k$, and $\beta(T_n)$ the independence number, so $x_k>0$ for $0\le k\le\beta$. For $\lambda>0$ put $Z_T(\lambda)=\sum_kx_k(T)\lambda^k$. Write $\Omega=e^{-\Omega}\approx0.567143$ for the classical Cayley-tree independence ratio. Let $\mathcal T$ be an almost surely finite Poisson$(1)$ critical Galton--Watson tree and define
@@ -32,7 +32,7 @@
  x_{k+1}(T_n)<x_k(T_n), & 0\le k<\beta(T_n),\quad k/n\ge q+\varepsilon .
  \end{array}
 \]
-Thus the adjacent monotonicity question is settled outside an arbitrarily small fixed proportional neighborhood of the limiting mode. This is not a claim of unimodality within that neighborhood.
+The ratio profile also gives strict monotonicity outside an arbitrarily small fixed proportional neighborhood of the limiting mode; it is not claimed as a new unimodality result.
 \end{theorem}
 
 \section{Previously established pressure facts}
@@ -145,12 +145,16 @@
 Finally choose constants $a_0$ and $b_0$ with $0<a_0<q$, $a_0<1/[4(D+1)]$, and $\max(q,2\Omega/3)<b_0<\Omega$. Combine the ratio theorem on this compact interval with the low and high tail arguments. For fixed $\varepsilon>0$, the inverse-activity function is bounded strictly above one on any remaining compact subinterval $k/n\le q-\varepsilon$, and strictly below one on $k/n\ge q+\varepsilon$. Empty parts of these intervals require no argument. The common tree event has probability tending to one, completing the theorem.
 
 \section{Scope and prior work}
-The original question of Alavi--Malde--Schwenk--Erdos concerns unimodality for every tree or forest (Erdos Problems 993); Galvin asked the random-tree version. Heilman's published Theorem 1.11 gives strict increase up to about $0.26543n$, the deterministic terminal bound is due to Levit--Mandrescu, and Basit--Galvin improve the partial random-tree ranges to roughly $0.280n$ and $0.347n$ through the maximum. The present theorem improves the unresolved range to an arbitrarily small fixed linear window around $q$, and gives its complete limiting ratio profile away from the support endpoints. It does not prove true unimodality, eventual exact log-concavity, or a local limit theorem at the exact mode. The ratio asymptotic is for fixed compact density ranges, not activities diverging with $n$ or the critical density $\Omega$. The previously known pressure toll and additive functional framework are explicitly credited; the new transfer concerns individual adjacent coefficients. Title and terminology searches on 24 December 2026 found the cited partial results but no matching exact adjacent-ratio profile; priority is provisional. There is no claim of formal verification or external peer review.
+The original question of Alavi--Malde--Schwenk--Erdos concerns unimodality for every tree or forest (Erdos Problems 993); Galvin asked the random-tree version. Heilman's published Theorem 1.11 gives strict increase up to about $0.26543n$, the deterministic terminal bound is due to Levit--Mandrescu, and Basit--Galvin improve the partial random-tree ranges to roughly $0.280n$ and $0.347n$ through the maximum. The present theorem gives the complete limiting ratio profile away from support endpoints. The history has a crucial recent update: Fang--Lu--Nevo--Yao--Zheng, arXiv:2609.20961, establish eventual unimodality of all forests and strict log-concavity for fixed positive densities through $17\beta/25$. Zhang--Li (Zenodo DOI:10.5281/zenodo.22999166, 27 September 2026) and Li--Vallier--Zhang (arXiv:2610.07943, 6 October 2026) prove full forest unimodality in computer-assisted proofs, the latter with Lean formalization and a general binomial fiber decomposition (Section 2.2, Lemma 2.2). Levit, arXiv:2610.22098, Theorem 1.3, completes the strict all-forest lower prefix through $17\beta/25$. No unimodality novelty or novelty of the conditional binomial principle is claimed. The result asserted here is the exact limiting ratio profile, not just its monotonicity signs. It does not prove strict log-concavity or a local limit theorem at the exact mode. The ratio asymptotic is for fixed compact density ranges, not activities diverging with $n$ or the critical density $\Omega$. The previously known pressure toll and additive functional framework are explicitly credited; the new transfer concerns individual adjacent coefficients. Title and terminology searches and the recent sources compared above found no matching exact adjacent-ratio profile; priority for that profile is provisional. There is no claim of formal verification or external peer review.
 \begin{thebibliography}{9}
 \bibitem{H} S. Heilman, \emph{Independent Sets of Random Trees and Sparse Random Graphs}, Journal of Graph Theory (2025), DOI:10.1002/jgt.23225. Preprint arXiv:2006.04756v1.
 \bibitem{BG} A. Basit, D. Galvin, \emph{On the independent set sequence of a tree}, Electronic Journal of Combinatorics 28(3), 2021, arXiv:2006.12562.
 \bibitem{RSW} D. Ralaivaosaona, M. \v{S}ileikis, S. Wagner, \emph{A central limit theorem for almost local additive tree functionals}, arXiv:1810.00467, Section 6.1, Theorem 10.
 \bibitem{J} S. Janson, \emph{Asymptotic normality of fringe subtrees and additive functionals in conditioned Galton--Watson trees}, arXiv:1312.1211, Theorem 1.2.
 \bibitem{LM} V. E. Levit, E. Mandrescu, terminal independent-set sequence monotonicity for trees, cited as Theorem 1.8 in Heilman's published paper.
+\bibitem{FLNYZ} Fang, Lu, Nevo, Yao, Zheng, \emph{Unimodality of Independence Polynomials for Sufficiently Large Forests}, arXiv:2609.20961.
+\bibitem{LVZ} W. Li, K. Vallier, T. Zhang, \emph{Unimodality of Forest Independence Polynomials}, arXiv:2610.07943.
+\bibitem{ZL} T. Zhang, W. Li, \emph{Unimodality of Forest Independence Polynomials}, Zenodo DOI:10.5281/zenodo.22999166.
+\bibitem{Levit} Levit, \emph{Barrier Log-Concavity of Large Forests}, arXiv:2610.22098.
 \end{thebibliography}
 \end{document}

```
