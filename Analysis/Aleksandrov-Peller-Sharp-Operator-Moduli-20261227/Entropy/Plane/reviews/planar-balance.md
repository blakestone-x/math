# A balanced binary test for planar spectra

Let the leaves of a finite rooted binary tree be distinct points of the plane. Give each child of every split half its parent's mass, starting from mass one. Thus μ is a probability on the leaves and each node is identified with its leaf set. Write L_v for the Euclidean diameter of v. Assume that each child has diameter at most ρ L_v, with 0<ρ≤10^{−6}. No hypothesis on the directions of the splits is needed. The strong separation here can also be obtained by retaining one descendant on each side after a bounded number of generations of a complete binary tree with geometrically decaying diameters and fixed relative separation.

Let A be multiplication by the leaf coordinate z on L²(μ), and let δ be the minimum separation. There exist a real skew-adjoint matrix K (real in the normalized point basis) and a real 1-Lipschitz function f with

\[
 \|[A,K]\|\le C,\qquad \|K\|\le C/\delta,\qquad
 \|[f(A),K]\|\ge c\sum_{v\ \mathrm{internal}}\mu(v).
\]

The constants are absolute. The last sum is the expected depth, i.e. the base-two entropy, and equals m for a complete tree with 2^m leaves at depth m. The function has a real 1-Lipschitz extension to the plane by infima of cones. At any 0<h≤δ take U=exp(tK) with t=c₀h and c₀>0 sufficiently small. The input difference is at most h, and the output difference is at least t(1−t‖K‖)‖[f(A),K]‖ by integrating the unitary conjugates of the commutator and estimating their difference from its starting value. Conjugating by the identification of normalized point masses with the coordinate basis gives the usual rotation of a normal diagonal matrix.

## Two generators and the row-sum states

Use real columns x in R² for the planar points and row vectors b_v in R² for the two generators. Let c_v be the conditional mean of the leaf points in v and label the children v⁺, v⁻. Set

\[
 d_v=|c_{v^+}-c_{v^-}|,\qquad u_v=(c_{v^+}-c_{v^-})/d_v,\qquad
 w_v=u_v^\perp ,
\]

where the perpendicular is the same quarter turn throughout. One has d_v≥(1−2ρ)L_v, since opposite children contain any diametral pair. On consecutive internal nodes the ratio of the d's is at most η=ρ/(1−2ρ)≤10^{-5}.

Define the row of real kernels k(x,y)=(k₁,k₂) on opposite children of v by

\[
 k(x,y)=2b_v/(\mu(v)d_v)\quad(x\in v^+,\,y\in v^-)
\]

and use the negative value in the reverse orientation and zero on the diagonal. Let K_j be the operators of these kernels relative to μ. Thus the kernels of their two coordinate commutators make the 2-by-2 matrix
\(T(x,y)=(x-y)k(x,y)\). Its entries are real symmetric kernels. We construct b_v for which 1≤|b_v|≤4, and all four scalar kernels applied to the constant one remain uniformly bounded. The generator bound ‖K_j‖≤C/δ then follows by the Schur test, since each split contributes at most 4/d_v per row and the reciprocals form a geometric sum dominated by the last term.

At v define a real matrix D_v and real row S_v by the affine rule
\[
       I+\int_{y\notin v}T(x,y)\,d\mu(y)
          =D_v+(x-c_v)S_v\qquad (x\in v).
\]
These may be defined recursively even at singletons. Start with D_root=I, S_root=0.
The exact equal-child recursion is
\[
 \begin{split}
 D_{v^\pm}&=D_v+u_v b_v\ \pm u_v e_v,\qquad e_v=d_v S_v/2,\\
 S_{v^\pm}&=S_v\pm b_v/d_v.
 \end{split}
\]
Indeed the contribution of the opposite child on v⁺ is (x−c_{v⁻})b_v/d_v, and on v⁻ it is (c_{v⁺}−x)b_v/d_v.

Put \(p_v=u_v^\top D_v,\ q_v=w_v^\top D_v\). Choose a unit row p′_v orthogonal to q_v, with p′_v·p_v≤0. Set \(b_v=p'_v-p_v\). This guarantees |b_v|≥1. The remaining task is to prove ‖D_v‖≤3, which will also bound b_v from above.

## Uniform estimates for every path

Index the nodes of one path by j starting at 0. For successive internal nodes write \(s_j=|w_j^\top u_{j-1}|\), \(c_j'=|w_j^\top w_{j-1}|\), so \(s_j^2+(c_j')^2=1\); put s₀=0. The two rows of D_{j+1} in the old axes are p′_j±e_j and q_j. Assume inductively ‖D_i‖≤3 through the current index j, so |b_i|≤4 there. Then for i≤j
\[
        |e_i|\le 2\sum_{a<i}\eta^{i-a}\le 3\eta .
\]
Let \(E_i=|e_i\cdot q_i|\), with \(E_0=E_{-1}=0\). The change of axes gives, for i≥1,
\[
 |b_i\cdot q_i|=|p_i\cdot q_i|
       \le E_{i-1}+13 s_i.
\]
Indeed the off-diagonal entry of the row Gram matrix after a rotation has old off-diagonal coefficient at most one in modulus, while the coefficient of the difference of squared lengths has modulus at most s_i. Use |p′_{i−1}±e_{i−1}|≤2 and |q_{i−1}|≤3. The estimate also holds at index zero by orthogonality. At each move q_i is a multiple of q_{i−1} with multiplier of modulus at most one plus an error of size at most 2s_i. Thus
\[
 |b_a\cdot q_i|\le E_{a-1}+13s_a+8\sum_{r=a+1}^i s_r,\qquad a<i.
\]
By the recursion for S,
\[
 E_i\le \tfrac12\sum_{a<i}\eta^{i-a}
                  \left(E_{a-1}+13s_a+8\sum_{r=a+1}^i s_r\right)
     \le 32\eta\, F_i,\qquad F_i=\sum_{r=1}^i 2^{r-i}s_r .
\]
For the last bound use induction on i. The first term costs at most \(32\eta F_i \sum_{d\ge1}(2\eta)^d\) since \(F_{a-1}\le 2^{i-a+1}F_i\) (take F_{−1}=0), the second costs at most \(13\eta F_i\), and the third costs at most \(4\eta F_i/(1-\eta)\).

Put \(B_i=\big||q_i|^2-1\big|\). Since p′_{i−1} is perpendicular to q_{i−1}, changing axes gives
\[
 B_i\le (c_i')^2 B_{i-1}+7\eta\,s_i^2+2s_i E_{i-1}
 \le (c_i')^2 B_{i-1}+71\eta\,s_i^2+
     32\eta\sum_{a\ge1}2^{1-a}s_{i-a}^2 ,
\]
where \(s_l=0\) for l≤0.
For fixed j let \(w(i)=\prod_{r=i+1}^{j}(c_r')^2\). Then
\[
 \sum_{i=1}^j w(i)s_i^2\le1,\qquad
 \sum_{i=1}^j w(i)s_{i-a}^2\le1+a.
\]
The first inequality telescopes. For the second note \(\sum_{i=1}^{j-a}(w(i+a)-w(i))\le a\) by monotonicity and the bounds zero and one. Since B₀=0 the unrolled recurrence yields
\[
 B_j\le71\eta+32\eta\sum_{a\ge1}2^{1-a}(1+a)=263\eta .
\]
Consequently
\(\|D_{j+1}\|^2\le |q_j|^2+|p'_j\pm e_j|^2
 \le1+263\eta+(1+3\eta)^2<9\),
closing the induction, also for the final singleton. At a leaf x the identity \(T1(x)=D_x-I\) now gives the uniform pointwise bound.

## A direct tree T1 estimate

Take any scalar entry B of T. Its kernel is symmetric and bounded by C/μ(v) on opposite children of v. Also
\(\|1_v B1_v\|_\infty\le C\), where the expression denotes the operator applied to the indicator and restricted back to v. Indeed on v subtract the contributions from strict ancestors from B1; those are entries of \(D_v-I+(x-c_v)S_v\), bounded by the above and \(L_v|S_v|\le C\).

Take the orthonormal basis of the constant 1 and the Haar functions \(h_v=(1_{v^+}-1_{v^-})/\sqrt{\mu(v)}\). The diagonal entries of B are uniformly bounded by the preceding restricted estimate and the cross-child kernel bound. Between disjoint Haar supports the entries vanish, since on each such rectangle the kernel is a sum of a function of x and one of y.
For a proper descendant w of v, subtract \(h_v(w)\langle h_w,B1\rangle\) from \(\langle h_w,Bh_v\rangle\), where h_v(w) denotes its value on w. The remainder is bounded by
\[
 C\sqrt{\frac{\mu(w)}{\mu(v)}}\, L_w\sum_{a\supseteq v} d_a^{-1}
     \le C(\rho/\sqrt2)^{j},
\]
where j is the generation difference. Indeed \(h_v-h_v(w)\) is zero on the child containing w and bounded by \(2/\sqrt{\mu(v)}\) elsewhere. On each sibling region at a or above v, subtract the kernel at the center c_w in its affine x-variable before integrating against h_w, using the Lipschitz constant at most \(C/(\mu(a)d_a)\) there and \(\|h_w\|_1=\sqrt{\mu(w)}\). For fixed j the remainder matrix has at most one entry per row and \(2^j\) per column, giving operator norm at most \(C\rho^j\). This sums, and the transpose has the same bound.

The subtracted terms, including the exact column from 1 to the Haar vectors, define
\[
     P f=\sum_w \langle h_w,B1\rangle\, h_w\,
               \frac1{\mu(w)}\int_w f\,d\mu .
\]
By Bessel and the bound on B1 the coefficients have squared sum at most C μ(v) on all w contained in a given v. Thus ‖P‖≤C by the tree Carleson embedding. Explicitly, summing over the maximal nodes on which the absolute average exceeds t bounds the squared coefficient mass in that layer by C times the probability that the dyadic maximal average exceeds t. Integrate with weight 2t and use the L² maximal inequality for the tree filtration (or use the disjoint maximal nodes again and Cauchy–Schwarz). The transpose handles the opposite triangle. This proves the claimed norm bound for all four entries, and hence for both complex commutators.

## Obtaining the entropy

Choose j in {1,2} such that \(\sum_v\mu(v)|b_{v,j}|\ge \frac12\sum_v \mu(v)\) over internal nodes, since \(|b_v|\ge1\). Take \(K=K_j\) and
\[
 f(x)=\frac14\sum_v d_v\,\operatorname{sgn}(b_{v,j})
                  (1_{v^+}(x)-1_{v^-}(x)).
\]
Across opposite children of v the difference is at most \(L_v/[2(1-\rho)]\), whereas their separation is at least \((1-2\rho)L_v\). Thus f is 1-Lipschitz. Its mean difference between the two children is exactly \(d_v\operatorname{sgn}(b_{v,j})/2\), because descendant increments have mean zero. Pair the output commutator against the constant on both sides. The contribution at v, including both orientations, is \(\mu(v)|b_{v,j}|/2\). Summation proves the result.

The equal-child recursion uses equal masses, not equal cardinalities. For a pruned binary tree where many small side branches terminate prematurely the resulting expected depth can be much smaller than log of the cardinality. This proof alone does not supply the unbalanced part of the full conjecture.
