# One fixed spectrum recovers an unmarked binary cell, with error bounds

**Computer-assisted proof draft, 27 December 2026.** This is a finite, exhaustive result. It does not use the genericity, Fourier or interpolation arguments in README.md.

## Statement

Take a known length $5\le n\le24$ and repeat a word $u$ of zeros and ones. Give site $i$ mass $13+24u_i$, the bond from $i$ to $i+1$ stiffness $5+26(u_i+u_{i+1})$, and every bond from $i$ to $i+2$ stiffness $24$. There is no marker. Use only the phase $\pi$ spectrum, i.e. impose $x_{i+n}=-x_i$ and record **all $n$ squared frequencies**, including multiplicities. These are the ordered generalized eigenvalues of the spring matrix $K$ against the diagonal mass matrix $M$.

Up to cyclic translation and reflection, the data distinguish **all** binary cells of each length in this range. For two distinct classes of the same length the maximum absolute difference of their ordered squared frequencies exceeds 0.01009. At length 18 it exceeds 0.05644. The units here are fixed by the stated masses and stiffnesses. The same parameters work at every tested length. The parameters were chosen by exploratory search, so this is a construction, with no claim of optimality.

Consequently, nearest-neighbor lookup in the maximum norm succeeds given arbitrary additive errors at most 0.005 per squared frequency over the whole range, or 0.028 at length 18 alone. This remains true with the certified rounded reference table below. Sorting cannot increase the largest paired error. Translations or reversals are isospectral because they simply change the origin or direction of an antiperiodic sequence. Species labels remain fixed.

| Period | Classes | Certified gap at least |
|---:|---:|---:|
| 5–14 | 1,610 in total | 0.09996000 |
| 15 | 1,224 | 0.07601295 |
| 16 | 2,250 | 0.05427486 |
| 17 | 4,112 | 0.07391183 |
| 18 | 7,685 | 0.05644984 |
| 19 | 14,310 | 0.04415668 |
| 20 | 27,012 | 0.03881417 |
| 21 | 50,964 | 0.02322407 |
| 22 | 96,909 | 0.01976685 |
| 23 | 184,410 | 0.01722513 |
| 24 | 352,698 | 0.01009633 |

Across all unmarked lengths the certificate covers 743,184 classes. For comparison, a **different** marked experiment with masses $13+8u_i+15\mathbf1_{i=0}$, nearest stiffness $19+14(u_i+u_{i+1})$ and second stiffness 9 has gap at least 0.02152515 on all 131,584 length-18 classes up to reflection about the marker. This does not order the two experiments by quality because the equivalence classes and parameters differ.

## Perturbing the hardware in the model

At length 18 the unmarked conclusion still holds if each mass and individual bond stiffness is changed by up to **0.05% independently**, in addition to absolute measurement errors at most **0.010 per squared frequency**. Keep the same periodically repeated cell and phase. Each positive bond contributes a positive semidefinite outer product, including at the boundary. Hence both $K$ and $M$ change by factors between $1-\epsilon$ and $1+\epsilon$ in quadratic form order, $\epsilon=0.0005$. The min–max principle bounds each ordered eigenvalue by the original times factors between $(1-\epsilon)/(1+\epsilon)$ and its reciprocal.

The largest nominal eigenvalue is at most $2\max_i K_{ii}/M_{ii}\le220/13$, by bounding each squared bond displacement by twice the sum of squares at its two ends. The two species have incident totals at most 110 and 162. Thus the total error against nominal eigenvalues is bounded by
$$
0.010 + \frac{220}{13}\frac{2\epsilon}{1-\epsilon}<0.027.
$$
Even allowing 0.000020 for the reference values, twice this radius is below the certified gap. This conclusion assumes no missing bands, exact phase, the specified linear laws and no extra couplings or damping. No hardware test was performed.

## Proof of the certificate

Run `OPENBLAS_NUM_THREADS=1 python3 gap.py` with NumPy. Each matrix is assembled by integer bond addition. Among rotations of either orientation we keep the lexicographically smallest word. The script checks distinctness, canonicity and equality with the orbit count from the average number of fixed words over the dihedral group. A rotation by $i$ fixes $2^{\gcd(n,i)}$ words. A reflection of an odd cell has $(n+1)/2$ cycles. An even cell has two reflection types with $n/2$ and $n/2+1$ cycles. For the separate tagged test, only identity and reflection fixing index zero act.

Floating-point diagonalization supplies *candidates*. The rest of the proof checks integer inequalities. Let $S=10^8$ and let $U,D$ be integer proposals for $S$ times the generalized eigenvector matrix and $S$ times the ordered eigenvalue diagonal. The script requires the entrywise bounds
$$
|U^\top M U-S^2I|\le 10^{13},\qquad
|S K U-MUD|\le 25\,000\,000\,000.
$$
For $W=M^{1/2}U/S$, $B=M^{-1/2} K M^{-1/2}$ and $\Lambda=D/S$, we have $\|W^\top W-I\|_2\le24/1000$, so $\sigma_{\min}(W)>0.98$, and
$$
\|E\|_2=\|BW-W\Lambda\|_2
 \le \frac{24\cdot25\,000\,000\,000}{S^2\sqrt{13}}.
$$
These follow by bounding the operator norm by the dimension times the largest entry. Write $W=QH$ with $Q$ orthogonal and $H$ positive definite. Put $A=Q^\top BQ-\Lambda$. Then
$$
AH+HA=Q^\top E+E^\top Q .
$$
Evaluating on a unit eigenvector of $A$ with eigenvalue of largest magnitude gives $\|A\|_2\le\|E\|_2/\sigma_{\min}(W)<0.000020$. By the ordered eigenvalue perturbation inequality, every sorted entry of $\Lambda$ has error below 0.000020. This proof also handles repeated roots and arbitrarily small gaps within one spectrum.

All checked products fit signed 64-bit integers. Before multiplying, the script checks $n\le24$, masses in $[13,40]$, absolute row sums of $K$ at most 400, $|U_{ij}|\le28\,000\,000$ and $0\le D_{jj}\le20 S$. Gram products including subtraction are bounded by $24\cdot40\cdot(28\,000\,000)^2+S^2<8\cdot10^{17}$. Residual products including subtraction are bounded by $(400+40\cdot20)S\cdot28\,000\,000<3.4\cdot10^{18}$. Both bounds use absolute sums.

The distance check starts with a cap of $10^7$ integer units. It splits the rows at the integer midpoint of a widest coordinate. After checking both halves, a cross pair with distance less than the current bound must have both coordinates at distance strictly below that bound from the midpoint. The central strip is therefore checked recursively if it meets both sides. Splits require width greater than four times the current bound, ensuring a smaller strip. Small or narrow sets are checked by direct block comparisons. This certifies the capped minimum without relying on a floating-point spatial index. Subtracting 4,000 integer units pays both eigenvalue errors. The table above rounds down only where indicated by the run output in gap.txt.

## Using the decoder

Run `python3 untagged.py` to generate the lookup table and test the 12 challenge inputs under both kinds of perturbation. The simulator builds the spring matrix independently as a sum of outer products. For data of your own, append the squared frequencies as space-separated numbers. The program returns the nearest canonical word, its maximum residual and the runner-up residual. The certified radius applies only under the stated model and error assumptions. The cost of this lookup grows exponentially with length. The tagged all-length argument and its alternative polynomial-time decoder address a different tradeoff.

