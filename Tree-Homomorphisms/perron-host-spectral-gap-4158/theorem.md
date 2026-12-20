# A linear even-path domination threshold on spectrally separated hosts

**Theorem.** Let \(G\) be a finite connected simple graph with an edge, \(\mu\) its uniform probability measure, and \(T\) its adjacency matrix divided by \(|V(G)|\), viewed as a self-adjoint operator on \(L^2(\mu)\). Let \(\rho>0\) be its Perron eigenvalue, \(f\ge0\) a Perron eigenfunction with \(\mathbb E_\mu f^2=1\), \(M=\|f\|_\infty\), and \(\tau=\max(0,\lambda_2(T)/\rho)\), using the second largest **algebraic**, not absolute, eigenvalue. For each odd positive \(m\), write \(P_{m+1}\) for the \(m\)-edge path. Every tree \(H\) of \(E\) edges obeys
\[
  t(H,G)^{1/E}\ge t(P_{m+1},G)^{1/m}
  \quad\text{if}\quad
  E\ge \frac{4(1+\log M)}{1-\tau^m}\,m .
\]
One may replace \(M\) by \(1/\rho\), and hence by \(1/p\) if the host edge density is at least \(p>0\). In particular, if \(\rho\ge\rho_0>0\) and \(\tau\le1-\eta/m\) for a fixed \(0<\eta\le1\), then this is an explicit linear threshold uniform over all source trees and such hosts: \(E\ge4(1+\log(1/\rho_0))m/(1-e^{-\eta})\). Bipartiteness of a connected host does not cause a gap failure through the eigenvalue \(-\rho\).

## 1. A stationary expansion for an arbitrary source tree

Let \(\pi=f^2\mu\). On the positive support use the stochastic kernel
\[
    K(x,y)=\frac{\mathbf 1_{\{xy\in E(G)\}} f(y)\mu(y)}{\rho f(x)}.
\]
The eigenfunction equation gives row sum one and the symmetry of \(\mu(x)\mu(y)f(x)f(y)\mathbf 1_{xy\in E(G)}\) gives reversibility under \(\pi\). Connectedness implies \(f>0\); the same argument works on a Perron support if extensions to disconnected hosts are desired.

Root the source tree arbitrarily, map its root according to \(\pi\), and map each child by \(K\) from its parent, independently conditional on the parent. This law \(Q\) is supported on homomorphisms and has \(\pi\) as the image marginal at every vertex. Its density relative to uniform labeling \(\mu^{V(H)}\) on its support is
\[
  \frac{dQ}{d\mu^{V(H)}}(\phi)=\rho^{-E}\prod_{v\in V(H)} f(\phi(v))^{\,2-\deg_H(v)}.
\]
Indeed the root contributes \(f^2\) initially and each edge contributes the child factor divided by the parent factor. The expected reciprocal likelihood on \(Q\) is at most \(t(H,G)\) (and equal here, since \(f>0\)). Jensen's inequality, together with \(\sum_v(2-\deg_H(v))=2\), gives
\[
 t(H,G)\ge \rho^E e^{-D},\qquad
 D=\mathbb E_\mu[f^2\log f^2].
\]
This is the usual stationary Perron entropy mechanism, not an independent proof of a stationary law that always settles the universal conjecture.

Write \(A=(\mathbb E_\mu f)^2\). For \(0\le x\le M\), put \(h(x)=x^2\log x^2-x^2+1\) with its continuous value at zero. For positive \(x\), \(h''(x)=4(1+\log x)\le4(1+\log M)\), and \(h(1)=h'(1)=0\). Thus \(h(x)\le2(1+\log M)(x-1)^2\) by Taylor's bound (and by a limit at zero), since \(M\ge1\). It follows that
\[
 D=\mathbb E_\mu h(f)\le4(1+\log M)(1-\sqrt A)\le4(1+\log M)(1-A).
\]
Also \(\rho f(x)=\sum_y\mu(y)\mathbf1_{xy\in E(G)}f(y)\le\mathbb E_\mu f\le1\), giving \(M\le1/\rho\). The constant unit vector's Rayleigh quotient gives \(\rho\ge t(K_2,G)\).

## 2. The odd path spectral comparison

Since \(m\) is odd, for every non-Perron eigenvalue \(\lambda\le\tau\rho\), its normalized power satisfies \((\lambda/\rho)^m\le\tau^m\) even if \(\lambda<0\). The squared projection of \(1\) on \(f\) is \(A\). Consequently
\[
 \frac{t(P_{m+1},G)}{\rho^m}
 =\langle 1,(T/\rho)^m1\rangle
 \le A+\tau^m(1-A)
 =1-(1-A)(1-\tau^m).
\]
Apply \(-\log(1-z)\ge z\) and the bound on \(D\) to get the theorem. If \(A=1\), then \(f=1\), the host is regular, and for every tree both densities per edge equal \(\rho\).

One can replace \(1-\tau^m\) by the **mean odd-moment deficit** \(\Gamma_m=(1-A)^{-1}\sum_{i\ge2}|\langle1,f_i\rangle|^2(1-(\lambda_i/\rho)^m)\) (for \(A<1\)), using equality in the displayed spectral identity and then the same logarithm bound. This excludes spurious small gaps caused by eigenspaces orthogonal to the constant vector. More precisely the sufficient constant can also use \(4(1+\log M)/(1+\sqrt A)\) in its numerator. These refinements are not needed for the claimed host restriction.

## 3. Connected components and localization of a counterexample

A finite host with connected components \(G_i\), vertex fractions \(\gamma_i=|V(G_i)|/|V(G)|\), satisfies for any connected source \(F\) of \(r\) edges
\[
   t(F,G)=\sum_i\gamma_i^{r+1}\,t(F,G_i).
\]
Suppose \(E\ge m\) and all components with edges pass the theorem (isolated vertices give zero densities). Jensen with \(s=E/m\ge1\) then gives
\[
 t(H,G)\ge \sum_i \gamma_i \big(\gamma_i^m t(P_{m+1},G_i)\big)^s
 \ge \left(\sum_i\gamma_i^{m+1}t(P_{m+1},G_i)\right)^s .
\]
Thus no gap across different host components is required. Conversely a counterexample on a disconnected host must already fail the domination inequality on some connected component.

For a sequence of connected counterexample hosts with \(\rho\ge\rho_0>0\) and \(E/m\to\infty\), put \(\epsilon=4(1+\log(1/\rho_0))m/E\). Necessarily \(1-\tau^m<\epsilon\). Once \(\epsilon<1/2\), this gives \(1-\tau\le-\log \tau<-\log(1-\epsilon)/m\le2\epsilon/m=O_{\rho_0}(1/E)\). More strongly the mean spectral deficit \(\Gamma_m\) is \(O_{\rho_0}(m/E)\). Thus a superlinear obstruction cannot arise from a dense connected host whose positive-side normalized gap is bounded below on the order of \(1/m\), and its nonconstant part of the constant-vector spectral projection must itself be almost unaffected by the odd walk operator. The theorem does not eliminate sparse or nearly reducible hosts and does not give a universal linear bound.

## Prior scope

[Behague, Crudele, Noel and Simbaqueba, arXiv:2305.16542v2](https://arxiv.org/abs/2305.16542) supplies the exact conjecture and the general information-theoretic framework. The entropy calculation also uses the familiar rooted stationary Markov tree construction (e.g. [Zhao, Graph Homomorphism Inequalities, §5.5](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec17-18.pdf)); the positive-side gap criterion and explicit obstruction localization are the new content. The alternative forest/graph domination exponent proposal [Hexagon 2612.02518v1](https://hexagonmath.org/2612.02518v1) concerns fixed-pair exponents and does not supply this host-side comparison in the surrounding check. No novelty priority, external review, unrestricted use of a stationary reversible law, or full linear threshold is asserted.


The likelihood formula, entropy bound, algebraic-eigenvalue comparison and component mixing were independently reconstructed internally.
