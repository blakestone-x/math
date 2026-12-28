# Audit of finite-distance Schatten estimates

28 December 2026. This mathematical check assumes the finite-spectrum, alternating-test and multiplier results in the Plane manuscript on main. The last section adds a deduction for every scale on one perfect compact spectrum.

## Verdict and correction

For finite $2\le N<\infty$ use unnormalized Schatten norms, $s=h/N^{1/p}\in(0,D]$, $P=\mathcal P(E,s)$ and $N^{1/\infty}=1$. The upper factor multiplying $h$ is $B=\min\{\max(p,p'),1+\log N,1+\log P\}$. The same alternating witness attains this up to dimensional constants if $p\ge2$ or $d=1$. For $1\le p<2$ it attains at least $A=\min\{p',1+\log N,(1+\log P)^{1/d}\}$.

**Keep $P$ and $N$ separate in the lower proof.** With $R=\min(N,P)^{1/(4d)}$ and $n_j\le R$ one obtains only $(\log N)^{1/d}$ in place of $\log N$ when $d>1$, $p=1$ and $\log P\gg(\log N)^d$. Use $R=P^{1/(4d)}$ throughout and require only $b_j\le N$ at odd stages. This repairs the full statement.

## Upper bound

Use $S_\ell X-XT_\ell$ with $X=I_N$ for differences and $S=T=A$, $X=U-I$ for rotations. Always $\|X\|_p\le 2N^{1/p}$ and $\operatorname{rank} X\le N$. Round to a maximal $s$-separated net by joint spectral calculus. Coordinates and scalar values move by at most $s$ in operator norm. By the ideal property each input and output changes by at most $2s\|X\|_p\le4h$. The individual errors before multiplying by $X$ need not lie in a Schatten ideal.

For rounded tuples reduce the left and right spaces to the spans of spectral projections applied to $\operatorname{ran}X$ and $\operatorname{ran}X^*$ respectively. Both are finite-dimensional. The block multiplier estimates apply to rectangular blocks by direct sums. Each input and output has rank at most $2N$. For $p\ge2$ interpolate after restricting inputs to their range and initial projections. For $p\le2$ use the dual bound and compress the sum to the range and initial projections of the rounded output, common to all summands. This gives $C_d(1+\log\min(N,P))$ times the rounded input bound. The weak trace and Hilbert–Schmidt argument supplies $C_d\max(p,p')$ for $1<p<\infty$. The additive $4h$ is absorbed. Componentwise application handles complex functions.

## Repetition and prescribed tuples

Euclidean packing gives $\mathcal P(E,sR)\ge P/(1+2R)^d\ge3^{-d}P^{3/4}\ge R$ for large $P$, by covering $E$ with radius-$sR$ balls and counting $s$-separated points inside each. Thus $h_j\ge sR$ if $n_j\le R$.

* Above two take the largest even $j$ with $\log n_j\le\min\{p,\log N,\log R\}$. The block dimension $q=|F_j|$ obeys $q\le\min(N,R)$ and $q^{1/p}\le e$. The output is at least $c_d\log n_j$ in Schatten norm by the operator test.
* Below two take the largest odd $j$ with $L_j=(\log n_j)^{1/d}\le\min\{p',\log N,(\log R)^{1/d}\}$. Then $q=b_j\le e^{L_j}\le N$, $q\le n_j\le R$ at large stages, and $q^{1/p'}\le e$. Use $\|Y\|_1\le q^{1/p'}\|Y\|_p$ for outputs and $\|Y\|_p\le\|Y\|_1$ for inputs. This gives output at least $c_d L_j$.

Both have input at most $C_d$ and $\|K\|_\infty\le C_d/h_j$. Since $n_{j+2}=n_j^4$, the largest eligible stage gives the claimed order up to fixed factors. If absent or too small, the target is bounded.

Set $a=\lfloor N/q\rfloor\ge N/(2q)$ and $t=c h/a^{1/p}\le c s(2q)^{1/p}\le2c sR\le2c h_j$. For $V=\exp(tK)$ the orbital increment has norm at most $t\|[K,B]\|_p$ and the error after subtracting $t[K,B]$ is at most $t^2\|K\|_\infty\|[K,B]\|_p$ by two integrations. Take $c$ small to ensure $t\|K\|_\infty\le1/2$ and the input after $a$ repetitions at most $h/2$. Replication multiplies norms by $a^{1/p}$. Pad with unchanged entries. For bounded targets use $a=\lfloor N/2\rfloor$ diametral pairs and sine $h/[2(2a)^{1/p}D]\le3/4$. The two equal singular values per pair give input at most $h/2$ and output at least $h/4$.

For a prescribed tuple choose $a$ orthonormal vectors per spectral projection of disjoint $\epsilon$-balls around test values. Infinite rank suffices. Replace the tuple on these whole projections by the centers, rotate the selected vectors and extend by identity. The rank cost is at most $aq\le N$. The discrepancy for any conjugation difference is at most $2\epsilon\|U-I\|_p\le4\epsilon N^{1/p}$. Choose $\epsilon$ small compared with $s$. Without multiplicity the general prescribed assertion fails for finite $p$ on a simple two-point spectrum by taking $h=D N^{1/p}$.

## Stronger consequence on one perfect spectrum at all scales

Assume the window lemma of the rotating-tree proof. Put $G_d(x)=x/b_d(x)$ for $x\ge1$, so $G_2(x)=x^{5/6}$. There is a perfect compact $E$ giving exact factor $\min\{p',1+\log N,G_d(1+\log P)\}$ below two and $B$ above two, all scales and sizes simultaneously, for both settings. The following supplies the construction.

Divide bit positions into epochs $L\le i<2L$, $L=1,2,4,\ldots$. In epoch $L$ repeat $m_L=\min(L,\lceil b_d(L)\rceil)$ grid directions from the rotating proof, including the fixed first direction $e_1$ in every grid. The grid cube may have zero as a corner. Let $r_1=1$, $r_{i+1}=r_i/[100d(i+1)^2]$. Take all infinite sums $\sum_i r_i\omega_i u_i$ with binary digits. The ratios $\tau_i=\sum_{j>i}r_j/r_i\le2/[100d(i+1)^2]$ give $4d\sum\tau_i<1/2$. First differences dominate. Uniform convergence gives compactness and flipping late bits gives perfectness. Spectral neighborhoods have infinite rank since they contain arbitrarily many disjoint smaller neighborhoods meeting the spectrum.

Let $t$ be the last index with $r_t\ge s$, or zero. Varying the first $t-1$ bits and using the diameter of every prefix of length $t+1$ gives $2^{\max(0,t-1)}\le P\le2^{t+1}$. Round points to length-$t$ prefixes with zero suffix, moving by at most $2s$. Use the direct sum tuple with skew generator having upper-right block $X$ and lower-left block $-X^*$. For real functions the commutator norm equals $2^{1/p}$ times the block norm. In the rotating proof notation the column error is at most $2d\sum\tau_i\|B_i\|_p\le4d\sum\tau_i\|C_*\|_p\le\|C_*\|_p/2$. The scalar commutator is at most $C\sum_{i\le t}\|B_i\|_p$ by subtracting prefix constants.

Each epoch column is a difference of two pinchings of $C_*$, of norm at most $2\|C_*\|_p$. Apply the window lemma for length $L$ with $m=m_L$, padding the final epoch by zero labels and zero increments. Use the substring of labels in this epoch only. Global first difference implies local first difference, and arbitrary multiplicities are permitted. If $p'\ge\max_{L\le t} L/m_L$, sum the resulting bounds over epochs using $\sum_{L\le t,\ L\,\mathrm{dyadic}} L/m_L\le C_dG_d(1+t)$. Otherwise use the universal $p'$ bound, since this maximum is at most $C_dG_d(1+t)$. Combine with the rank bound. If $t=0$ rounding alone suffices.

On the zero first-bit half use the general witness above two. In the other half vary only digits $i>1$ having direction $e_1$, obtaining a compact collinear subset $C$. Any full epoch of length $L\ge2$ gives at least $\lfloor L/m_L\rfloor$ such digits. For large $t$ a full epoch of length comparable to $t$ fits inside bits $2,\ldots,t-1$, hence $\log\mathcal P(C,s)\ge c_dG_d(1+t)$. Use the one-dimensional witness on $C$ and extend to its half by cones. Shift each half to vanish at one point and raise the second half by $1/2$. Their diameters are at most $\tau_1$ and their separation at least $1-\tau_1$, giving a Lipschitz union with cross differences at least $1/4$. For large $t$ the tested sets have diameter above $s$ and the first half has packing number at least $P/2$. For bounded $t$ use repeated pairs with just the first bit different and sine $h/[4(2\lfloor N/2\rfloor)^{1/p}]$. Transfer the tests to prescribed tuples as above. Finite truncations work with the multiplicity condition restored and packing depth capped by truncation.
