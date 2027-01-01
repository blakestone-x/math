# The exact minimax failure tail for one-sided oblivious sketching of least squares

## Resolving the small-failure question in the zero-failure and augmented-subspace regimes

Blake Stone, independent research note, January 1, 2027.

## Abstract

Isotropy and high-probability injectivity, without upper distortion control, do not give ordinary subspace-embedding guarantees for least squares. The Simons workshop report and Townsend–Wang (2026) left open whether the usual \(1+O(\varepsilon)\) relative-error guarantee can nevertheless have \(O(\varepsilon)\) failure probability under extremely reliable one-sided injectivity. A December 2026 antecedent of He already establishes a qualitative high-dimensional obstruction. We give the exact worst-case tail in the zero-injection-failure model and, more generally, under injectivity on the augmented least-squares subspace. The tail depends on two budgets, the design trace excess and the optimal residual excess, combined by a sharp conditional Jensen inequality. For fixed design dimension \(d\) and error tolerance proportional to \(\varepsilon\), the sharp failure order is \(\sqrt{d\varepsilon}\), not \(O(\varepsilon)\), even when the sketch is injective almost surely. The same two-budget envelope is sharp for multiple right-hand sides, positive injection failure, and (as a supremum over ambient dimensions) arbitrarily compressive genuine oblivious sketches. The source's rank-one counterexample and its dimension-free upper bound are credited. We do not claim a solution for randomized SVD, nor a positive-failure guarantee with injectivity restricted only to the design subspace.

## 1. Primary source and statement

The source problem is §5.1, Problem 5.1, in N. Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v3, August 21, 2026, p. 38 (PDF page 38), https://arxiv.org/pdf/2602.05394v3. The exact question concerns near-relative error for sketch-and-solve least squares with an oblivious subspace injection (OSI) of injectivity close to one. The August 2026 update credits A. Townsend and C. Wang, *Oblivious Subspace Injection Is Not Enough for Relative Error*, arXiv:2604.10215v2, August 4, 2026, §3, https://arxiv.org/pdf/2604.10215v2. Townsend–Wang Theorem 3.2 constructs a globally injective isotropic rank-one perturbation of the identity with constant-factor loss on an event of probability of order \(\varepsilon\), and the discussion immediately after its proof, p. 8, explicitly leaves open relative-error guarantees with failure probability of order \(O(\varepsilon)\). The Simons update also asks whether even smaller OSI failure probabilities, e.g. polynomially small in \(\varepsilon\), suffice. He (December 10, 2026), WRS-P005039, already excludes such a guarantee uniformly in growing design dimension by a globally injective rank-one excess construction, while giving fixed-confidence bounds under same-dimension OSI. We do not claim first qualitative negation in growing dimension. Theorem 1 below resolves the sharper fixed-design-dimension question (even one column) and gives the exact quantitative replacement under the augmented-space assumption, including the original zero-failure regime.

Townsend–Wang Definition 1.1 says \(\Omega\in\mathbb R^{n\times k}\) is an \((s,\alpha,\rho)\)-OSI if
\[
\mathbb E\,\Omega\Omega^\top=I_n,
\quad \Pr\big(\|\Omega^\top v\|^2\ge\alpha\|v\|^2\text{ for every }v\in V\big)\ge1-\rho
\]
for every fixed \(s\)-dimensional subspace \(V\). Their Proposition 3.3 gives an upper bound for a single right-hand side using the lower inequality on the augmented subspace spanned by the design and the right-hand side, with squared relative-error factor
\(1+(1-\alpha+\alpha\delta)/(4\alpha\eta)\) and failure at most \(\delta+\eta\). Their proof contains the same dimension-free positive-semidefinite mechanism. Our result gives the exact tail, including its dimension-dependent improvement, sharpness and genuine compression consequences.

Fix \(d\ge1\), ambient \(n\ge d+1\), and a full-column-rank \(A\in\mathbb R^{n\times d}\). Let \(B\in\mathbb R^{n\times m}\), \(m\ge1\) fixed or arbitrary, and \(R=B-AX_*\ne0\), \(X_*=A^+B\). For a sketch define \(\widehat X=(\Omega^\top A)^+\Omega^\top B\) and the squared relative excess
\[
L=\frac{\|A\widehat X-B\|_F^2}{\|R\|_F^2}-1
=\frac{\|A(\widehat X-X_*)\|_F^2}{\|R\|_F^2}\ge0. \tag{1}
\]
The second equality is ordinary least-squares orthogonality. A target squared relative factor \(1+t\) corresponds to \(L\le t\); a target unsquared factor \(1+t'\) corresponds to \(t=2t'+(t')^2\).

For \(\alpha\in(0,1]\) and \(0\le\delta<1\), assume isotropy and that, with probability at least \(1-\delta\), the lower injection bound holds on the fixed augmented subspace
\[
V=\operatorname{span}(\operatorname{range} A,\operatorname{range} R)
=\operatorname{span}(\operatorname{range} A,\operatorname{range} B). \tag{2}
\]
For a single right-hand side, an \((d+1,\alpha,\delta)\)-OSI implies this hypothesis; for several right-hand sides an OSI of dimension at least the augmented dimension suffices. The zero-failure original \(d\)-OSI hypothesis itself implies (2), as proved below.

Put
\[
\beta=1-\alpha(1-\delta)\ge0,\quad
F_d(\alpha,\beta;t)=\frac{\beta}{\alpha}
\begin{cases}
\sqrt{d/t}-d,&0<t\le 1/(4d),\\
1/(4t),&t\ge1/(4d).
\end{cases} \tag{3}
\]
The two branches agree at their boundary. At \(\beta=0\), define the expression to be zero for all \(t>0\).

**Theorem 1 (sharp minimax tail).** Under (2), for every \(t>0\),
\[
\Pr(L\ge t)\le
\delta+\min\{1-\delta,F_d(\alpha,\beta;t)\}. \tag{4}
\]
The right side is the exact supremum over all full-rank designs of dimension \(d\), finite nonzero optimal residuals, and all isotropic sketches satisfying (2). This holds even for a single right-hand side, with ambient \(n=d+1\) and square sketches. For arbitrary \(m\) the same supremum is obtained by taking the other right-hand sides zero. If \(n>d+1\) is prescribed, the construction embeds in that dimension by adding an identity block. The same supremum holds with the strict event \(L>t\); attainment at the cap may require a limiting sequence of sketches. When the supremum is below 1 and \(\beta>0\), the weak event admits an explicit finite-support equality sketch.

In the zero-failure regime \(\delta=0\), the same conclusion holds under the source's \((d,\alpha,0)\)-OSI hypothesis, since that implies global lower injectivity almost surely. Thus Theorem 1 in particular gives the exact minimax answer in that regime of the original question. The sharp construction with probability zero of injection failure necessarily uses \(k\ge n\): indeed global positive lower injectivity forces row rank \(n\). The next theorem shows that positive arbitrarily small failure, as in the source question, permits the same sharp negative result with true compression.

**Theorem 2 (genuine oblivious compressed sketches).** Fix \(\alpha\in(0,1)\), \(0<\delta<1\), \(d\ge1\), \(t>0\). The supremum (4), for a single right-hand side, remains unchanged if the sketch is required to be an \((d+1,\alpha,\delta)\)-OSI, and its compression ratio \(k/n\) is required to be less than an arbitrary prescribed positive constant. The supremum here is over all ambient and sketch dimensions meeting that ratio. This statement does not assert the same upper bound for a positive-failure \((d,\alpha,\delta)\)-OSI alone; it establishes the exact augmented property tradeoff, and a fortiori supplies negative examples for the weaker \(d\)-OSI property.

## 2. A pointwise positive-semidefinite excess inequality

Write \(A=U T\) with \(U^\top U=I_d\), \(T\) invertible. Work in an orthonormal coordinate system on the augmented subspace \(V=\operatorname{range}(U)\oplus\operatorname{range}(R)\). Let \(G=\Omega\Omega^\top\) and let \(G_V\) be its compression. On the good injection event \(G_V\succeq\alpha I_V\), put \(Z=G_V-\alpha I_V\succeq0\). Here \(\succeq\) denotes positive semidefinite order. Temporarily identify \(U\) with its coordinates in \(V\), and identify \(R\) with the corresponding residual matrix. Set
\[
C=U^\top ZU,\qquad
X=\min(\lambda_{\max}(C),\alpha)\in[0,\alpha],\qquad
Y=\frac{\operatorname{Tr}(R^\top ZR)}{\|R\|_F^2}\ge0. \tag{5}
\]
Since \(U^\top R=0\), the unique sketched least-squares solution on the good event satisfies
\[
U^\top A(\widehat X-X_*)=(\alpha I_d+C)^{-1}U^\top ZR .
\]
To bound this quantity, factor \(Z^{1/2}\), using the symmetric positive semidefinite square root. The matrix \(K_0=(\alpha I+C)^{-1} U^\top Z^{1/2}\) has
\[
K_0K_0^\top=(\alpha I+C)^{-1}C(\alpha I+C)^{-1}.
\]
Since \(C\) is positive semidefinite, the operator norm squared is the maximum of \(x/(\alpha+x)^2\) over its eigenvalues \(x\). The scalar function \(x\mapsto x/(\alpha+x)^2\) increases on \([0,\alpha]\), decreases thereafter, and has global maximum \(1/(4\alpha)\). Thus
\[
\|K_0\|_{\rm op}^2\le\frac{X}{(\alpha+X)^2}.
\]
Apply the inequality \(\|K_0 Z^{1/2}R\|_F\le\|K_0\|_{\rm op}\|Z^{1/2}R\|_F\) to (1). We obtain the deterministic estimate
\[
L\le Y\frac{X}{(\alpha+X)^2}. \tag{6}
\]
The bound is valid for any number of residual columns, and uses no unproved properties of the distribution. The bound with \(X=\alpha\) replaced directly by the global maximum yields \(L\le Y/(4\alpha)\), the dimension-free mechanism already reflected in Townsend–Wang Proposition 3.3. Retaining the truncated design eigenvalue \(X\), rather than discarding it, permits a sharp two-budget result.

## 3. Isotropy provides two budgets and exact inversion

The good injection event may have probability larger than \(1-\delta\). Enlarge the probability space by an independent uniform variable if needed, and select a subevent \(\mathcal G\) of it of probability exactly \(1-\delta\). This does not change the law of \(L\) or the sketch. Outside \(\mathcal G\) we will make no positive assertion. Define \(X,Y\) as in (5) on \(\mathcal G\), and zero elsewhere. In particular \(X\le\operatorname{Tr} C\); since \(G\succeq0\) globally, isotropy gives
\[
\begin{split}
\mathbb E[X{\bf1}_{\mathcal G}]
&\le \mathbb E[\operatorname{Tr}(U^\top GU){\bf1}_{\mathcal G}]
-\alpha d(1-\delta)\le d\beta,\\
\mathbb E[Y{\bf1}_{\mathcal G}]
&=\mathbb E[\operatorname{Tr}(R^\top GR){\bf1}_{\mathcal G}]/\|R\|_F^2
-\alpha(1-\delta)\le \beta .
\end{split} \tag{7}
\]
Write \(p=\Pr(\mathcal G\cap\{L\ge t\})\) for \(t>0\). If \(p=0\), the desired bound follows. Otherwise \(X>0\) on this event by (6), and
\[
Y\ge t\,g(X),\qquad g(x)=\frac{(\alpha+x)^2}{x}
=\frac{\alpha^2}{x}+2\alpha+x.
\]
On \(0<x\le\alpha\), \(g\) is convex and nonincreasing, strictly decreasing up to \(\alpha\). Under the conditional distribution on the event of probability \(p\), the expectation of \(X\) is at most \(\min(\alpha,d\beta/p)=:u\), by (5),(7). Conditional Jensen and the residual budget give the necessary inequality
\[
\frac{\beta}{p}\ge \mathbb E[Y\mid \mathcal G,L\ge t]
\ge t\,g(\mathbb E[X\mid \mathcal G,L\ge t])
\ge t\,g(u).
\]
Equivalently
\[
t\le D(p):=\frac{\beta}{p}\frac{\min(\alpha,d\beta/p)}{(\alpha+\min(\alpha,d\beta/p))^2}. \tag{8}
\]
If \(\beta=0\), (7) already forces \(L=0\) on the good event and necessarily \(\alpha=1,\delta=0\). Suppose \(\beta>0\). The function \(D(p)\), defined for every \(p>0\), is continuous, strictly decreasing, tends to infinity as \(p\downarrow0\), and tends to zero as \(p\to\infty\). Explicitly,
\[
D(p)=
\begin{cases}
\beta/(4\alpha p),&p\le d\beta/\alpha,\\
d\beta^2/(\alpha p+d\beta)^2,&p\ge d\beta/\alpha.
\end{cases}
\]
The breakpoint value is \(1/(4d)\). Solving \(D(p)\ge t\) for \(p\) gives exactly \(p\le F_d(\alpha,\beta;t)\) in (3), and of course \(p\le1-\delta\). At most \(\delta\) additional probability lies outside \(\mathcal G\). This proves (4).

For the source's original zero-failure \((d,\alpha,0)\)-OSI, fix a countable dense set of unit vectors of \(\mathbb R^n\). For each, extend the vector to a fixed \(d\)-dimensional subspace; the lower bound for that subspace holds almost surely by the OSI definition. Take a countable intersection and then use continuity of the quadratic form at each realized sketch. The lower bound holds for every vector simultaneously, so \(G\succeq\alpha I_n\) almost surely. Thus (2) holds for any fixed \(A,B\) and all of the preceding proof applies, including multi-right-hand-side problems. No finite net loss or additional failure is needed at exactly zero OSI failure.

## 4. Finite-sketch extremizers

We construct equality cases of (8) and hence the sharp supremum. Assume \(\beta>0\), choose \(0<p<1-\delta\), and put \(x=\min(\alpha,d\beta/p)>0\), \(y=\beta/p>0\). Work in \(\mathbb R^{d+1}\). Let \(e_1,\ldots,e_{d+1}\) be the standard basis, let \(A=[e_1\,\cdots\,e_d]\), and use one right-hand side \(B=A v_*+e_{d+1}\). Here \(v_*\in\mathbb R^d\) is deterministic and will be chosen later. The true residual is \(e_{d+1}\), of norm one.

The random Gram matrix \(G\) has three cases.

- With total probability \(p\), choose \(J\) uniformly in \(\{1,\ldots,d\}\), a fair independent sign \(\sigma\), and set
\[
G=\alpha I+zz^\top,\qquad z=\sqrt{x}e_J+\sigma\sqrt{y}e_{d+1}.
\]
- With probability \(1-\delta-p>0\), set
\[
G=\alpha I+\operatorname{diag}(c_A I_d,c_R),\qquad
c_A=\frac{\beta-px/d}{1-\delta-p}\ge0,\quad
c_R=\frac{\beta-py}{1-\delta-p}=0.
\]
- With probability \(\delta\), set \(G=0\).

On the first two cases \(G\succeq\alpha I\), hence they form a global good injection event of probability \(1-\delta\). On the first case the sign symmetry makes the expected off-diagonal excess zero, the design excess per coordinate is \(p x/d\), and the residual excess is \(p y=\beta\). The diagonal filler restores the remaining design budget. Hence
\[
\mathbb E G=\alpha(1-\delta)I+\beta I=I.
\]
Take the square symmetric root \(\Omega=G^{1/2}\); this is a real square sketch with exactly this Gram law. All three cases are allowed by the source's injection model, and on the bad case \(\Omega=0\) the source's Moore–Penrose convention yields \(\widehat X=0\).

On the first event let \(C=x e_Je_J^\top\) in the design coordinates. The sketched fitted-value discrepancy from the true fit is precisely
\[
A(\widehat X-X_*)=\frac{\sigma\sqrt{xy}}{\alpha+x}\,e_J,
\]
by the normal equations. Thus \(L=xy/(\alpha+x)^2=D(p)\) exactly. On the filler event the cross-Gram block is zero, the sketched fit is \(X_*=v_*\), and \(L=0\). On the zero event \(L=\|v_*\|^2\); choose this larger than \(t\). Consequently the failure probability is exactly \(\delta+p\) whenever \(D(p)\ge t\), and the strict event has the same probability when \(D(p)>t\).

If \(F_d(\alpha,\beta;t)<1-\delta\), take \(p=F_d(\alpha,\beta;t)>0\) and this construction attains equality for the weak event. For the strict event take \(p\) increasing to that value from below. If \(F_d(\alpha,\beta;t)\ge1-\delta\), take \(p\uparrow1-\delta\) from below to attain the supremum one (possibly only as a limit); the resulting filler matrices are finite for each \(p<1-\delta\). This proves both sharp events in Theorem 1. For \(\beta=0\) only the trivial exact Gram case is possible, and the upper bound zero is sharp. Add zero right-hand-side columns for any \(m>1\) and the squared Frobenius ratio is unchanged. For a prescribed larger ambient space add a deterministic identity Gram block on extra coordinates, leaving \(A,B\) zero there. This preserves the good event and isotropy and changes no loss.

This construction is a refinement of the rank-one excess mechanism in Townsend–Wang Theorem 3.2 and the high-dimensional construction in He [He], not a claim to originate that mechanism. The new features are independent optimization of the design and residual budgets (rather than tying their sizes), the sharp dimension-specific bound and its equality cases.

## 5. True dimension reduction and an oblivious guarantee

At \(\delta=0\) a positive lower bound on all directions forces \(k\ge n\), as noted above. For every positive injection failure, however small, a sharp counterexample can be embedded into genuinely low-dimensional sketching without compromising obliviousness.

Take the preceding active block of dimension \(n_0=d+1\), with injection failure probability \(\delta_0\) satisfying \(0\le\delta_0<\delta\), and with the desired loss distribution. Append an extra ambient block \(\mathbb R^M\) of arbitrarily large dimension \(M\). On it, independently draw a Gaussian sketch \(S\in\mathbb R^{M\times\ell}\) with entries independent \(N(0,1/\ell)\). Thus \(\mathbb E SS^\top=I_M\), and the full sketch is the rectangular block diagonal
\[
\Omega_{\rm full}=\operatorname{diag}(\Omega_{\rm active},S)
\in\mathbb R^{(n_0+M)\times(n_0+\ell)}. \tag{9}
\]
It is isotropic. Its restriction to the data is exactly the previous sketch, since \(A,B\) are extended by zeros on the extra coordinates, and therefore its loss law is unchanged.

Let \(V_0\) be any fixed subspace of dimension \(s=d+1\) in the full ambient space. Its projection \(W\) to the extra coordinate block is a fixed subspace of dimension \(q\le s\). For an orthonormal basis matrix \(J\) of that subspace, \(J^\top S\) is distributed as a \(q\times\ell\) independent Gaussian matrix with entries \(N(0,1/\ell)\). Direct computation of the diagonal and off-diagonal variances gives
\[
\mathbb E\left\|J^\top SS^\top J-I_q\right\|_F^2
=\frac{q(q+1)}{\ell}\le\frac{s(s+1)}{\ell}.
\]
The formula also holds with zero when \(q=0\). Hence, by the operator norm bounded by Frobenius norm and Markov,
\[
\Pr(\|S^\top w\|^2\ge\alpha\|w\|^2\text{ for every }w\in W)
\ge1-\frac{s(s+1)}{\ell(1-\alpha)^2}.
\]
Choose integer \(\ell\) sufficiently large to make the failure at most \(\delta-\delta_0>0\). On the active global good event and this extra-block good event, the full block diagonal sketch obeys the lower inequality simultaneously on all \(v\in V_0\), by adding the squared inequalities on their two components. The union bound gives failure at most \(\delta\); the arbitrary fixed \(V_0\) shows \(\Omega_{\rm full}\) is a true \((d+1,\alpha,\delta)\)-OSI. Since \(M\) can tend to infinity with \(\ell\) fixed, its compression ratio \((n_0+\ell)/(n_0+M)\) can be below any prescribed positive constant; in particular it can have fewer sketch columns than ambient rows.

Theorem 1 already bounds the failure for any such OSI since the augmented dimension for one right-hand side is at most \(d+1\). For the reverse supremum, apply the above embedding to active extremizers with \(\delta_0\uparrow\delta\). The expression in (4) is continuous in \(\delta\), including the cap, so their limiting failure probability is its exact value. This proves Theorem 2 for both weak and strict events. No claim of sharpness at a prescribed finite ambient/sketch size, or of compression under \(\alpha=1\), is made.

## 6. Consequences for the open relative-error question

For fixed \(d\), take \(\alpha=1-\varepsilon\), \(\delta=0\), and \(t=C\varepsilon\) with any fixed \(C>0\). For all sufficiently small \(\varepsilon\), \(t<1/(4d)\), the cap is inactive, and Theorem 1 gives the exact failure
\[
\sup \Pr(L>C\varepsilon)
=\frac{\sqrt{d\varepsilon/C}-d\varepsilon}{1-\varepsilon}
\sim\sqrt{d/C}\,\sqrt{\varepsilon}. \tag{10}
\]
The same asymptotic holds for weak failure. Thus no fixed constant in a \(1+O(\varepsilon)\) factor can ensure \(O(\varepsilon)\) failure solely from the OSI property, even at zero OSI failure and even for a one-column design. The unsquared error statement is the same with the appropriate tolerance conversion \(t=2C\varepsilon+C^2\varepsilon^2\); the exponent \(1/2\) is unchanged.

For every strictly positive prescribed failure parameter \(\delta(\varepsilon)\), even arbitrarily small, use the embedding of §5 with \(\delta_0=0\) and the zero-failure active extremizer. This gives a compressive \((d+1,1-\varepsilon,\delta(\varepsilon))\)-OSI with the same bad-loss probability, so the negative conclusion holds even for polynomially (or faster) small OSI failure and actual compression. In particular strengthening the OSI dimension from \(d\) to \(d+1\) does not restore the desired \(O(\varepsilon)\) failure at \(1+O(\varepsilon)\) accuracy.

For fixed \(d\), the exact zero-failure bound also differs substantially from the dimension-free bound at a specified tolerance. At \(t\ge1/(4d)\) the dimension-free branch is sharp; below it the independent trace budget yields the sharp square-root branch. Conversely at target failure probability \(\eta>\delta\), the minimal worst-case squared tolerance (in the augmented setting and interpreted as a sharp quantile bound) is \(D(\eta-\delta)\) from (8), subject to \(0<\eta-\delta<1-\delta\). In particular for \(d\) fixed, \(\delta=0\), and fixed \(\eta>0\), the sharp tolerance is of order \(d\varepsilon^2/\eta^2\), which is even better than linear in \(\varepsilon\). If instead \(\eta\) is proportional to \(\varepsilon\), the tolerance need not tend to zero: (8) has a nonzero constant limit depending on \(d\) and the proportionality constant. Thus the different answers for constant confidence and confidence approaching one are not contradictory. For growing design size the exact formula continues to hold without any fixed-\(d\) approximation.

The results sharpen the least-squares follow-up discussed in Townsend–Wang p. 8 and in §5.1 of the Simons workshop questions; the high-dimensional qualitative obstruction already established by He is credited, while the exact fixed-dimension square-root failure and full minimax curve are obtained here. They do not address the different randomized-SVD question or characterize the weakest possible positive-failure condition without augmented-space injectivity. In the zero-failure case, the least-squares hypothesis is exactly the source's original OSI hypothesis and the minimax envelope is complete.

## References

[TW] Alex Townsend and Christopher Wang, *Oblivious Subspace Injection Is Not Enough for Relative Error*, arXiv:2604.10215v2, submitted August 5, 2026, https://arxiv.org/pdf/2604.10215v2. Actual Definition 1.1, Theorem 3.2, p. 8 discussion, Proposition 3.3. Their rank-one construction, the dimension-free upper estimate and the broader OSI-to-regression framework are explicitly credited.

[He] Zixuan He, *Same-dimension oblivious subspace injection for least squares and projected randomized SVD*, December 10, 2026, WRS-P005039 v1, https://worldresearchstate.com/research/papers/WRS-P005039/v/1/paper.pdf . The directly retrieved record establishes fixed-confidence bounds for same-dimension OSI and, in dimension at least max(1,p0(1−ε)/ε), a globally injective lower example with squared relative excess at least 3ε/(16p0) on an event of probability p0. It therefore already proves an obstruction to uniformly vanishing failure at a fixed linear relative tolerance across growing dimension. Neither that qualitative negation nor the rank-one mechanism is claimed as new here. The exact fixed-dimension minimax envelope and sharp augmented-positive-failure compression construction are the present scope.

[Simons] Noah Amsel et al., *Linear Systems and Eigenvalue Problems: Open Questions from a Simons Workshop*, arXiv:2602.05394v3, August 21, 2026, https://arxiv.org/pdf/2602.05394v3, actual §5.1 Problem 5.1 and the August update, including the question about smaller OSI failure. The manuscript's date on the title page is August 24, 2026.

The positive-semidefinite Gram factorization, conditional Jensen, Gaussian Frobenius second moment and conventional least-squares projection identities are elementary. No external conjecture is assumed. The accompanying standalone exact rational diagnostic TownsendWang-ExactOSIMinimaxDiagnostic.js and its JSON output check 160,544 identities across 22,968 parameter tuples, including both isotropic budgets, the equality loss, breakpoint, exact inversion and strict monotonicity.
