# Adversarial review of the block replacement

26 December 2026. I checked the proposed charging proof, including its transfer to the original subdivision and its use for minimizing graphs. I found no substantive gap. This internal review relies on the preceding sharp-deficit manuscript's metric inequality, terminal lemma, and structure theorem.

## Local estimate

A test against replacing every block by one junction catches an obstruction. On a cycle of length $h$ with every full degree $d$ and a fixed root, the placement of the unique omitted edge is uniform. Thus $V+X=(h-1/h)/3$. With $h=d=12$, the residual after subtracting the $h$ weights is $-37/36$, smaller than $-w_{120}$. This example invalidates a stronger variance estimate for direct contraction. The two-level replacement in the new proof is important.

I checked the following points of the bound with $c=13/1000$.

1. The metric inequality on the suppressed multigraph bounds $\sum r p/2$ by $\sum r(V+3X/2)$. Where $1-3r/2$ is negative, the upper bound $X\le p^2/2$ gives exactly the stated quadratic coefficient $1/2-r/4$. The other case gives $1-r$.
2. Contracting the short forest preserves the positive-edge rooted probabilities. Given a root on the core, the old incidence probabilities remain the same when a subdivided link is restored. For an omitted link, the inserted vertex chooses one side with probability $w_j/r$. Concavity of $2u(1-u)$ gives the extra term at least $2q w_iw_j/r^2\ge3q/8$. The argument extends from a fixed root to a core-supported law since the omission rule is independent of that root. Each core loop has $p=0$ and contributes $1/2$ upon restoration. Simplicity ensures that at least $m-1$ parallel copies receive this splitting operation. On a bounded component only $O(1/n)$ of the full root law can be internal. Removing this mass for the local estimate incurs $O(1/n)$ error by concavity and boundedly many terms.
3. For the caps, $Y_D\le2/(D+1)$ follows from $1-1/d\le 2(2/3-1/d)$ for $d\ge3$. At fixed $d$, the ratio test for $\alpha Y_D$ needs only $D=3,d$. The AM–GM comparisons at $D=2$ and at $D=3,d\ge5$ both have strictly positive slack, as checked by squaring with rational constants. When $p=1/2$ the value of $G_r$ is $1/6$ up to $r=2/3$, then $7/24-3r/16$. This covers the minimum of the two combined caps. Concavity and the value at one cover every larger $p$. Parallel copies with $p\le1/2$ have average benefit at least $3/16+p(7/48-p/4)$.
4. In the small-probability case at $r\ge2/3$, the derivative of $G_r$ at $1/2$ is $1/3-r/4>0$. Replacing $p$ by the two-star lower bound $P$ is legitimate. The inequality $P(2-P)\ge3\max(y,z)/2$ supplies the $3/(8d)$ supplement to the endpoint charge. I verified the eight comparisons in (1) exactly, with minimum $211/24500$ against $(267-13D)/1000$. The tail for $D\ge11$ uses $13/1000-11/(8D^2)>0$. In (2), substituting $u=(1-v)P^2/(2-P)^2$ and $y+z=P+(2-P)u$ reduces the claim to the displayed polynomial identity. Its two potentially sign-sensitive coefficients are positive throughout $0<P\le1/2$. Direct rational polynomial cancellation gave zero residual.
5. Uniformly permuting the stubs in the replacement controls all new cuts at once, by linearity of expectation. Independence of those cuts is unnecessary. I checked all three polynomial numerators of the cost difference. The savings are uniformly more than $1/1000$ for all $t\ge2$. For a second proof at $t=3b+r\ge22$, even with $c$ increased to $14/1000$ the difference is
$$
 b/4+1/3-1/(b+r)-6b(t-3)/t^2-14t/1000.
$$
For $b\ge8$ it is at least $b/4-5/3+1/b-14(3b+2)/1000$, which increases from a value above $9/100$. For $b=7$, substituting $t=22,23$ gives the claim.

## From the local inequality to an eventual global statement

Suppose there is an infinite sequence of exact minimizers with some nontrivial component other than a terminal triangle after deleting all bridges. Let $T$ be the tree of the contracted components, retaining ordinary degree-two vertices. The preceding structure theorem gives $L=\Theta(\sqrt n)$ terminal components, with only boundedly many exceptional original vertices. In particular every nontrivial exception, its incident bridges and its total degree are bounded. The last assertion follows also from the predecessor's exceptional-charge bound, or directly from the degree sum in the bridge tree and the positive charge for excess arity. Bounded exceptional vertex count alone would allow unbounded tree degree at a single exception, so this extra control matters.

Write $\nu$ for the normalized degree masses on $T$ and $X_{\rm br}$ for the sum of $2\mu(1-\mu)$ on its cuts. The preceding bounds give $N=O(n)$ and $X_{\rm br}=O(\sqrt n)$. In a path of length $\ell$, the cut at position $j$ has at least $j$ tree vertices on one side and $\ell+1-j$ on the other. Each vertex has mass at least $2/N$. Therefore
$$
 X_{\rm br}\ge\frac{2}{N}\sum_{j=1}^{\ell}\min(j,\ell+1-j)
 \ge \frac{\ell^2}{2N}.
$$
In particular $\operatorname{diam}T=O(n^{3/4})$.

Replace each exceptional nontrivial terminal by a triangle, using the preceding strict terminal lemma. Replace each nontrivial block of tree degree at least two by the prescribed junction tree. If its exterior side masses sum to $1-O(1/n)$, normalize them to one for the assignment. This changes every new internal cut mass by $O(1/n)$. The simultaneous replacements at other blocks have the same order of effect since deleting an old bridge still separates the same two exterior regions up to bounded local modifications. The number of new internal cuts is bounded. Each such replaced block has a gain of at least $1/1000$ in the lower-bound budget before the vanishing errors.

The number of vertices changes by $O(1)$. A shortage can be made up by inserting vertices on the final edge at an unchanged terminal triangle. This creates only $O(1/n)$ cost on each new cut. In case of surplus, suppress the required number of ordinary degree-two vertices on bridge paths. There are $n-O(\sqrt n)$ such vertices by the structure and tree degree counts. Suppression keeps the resulting graph simple because the two sides formerly met only through that vertex. The replaced graph keeps $L$ leaves.

To compare the surviving bridge terms, contract the edges corresponding to suppressed ordinary vertices in the original tree. In the new bridge tree contract the new internal junction edges and the padding edges. Both give the same tree $T_0$ with diameter at most that of $T$. The two normalized degree measures pushed to $T_0$ have $\ell^1$ difference $O(1/n)$, since only bounded total unnormalized mass has been changed, and $N$ also changes by $O(1)$. For either law $\lambda$ on $T_0$ the surviving bridge sum is exactly
$$
 \sum_{x,y}\lambda(x)\lambda(y)\operatorname{dist}_{T_0}(x,y).
$$
The difference of these expectations is bounded by twice the diameter times the $\ell^1$ difference, hence is $o(1)$. Removed old cuts have nonnegative cost. This avoids multiplying an $O(1/n)$ error independently by all $O(n)$ edges.

The original lower bound has common terms $2L/3+1/3$ up to an $O(L/n)$ loss from the terminal mass corrections, alongside the singleton penalties, the old bridge sum and the budgets of the other replaced components. Here the expression for terminal costs includes the $2/3$ part in the common term, counting only the strict surplus for exceptional terminals. The exact new tree formula has the same common terms, plus its singleton penalties, its bridge sum and a correction $(6L-1)/N'-13L/(N')^2=o(1)$. Thus a positive saving survives as $n$ tends to infinity, contradicting minimality. This proves eventual membership in the triangle-ended tree family conditional on the earlier estimates. This argument supplies no effective lower cutoff on $n$.
