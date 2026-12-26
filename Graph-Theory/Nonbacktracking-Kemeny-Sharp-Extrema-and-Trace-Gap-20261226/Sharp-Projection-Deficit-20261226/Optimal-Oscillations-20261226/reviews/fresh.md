# Independent mathematical review of Optimal Oscillations

26 December 2026

## Verdict and scope

I found no counterexample or missing hypothesis that invalidates the claimed theorems. This verdict is conditional on the preceding draft's electrical, terminal and stability results and on the exact finite envelope calculation. I checked the uses of those inputs, the new inequalities and limit arguments, and the logic of the envelope and range tests. I did not reproduce the preceding draft's finite terminal enumeration or independently enumerate every frontier plan. I ran both rounding certificates and give a separate calculation below that verifies their strict margins without truncating the derivative series.

Two clarifications would help readers.

* In the local lemma the support restriction on the root is used in the splitting argument. The comparison for the actual root has a small loss only after invoking bounded component size **and** bounded degrees. The text includes both conditions. Keeping them explicit is important.
* In the extra-profile proof the omitted binary contribution for a fixed leaf count cancels exactly **in the limiting scores**. At finite order, the arm counts change with the plan. A quantitative justification appears below.

## Graph reduction

The earlier electrical bound gives the stated constant $4/3$ because the sum of the stub corrections is $-1/3$. Restoring the full set of nonnegative orientation terms is legitimate. The previous estimates $r_*=O(J_*)$ and $J_*+Z=O(1)$ control the degrees at the bounded exceptional set. Bounded cardinality alone would have been insufficient.

On a suppressed link with inclusion probability $p$, the metric inequality leaves the coefficient $1-3r/2$ on the orientation contribution. Taking zero or $p^2/2$ according to its sign gives exactly the stated $G_r$. After a split with a core root, each old incidence has the same inward probability. In the omitted-link event the new vertex receives its parent according to the resistance ratio. Minimizing its impurity on the resulting interval contributes at least $2(1-p)w_iw_j/r^2$. The lower bound $3(1-p)/8$ uses only $1/6\le w_i,w_j<1/2$. This also covers a split loop, with zero core inclusion probability. For a parallel bundle, the common resistance gives equal inclusion probabilities and simplicity forces at least $m-1$ splits.

I checked the two incidence caps, including the small positive AM–GM slacks at internal degree two and three. The two cap sums are $r/2-1/6$ and $1/3-r/4$, exactly the two bounds needed for large $p$. A single link at internal degree two does satisfy the cited alternative-resistance estimate. For the remaining smaller probabilities I checked the two-star argument, the eight integer bounds in (A), whose least slack against the rounded lower bound is $211/24500$, and the identity in (B) by substitution and polynomial expansion. Summing the charges pays $\sum w_i-|B|/6-ct$, while $\sum p/6=(|B|-1)/6$ on the core, giving the desired budget.

The weakest small-$t$ surplus for $5\le t\le21$ is $89/7000$. Even with the weakened constant $14/1000$, the triple construction has surplus $571/363000$ at $t=22$ and $74177/1190250$ at $t=23$. The displayed lower bound for $b\ge8$ is increasing and starts above $0.09$. The averaging argument only uses the sum of the normalized exterior masses. Distinct stubs lead to disjoint exterior sides because the contracted graph is a tree.

The global edit compares normalized laws on a common tree after contraction. Transporting the changed degree weights over a tree of diameter $O(n^{3/4})$ changes the surviving distance mean by $O(n^{-1/4})$, even when several edited blocks are adjacent. The diameter estimate uses each path cut's smaller side, so it requires no assumption about the spatial distribution of the large arms. There are enough ordinary degree-two vertices to remove a bounded excess, and an unchanged terminal is available for padding. Counting only the surplus above the common $2/3$ per terminal avoids double counting.

## Huffman reduction, transfer and envelope

Goubko's Definition 4 concerns monotonicity among internal vertices and positivity at the leaves. His Theorem 1 gives equality of the minimizing and Huffman families. These conditions fit the degree weights and leaf weight seven. The nondecreasing outputs and the induction on tied input shapes prove uniqueness at prescribed degrees. The split at $k=46$ has strict slack $1/12-44/529=1/6348$. The extra mass redistribution costs $O(1/L)$ even before bounding the excess degree, since the number of branches is at most $L-2$ and the arms are balanced.

I rederived the two pendant sums and the identity
$$
 N\epsilon=2D_e+2(r+3)x_e-3-2r_e .
$$
The scaled pendant correction before the internal cuts is $2r+5/6+3\Delta_2/(2L)+o(1)$. The constant $-3$ on the binary cuts contributes $-9/2+o(1)$. Reversing the queue gives just two consecutive leaf depths, so $\sum D_e=O(L)$ there. This signed estimate permits the replacement $4L/N=(3+o(1))/L$ even when $L/t\to1$ arbitrarily slowly. The limiting upper error bound is tightest at $r=42$, where it is $82-1/120$. Thus the open bound is valid and does not give an effective cutoff. The deletion and insertion inequalities for the leaf objective give the advertised integer window.

The binary queue formulas count only consumed child weights before the frontier. The 45 active groups are then charged once in the upper part. The squared mismatch sum scales to $U$, and the one-sided derivatives can be taken termwise by the summable Lipschitz bounds. On closed unit cells the single varying weight justifies the polynomial comparisons. The recursive strict Bernstein eliminations preserve all possible ties, and the arithmetic-mean test handles the third plan at the irrational switch. I checked the curvature inequalities, the tangent argument using the Lipschitz constant of $U$, and the endpoints of the period. The facts about the number of cells, plans, switches and derivative signs still depend on the finite certificate.

I also checked the added section on general junction prices. The potential telescopes to $(7+r)/2$, the bound on the number of high degrees follows from the linear price versus logarithmic saving, and refining a bounded first high degree at an unbounded number of groups costs $o(1)$. In the critical case the bounded competitor $d=\lfloor y\rfloor$, with $M\le y<2M$ and $M$ fixed and large, has a uniform saving from the negative square term. The two examples show why the theorem distinguishes $o(1/d)$ from $O(1/d)$ at critical growth.

## Independent check of the 26th profile

Here is a short calculation of the two margins using only the 45 slots. Use the manuscript's limiting scores, write $X=48+16\sqrt6$, $r=X-87$ for this calculation, and take $a\in\{6,9,12\}$. In particular $r$ here is a fractional part. The competing shifts are bounded by the integer window since $t-L=3z/4+o(1)$. The three arm fractions are $\eta_0=757/1250$ and $\eta_0\pm1/3$.

### Slopes from the last merges

On the cell $87<x<88$ the initial list is $1,1,1+(x-87),2^{42}$, with exponents denoting repetitions. At $x=X$ the nonfinal outputs after these slots, in order, are
$$
 2,\quad 3+r,\quad 4^{30-2a},\quad
 6^{4a/3-6},\quad 11+r,\quad 12^{5-a/3}.
$$
Indeed, $32-2a$ binary merges occur first. The unconsumed twos and the first binary output give $4a-18$ consecutive twos before the varying group $3+r$. The quartic centers then consume triples. The same list holds throughout the cell on replacing $r$ by $x-87$.

Consequently
$$
 x^2(H_{12}-H_9)=x^2(H_9-H_6)=(x^2-96x+768)/4.
$$
For $a=9$ the constant sides of the output edges have sum 270 and square sum 13532. The initial square sum is $170+(x-86)^2$. Writing $A_9$ for the total degree penalty gives
$$
 Q_9(x)=2+A_9+1048/x-(57328+2U(x))/x^2 .
$$
Hence, with $\kappa=\sqrt6/2-1$,
$$
 \lambda_a=\lambda_9+(a-9)\kappa/3,\qquad
 \lambda_9=-1048/X+(114656+4U(X))/X^2-2U'(X)/X .
$$
The coarse bounds $0\le U(X)\le1/4,\ |U'(X)|\le2$ give $3.016<\lambda_9<3.109$. In the order $a=6,9,12$, all possible $c_a=\lambda_a+8/9-z$ lie respectively in
$$
 (-.60,.17),\qquad(-.37,.40),\qquad(-.15,.62).
$$

### Discrepancy from six runs of intervals

Put $\Psi(s)=E_\eta(s/X)$, using the periodic primitive in the manuscript. The first raw position on this circle of circumference $X$ is $A=2X-90$. By the cyclic queue rule the seven successive endpoints of the six runs above, reduced modulo $X$, are
$$
 (s_0,\ldots,s_6)=
 (A,A+2,2+2r,122+2r-8a,86+2r,10+2r,70+2r-4a).
$$
Take $w=(2,3+r,4,6,11+r,12)$, the individual output sizes in those runs. All terms with equal $w_i$ telescope. Define
$$
 C_a(\eta)=\tfrac32\eta(1-\eta)+3\Psi(A)
   +3\sum_{i=1}^6(1-2w_i/X)\big(\Psi(s_i)-\Psi(s_{i-1})\big).
$$
This includes the unweighted discrepancy below the slots. The missing weighted discrepancy in each limiting score is bounded in magnitude by $24(90-X)/X^2<.009$, by summing the manuscript's estimate at each complete level.

For two plans at the **same** leaf count $T$, the difference in the numbers of degree-two vertices is $a-a'$. Eventually the common integer part of the arm lengths agrees, since the limiting fraction is interior. In shortest-first order the two centered discrepancy vectors have $\ell^1$ difference at most $2|a-a'|$. The binary groups have identical leaf intervals and $\sum q_v\le h+1$ below the slots. The difference of the omitted terms in the scaled scores is therefore at most $12|a-a'|(h+1)/T=o(1)$. This proves the cancellation precisely where it is used.

At $j=0$ the score difference from the plan with $a=9$ is $2(a-9)+\gamma(a-9)\kappa/3+C_a(\eta_0)-C_9(\eta_0)$. Its minimum over the allowed $\gamma$ is, respectively,
$$
 \begin{array}{c|c|c}
 a & \gamma &\text{minimum difference}\\ \hline
 6&-26.29&817/200-4127\sqrt6/2500>.041\\
 12&-27.29&408649/10000-41661\sqrt6/2500>.045 .
 \end{array}
$$
For the shifted counts, the following entries are strict **lower** bounds on $C_a(\eta_0\pm1/3)-C_a(\eta_0)$, with the sign indicated by the row.
$$
 \begin{array}{c|rrr}
  &6&9&12\\ \hline
 -& .018& .225& .138\\
 +& .077& .189& -.011
 \end{array}
$$
These six comparisons use only the displayed endpoints and $\Psi(s)=\max(0,s/X+\eta-1)-\eta s/X$ on the indicated representatives. For reproducibility the exact two rows, in increasing order of $a$, are
$$
 \begin{array}{c|ccc}
 -&-\frac{2167207}{12000}+\frac{2212123\sqrt6}{30000}
  &-\frac{8266541}{60000}+\frac{563389\sqrt6}{10000}
  &-\frac{8745539}{60000}+\frac{953\sqrt6}{16}\\[2pt]
 +&-\frac{6074463}{20000}+\frac{1240259\sqrt6}{10000}
  &-\frac{5345131}{20000}+\frac{1091843\sqrt6}{10000}
  &-\frac{5494797}{20000}+\frac{1121579\sqrt6}{10000}.
 \end{array}
$$
One can check the inequalities using $2.4494897427<\sqrt6<2.4494897428$. The cutoff for $\eta_0$ is particularly close to the last endpoint at $a=9$, with $0.0047<(1-\eta_0)X-(34+2r)<0.0049$.

The change at fixed $a$ from $j=0$ to a competing $j$ is bounded below by
$$
 \tfrac23j^2+c_a j + C_a(\eta_j)-C_a(\eta_0)-.018 .
$$
For $|j|\ge2$ the quadratic alone after allowing $-.62|j|$ exceeds 1.4. For $j=1$, use the plus row and add the same-count margins. The weakest lower bound is $2/3-.60+.077-.018+.041>.15$ at $a=6$. For $j=-1$ use the minus row. The weakest is $2/3-.62+.138-.018+.045>.15$ at $a=12$. Thus the limiting same-count and shifted-count margins exceed $0.04$ and $0.15$, respectively, without any precision-sensitive inference about $U'(X)$.

The strict margins persist in a small interval about $\eta_0$ by continuity. The lower error estimate and the limiting cancellation remain uniform there. This supports the consecutive-order construction. The simple crossing gives the matching upper window, and summing the geometric scales yields the stated frequency. The argument gives no first globally valid graph order.
