# The joint counting polynomial for convex thrackles

Fix $h$ distinct labels in a strictly convex cyclic order. Let $P_h(x,y)$ sum $x^m y^e$ over simple convex thrackles, where $m$ counts edges and $e$ counts labels incident with an edge. The empty graph contributes one. Thus $P_h(x,1)$ is also the independence polynomial of the convex segment disjointness graph.

Starting from [the antipodal-cut census](../antipodal-cut-census-1128/theorem.md), we obtain
$$
P_h(x,y)=\frac{[1+y(x+\sqrt{x^2+x})]^h+[1+y(x-\sqrt{x^2+x})]^h}{2}
          -hxy(1+xy)^{h-1}.
$$
The symmetric radical expression is a polynomial. For $h=0$ the subtracted term is interpreted as zero. In particular the total number of thrackles is
$$
P_h(1,1)=\frac{(2+\sqrt2)^h+(2-\sqrt2)^h}{2}-h2^{h-1}.
$$

## Proof

On a fixed choice of $e\ge1$ active labels let $j=e-m$, so that the coefficient from the cut census before the loop correction is
$$
\frac{e}{2(e-j)}{e-j\choose j}2^{e-2j}.
$$
The number of cyclic tilings of $e$ labeled positions by $j$ dimers and $e-2j$ monomers is $e{e-j\choose j}/(e-j)$: choose a distinguished first tile boundary and a linear order of the tiles, then divide by the $e-j$ choices of distinguished boundary. Dimer placements across either cyclic boundary of a two-position circle are treated as distinct. Give monomers weight $2x$ and dimers weight $x$; the total exponent is $e-j=m$. The cyclic tiling polynomial equals the trace of the $e$th power of
$$
\begin{pmatrix}2x&x\\1&0\end{pmatrix}.
$$
Indeed the two states record whether the next position is the second half of a dimer, with the only closed-run alternatives a monomer or a dimer. The two eigenvalues are $x\pm\sqrt{x^2+x}$. The census thus gives half their $e$th power sum minus $e x^e$ (the forbidden loop-block contribution at $m=e$). The half-power sum at $e=0$ equals one. Choose the active labels, multiply by $y^e$, and sum using the binomial theorem. The loop correction sums to $hxy(1+xy)^{h-1}$.

## Joint law of edge and active-label counts

Let $M_h,E_h$ be the two counts in a uniformly chosen thrackle. Then
$$
\mathbb E(M_h,E_h)
  =h\left(\frac{1+\sqrt2}{4},\frac1{\sqrt2}\right)+O(e^{-ch}),\qquad
\operatorname{Cov}(M_h,E_h)
  =h\begin{pmatrix}(2+\sqrt2)/16&\sqrt2/8\\
                   \sqrt2/8&(\sqrt2-1)/2
     \end{pmatrix}+O(e^{-ch})
$$
for some $c>0$, where the second display denotes the entire covariance matrix. After subtracting the displayed leading means and dividing by $\sqrt h$, the pair converges to a centered bivariate normal with that covariance matrix per vertex. The matrix is positive definite: its determinant is $(\sqrt2-1)/32>0$.

To see this, write $R(x,y)=1+y(x+\sqrt{x^2+x})$, analytically near $(1,1)$. The other exponential bases have moduli strictly smaller than $R(1,1)=2+\sqrt2$. On a fixed sufficiently small complex bidisc the formula therefore gives $P_h(x,y)=R(x,y)^h(1+O(e^{-c h}))/2$, after absorbing the polynomial factor of the correction into a weaker exponential rate. The logarithm of the normalized moment generating function is
$$
h\big[\log R(e^s,e^t)-\log R(1,1)\big]+O(e^{-ch})
$$
for complex $s,t$ near zero. Differentiation on a smaller disc gives the means and covariance matrix. Taylor expansion at $s,t=O(h^{-1/2})$ gives the normal law. For example, with $L(x)=x+\sqrt{x^2+x}$, the active-label mean fraction is $L(1)/(1+L(1))$ and the mixed covariance per vertex is $L'(1)/(1+L(1))^2$, giving the values above.

The result counts combinatorial convex drawings in prescribed order, not Euclidean diameter realizations. The identification with independent sets and the convex matching technique have established antecedents; see the [sources for the cut census](../antipodal-cut-census-1128/sources.md). No exhaustive priority claim is made.
