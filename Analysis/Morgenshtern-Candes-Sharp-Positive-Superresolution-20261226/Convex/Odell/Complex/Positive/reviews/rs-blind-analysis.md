# Independent argument for Rondoš–Sobota Question 4.6

I consulted the question in [arXiv:2408.08016v2, p. 17](https://arxiv.org/pdf/2408.08016v2) before constructing this proof. The argument below gives a negative answer to the real question and applies to complex positive embeddings too.

Let \(L=[0,\omega_1]\) and \(K=B_{C(L)^*}\) in its weak-star topology. Coefficients are initially real. The evaluation map \(C(L)\to C(K)\) is a linear isometry by the dual ball formula. We will prove that **every pointwise linearly ordered subset of the real \(C(K)\) is norm separable**. In particular every positive linear operator \(C(L)\to C(K)\) has separable range. This rules out any positive embedding.

## The chain assertion

Identify elements of \(K\) with signed Radon measures of norm at most one. Write \(s(\mu)=\mu(L)\), \(F_\alpha(\mu)=\mu[0,\alpha]\) for \(\alpha<\omega_1\). These real continuous coordinates separate points of \(K\). Indeed the linear span of the constant and the clopen initial-interval indicators separates points of \(L\), is an algebra and is dense in \(C(L)\) by Stone–Weierstrass. Thus polynomials with rational coefficients in \(s\) and finitely many \(F_\alpha\) are uniformly dense in \(C(K)\).

Suppose on the contrary that a pointwise chain contains an uncountable family with pairwise sup distances at least \(d>0\). For each \(G\) in the family,
\[
 \sup_{\mu\in K}|G(\tau\mu)-G(\mu)|\longrightarrow0
                 \quad(\tau\uparrow1)
\]
by continuity on the compact space \([0,1]\times K\). By a countable choice of \(\tau\) and thinning there is an uncountable subfamily and a common \(0<\tau<1\) with this supremum less than \(d/10\).

Set \(N=\lceil4/(1-\tau)\rceil+1\) and take \(0<\epsilon<d/(100N)\). For each remaining \(G\) approximate it to within \(\epsilon\) by one of the rational polynomials above. Thin by the finite \(\Delta\)-system lemma so that all finite ordinal coordinate sets have a common root \(D\) with pairwise disjoint remainders \(B_G\). There must be uncountably many distinct finite sets since rational polynomials on a fixed finite set are countable and \(2\epsilon<d\). We can discard the empty remainders. All but countably many \(B_G\) lie strictly above \(D\), since the initial interval to any ordinal below \(\omega_1\) is countable. Recursively thin the remainders to an uncountable family of nonempty finite blocks, each entirely below or entirely above every other. At each countable stage only countably many candidates intersect the initial interval through the supremum of the earlier blocks. Thin again so the remainders have common length \(l\) and, on ordering the retained coordinates, every approximating function has the same polynomial expression
\[
                    P(s,(F_\alpha)_{\alpha\in D},(F_\alpha)_{\alpha\in B_G}).
\]
No relation between the order of the blocks and the pointwise order of the functions is required.

Let \(D_0=[0,\max D]\), or the empty set when \(D\) is empty. For any signed measure \(\mu\) of norm at most \(\tau\), put \(\eta=\mu|_{D_0}\), \(h=\eta(L)\), \(s=s(\mu)\). Define the interval
\[
 I=\{t\in\mathbb R:\|\eta\|+|t-h|+|s-t|\le\tau\}
\]
and the scalar function
\[
                  \Psi(t)=P(s,(F_\alpha(\eta))_{\alpha\in D},t,\ldots,t).
\]
Every \(t=F_\beta(\mu)\) with \(\beta\) in a block is in \(I\), by disjoint additivity of variation. The interval has diameter at most two.

Choose two ordered blocks, with first ordinals \(a<b\). For any \(t,t'\in I\) with \(|t'-t|\le (1-\tau)/2\), the measure
\[
       \nu=\eta+(t-h)\delta_a+(t'-t)\delta_b+(s-t')\delta_{\omega_1}
\]
has norm at most \(\tau+2|t'-t|\le1\). The two approximating functions on \(\nu\) have values \(\Psi(t)\) and \(\Psi(t')\). Monotonicity gives one inequality between these up to \(2\epsilon\). Interchanging \(t,t'\) in the construction gives the reverse inequality. This proves that the oscillation of \(\Psi\) on \(I\) is at most \(2N\epsilon\), by subdivision. The estimate is uniform in \(\mu\).

Choose two functions \(G<H\) among the retained family with infinitely many retained predecessors of \(G\) and infinitely many retained successors of \(H\). This is possible since at most countably many points of a linear order have finitely many predecessors or finitely many successors. Pick \(\lambda\in K\) with \(H(\lambda)-G(\lambda)\ge d\), and now take \(\mu=\tau\lambda\) in the preceding construction. Then \(H(\mu)-G(\mu)\ge4d/5\). All but finitely many of the disjoint intervals \([\min B_J,\max B_J]\) have arbitrarily small variation mass under \(\mu\). More explicitly, by uniform continuity of the common polynomial on the unit cube, take \(\gamma>0\) such that a sup coordinate perturbation at most \(\gamma\) costs at most \(\epsilon\). Outside finitely many intervals the mass is less than \(\gamma\). On the corresponding blocks the input list differs from the repeated first cumulative coordinate by at most \(\gamma\). Each such \(J(\mu)\) is therefore within \(2\epsilon\) of a value of \(\Psi\) on \(I\).

Take one such predecessor and one such successor. The difference between their readings on \(\mu\) is at least \(4d/5\), while the preceding bounds give at most \(4\epsilon+2N\epsilon<4d/5\). This proves the chain assertion.

## Consequences and checks

For a positive operator \(T\), the functions \(T1_{[0,\alpha]}\) form a chain, and adjoining \(T1\) preserves separability. The span of these functions is dense in the range up to closure. Hence the range is separable. Because \(\{1_{[0,\alpha]}:\alpha<\omega_1\}\) is uncountably 1-separated, \(C(L)\) itself is nonseparable. The canonical evaluation isometry therefore answers Question 4.6 negatively.

In fact the increasing family \(T1_{[0,\alpha]}\) is eventually constant. Otherwise one obtains \(d>0\) and cofinally many pairs \(\alpha<\beta\) with norm difference at least \(d\), by countable cofinality of the tolerances and uncountable cofinality of \(\omega_1\). Recursively choosing disjoint successive pairs would contradict separability of the chain. Thus there is a countable ordinal \(\gamma\) such that \(T\) annihilates every function vanishing on \([0,\gamma]\cup\{\omega_1\}\), by the density of the interval indicators and their differences there.

For the complex question one can also keep exactly the same compact space \(K\) of real signed measures. The complex linear map \(f\mapsto(\mu\mapsto\int f\,d\mu)\) is an isometry because all Dirac masses lie in \(K\). A positive complex-linear operator restricts to a real positive operator on the real-valued functions, so again has separable range.

The contraction of the entire signed ball before the finite-coordinate approximation is essential. On the positive probability simplex the two-point signed perturbation with \(t'<t\) need not be admissible. That simplex itself gives a positive evaluation isometry.


# Stronger theorem for all dual balls

There is a simpler general proof that does not use any ordinal structure of the dual ball. This gives a stronger obstruction and subsumes the preceding specialized argument.

**Theorem.** For every real or complex Banach space \(X\), let \(K=B_{X^*}\) with the weak-star topology. Every pointwise linearly ordered family in \(C(K,\mathbb R)\) is norm separable.

**Proof.** It suffices to treat the dual ball \(K=B_{C(S,\mathbb R)^*}\) of a real continuous function space on a compact Hausdorff space \(S\). Indeed a real Banach space embeds isometrically in some \(C(S,\mathbb R)\). Restriction gives a weak-star continuous surjection of dual balls by Hahn–Banach, and pullback preserves the order and uniform distances. For a complex space the map \(f\mapsto\Re f\) is a real-linear isometric weak-star homeomorphism from the complex dual ball to the dual ball of the underlying real space, with inverse \(g\mapsto [x\mapsto g(x)-i g(ix)]\).

Suppose there is an uncountable pairwise \(d\)-separated family of continuous real functions in a pointwise chain, for some \(d>0\). Write \(\mu\in K\) as a signed Radon measure on \(S\). As in the preceding proof, compactness and thinning give a common \(0<\tau<1\) so that for every retained \(G\)
\[
              \|G(\tau\,\cdot)-G\|_\infty<d/10 .
\]
Take \(N=\lceil 2/(1-\tau)\rceil\) and \(\epsilon=d/(100N)\).

Each function \(G\) can be uniformly approximated on \(K\) to within \(\epsilon\) by an expression \(P_G((\pi_G)_*\mu)\), where \(\pi_G:S\to D_G\) is a finite-valued Borel map, the pushforward is its vector of signed masses, and \(P_G\) is a rational-coefficient polynomial on this finite-dimensional real space. To see this, approximate first by a polynomial of finitely many continuous evaluations \(\mu\mapsto\mu(f)\) using Stone–Weierstrass. Approximate these finitely many continuous functions on \(S\) uniformly by rational-valued simple functions on a common finite Borel partition, also approximating the coefficients by rationals. The evaluations on the unit ball change uniformly by at most the function errors, so continuity of the polynomial on bounded boxes gives the stated conclusion. The final approximants need not be continuous.

Relabel the finite sets by initial segments of the integers. After thinning, fix a common finite set \(D\) and one common polynomial \(P\). Take a countably infinite sequence of distinct retained functions. By infinite Ramsey for finitely many colours, pass to a subsequence \(G_1,G_2,\ldots\) such that for every \(i<j\) the set
\[
                 R=\{(\pi_i(x),\pi_j(x)):x\in S\}\subset D^2
\]
is the same, and the order between \(G_i,G_j\) is the same. Negating the functions and their polynomial if necessary we may assume \(G_i\le G_j\). Every real matrix \(Q\) supported on \(R\) with entrywise \(\ell_1\) norm at most one is the pushforward of some \(\mu\in K\) by \((\pi_i,\pi_j)\). Choose one point of \(S\) for each pair with nonzero mass and place the corresponding signed mass there. Consequently for its row and column marginals \(a,b\),
\[
                        P(a)\le P(b)+2\epsilon . \tag{1}
\]

Let \(D_0=\{a\in D:(a,a)\in R\}\). If a matrix \(Q\) supported on \(R\) has norm at most \(\tau\) and marginals \(u,v\) supported on \(D_0\), then
\[
                          |P(u)-P(v)|\le 2N\epsilon. \tag{2}
\]
Indeed set \(w_l=(1-l/N)u+(l/N)v\), \(0\le l\le N\). For \(l<N\), the two matrices
\[
 \operatorname{diag}(w_l)+\frac{Q-\operatorname{diag}(u)}{N},
 \qquad
 \operatorname{diag}(w_{l+1})-\frac{Q-\operatorname{diag}(u)}{N}
\]
are supported on \(R\). Each has norm at most \(\tau+2\tau/N\le1\). Their marginals are \((w_l,w_{l+1})\) and \((w_{l+1},w_l)\), since the subtracted diagonal has the same row marginal as \(Q\). Apply (1) in both directions and sum. This signed perturbation of a diagonal matrix is where the full signed dual ball enters the argument.

To finish, choose \(\gamma>0\) so that changing an input in the unit \(\ell_1(D)\) ball by less than \(2\gamma\) changes \(P\) by less than \(\epsilon\). Put \(E_i=\pi_i^{-1}(D\setminus D_0)\). At each \(x\in S\) a fixed state of \(D\setminus D_0\) can occur at most once in the sequence \((\pi_i(x))\), by the definition of \(R\). Hence
\[
              \sum_i |\mu|(E_i)\le |D|\qquad(\mu\in K).
\]
Take \(k>|D|/\gamma+1\) and choose \(\lambda\in K\) with \(G_{k+1}(\lambda)-G_k(\lambda)\ge d\). At \(\mu=\tau\lambda\) the difference is at least \(4d/5\). There exist \(i\le k\) and \(j\ge k+1\) with \(|\mu|(E_i),|\mu|(E_j)<\gamma\). Delete \(E_i\cup E_j\) from \(\mu\) and push the resulting measure forward by \((\pi_i,\pi_j)\). The resulting matrix has norm at most \(\tau\) and marginals \(u,v\) supported on \(D_0\), each within \(2\gamma\) of its corresponding original marginal. By (2),
\[
 4d/5 \ \le\ G_j(\mu)-G_i(\mu)
              \ \le\ 4\epsilon+2N\epsilon ,
\]
a contradiction. This excludes a nonseparable chain, as every nonseparable metric space admits an uncountable uniformly separated subset. \(\square\)

**Corollaries.** For any compact \(L\) whose \(C(L)\) has a nonseparable pointwise chain there is an isometry \(C(L)\to C(B_{C(L)^*})\) but no positive isomorphic embedding, by applying the chain theorem to the images. For \(L=[0,\omega_1]\) every positive operator into \(C(B_{X^*})\), for any \(X\), has separable range by the density of the span of initial-interval indicators and the constant. This holds also for every ordinal interval and, by the same proof, any compact zero-dimensional linearly ordered space, since its clopen initial segments separate points. To see the latter directly, separate two points by a clopen set, then use the first point of its complement in the interval between them and compactness to obtain a jump. The same separability conclusion extends to finite linear combinations and norm limits of positive operators, by taking the closed span of countably many separable ranges.

The theorem also holds for \(C(K,\mathbb R)\) with \(K\) any continuous image of a weak-star dual ball by pullback. It does not hold for all compact convex \(K\), as the probability simplex over \([0,\omega_1]\) has a positive evaluation isometry.

This proof uses the source only for the formulation of the question. It is an independent argument, without an exhaustive novelty determination.
