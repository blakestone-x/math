# How far can a symmetric normalized graph heat kernel be from conserving mass?

Three mathematical appendices describe a heat matrix as doubly stochastic. On a five-vertex star at time $t=\log 2$, a unit input at the center gives **total output $11/8$**, while the same input at a leaf gives **$13/16$**. For each fixed positive time the maximum possible factor grows like $\sqrt n$. Below we prove a sharp bound, characterize the maximizers, quantify near equality and find the infimum of total heat content.

## Scope and source trail

The audit concerns the displayed graph formulas in these arXiv PDFs. It makes no inference about changes in journal editions, empirical results, or implementation choices.

| Source | Location | Finding |
|---|---|---|
| [Livi et al., arXiv:1407.8033](https://arxiv.org/pdf/1407.8033#page=13) | Appendix A.6, p. 13, text between (11) and (12), approximation after (14) | Double stochasticity fails. The large-time formula omits the equilibrium term. |
| [Livi et al., arXiv:1409.1819](https://arxiv.org/pdf/1409.1819#page=15) | Appendix A, pp. 15–16, (2)–(5) and subsequent approximation | Same two issues. |
| [Livi et al., arXiv:1503.02336](https://arxiv.org/pdf/1503.02336#page=14) | Appendix A.2, p. 14, between (1) and (2) | Double stochasticity and the resulting uniform stationary interpretation fail. This appendix identifies the preceding paper as source [38]. |

**Prior work.** Avrachenkov, Chebotarev and Rubanov [§3.2.2, p. 7](https://arxiv.org/pdf/1802.06284#page=7) already explain the lack of normalization for this kernel, also published in [European Journal of Combinatorics](https://doi.org/10.1016/j.ejc.2018.02.002). Searches by title, correction terms, kernel row sums and star extremizers did not locate a specific erratum or settle priority for the bounds below. We make no novelty claim.

## Definitions and exact witness

Take a finite loopless undirected graph on $n\ge 2$ vertices with symmetric nonnegative edge weights $A=(a_{ij})$, degrees $d_i=\sum_j a_{ij}>0$ and $D=\operatorname{diag}(d_i)$. Put

$$
 B=D^{-1/2}AD^{-1/2},\quad L=I-B,\quad H=\exp(-tL),\quad t>0 .
$$

Here $L$ denotes the **symmetric normalized** Laplacian. Since $B$ is symmetric and similar to the row-stochastic matrix $D^{-1}A$, its spectrum lies in $[-1,1]$. The expansion $H=e^{-t}\sum_{k\ge0}t^k B^k/k!$ gives entrywise nonnegativity. By symmetry the total output from input $e_i$ is the row sum $r_i=(H\mathbf 1)_i$.

On the unweighted star with four leaves, $B$ has entries $1/2$ on each edge and $B^3=B$. Evaluating on its eigenvalues $-1,0,1$ at $t=\log 2$ gives

$$
 H=\tfrac12 I+\tfrac38 B+\tfrac18 B^2 .
$$

The row sums of $B$ are $2$ and $1/2$ at center and leaves respectively. Those of $B^2$ are one. Hence the two output totals given above. The total of all entries is $37/8$, below five. The same obstruction already occurs on the three-vertex path.

## Which statements survive?

* For any $t>0$, the fixed vectors of $H$ are exactly $\ker L$. On each connected component this space is spanned by the vector of square roots of the degrees. Indeed $x^TLx=\sum_{i<j}a_{ij}(x_i/\sqrt{d_i}-x_j/\sqrt{d_j})^2$. Therefore $H$ is doubly stochastic **if and only if each component is regular**, allowing different degrees across components.
* The conserved quantity is $\sum_i\sqrt{d_i}x_i$ for $x\mapsto Hx$. For row probabilities the matrix $P=D^{-1/2}HD^{1/2}$ is stochastic with stationary distribution $d_i/\sum_jd_j$. For column probabilities use $P^T$. The trace is unchanged by similarity. If a symmetric doubly stochastic heat matrix is needed, $\exp[-t(D-A)]$ has that property, with a different generator.
* On a connected graph let $v_i=\sqrt{d_i/\sum_j d_j}$. Write $E_\lambda$ for the full orthogonal spectral projector at eigenvalue $\lambda$ of $L$. Then $H=vv^T+\sum_{\lambda>0}e^{-t\lambda}E_\lambda$. Retaining only $e^{-t\lambda_2}\phi_2\phi_2^T$ for a unit second eigenvector has **spectral-norm error exactly one** at all times. The residual fixes $v$ and has all eigenvalues in $[0,1]$. The second eigenspace gives the leading correction after subtracting equilibrium. A single vector suffices for that correction only if the second eigenvalue is simple.

## Sharp bound and stability

For $m=n-1$, set $c=(1+e^{-2t})/2$ and $s=(1-e^{-2t})/2$. Then

$$
 e^{-t}<r_i\le c+s\sqrt m .
$$

Equality on the right holds precisely at the center of an equal-weight spanning star, counting either endpoint for $n=2$. In particular this upper bound is the exact worst-case induced $1$-norm and $\infty$-norm of $H$. For $n\ge3$ the lower endpoint is an unattained infimum even among connected weighted graphs. For $n=2$ both row sums are one.

**Proof of the upper bound.** More generally, let $f$ be convex and nonincreasing on $[0,2]$ with $f(0)>f(2)$. Replace $H$ by $F=f(L)$ and take $c=(f(0)+f(2))/2$, $s=(f(0)-f(2))/2$. We bound signed row sums for this generalization. The symmetric matrix $R=(F-cI)/s$ has operator norm at most one. The secant inequality $f(\lambda)\le c+s(1-\lambda)$ gives $W=B-R\succeq0$ by spectral calculus. In particular $R_{ii}=-W_{ii}\le0$ since there are no loops. Let $u=(\mathbf1-e_i)/\sqrt m$. Then

$$
 (R\mathbf 1)_i=R_{ii}+\sqrt m\langle Re_i,u\rangle\le \sqrt m .
$$

Define $\delta=\sqrt m-(R\mathbf1)_i$. Both $W_{ii}$ and $\sqrt m(1-\langle Re_i,u\rangle)$ are nonnegative and sum to $\delta$. Since $0\preceq W\preceq2I$,

$$
 \|We_i\|_2^2\le2\delta,\qquad
 \|Re_i-u\|_2^2\le2\delta/\sqrt m,\qquad
 \|Be_i-u\|_2\le\sqrt{2\delta}(1+m^{-1/4}).
$$

This last inequality bounds how far the normalized adjacency column can be from the maximizing one.

If $\delta=0$, then $Be_i=u$. Every other vertex is adjacent to $i$, and

$$
 1=\sum_{j\ne i}\frac{a_{ij}^2}{d_i d_j}\le\sum_{j\ne i}\frac{a_{ij}}{d_i}=1 .
$$

Thus $d_j=a_{ij}$ for every $j\ne i$. There are no other edges. The entries $\sqrt{a_{ij}/d_i}$ of the column are equal, forcing equal edge weights. Conversely on such a star, $B$ exchanges $e_i$ and $u$. On their span $F=cI+sB$ since the two eigenvalues of $L$ there are $0,2$. This gives equality.

**Lower endpoint.** The series for $H$ contains $e^{-t}I$ and every row of $B$ has a positive entry, giving strict inequality. Take a star with one edge of weight one and all remaining edges of weight $\varepsilon>0$. As $\varepsilon\downarrow0$, the normalized matrix $B$ converges to a two-vertex swap block plus $n-2$ zero blocks. By continuity $H$ tends to the two-vertex heat kernel plus $e^{-t}I_{n-2}$. Any light leaf approaches the stated infimum. The limiting matrix is used only as a limit, avoiding any convention for isolated vertices.

## Sharp bounds on the total heat content

For $n>2$ in the same weighted class,

$$
 2+(n-2)e^{-t}<Q(t)=\mathbf1^TH\mathbf1\le n .
$$

The light-leaf sequence above approaches the lower endpoint. For $n=2$, $Q(t)=2$. The upper endpoint occurs precisely for componentwise regular graphs. Indeed $H\preceq I$ and equality of quadratic forms requires a fixed vector. Differentiating the spectral expansion gives $Q'(t)=-\sum_{\lambda>0}\lambda e^{-t\lambda}\|E_\lambda\mathbf1\|^2$, strictly negative whenever regularity fails. Thus heat content remains a well-defined graph statistic even though it varies with time.

For the lower bound, $v_i=\sqrt{d_i/\sum_jd_j}\le1/\sqrt2$ because every edge contributes to two degrees. Hence $\mathbf1\ge\sqrt2v$ entrywise. Since $Bv=v$ and $B^k$ is entrywise nonnegative,

$$
 \mathbf1^TB^k\mathbf1\ge 2v^TB^k v=2 \qquad(k\ge1).
$$

For $n>2$, at least one coordinate has strict slack. Expanding $\mathbf1=\sqrt2v+w$ with $w\ge0$ nonzero gives a strictly positive cross term $2\sqrt2\,w^Tv$. Summing the series, with zeroth term $n$, proves the bound.

## A separate limitation of the spectral ensemble model

[Appendix B (13)–(15)](https://arxiv.org/pdf/1409.1819#page=16) and [Appendix A.2 (11)–(13)](https://arxiv.org/pdf/1503.02336#page=15) model nontrivial eigenvalues as independent identically distributed draws. As an exact model for connected loopless graphs at fixed size, this forces a point mass. Their sum is deterministically $\operatorname{tr}L=n$, so independence gives $(n-1)\operatorname{Var}(\lambda)=0$. The common value is $n/(n-1)$. Then $L=\frac{n}{n-1}(I-vv^T)$, whose diagonal forces $v_i=1/\sqrt n$. This is the complete graph with equal weights.

There is an exact alternative. Draw the graph at fixed size $n$, then draw one of its $n-1$ nontrivial eigenvalues uniformly with multiplicity, calling it $\Lambda_n$. Linearity alone gives

$$
 \mathbb E\operatorname{tr}H=1+(n-1)\mathbb E e^{-t\Lambda_n}.
$$

Since $\mathbb E\Lambda_n=n/(n-1)$, the distribution cannot be identical across sizes and neither can its entire Laplace transform. A common slope at a particular time or an approximate empirical scaling remains possible.

## Reproduction

Run `python check.py` with Python 3 and NumPy. The star certificate uses rational arithmetic. The rest checks finite examples in floating point, including all labeled simple graphs without isolated vertices through order five, selected weighted graphs, the sharp star formula, and the approach to both lower endpoints. These tests supplement the proofs.
