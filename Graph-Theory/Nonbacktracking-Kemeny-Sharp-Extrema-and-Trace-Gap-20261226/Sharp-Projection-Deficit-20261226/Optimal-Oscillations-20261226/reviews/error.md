# Independent audit of the triangle-tree error and integer window

26 December 2026. I obtain an explicit eventual search radius for the exact triangle-ended minimization. Write $t=\sqrt{3n/2}$, $L$ for the number of triangles and assume $L/t\to1$. Let $D_n(L)$ be the least projection deficit in this family, and write
$$
 W(L)=\min_S\left(\sum_{\rm internal} A(d)+2\mathrm{TW}(S)/L^2\right),
 \qquad A(d)=\frac{(d-2)(d-3)}{6d},
$$
over trees with $L$ leaves. Then
$$
 D_n(L)=\frac{2L}3+\frac nL-\frac{2n}{3L^2}-\frac83+W(L)+E,\qquad
 -18<LE<65
 \tag{1}
$$
for all sufficiently large orders along such sequences. In particular any global minimizer known eventually to be triangle-ended with $L/t\to1$ must satisfy
$$
 t-16<L<t+12
$$
eventually. There is no explicit threshold for the preceding structural reduction in this argument.

## Huffman shapes and the last 45 groups

Suppress unary subdivisions when considering $W$. For the deficit, the exact reduction to weighted Wiener minimization permits a Huffman optimizer at each prescribed degree multiset. The degree-two centers are all assigned to pendant paths, since the number of leaves tends to infinity. Their lengths differ by at most one. Let $r=\sum(d-3)_+$ on the underlying tree, so the number of branches is $L-2-r$. The lengths sum to $M=n-4L+2+r$. These facts give $M=n+O(L)$ and an $O(L)$ diameter since $0\le r\le L-3$ and $n=O(L^2)$.

When $k$ current groups remain at a Huffman step with center of degree $d\ge4$, the two lightest are joined to that center. They have total relative mass at most $2/k$, since unprocessed centers have nonnegative weights. Split off the two groups on a new cubic child. This saves $A(d)-A(d-1)=1/6-1/[d(d-1)]$. The cost of the new edge is at most $4(1-2/k)/k+o(1)$. For $W$ there is no error at all. For the true deficit, recover the new vertex by removing one degree-two vertex on a pendant path. $L,N=2(n+L-1)$ are unchanged and the edge just added sees at most $3/N$ extra mass. Altering the center degrees and shortening one arm redistributes bounded degree weight. Each unit costs $O(1/N)$ on an $O(L)$ path. Suppressing the selected degree-two vertex only saves its nonnegative cut cost. Thus all remaining changes together are $O(1/L)$.

Consequently $k\ge46$ excludes $d\ge4$, $k\ge33$ excludes $d\ge5$, $k\ge28$ excludes $d\ge6$ and $k\ge23$ excludes a final merge with $d=k$. Each exclusion uses a strict constant margin at the stated threshold. A nonfinal center decreases $k$ by $d-2$. Starting with 45 groups, the first seven centers therefore leave at least 31 groups, the next two leave at least 25, and at least two more centers remain. There are at least 11 centers in this upper tree. Its number of internal vertices is $43-r$, so $r\le32$. Only the weaker $r\le42$ is needed to obtain a slightly wider search window.

Each of the first $L-45$ centers combines two lightest groups. They may be taken in first-in first-out order, with the initial pendant groups sorted by weight. The first sum exceeds the heaviest initial group since weights are $7+2m_i$ for lengths $m_i$ differing by at most one. All further sums with the same center weight are nondecreasing by induction. Uniform leaf weights and zero internal weights also permit this ordering. Tie breaking can be fixed consistently. Full agreement of the upper tree shapes for the two measures is unnecessary. For the lower bound take the exact deficit optimizer and bound the corresponding uniform tree cost below by $W(L)$. For the upper bound take an optimizer of $W$ and attach balanced arms to its leaves. The estimates below are uniform over these shapes, and over all assignments of the balanced lengths.

## Arms

Write $s=r+2$, $m_i=M/L+\delta_i$ and $\Delta_j=\sum_i\delta_i^j$. Then $\Delta_1=0$, $\Delta_2\le L/4$ and $|\Delta_3|\le L/4$. Put $f(x)=2x(1-x)$. In the exact cost formula the pendant cuts contribute $\sum_i\sum_{j=0}^{m_i} f((7+2j)/N)=B_1-B_2$. Direct summation gives
$$
 B_1=\frac{(n+s)^2/L-9L+\Delta_2}{n+L-1},
$$
$$
 B_2=\frac{\frac43(n+s)^3/L^2-\frac13(n+s)-35L
              +4(n+s)\Delta_2/L+\frac43\Delta_3}
             {2(n+L-1)^2}.
$$
The second formula uses $\sum_{j=0}^m(7+2j)^2=\frac43(m+4)^3-(m+4)/3-35$. Since $n/L^2\to2/3$ and $s$ is bounded,
$$
 L(B_1-n/L+1)=1+2s-12+\tfrac32\Delta_2/L+o(1),
 \qquad L(B_2-2n/(3L^2))=-4/3+o(1).
$$
The full formula has constant part $2L/3+1/3+(6L-1)/N-13L/N^2$. To compare the internal cuts and degree penalties with the uniform tree objective, subtract its pendant term $2(1-1/L)$. Thus before correcting for the different masses on internal cuts, the scaled error in (1) is
$$
 2r+5/6+\tfrac32\Delta_2/L+o(1).
 \tag{2}
$$

## Internal cuts

Orient away from the last center. For each cut entering a nonroot branch, let $a$ leaves lie below it, put $x=a/L$, let $r_e$ denote the excess degree in that subtree and put $D_e=\sum_{\rm below}\delta_i$. There are $a-1-r_e$ branches below the cut and their degree sum equals $3a-3-2r_e$. Hence the actual relative mass is $x+\epsilon$ with
$$
 N\epsilon=2D_e+2(s+1)x-3-2r_e .
$$
The correction to the cut cost is $2(1-2x)\epsilon-2\epsilon^2$.

First take the $L-45$ incoming cuts of the binary merges. The leaf depths to their respective slots are $h$ or $h+1$, where $h=\lfloor\log_2(L/45)\rfloor$. Indeed, in the reversed queue undoing a merge removes the front group and appends its two children to the back. Starting the 45 slots at depth zero, this is breadth-first expansion. Thus $\sum D_e$ is the sum of the $\delta_i$ of the deeper leaves and has absolute value at most $L/4$. Here the lengths are a common integer plus a zero-one choice of mean $\lambda$, and the positive deviations sum to $L\lambda(1-\lambda)\le L/4$. We also have
$$
 \sum x\le h+1,\qquad \sum x^2\le4/45.
$$
At depth $j$ from the slots, the fractions sum to at most one and each fraction is at most $2^{h+1-j}/L$. Sum over depths to get the second bound.

These cuts have $r_e=0$. Since $|D_e|\le Lx$, we have $\sum\epsilon^2=O(1/L^2)$. In the scaled correction, the constant $-3$ in $N\epsilon$ contributes $-6L(L-45)/N=-9/2+o(1)$. The other deterministic terms cost $O((1+h)/L)$ after scaling. The remaining absolute error is bounded by
$$
 \frac{4L}{N}\left|\sum D_e\right|+
 \frac{8L}{N}\sum x|D_e|
 \le\frac34+\frac{24}{45}+o(1).
$$
This uses cancellation of the signed rounding errors. A termwise absolute bound on the linear contribution would lose a logarithm.

For the $42-r$ internal cuts above these slots, the bounded terms in $N\epsilon$ contribute $o(1)$ in total after scaling. Each subset of $a$ leaves satisfies $|D_e|\le Lx(1-x)$, since the mean difference of the zero-one choices inside and outside is at most one. Thus each upper cut contributes in absolute value at most
$$
 \frac{4L^2}{N}\max_{0\le x\le1}x(1-x)|1-2x|+o(1)=\frac1{2\sqrt3}+o(1)
$$
to the scaled correction. Combining with (2) gives
$$
 \left|LE-\left(2r-\frac{11}3+\frac{3\Delta_2}{2L}\right)\right|
 \le\frac34+\frac{24}{45}+\frac{42-r}{2\sqrt3}+o(1)
$$
when using the uniform cost of that particular shape. The lower and upper comparisons apply this bound separately, potentially with different $r$ and shapes. For $0\le r\le32$ and $0\le\Delta_2/L\le1/4$ the resulting lower and upper extrema lie strictly between $-18$ and $65$. With $r\le42$ only, the upper bound becomes $82$.

## The integer window

For $j\ge3$,
$$
 0\le W(j+1)-W(j)\le4/j.
$$
Deleting a uniform leaf from a $(j+1)$-leaf optimum and suppressing a degree-two parent if necessary only decreases penalty and surviving distances. The expected surviving unordered distance sum before suppression is $(1-2/(j+1))$ times the old sum. Normalizing by $j^2$ gives the lower inequality. To add a leaf, replace a uniform leaf of a $j$-leaf optimum by two siblings. The expected unordered distance sum becomes $(1+2/j)\mathrm{TW}+2j$ and there is no degree penalty change. This implies the upper inequality.

Let $k$ be an integer nearest $t$, $\Delta=|L-t|$ and compare an optimal $L$ with $k$. The identity $2L/3+n/L-4t/3=2(L-t)^2/(3L)$ and (1), after multiplication by $L$, give
$$
 \tfrac23\Delta^2
 \le\tfrac16+(4+8/9+o(1))(\Delta+1/2)+83+o(1).
$$
The $8/9$ comes from the derivative of $-2n/(3L^2)$ and only $L/t\to1$ is needed. This yields $\Delta<16$ eventually. For $L\ge k$ both $W$ and $-2n/(3L^2)$ are nondecreasing, so the entire linear term can be dropped. Then $\Delta<12$ eventually. With only $r\le42$, replacing 83 by 100 yields $\Delta<17$ eventually.
