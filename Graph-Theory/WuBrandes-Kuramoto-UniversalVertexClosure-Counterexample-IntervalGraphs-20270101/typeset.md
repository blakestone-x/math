# A single universal vertex can destroy global Kuramoto synchronization: a 49-vertex interval-graph counterexample

Blake Stone — January 1, 2027

## Abstract

Wu and Brandes ask whether adding a universal vertex preserves global synchronization for the homogeneous Kuramoto dynamics on simple graphs, and conjecture an affirmative answer. We disprove the assertion, even when the original graph is second-order globally synchronizing and both graphs are interval graphs. A seven-clique path with endpoint pendant classes provides a direct analytic infinite family of counterexamples. We also give a small explicit example: the graph on 48 vertices consisting of eight consecutive four-vertex cliques, joined completely between consecutive cliques, and eight independent pendant vertices attached to the entire clique at each end. Adding one universal vertex to this graph creates a strict nonsynchronous minimum modulo rotation. The proof reduces the energy to a one-dimensional pinned chain, then verifies a rational interval certificate in eight variables. Its Hessian decomposition lifts the certificate to the full graph, not merely to a symmetry-restricted flow.

## 1. The precise question

Hongjin Wu and Ulrik Brandes, *Global synchronization beyond dense graphs: the case of threshold graphs*, [arXiv:2511.12646v6](https://arxiv.org/pdf/2511.12646v6), June 18, 2026, §7 (printed p. 22), ask whether the graph obtained from a globally synchronizing graph by adding a universal vertex is again globally synchronizing, and explicitly expect an affirmative answer. Their graph is connected, simple and unweighted. Their main Theorem 1.3 establishes second-order global synchronization of connected threshold graphs. We retain exactly their homogeneous model, not a weighted or signed extension.

For a finite simple graph \(G=(V,E)\) the energy is
\[
 E_G(\theta)=\sum_{\{u,v\}\in E}(1-\cos(\theta_u-\theta_v)),
 \qquad \dot\theta=-\nabla E_G(\theta).
\tag{1}
\]
Configurations are phases in \(\mathbb T^V\), identified under common rotation when appropriate. A second-order stationary configuration has zero gradient and positive semidefinite Hessian. The Hessian quadratic form is
\[
 Q_\theta(h)=\sum_{\{u,v\}\in E}\cos(\theta_u-\theta_v)(h_u-h_v)^2.
\tag{2}
\]
The source distinguishes second-order global synchronization (every second-order stationary configuration is synchronous) from global synchronization (convergence to synchrony for almost every initial phase). It recalls the standard implication from the former to the latter for this analytic gradient flow; see its introduction and §3. We will show the stronger second-order property for the original graph, and a strict nonsynchronous local minimum with positive definite Hessian on the quotient by rotations after adding the universal vertex. Thus both possible preservation statements fail.

## 2. Graph family and synchronization before the addition

For integers \(K\ge2\), \(M\ge2\), \(L\ge1\), define \(G=G(K,M,L)\) as follows.

* The mutually disjoint cliques \(C_1,\ldots,C_K\) each have \(M\) vertices.
* Every vertex of \(C_i\) is joined to every vertex of \(C_{i+1}\), for \(1\le i<K\). There are no other edges between different cliques.
* The two disjoint independent sets \(D_1,D_K\) each have \(L\) vertices. Every member of \(D_1\) is adjacent to all vertices of \(C_1\), and every member of \(D_K\) to all vertices of \(C_K\). There are no other edges incident to these sets.

Write \(H=G+u\) for the addition of one universal vertex \(u\), adjacent to every original vertex. The two graphs have \(KM+2L\) and \(KM+2L+1\) vertices respectively.

These are interval graphs. Give every vertex of \(C_i\) the interval \([i,i+3/2]\); two different clique intervals overlap exactly when their indices differ by one. Place the \(L\) intervals of \(D_1\) pairwise disjoint strictly within \((1,2)\), and those of \(D_K\) pairwise disjoint strictly within \((K+1/2,K+3/2)\); neither region meets another clique. For \(H\) append an interval containing all the previous intervals. Both graphs are therefore in particular chordal, independently of any energy argument.

**Lemma 1.** Every \(G(K,M,L)\) is second-order globally synchronizing, and hence globally synchronizing.

**Proof.** Let \(z_v=e^{i\theta_v}\) at a second-order stationary configuration. Stationarity and nonnegativity of each diagonal Hessian entry give
\[
 \sum_{w\sim v}z_w=\mu_v z_v,\qquad
 \mu_v=\sum_{w\sim v}\cos(\theta_w-\theta_v)\ge0.
\tag{3}
\]
For vertices \(v\) in one clique \(C_i\), the closed neighborhood is identical. Adding \(z_v\) to (3) yields the same complex number \(S_i=\sum_{w\in N[v]}z_w=(1+\mu_v)z_v\) for every \(v\in C_i\). It is nonzero since \(1+\mu_v\ge1\), and all \(z_v\) in the clique are its positive unit direction. This is the closed-twin synchronization property, directly related to the source's Corollary 5.4.

A vertex in \(D_1\) now has a nonzero neighboring phasor sum \(M z_{C_1}\), so (3) forces its alignment with \(C_1\). Similarly every vertex in \(D_K\) aligns with \(C_K\). Sum the stationarity equations over \(C_1,\ldots,C_i\) together with \(D_1\) for \(1\le i<K\). All internal sine terms cancel, and the only crossing edges lie between \(C_i\) and \(C_{i+1}\). Thus \(M^2\sin(\theta_{C_{i+1}}-\theta_{C_i})=0\). In (2) take \(h\) to be the indicator of this same vertex subset. The quadratic form is \(M^2\cos(\theta_{C_{i+1}}-\theta_{C_i})\ge0\). Together these imply \(\theta_{C_i}=\theta_{C_{i+1}}\) modulo \(2\pi\). Hence all vertices are synchronized. This is a weighted-tree cut argument on the collapsed clique path. \(\square\)

## 3. A pinned-chain energy after adding the universal vertex

Fix the phase of \(u\) to zero, which removes common rotation. Look for a configuration where every vertex of \(C_i\) has phase \(x_i\), and where all members of each endpoint pendant class have the same phase \(y_i\), \(i=1,K\). For a single vertex in \(D_i\) its energy with the hub and the endpoint clique is
\[
 M(1-\cos(y_i-x_i))+(1-\cos y_i).
\]
For every \(x\in\mathbb R\), define
\[
 R_M(x)=|M e^{ix}+1|=\sqrt{M^2+1+2M\cos x},
 \qquad V_M(x)=M+1-R_M(x).
\tag{4}
\]
Since \(M>1\), \(R_M(x)\ge M-1>0\). The pendant energy is minimized uniquely modulo \(2\pi\) at
\[
 e^{iy_i}=(M e^{ix_i}+1)/R_M(x_i),
\tag{5}
\]
and its minimum is \(V_M(x_i)\). The second derivative in \(y_i\) there is \(R_M(x_i)>0\).

On the aligned clique subspace, minimizing all pendants and dividing the energy by \(M^2\) gives the smooth function
\[
 F_{K,M,L}(x)=
 \sum_{i=1}^{K-1}(1-\cos(x_{i+1}-x_i))
 +\frac1M\sum_{i=1}^K(1-\cos x_i)
 +\frac{L}{M^2}\{V_M(x_1)+V_M(x_K)\}.
\tag{6}
\]
Precisely the same energy is present in the full graph with unit-strength edges; the weights here arise only from counting identical edges. Useful derivatives are
\[
 V'_M(x)=\frac{M\sin x}{R_M(x)},\qquad
 V''_M(x)=\frac{M\cos x}{R_M(x)}
       +\frac{M^2\sin^2 x}{R_M(x)^3}.
\tag{7}
\]

**Lemma 2 (full Hessian lifting).** Suppose \(x\) is a stationary point of \(F_{K,M,L}\) with positive definite Hessian and with \(\cos(x_{i+1}-x_i)>0\) for every \(i\). Construct the full configuration of \(H\) by (5), the constant clique phases \(x_i\), and the hub phase zero. Then this is a full stationary configuration, and its Hessian is positive definite after fixing the hub phase; equivalently it is positive semidefinite on the full space with kernel exactly the constant direction.

**Proof.** Symmetry makes the gradient identical at all vertices in each class. Their collective derivatives are the derivatives of the energy on constant class phases. After eliminating the pendant means by (5), these collective derivatives vanish by stationarity of (6), with the chain rule (the derivative in each pendant phase is already zero). Thus each original vertex derivative is zero. The sum of all full derivatives is zero by rotation invariance, so the hub derivative is zero as well.

For (2), fix \(h_u=0\). Decompose the perturbation on each clique and pendant class into its average value and a zero-sum vector on that class. Any complete bipartite edge set between two different classes has constant cosine weight. For classes \(A,B\) of sizes \(m,n\), write \(h_v=\bar h_A+\tilde h_v\) for \(v\in A\), and similarly in \(B\). Then
\[
 \sum_{a\in A,b\in B}(h_a-h_b)^2
 =mn(\bar h_A-\bar h_B)^2+n\sum_{a\in A}\tilde h_a^2
    +m\sum_{b\in B}\tilde h_b^2 .
\tag{8}
\]
There are no cross terms between the mean and zero-sum subspaces. Within a clique all equilibrium phase differences are zero, and the internal quadratic form on its deviations is \(M\sum\tilde h_v^2\).

For the clique zero-sum component at an interior class the total coefficient in front of this squared norm is
\[
 M + M\!\!\sum_{j:\,|j-i|=1}\!\!\cos(x_j-x_i)+\cos x_i \ \ge M-1>0.
\]
At an endpoint one also adds \(L\cos(y_i-x_i)>0\), because from (5),
\(\cos(y_i-x_i)=(M+\cos x_i)/R_M(x_i)>0\). For each pendant zero-sum component the coefficient is
\(M\cos(y_i-x_i)+\cos y_i=R_M(x_i)>0\). Hence every nonzero zero-sum perturbation contributes strictly positively.

On the mean subspace, the Hessian is the ordinary Hessian in the \(K\) clique variables and the two pendant variables (hub fixed). In the two pendant variables its diagonal block is \(\operatorname{diag}(L R_M(x_1),L R_M(x_K))>0\). Eliminating these variables by (5) gives a Schur complement equal to \(M^2\nabla^2 F_{K,M,L}(x)\); this follows by differentiating the first-order pendant minimization equations, whose Hessian block is invertible. The Schur complement is positive definite by assumption. Thus the full mean block is positive definite. Combining with the deviations proves positivity on \(h_u=0\). For arbitrary \(h\), subtract \(h_u\) from every coordinate; (2) is unchanged and equals zero only on constant vectors. \(\square\)

A nonsynchronous stationary configuration of this type is a strict local minimum on the phase quotient. The negative gradient flow on the quotient has a hyperbolic attracting equilibrium there, since the Hessian is positive definite for the positive definite induced metric. Equivalently, sufficiently near the rotation orbit in the full torus, an open set of initial states converges to that orbit rather than synchrony. This proves failure of global synchronization in the dynamical sense as well as failure of second-order synchronization. No assumption about the behavior of degenerate stationary points of \(H\) is needed.

## 4. An elementary analytic infinite family (no numerical certificate)

**Theorem 3.** For every integer \(M\ge300\) and every integer \(L\ge25M^2\), \(G(7,M,L)\) is globally synchronizing, but \(G(7,M,L)+u\) has a strict nonsynchronous energy minimum modulo rotations.

**Proof.** In (6) set \(K=7\), \(T=L/M^2\ge25\), and define \(x_i^*=(i-1)\pi/3\). Consider the box
\[
 x_i=x_i^*+e_i,\qquad |e_i|\le r_i
 =\frac1{20}+\frac{(i-1)(7-i)}{100},
 \qquad 1\le i\le7.
\tag{9}
\]
The largest \(r_i\) is \(14/100\). Every edge increment stays within \(28/100\) of \(\pi/3\). Since cosine is 1-Lipschitz and \(\cos(\pi/3)=1/2\), on this entire interval it is at least \(22/100\). Sine is therefore strictly increasing there, and its derivative has that lower bound.

If \(2\le i\le6\) and \(e_i=r_i\), then the derivative of the path term in \(x_i\) is
\[
 \sin(\pi/3+e_i-e_{i-1})-\sin(\pi/3+e_{i+1}-e_i)
 \ge\frac{22}{100}\bigl(2r_i-r_{i-1}-r_{i+1}\bigr)
 =\frac{44}{10000}.
\]
The second difference identity is \(2r_i-r_{i-1}-r_{i+1}=2/100\). The site derivative has absolute value at most \(1/M\le1/300<44/10000\); there is no endpoint term here. Thus the total derivative is strictly positive on this face, and strictly negative on the lower face \(e_i=-r_i\) by the same reversed inequalities.

For an endpoint face \(e_i=\pm1/20\), \(i=1,7\), periodicity gives the same value \(V'_M(\pm1/20)\). For the upper face,
\[
 T V'_M(1/20) \ge 25\frac{300}{301}\left(\frac1{20}-\frac{1}{6\cdot20^3}\right)>1+\frac1{300}.
\]
Here \(R_M(x)\le M+1\) and \(\sin z\ge z-z^3/6\) for \(z=1/20\). Since one adjacent path derivative has absolute value at most one and the site derivative at most \(1/300\), the total derivative is strictly positive on the upper endpoint face and strictly negative on the lower face.

The continuous function \(F\) has a minimizer on the compact box (9). At each boundary point, one of these outward partial derivatives is nonzero with the specified sign, so moving slightly inward in that coordinate lowers the function. Therefore the minimizer lies in the interior and is stationary.

We verify positive definiteness directly on the entire box. The path Hessian contributes at least \(0.22\sum_{i=1}^6(h_{i+1}-h_i)^2\). The site term contributes at least \(-\|h\|_2^2/M\). On endpoint intervals (7) gives \(V''_M(x)\ge(M/(M+1))\cos(1/20)>0.9\). The endpoint contribution is at least \(0.9T(h_1^2+h_7^2)\). With \(D=\sum_{i=1}^6(h_{i+1}-h_i)^2\), Cauchy–Schwarz gives
\[
 \|h\|_2^2
 \le\sum_{i=1}^7\{2h_1^2+2(i-1)D\}=14h_1^2+42D.
\]
It follows that
\[
 h^\top\nabla^2F h
 \ge(0.22-42/300)D+(0.9\cdot25-14/300)h_1^2.
\tag{10}
\]
Both coefficients are strictly positive, and \(D=h_1^2=0\) implies \(h=0\). The stationary point therefore meets Lemma 2. Moreover \(x_4\in[\pi-0.14,\pi+0.14]\), far from the hub phase zero, so the configuration is nonsynchronous. Lemma 1 gives the base graph and Lemma 2 gives the required strict minimum and open basin after adding \(u\). \(\square\)

In particular this is an analytic proof of the negative answer on simple interval graphs, not dependent on floating-point numerical optimization.

## 5. A 49-vertex explicit counterexample, certified by rational arithmetic

The same mechanism can be certified at much smaller sizes. Set
\[
 K=8,\qquad M=4,\qquad L=8,\qquad T=L/M^2=1/2.
\tag{11}
\]
The original graph has 48 vertices, and after adding \(u\) it has 49. We do not assert that this is the smallest possible example.

Let \(c_i\) be the following eight rational numbers, written as integer numerators over \(10^{12}\):
\[
\begin{aligned}
 &(576315851404,\quad 944660521043,\quad
 1542243699502,\quad 2490747426322,\\
 &\quad 3792437880858,\quad 4740941607677,\quad
 5338524786137,\quad 5706869455775)/10^{12}.
\end{aligned}
\tag{12}
\]
Put \(r=10^{-5}\) and \(\lambda=10^{-3}\).

**Certificate.** The following three bounds hold using only rational interval arithmetic:
\[
 \|\nabla F(c)\|_\infty<10^{-10},\qquad
 \nabla^2 F(x)\succ \lambda I\quad\text{if }|x_i-c_i|\le r,
 \qquad \cos(x_{i+1}-x_i)>0\quad(1\le i<8)
\tag{13}
\]
on that box for the last two statements.

Here are the equations and a reproducible verification, so the numeric-looking phase values (12) are rational input, not assertions of exact stationarity. Write \(s_i=\sin x_i\), \(q_i=\cos x_i\), \(p_i=\sin(x_{i+1}-x_i)\), \(b_i=\cos(x_{i+1}-x_i)\) for \(1\le i<8\), with \(p_0=p_8=b_0=b_8=0\). The gradient and Hessian of (6) at (11) are
\[
 g_i=s_i/4+p_{i-1}-p_i+
 {\bf1}_{i=1,8}\frac{2s_i}{R_i},
 \qquad R_i=\sqrt{17+8q_i},
\tag{14}
\]
\[
 A_i=(\nabla^2F)_{ii}=q_i/4+b_{i-1}+b_i+
 {\bf1}_{i=1,8}\left(\frac{2q_i}{R_i}+\frac{8s_i^2}{R_i^3}\right),
 \quad
 (\nabla^2F)_{i,i+1}=-b_i,
\tag{15}
\]
with all other off-diagonal entries zero. Let the shifted principal pivots be
\[
 d_1=A_1-\lambda,\qquad
 d_i=A_i-\lambda-b_{i-1}^2/d_{i-1}\quad (2\le i\le8).
\tag{16}
\]
Positive values of all \(d_i\) are equivalent to positive definiteness of \(\nabla^2F-\lambda I\) by elementary tridiagonal elimination.

For clarity, the interval computation is exactly this. Store every interval endpoint as an integer divided by \(S=10^{24}\); use addition and subtraction in that format, and multiplication and division with lower endpoints rounded downward and upper endpoints rounded upward to that same grid. For any rational \(z\) in (12) or any adjacent difference, approximate sine and cosine with their Taylor polynomials through degrees 59 and 60 respectively. Generate successive terms by multiplying by \(-z^2/[(m+1)(m+2)]\), with initial term \(z\) for sine, \(1\) for cosine. Add the signed interval terms; extend by the corresponding Lagrange remainder \(6^{m+1}/(m+1)!\) on each side, since all inputs have absolute value at most 6 and the derivatives of sine and cosine have absolute value at most 1. Round the remainder outward. Thus the intervals at the center are rigorous even with rational fixed-point rounding.

For (14) use these intervals at the exact center. For (15)–(16), enlarge each center sine and cosine interval by \(r\) at both ends, and each adjacent-difference sine and cosine interval by \(2r\), using their 1-Lipschitz property. Square roots are bounded using the integer floor square root of the scaled radicand (and the ceiling for the upper endpoint). All denominators in (14)–(16) have strictly positive lower endpoint. Direct rational operations give the following conservative lower bounds for the shifted pivots; the exact integer intervals are provided in the companion output.

| \(i\) | lower bound for \(d_i\) |
|---:|---:|
| 1 | 1.506 |
| 2 | 1.327 |
| 3 | 0.900 |
| 4 | 0.271 |
| 5 | 0.388 |
| 6 | 0.541 |
| 7 | 0.642 |
| 8 | 0.151 |

The gradient interval absolute endpoints are all smaller than \(1.2\cdot10^{-12}\), which implies the stated \(10^{-10}\) bound. The smallest of the lower bounds for all adjacent cosines exceeds \(0.265\). All decimals in these inequalities are terminating decimals and thus exact rational comparisons. Equations (14)–(16), including the Taylor and square-root enclosure procedures, are implemented in the standalone companion \(\texttt{WuBrandes-UniversalVertexCounterexample-ExactCertificate.js}\); it uses BigInt arithmetic and stores the output intervals as integer strings to avoid binary floating-point conversion. The matching JSON output is \(\texttt{WuBrandes-UniversalVertexCounterexample-ExactCertificate-output.json}\). This establishes (13).

**Theorem 4.** For (11), the cone \(H=G+u\) is not globally synchronizing, whereas \(G\) is second-order globally synchronizing.

**Proof.** Minimize \(F\) on the closed Euclidean ball \(\|x-c\|_2\le r\), contained in the box of (13). On its boundary, put \(h=x-c\). The fundamental theorem of calculus applied to the gradient on the segment from \(c\) to \(x\) gives
\[
 \langle\nabla F(x),h\rangle
 \ge-\|\nabla F(c)\|_2 r+\lambda r^2
 >-\sqrt8\,10^{-10} r+10^{-3}r^2>0,
\tag{17}
\]
where \(r=10^{-5}\). Thus a small step toward \(c\) decreases \(F\), so a minimizer of the ball lies in its interior, is stationary, and has positive definite Hessian by (13). All its consecutive-edge cosines are strictly positive. Lemma 2 lifts it to a strict full energy minimum modulo rotation. Since the fourth and fifth clique phases are within \(10^{-5}\) of the rational numbers \(2.490747426322\) and \(3.792437880858\), they differ from the hub by nonzero angles modulo \(2\pi\); the equilibrium is nonsynchronous. Lemma 1 proves the asserted original graph property. \(\square\)

The certificate is not a simulation of trajectories or an approximate critical point taken on faith: (17) supplies an actual critical point by compact minimization, (16) controls its entire small neighborhood by rigorous interval bounds, and Lemma 2 proves stability against all clique/pendant symmetry-breaking perturbations.

## 6. Arbitrarily many universal vertices can destroy synchronization, but sufficiently many restore it

The preceding analytic box can accommodate more than one universal vertex, and gives a nonmonotonicity statement for a single increasing sequence of ordinary simple graphs.

**Corollary 5.** For each positive integer \(b\) there exists a connected interval graph \(G\) such that \(G\) is second-order globally synchronizing, every \(G\vee K_h\) for \(1\le h\le b\) is not globally synchronizing, but \(G\vee K_h\) is second-order globally synchronizing for all sufficiently large \(h\). All the graphs in this sequence are interval graphs. The initial graph can be chosen to have arbitrarily large vertex connectivity.

**Proof.** For an arbitrary finite \(h\ge1\), adjoining \(h\) universal vertices means taking the complete join \(G\vee K_h\), where every vertex of the adjoined clique meets every original vertex. We construct the nonsynchronous minimum with all hub phases equal to zero; then eliminate the pendant phases by
\[
 e^{iy_i}=(M e^{ix_i}+h)/R_{M,h}(x_i),\quad
 R_{M,h}(x)=\sqrt{M^2+h^2+2Mh\cos x},\quad
 V_{M,h}(x)=M+h-R_{M,h}(x).
\tag{18}
\]
Assume \(M\ge300h\) and \(L\ge25M^2/h\). The reduced energy after division by \(M^2\) is (6) with \(1/M\) replaced by \(h/M\) and \(V_M\) by \(V_{M,h}\). The derivatives in (7) are replaced by
\[
 V'_{M,h}(x)=Mh\sin x/R_{M,h}(x),\quad
 V''_{M,h}(x)=Mh\cos x/R_{M,h}(x)+M^2h^2\sin^2 x/R_{M,h}(x)^3.
\]
The proof of Theorem 3 using the same box (9) carries through with identical bounds: the site gradient and Hessian are bounded in magnitude by \(h/M\le1/300\); the endpoint pinning term has
\[
 (L/M^2)V'_{M,h}(1/20)
 \ge 25(300/301)\sin(1/20)>1+1/300,
\]
and \((L/M^2)V''_{M,h}(x)>0.9\cdot25\) for \(|x\bmod 2\pi|\le1/20\). In the last expression the notation means a representative in \([-1/20,1/20]\). The path derivative and Hessian estimates are unchanged. Hence a stationary point lies in the interior of the box, with positive definite reduced Hessian, positive consecutive-edge cosines and a nonsynchronous fourth clique.

In the full graph decompose the perturbations into class means and zero-sum components as in (8), using the additional hub clique as one more class. The mean block with its hub mean fixed to zero has the same strictly positive Schur complement, since the pendant block is now \(\operatorname{diag}(LR_{M,h}(x_1),LR_{M,h}(x_7))>0\). The gradient of each hub is equal by symmetry; because all original gradients vanish and the full sum vanishes, the hub gradients vanish individually. The original clique zero-sum coefficients are at least \(M-h>0\), and the pendant zero-sum coefficients equal \(R_{M,h}>0\). The new hub zero-sum coefficient is
\[
 h+M\sum_{i=1}^7\cos x_i+L(\cos y_1+\cos y_7).
\]
At each endpoint \(x_i\bmod2\pi\) is within \(1/20\) of zero. The positive real combination in (18) has argument between zero and this representative, since \(M,h>0\); in particular \(\cos y_i>\tfrac12\). The hub coefficient therefore exceeds \(h-7M+L>0\), because \(L\ge25M^2/h\ge7500M\). Thus the full Hessian is positive definite modulo common rotation exactly as before, including perturbations breaking symmetry within the entire adjoined clique.

Now select one integer \(M\ge300b\) and \(L\ge25M^2\) and take \(G=G(7,M,L)\). Then for each \(1\le h\le b\) the requisite inequalities hold simultaneously, so all those joins fail global synchronization. The original graph has the property by Lemma 1. Every \(G\vee K_h\) remains interval by adjoining \(h\) copies of a long interval covering every original interval. The original graph is exactly \(M\)-vertex-connected: deleting fewer than \(M\) vertices leaves at least one vertex in each clique and hence all remaining cliques and pendants connected; deleting the entire clique \(C_1\) disconnects the nonempty pendant set \(D_1\). Consequently \(M\) can be chosen arbitrarily large.

Finally, for **any** finite simple graph \(G\), not just this family, if \(h>\Delta(G)\) then \(G\vee K_h\) is second-order globally synchronizing. At a second-order stationary configuration the hub clique members are closed twins, so by (3) they are all aligned; rotate them to zero. Each original vertex sees the local field
\[
 h+\sum_{w\sim_G v} e^{i\theta_w},
\]
whose real part is at least \(h-\Delta(G)>0\). Equation (3) shows that the field is a strictly positive multiple of the phase at that vertex. Thus every original phase has a unique representative in \((-\pi/2,\pi/2)\). If the maximum such phase were strictly positive, its energy derivative would have a strictly positive contribution \(h\sin\theta_v\) from the hub and nonnegative contributions from all original neighbors (their phase differences lie in \([0,\pi)\)). This contradicts stationarity. Applying the analogous argument to a negative minimum shows all phases are zero. The general large-\(h\) assertion and the reentrant synchronization claimed in the corollary follow. \(\square\)

This establishes that closure failure is not an isolated one-vertex anomaly; along a single join sequence there can be arbitrarily long nonsynchronizing stretches after a synchronizing initial graph, with synchronization guaranteed again once the adjoined clique is sufficiently large. It does not assert multiple alternating transitions, or an optimal recovery threshold.

## 7. Source scope and consequences

The direct named question is Wu–Brandes [arXiv:2511.12646v6, §7, printed p.22](https://arxiv.org/pdf/2511.12646v6#page=22). Their energy, homogeneous flow, definition of second-order synchronization, and threshold-graph theorem are antecedents. Their Corollary 5.4 on closed twins is a direct special mechanism used in Lemma 1. Tree synchronization and rotation-invariant Hessian tests are also classical ingredients. The proof above is self-contained at these steps and does not claim to discover them. The novel scope is the failure of preservation by a single universal vertex, with an explicit interval-graph witness and an analytic infinite family. In physical terms, adding the universal vertex couples every oscillator directly to one new phase, but strong clique-to-clique interactions and endpoint pendant classes generate a stable winding despite the original graph having no nonsynchronous second-order state.

The examples also show that interval graphs, and hence chordal graphs, are not all globally synchronizing. This is a consequence of the same counterexample, not an assertion of priority over every earlier chordal-graph counterexample. Threshold graphs are a proper subclass of these graphs, and the constructions do not contradict the source's threshold theorem. We make no claim of the optimal smallest counterexample, of a structural characterization of all synchronizing interval graphs, or of any external peer review.

The exact-source-ID search in the existing research repository returned no prior matching work. Current and historical searches for Wu–Brandes universal extension, Kuramoto cone/interval/chordal graph global synchronization and preservation found the original open question, classical synchronization papers and adjacent density/random-graph results, not an exact matching disproof. An independent registry search over the 14,045 WRS and 5,021 AIRR records found no title or source-ID matching the exact problem. The source's latest v6 was directly inspected. This is a priority comparison of the stated preservation problem, not a claim that winding states or twin synchronization are new.
