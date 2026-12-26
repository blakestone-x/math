# Global convex approximation on subspaces of \(c_0(\Gamma)\)

Independent proof and audit, 26 December 2026. Both methods below work with an arbitrary set of coordinates. The first proof directly handles continuous convex functions on open convex domains, including functions unbounded on bounded subsets. The second method verifies the proposed countable coordinate closure construction for compact sets of supporting functionals.

## Result

Let \(X\) be a real linear subspace of \(c_0(\Gamma)\) with its induced norm, let \(U\subset X\) be nonempty open convex, and let \(f:U\to\mathbb R\) be continuous and convex. For every \(\epsilon>0\) there is a convex \(C^\infty\) function \(g:U\to\mathbb R\) such that \(f-\epsilon\le g\le f\). Locally \(g\) is a smooth function of finitely many continuous affine functionals. There is also an approximation from below that is locally a finite maximum of affine functions.

More generally suppose \(\mathcal C\subset X^*\) is weak-star closed and \(f\) is the supremum of its affine minorants with slopes in \(\mathcal C\). Then the locally finite maximum may use slopes in \(\mathcal C\) and \(Dg(x)\) belongs to the finite convex hull of \(\mathcal C\) at every \(x\). Indeed continuous convex functions on open convex sets admit a supporting affine functional at every point by Hahn–Banach applied to the continuous sublinear one-sided directional derivative there. For an \(L\)-Lipschitz function every such slope has norm at most \(L\). One may enforce any fixed weak-star closed convex constraint containing these slopes. This includes a Lipschitz bound in any equivalent Banach norm on \(X\). Pullback by an isomorphism gives the corresponding statement for spaces isomorphic to subspaces of \(c_0(\Gamma)\).

## Direct construction by selection with forbidden coordinates

Write \(a_{u,b}(x)=\langle u,x\rangle+b\). Let \(K\) consist of all pairs \((u,b)\in\ell_1(\Gamma)\times\mathbb R\) such that
\[
     a_{u,b}\le f\text{ on }U,\qquad
     u|_X\in\mathcal C,\qquad \|u\|_1=\|u|_X\| .
\]
The last equality uses the induced norm on \(X\). Every eligible affine minorant has such a representative by Hahn–Banach. One may take \(\mathcal C=X^*\). The family need not be compact or bounded.

Put \(\eta=\epsilon/2\) and \(P(s)=1+s/(1+s)\) on \(s\ge0\). For each integer \(n\ge1\), set \(\delta=2^{-n}\). First group pairs by \(j=\lfloor\|u\|_1\rfloor\). In a group make cells by the following data.

* The exact finite set \(H(u)=\{\gamma:|u_\gamma|\ge\delta\}\).
* Intervals of a fixed half-open mesh \(\delta^2\) containing \(u_\gamma\) for each \(\gamma\in H(u)\), and intervals of that mesh containing \(\|u\|_1,b\).

Within a cell process in a well-order all pairs consisting of a member \((u,b)\) and a finite set \(I\subset\{\gamma:u_\gamma=0\}\) of size at most \(n\). For a slope \(v\) set \(A_v=\{\gamma:|v_\gamma|\ge\delta^2\}\). Add \((u,b)\) to the selected family if no previously selected \((v,c)\) in that cell satisfies
\[
              \|u-v\|_1\le\delta,\qquad A_v\cap I=\varnothing.
              \tag{1}
\]
The newly selected pair itself satisfies (1). Hence at the end every request has a witness.

**Packing check.** No cell contains infinitely many selected pairs with slopes of diameter at most \(\delta\). Otherwise take an infinite sequence of them in order of selection. Their witness sets would satisfy \(A_i\cap I_i=\varnothing\) and \(A_i\cap I_k\ne\varnothing\) for \(i<k\), with \(A_i\) finite and \(|I_i|\le n\). This is impossible by induction on \(n\). It is immediate at zero. For positive \(n\) some coordinate of \(A_1\) belongs to infinitely many later \(I_k\). Pass to those indices. Their own \(A_k\) all omit that coordinate, so it can be deleted from the \(I_k\) to contradict the induction hypothesis. This argument requires no uniform bound on the sizes of the \(A_i\).

For each selection \(\alpha=(n,j,v,c)\) define a discounted affine function and a smoothing width by
\[
 d_j=(j+2)^{-2},\quad
 h_\alpha=a_{v,c}-\eta P(\|v\|_1)+\eta d_j\delta/4,\qquad
 \tau_\alpha=\eta d_j\delta/8 .
\]
Let \(G=\sup_\alpha h_\alpha\).

### Strict domination at each prescribed pair

For every \((u,b)\in K\) and \(x\in U\) one has
\[
              G(x)> a_{u,b}(x)-\eta P(\|u\|_1).             \tag{2}
\]
For this pair \(j\) is fixed. Choose a finite set \(F\) outside which \(|x_\gamma|<\eta d_j/16\), and use \(I=F\cap\{u_\gamma=0\}\) for all sufficiently large \(n\). All nonzero \(u_\gamma\) in \(F\) eventually belong to \(H(u)\). Take the witness given by (1). On \(F\) every difference is bounded by \(\delta^2\), including the zero coordinates. The evaluation difference is bounded by
\[
   |F|\,\|x\|_\infty\delta^2+(\eta d_j/16)\delta .
\]
The intercept and norm errors are at most \(\delta^2\). Since \(P\) is 1-Lipschitz, the discount \(\eta d_j\delta/4\) strictly overcompensates all losses for \(n\) large. This proves (2), including when \(u=0\). Hence
\[
        f-2\eta\le G\le f-\eta+\eta/32 .
\]
Indeed \(P<2\), \(P\ge1\), and \(d_j\delta\le1/8\).

### Local finiteness near the upper graph

At every \(x\in U\) there are \(\gamma>0\) and a neighborhood \(V\subset U\) of \(x\) for which only finitely many \(\alpha\) satisfy
\[
       h_\alpha(y)+\tau_\alpha> G(x)-\gamma
                         \quad\text{for some }y\in V .    \tag{3}
\]
Suppose otherwise. Choose distinct labels \(\alpha_i\) and \(y_i\to x\) with \(h_{\alpha_i}(y_i)+\tau_{\alpha_i}>G(x)-1/i\). Their slopes and intercepts are bounded. Indeed \(f\) is bounded above by \(M\) on some ball \(B_X(x,2r)\subset U\). Eventually \(B_X(y_i,r)\subset B_X(x,2r)\), and \(h_{\alpha_i}(y_i)\ge G(x)-1-\sup\tau_\alpha\). The affine upper bound on that ball bounds the norms of the restricted slopes, hence the \(\ell_1\) norms by the norm-preserving condition. Evaluation at \(y_i\) then bounds both sides of the intercepts.

Pass to a subsequence with common \(j\), convergent norms \(\|v_i\|_1\to s\), convergent intercepts \(c_i\to b\), and \(v_i\to u\) weak-star. For the last step the union of all the countable supports is countable. Diagonal extraction on this union, the uniform norm bound and approximation of \(c_0\) vectors by finite supports give weak-star convergence. The limit is an affine minorant and its restricted slope belongs to \(\mathcal C\). If the extension of this restriction is no longer norm preserving, choose a norm-preserving extension \(\tilde u\). Then \((\tilde u,b)\in K\), \(\|\tilde u\|_1\le\|u\|_1\le s\), and the evaluations at \(x\in X\) agree. By (2),
\[
        G(x)>a_{u,b}(x)-\eta P(\|u\|_1).                  \tag{4}
\]

If \(n_i\to\infty\) on a subsequence, the discounts and widths vanish, so (4) contradicts the choice of \(y_i\). Otherwise fix a common \(n\) on a subsequence. Weak-star convergence here gives the exact loss identity
\[
        \|v_i-u\|_1\longrightarrow s-\|u\|_1 ,
\]
since \(|v_{i,\gamma}|-|v_{i,\gamma}-u_\gamma|\to |u_\gamma|\) with absolute value bounded by \(|u_\gamma|\). If the loss were less than \(\delta/2\), eventually all the slopes would lie in the open norm ball of radius \(\delta/2\) about \(u\). All sets \(H(v_i)\) would then lie in the fixed finite set \(\{\gamma:|u_\gamma|\ge\delta/2\}\), and boundedness leaves finitely many possibilities for the other cell labels. Some one cell would contain infinitely many selected slopes of diameter at most \(\delta\), contradicting the packing check. The loss is thus at least \(\delta/2\). Since \(P'(t)=(1+t)^{-2}\ge d_j\) on \([0,j+1]\), the penalty drop is at least \(\eta d_j\delta/2\), exceeding the discount plus width \(3\eta d_j\delta/8\). This again contradicts (4) and proves (3).

In particular \(G\) is attained locally by a finite maximum. Indeed a form sufficiently close to the supremum at \(x\) remains above the threshold on a smaller neighborhood, and all other candidates there come from the fixed finite set in (3).

### Smooth maximum

Choose a convex nonnegative smooth scalar function \(\psi\) zero on \((-\infty,-1]\), strictly increasing with positive derivative on \((-1,\infty)\), and \(\psi(0)=1\). One choice is a suitable positive multiple of \(\int_{-1}^s\exp(-1/(1+t))\,dt\) for \(s>-1\), extended by zero. For each \(x\) define \(g(x)\) as the unique solution \(t\ge G(x)\) of
\[
             \sum_\alpha\psi((h_\alpha(x)-t)/\tau_\alpha)=1.
\]
Near any \((x,t)\) with \(t\ge G(x)\), (3) makes this a fixed finite smooth sum. At \(G(x)\) the sum is at least one, and at \(G(x)+\sup_\alpha\tau_\alpha\) it is zero. The sum decreases strictly when positive, and has strictly negative \(t\)-derivative at the root. The implicit function theorem, applied even in the finite list of affine values, gives the claimed local smoothness. For \(t<G(x)\) one summand exceeds one. Thus the epigraph of \(g\) is the sublevel at one of this sum, understood everywhere as the supremum of its finite partial sums of nonnegative convex terms. This proves convexity without invoking any enumeration of the labels. Implicit differentiation gives a finite convex combination of the active slopes with weights proportional to \(\psi'((h_\alpha-g)/\tau_\alpha)/\tau_\alpha\). Finally,
\[
     f-2\eta\le G\le g\le G+\eta/64\le f .
\]
This proves the assertion directly, without a separate domain-gluing step.

## Alternative proof for weak-star compact bounded families

The proposed countable-coordinate closure method is valid and needs no forbidden-set selection. Let \(K\subset\ell_1(\Gamma)\times\mathbb R\) be weak-star compact and bounded. It may be the closure of norm-preserving supporting pairs above a bounded ball for a global Lipschitz convex function on \(X\). All members are global minorants there since evaluation at every fixed \(x\in X\) is weak-star continuous. The supremum of the family equals \(f\) on the ball. In this setting use the linear penalty \(\eta(1+\|u\|_1)\), discount \(\eta\delta/4\) and smoothing width \(\eta\delta/8\). If all norms are bounded by \(L\), take \(\eta\le\epsilon/(1+L)\).

For each finite \(D\subset\Gamma\), **including the empty set**, construct a countable \(B_D\supset D\) such that \((u\mathbf1_{B_D},b)\in K\) whenever \((u,b)\in K\). Start with \(D\). At each of countably many stages select countably many representatives whose restrictions to the current coordinates together with their intercepts are dense in the projected compact metrizable set. Adjoin their countable supports to the current coordinates. Take the countable union \(B_D\). To see the projection claim, any finite list of requested coordinates in \(B_D\) is present at some stage. A representative from that stage approximates those coordinates and the requested intercept and vanishes off \(B_D\). On bounded subsets this pointwise approximation implies weak-star approximation by finite support density. Closedness of \(K\) proves the claim.

Fix an enumeration of each \(B_D\). At level \(n\) keep pairs supported in \(B_D\) with \(|u_\gamma|\ge\delta\) on \(D\). Partition by norms, intercepts and the first \(n\) enumerated coordinates (all if fewer are available) at mesh \(\delta^2\). Choose a maximal \(\delta\)-separated slope family in each cell, using one pair per selected slope. This is a \(\delta\)-net. For fixed \(D,n\) there are finitely many cells. For infinitely many distinct labels at fixed \(n\), the weak-star norm loss after subselection is at least \(\delta/2\) if \(D\) is fixed, by separation within a cell and the exact loss identity. If the \(D_i\) are pairwise distinct, then the loss is at least \(\delta\). Indeed for any \(\zeta>0\), eventually \(D_i\) contains a coordinate outside the finite set where \(|u_\gamma|\ge\zeta\). The norm difference is then at least \(\delta-\zeta\).

For strict domination of the limit penalty at any \(x\in c_0(\Gamma)\), fix
\[
        D=\{\gamma:u_\gamma\ne0,\ |x_\gamma|\ge\eta/2\}.
\]
Put \(v=u\mathbf1_{B_D}\). The evaluation discarded in passing from \(u\) to \(v\) has absolute value at most \((\eta/2)\|u-v\|_1\), and the norm penalty decreases by \(\eta\|u-v\|_1\). Thus the penalized value weakly increases. At sufficiently large \(n\), \(|v_\gamma|\ge\delta\) on \(D\). A selected pair in the corresponding cell has evaluation difference \(o_x(\delta)\) from \(v\). Indeed the first \(n\) coordinates cost at most \(n\delta^2\|x\|_\infty\) and the remaining ones at most \(\delta\) times the supremum of \(|x_\gamma|\) in the enumerated tail of \(B_D\), which tends to zero. The norm and intercept errors are at most \(\delta^2\). The discount strictly overcomes the sum for some finite \(n\). This proves strict domination for every cluster, including those obtained with varying \(D\) and \(n\to\infty\).

These facts imply the local finite gap and smooth maximum as above, using global boundedness of the family for equicontinuity. The argument also covers separable \(\Gamma\) with a single fixed countable head enumeration, where one can omit \(D\) entirely. For the original ball-based construction, [Azagra–Mudarra, Theorem 1.2 and the paragraph before Open Problem 1.5](https://arxiv.org/abs/1411.0471) explain the reductions. The direct proof above also removes any need to invoke these reductions.

## Prior scope

Bible and Smith, [Smooth and polyhedral approximation in Banach spaces](https://arxiv.org/abs/1509.00369), prove approximation of arbitrary equivalent norms on \(c_0(\Gamma)\), uniformly on bounded subsets, by smooth norms and polyhedral norms. Smith and Troyanski, [Approximation of norms on Banach spaces](https://arxiv.org/abs/1804.05660), extend this to other classes. Fonf, Pallarés, Smith and Troyanski, [Polyhedrality in Pieces](https://arxiv.org/abs/1302.0160), discuss perturbing boundaries to avoid weak-star clusters on supporting faces. These are precedents for the geometric strategy. They do not directly provide a uniform additive error on an unbounded domain with slopes chosen among the original minorants of an arbitrary convex function. Deville, Fonf and Hájek [DOI 10.1007/BF02780326](https://doi.org/10.1007/BF02780326) address approximation of convex bodies in separable polyhedral Banach spaces. The distinction between local or bounded approximation and a globally dominated approximation is important in the original open problems. I did not locate an earlier theorem with the direct statement above in the sources checked.

## TeX revision check

The direct proof as transcribed in Convex/positive.tex at 20145c70 agrees with this construction. I also checked its analytic refinement. Keeping countably many winning labels on a dense set preserves the supremum by the locally finite near-winner property. The complexified exponential sum converges normally near each real solution, because the real part of each complex affine functional is its evaluation on the real part and the common positive gap applies to those real parts. This works for unbounded families of slopes. The exponential height equation has strictly negative derivative and gives the same Lipschitz bound by comparison, even though the derivative is no longer a finite convex combination. For the nonseparable case the countable coordinate closure for the annihilator ball preserves the subspace by duality. Recursive disjoint unit vectors through all countable ordinals exist. In the independent phase calculation, the only surviving degree-\(k\) monomials have all \(k\) indices equal. The norm in the complexification is bounded on these finite disjoint sums, so the diagonal values of any homogeneous polynomial are absolutely summable there. Avoiding countably many exceptional index sets and applying the real line identity theorem proves the claimed failure for the norm. The distance-function outer approximation uses the nonvanishing derivative at a nonminimal level and is valid for both bounded and unbounded sets.
