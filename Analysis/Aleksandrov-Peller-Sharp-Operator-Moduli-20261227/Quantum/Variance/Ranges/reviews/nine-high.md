# Audit of the cyclic construction for D at least five

The proposed construction works for every $D\ge5$ and $d\ge2$, with $D-1$ real diagonal tests, ambient dimension $D(D-2)(d-1)$, and persistence under small Hermitian perturbations. The proof can use small parameters chosen by continuity for each $D$. Below I give uniform rational choices as an independent check. The companion script high_check.py uses only the Python standard library and exact fractions.

## Sparse data

Index from zero, with right cyclic shifts. Write $A^0,B^0,p^0,C^0$ for the unperturbed points. Solving the two equations gives
$$
b^0=27/43,\qquad c^0=773/215,\qquad
C^0=(5,-872/1419,-3073/1419,-577/473,0,\ldots,0).
$$
The vector $p^0=(0,216,-53,-119,0,\ldots,0)/44$ is the zero of $L$ on the segment from $A^0_1$ to $A^0_2$. The minor of the four rows $A^0,B^0,B^0_1,p^0$ on columns $0,2,3,D-1$ is $-24(119b^0-53c^0)/44=13584/215$.

The three lists $A^0,B^0_1,C^0$ are supported in slots $0,1,2,3$. Thus each shifted $L$ value uses a cyclic length-four window of $(56,64,61,89,67,\ldots,67)$. For $D\ge8$ these are the four windows starting at $0,1,2,3$, the constant all-$67$ window repeated $D-7$ times, and the three wrapping windows. The distinct windows are exactly those for $D=8$. It therefore suffices to check $5\le D\le8$. The script prints all values. Here are their extrema after accounting for the shift of $B^0_1$.

| point | specified readings | lower bound for the others |
|---|---|---|
| $A^0$ | $0,85,-135$ at $0,1,2$ | $67$ |
| $B^0$ | $0,0$ at $0,1$ | $1$ |
| $C^0$ | $0$ at $0$ | $8$, and $23$ at shift $2$ |

The smallest positive $B^0$ value is attained at shift $4$ when $D\ge7$.

## Fully explicit perturbation

Take $e=10^{-6}/D$, $\tau=5/8$, $\alpha=\beta=e^2$, $\delta=1/100$. In the following, square brackets denote coordinates and subscripts denote shifts. Put
$$
 A[j]=-e\quad(2\le j\le D-3),\qquad A[D-2]=A[D-1]=0,
 \qquad A[1]=-7+\frac e8\sum_{j=2}^{D-3}(L_j-56),
$$
and set $A[0]$ by the sum-one condition. This gives $L(A)=0$. For $B$ set $B[j]=-e^2$ for $3\le j\le D-2$, $B[D-1]=-3$, $B[1]=-b$, $B[2]=-c$, and set $B[0]$ by the sum. Solve
$$
 8b+5c=23+e^2\sum_{j=3}^{D-2}(56-L_j),\qquad
 -3b+25c=88+e^2\sum_{j=4}^{D-1}(64-L_j).
$$
These are precisely $L(B)=L(B_1)=0$. With $a_i=L(A_i)$ set
$$
 \theta=-a_2/(a_1-a_2),\quad p=\theta A_1+(1-\theta)A_2,\quad
 \gamma=1-\tau-\alpha-\beta,\qquad
 \bar C=(p-\tau B_1-\alpha A-\beta B)/\gamma .
$$

For uniform estimates use $\|A-A^0\|_1\le 9De<10^{-5}$ and $\|B-B^0\|_1\le12De^2<10^{-10}$. The former follows from $L_j-56\le33$. For the latter the two right sides change by at most $33De^2,3De^2$ respectively, and inversion gives $|b-b^0|<4De^2$, $|c-c^0|<De^2$. On any zero-sum change the error of any shifted reading is bounded by $22$ times its one-norm, by subtracting $67$ from all coefficients. Thus all sparse strict signs for $A,B$ persist. Since $a_1-a_2>219$,
$$
 |\theta-27/44|\le22\|A-A^0\|_1/219,
 \qquad \|p-p^0\|_1\le \|A-A^0\|_1+30|\theta-27/44|<10^{-4}.
$$
Both $p[0]$ and $L(p)$ vanish exactly. For $4\le j\le D-2$ one has $p[j]=-e$ and $p[D-1]=-(1-\theta)e<-e/3$. This last expression covers the sole tail slot when $D=5$. Every tail entry of the numerator defining $\bar C$ is at most $-e/3+5e^2<-e/4$.

## Splitting and independence

For $4\le j\le D-2$ take
$$
 v_j=\mathbf e_j+(3\mathbf e_0-11\mathbf e_1)/8.
$$
Each has zero sum and zero $L$ value. Use $D-4$ pieces consisting of $\bar C+e^2v_j$ for those indices and a final $\bar C-e^2\sum_j v_j$. When $D=5$ use just $\bar C$. The average is $\bar C$. The perturbation in any tail slot is at most $e^2$. Also
$$
 \|\bar C-C^0\|_1\le
 (10^{-4}+10^{-10}+e^2(\|A\|_1+\|B\|_1+2\|C^0\|_1))/\gamma.
$$
Adding at most $(11/4)De^2$ for splitting leaves each piece within $10^{-3}$ of $C^0$ in one-norm. This proves strict negativity in slots $1,2,3$, and the tail estimate proves it in all remaining slots after zero. The $L$ values at positive shifts remain positive, with the value at shift $2$ exceeding $22$. These conclusions also hold for $\bar C$ and for the intermediate point $(p-\tau B_1)/(1-\tau)$ before the $\alpha,\beta$ terms. Finally $A'=(1-\delta)\bar C+\delta A$ is strictly negative in every slot after zero. At shift $2$ its $L$ value is greater than $(1-\delta)22-136\delta>0$, and all other positive shifts are immediate from the signs already proved.

To check rank, append the $v_j$ to $A,B,B_1,p$ and keep the columns $0,2,3,D-1,4,\ldots,D-2$ in that order. Clear column zero on the appended rows by subtracting $3/8$ times the sum of the columns $4,\ldots,D-2$ from column zero. This reduces to the four-row minor, with the modified column zero. The reduction on each row does not increase its one-norm. At zero perturbation the determinant is $13584/215$. The four rows have one-norm below $17$ and change by less than $10^{-4}$ each. Multilinearity bounds the error by $4\cdot17^3\cdot10^{-4}<2$. The rows are therefore a basis of $\ker L$. Replacing $p$ by $\bar C$ preserves independence since $\gamma>0$. Replacing $\bar C$ and the $v_j$ by the pieces also preserves the span, by averaging and subtracting. Replacing $A$ by $A'$ preserves it once more because $\delta>0$.

## Codes, rank argument, and persistence

Write $k=d-1$. The cyclic orbits of $A,A',B$ have multiplicities $1,k-1,k$ respectively, and each piece has multiplicity $k$. Hence the size is $D(1+k-1+k+(D-4)k)=D(D-2)k$. The two $L=0$ simplices have vertices $A$ or $A'$, together with $B,B_1$ and the pieces. Their barycentric weights at $p$ are
$$
 (w,\beta,\tau,(1-w-\beta-\tau)/(D-4),\ldots),
 \qquad w=\alpha\ \text{or}\ \alpha/\delta.
$$
All are strictly positive. Use the first simplex once, the second $k-1$ times, and the $A_1,A_2$ segment once, on disjoint supports.

The block containing $A,A'$ has size $k$ and each other block of $Q$ has size $k$. Every representation of $p$ on $Q$ has positive total weight on each block. Indeed the total coefficient of that first block must be positive by independence. Replace its normalized mixture by $sA+(1-s)\bar C$ for some $\delta\le s\le1$. The barycentrics are unique, given by the same formula with $w=\alpha/s$, and strictly positive throughout. Thus each square restriction of the limiting $k$-frame is invertible. A functional on $\ker L$ annihilating all vertices other than $A$ in the first simplex takes $\delta$ times its $A$ value on $A'$. Applying it first proves the mixed map injective on the combined block, after which independence kills the other blocks. Compactness gives the same uniform lower singular-value bound as for the triple.

The sole negative $L$ entry is $A_2$. The form $H=-x_0$ vanishes on $A_1,A_2$ and is strictly positive on the remaining indices outside $Q$ by the tail signs. Projection along $A_1$ therefore yields the local $H\ge0$ inequality exactly as in the triple proof. The $D$ translates force every coordinate of a center to be nonpositive, contradicting sum one.

To obtain regular nearby readings, move from $p$ toward $A_1$ by a sufficiently small positive amount. Adjoining $B_2$ to either simplex yields a full simplex, with the new barycentric weight $L(p')/L(B_2)>0$ and the other weights positive by continuity. Exactly $k$ copies of $B_2$ are available. On each full support, the $D-1$ centered test vectors have full column rank. The traceless-annihilator proof, implicit function theorem and closed-graph argument of nine-eight.md therefore apply. No change is needed when $d=2$, since the $A'$ orbit is then unused.

## Counting limit for this proof mechanism

The construction is size-optimal among cyclic lists with this mixed-map certificate. Injectivity into $(\ker L)^k$ implies $|Q|\le(D-1)k$. A $k$-frame on $Q$ with zero $H$ compression forces at least $k$ nonnegative $H$ entries there by inertia. Every negative $H$ entry of the full list lies in $Q$, since $H$ vanishes on $P$ and is positive on $R$. At most $(D-2)k$ indices can therefore have $x_0>0$. Every sum-one point has at least one positive coordinate, so cyclic invariance gives at least $n/D$ indices with $x_0>0$. This proves $n\le D(D-2)k$ for these certificates only.
