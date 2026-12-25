# Publication revision verification

The exact proof body was independently reviewed in the source versions listed in the two audit receipts. A fresh root comparison of reviewed and final source confirms mathematical argument unchanged; edits are attribution, prior-art scope, bibliography and explicit statement of what is not claimed. Unified diff follows.

```diff
--- /tmp/q83-delta0.tex	2026-12-24 18:03:55.302823999 -0600
+++ /tmp/q83-delta1.tex	2026-12-24 18:03:55.406763870 -0600
@@ -16,7 +16,7 @@
 \[
  c_{k,n}=\binom{n-k+1}{k},\qquad 0\le k\le(n+1)/2.
 \]
-Question 8.3 asks whether an exponential improvement holds with high probability. The corresponding preprint \href{https://arxiv.org/abs/2006.04756}{arXiv:2006.04756v1} states Question 1.23, referring to Lemma 8.3. Its surrounding derivation sets $\alpha=k/n$ and takes Stirling asymptotics, so the natural regime is a fixed positive density $\alpha$ as $n\to\infty$. For a fixed integer $k$, a positive exponential factor in $n$ is impossible, since $x_k(T_n)\le\binom nk$ is polynomial. The theorem below is explicitly for fixed proportional density.
+Question 8.3 asks whether an exponential improvement holds with high probability. The corresponding preprint \href{https://arxiv.org/abs/2006.04756}{arXiv:2006.04756v1} states Question 1.23, referring to Lemma 8.3. Its surrounding derivation sets $\alpha=k/n$ and takes Stirling asymptotics, so the natural regime is a fixed positive density $\alpha$ as $n\to\infty$. For a fixed integer $k$, a positive exponential factor in $n$ is impossible, since $x_k(T_n)\le\binom nk$ is polynomial. The theorem below is explicitly for fixed proportional density. The more general (and logically different) unimodality question has meanwhile been solved for every finite forest by Zhang--Li (Zenodo DOI:10.5281/zenodo.22999166, 27 September 2026) and Li--Vallier--Zhang, arXiv:2610.07943 (6 October 2026), Theorem 1.1, the latter accompanied by a Lean development. Fang--Lu--Nevo--Yao--Zheng, arXiv:2609.20961, Theorem 1.2 and Section 9, had previously proved eventual forest unimodality and strict log-concavity for fixed positive density through $17\beta(F)/25$; Levit, arXiv:2610.22098, Theorem 1.3, completes the strict prefix from rank one through that fraction. Li--Vallier--Zhang, Section 2.2, Lemma 2.2, also uses a general conditional binomial mixture. These global unimodality, prefix log-concavity, and binomial-fiber results precede the present work. They do not identify the normalized limiting mode of the random labeled tree, its individual-coefficient entropy, or its strict exponential improvement over path counts.
 
 Define the positive constant $\Omega$ by $\Omega=e^{-\Omega}$, the classical limiting independence ratio of uniform labeled trees. For a finite rooted tree $H$, let
 \[
@@ -94,7 +94,7 @@
  I_H=\max\{0,1-\sum_C I_C\}\in\{0,1\},\qquad
  \beta(H)=\sum_C\beta(C)+I_H
 \]
-follows by deciding whether to use the root. Thus $\beta(T_n)=\sum_v I_{T_{n,v}}$. The empirical fringe law gives $\beta(T_n)/n\to\mathbb E I_{\mathcal T}=\Omega$, because with Poisson$(1)$ independent child states the probability all children have $I=0$ is $e^{-\mathbb E I}$. This recovers the classical uniform-tree independence ratio (e.g. Moon, 1973), included here for self-containedness. In particular $\Omega>1/2$ since $e^{-1/2}>1/2$. For $t\ge0$,
+follows by deciding whether to use the root. Thus $\beta(T_n)=\sum_v I_{T_{n,v}}$. The empirical fringe law gives $\beta(T_n)/n\to\mathbb E I_{\mathcal T}=\Omega$, because with Poisson$(1)$ independent child states the probability all children have $I=0$ is $e^{-\mathbb E I}$. This recovers the classical uniform-tree independence ratio (e.g. Meir--Moon, 1988, and earlier work on random-tree independence numbers), included here for self-containedness. In particular $\Omega>1/2$ since $e^{-1/2}>1/2$. For $t\ge0$,
 \[
  e^{t\beta(T_n)}\le Z_{T_n}(e^t)\le 2^n e^{t\beta(T_n)}.
 \]
@@ -182,9 +182,13 @@
 \begin{thebibliography}{9}
 \bibitem{Heilman} S. Heilman, \emph{Independent Sets of Random Trees and Sparse Random Graphs}, Journal of Graph Theory (2025), DOI:10.1002/jgt.23225, Lemma 7.3, Question 8.3; arXiv:2006.04756v1, Lemma 8.3 and Question 1.23.
 \bibitem{Wingard} G. C. Wingard, \emph{Properties and Applications of the Fibonacci Polynomial of a Graph}, Ph.D. thesis, University of Mississippi, 1995, Theorem 5.1.
-\bibitem{Moon} J. W. Moon, \emph{The expected node-independence number of random trees}, Indagationes Mathematicae, 1973.
+\bibitem{MeirMoon} A. Meir, J. W. Moon, \emph{On maximal independent sets of nodes in trees}, Journal of Graph Theory 12 (1988), no. 2, 265--283.
 \bibitem{BG} A. Basit, D. Galvin, \emph{On the independent set sequence of a tree}, Electronic Journal of Combinatorics 28(3), 2021; arXiv:2006.12562.
 \bibitem{RSW} D. Ralaivaosaona, M. \v{S}ileikis, S. Wagner, \emph{A central limit theorem for almost local additive tree functionals}, arXiv:1810.00467, Section 6.1 and Theorem 10, DOI:10.1007/s00453-019-00622-4.
 \bibitem{Janson} S. Janson, \emph{Asymptotic normality of fringe subtrees and additive functionals in conditioned Galton--Watson trees}, arXiv:1312.1211, Theorem 1.2, DOI:10.1002/rsa.20568.
+\bibitem{FLNYZ} Fang, Lu, Nevo, Yao, Zheng, \emph{Unimodality of Independence Polynomials for Sufficiently Large Forests}, arXiv:2609.20961.
+\bibitem{Levit} Levit, \emph{Barrier Log-Concavity of Large Forests}, arXiv:2610.22098.
+\bibitem{ZL} T. Zhang, W. Li, \emph{Unimodality of Forest Independence Polynomials}, Zenodo DOI:10.5281/zenodo.22999166, 27 September 2026.
+\bibitem{LVZ} W. Li, K. Vallier, T. Zhang, \emph{Unimodality of Forest Independence Polynomials}, arXiv:2610.07943, 6 October 2026.
 \end{thebibliography}
 \end{document}

```
