# Both Beurling-density forms of variation diminishing fail even for Gaussian shifts

## Explicit sparse and gapped coefficient constructions with maximal output sign densities

Blake Stone — January 1, 2027

### Abstract

Gröchenig's 2026 problem on infinite totally positive matrices asks whether the variation-diminishing principle survives replacement of the number of sign changes by their lower or upper Beurling density. We give a definitive negative answer for the upper-density version, including the closed formulation MF-39 for distinct isolated real zeros. Already for the Gaussian, there exists a rapidly decaying real coefficient sequence with support of upper Beurling density zero such that its shift-invariant function has infinitely large upper Beurling density of distinct real zeros. These zeros can be taken to be sign-changing zeros, not merely zeros of even multiplicity. Moreover the integer samples of the same function have upper sign-change density one, disproving the proposed upper-density matrix inequality even for the strictly totally positive Gaussian convolution matrix on the ordinary integer lattice. The construction is a general finite-pattern gliding-hump interpolation lemma: each prescribed finite sign pattern can be realized after an integer translation using sparse exponentials converted to Gaussian translates, with the subsequent tails summably smaller than its test margin. A second, explicit bi-infinite construction gives lower coefficient sign-change density zero but lower output sign-change density one, attaining the maximum possible lattice output density; the real sign-changing zero set likewise has lower density one by the prior Gaussian lower zero-count theorem. Thus both density inequalities in Gröchenig's original Problem 4.12 and Eq. (9) are false.

## 1. Precise historical source and theorem

For a subset \(S\subseteq\mathbb R\), use
\[
 D^+(S)=\limsup_{R\to\infty}\sup_{x\in\mathbb R}
             \frac{\#(S\cap[x,x+R])}{R}.
\tag{1}
\]
The supremum is permitted to be infinite. For a real sequence \(c=(c_k)_{k\in\mathbb Z}\), define its sign-change index set
\[
 M(c)=\{k:\ c_kc_l<0\text{ for some }l>k,\quad
                          c_j=0\text{ when } k<j<l\}.
\tag{2}
\]
Thus each index corresponds to the first member of an opposite-sign consecutive pair after zeros have been removed. Set \(D^+(c)=D^+(M(c))\). This agrees with the integer-interval version in Gröchenig [1, §4.3, Eq. (8) and the succeeding upper-density definition], since changing between real and integer interval endpoints only alters the interval lengths by bounded amounts.

In his paper *Infinite totally positive matrices: some open problems*, published August 17, 2026, Gröchenig asks first in Eq. (9) whether an infinite totally positive matrix mapping bounded sequences to bounded sequences satisfies \(D^\pm(Ac)\le D^\pm(c)\). His Problem 4.12 focuses on the more structured case of a Pólya frequency function \(g\) (a totally positive translation kernel), with bounded real coefficients and
\[
 f(x)=\sum_{k\in\mathbb Z}c_k g(x-k),\qquad Z(f)=\{x:f(x)=0\},
\]
and asks if \(D^\pm(Z(f))\le D^\pm(c)\). His examples of uniformly spaced alternating coefficients give equality in both densities. His actual Theorem 4.11, citing [2], gives a bound by **one for the lower Beurling density** of zero sets of certain shift-invariant functions, including Gaussian ones. It does not assert an upper-density bound. The numerical-linear-algebra catalogue [3, MF-39, December 30, 2026 check] poses the upper-density inequality explicitly for strictly positive Pólya frequency functions and nonzero functions whose zeros are isolated.

**Theorem 1.** For \(g(x)=e^{-\pi x^2}\), there is a real sequence \(c\) on \(\mathbb Z\), supported on positive integers, such that the gaps between successive nonzero coefficients tend to infinity and
\[
 |c_k|\le e^{-|k|^{3/2}}\quad(k\in\mathbb Z).
\tag{3}
\]
Its Gaussian shift-invariant function \(f=\sum_k c_k g(\cdot-k)\) is nonzero, real on the real axis, entire, and is a Schwartz function on the real axis. It satisfies
\[
 \boxed{D^+(\operatorname{supp}c)=D^+(c)=0,\qquad
        D^+(Z(f))=+\infty.}
\tag{4}
\]
In fact \(f\) has sign-changing distinct real zeros with infinite upper Beurling density. Its integer-sample sequence \(F=(f(j))_{j\in\mathbb Z}\) satisfies
\[
 \boxed{D^+(F)=1.}
\tag{5}
\]
There also exists a uniformly separated subset of the sign-changing zeros whose upper Beurling density is at least one.

Consequently the upper-density part of [1, Problem 4.12], the precise isolated-zero formulation [3, MF-39], and the upper-density matrix inequality of [1, Eq. (9)] are all false, even in this fixed Gaussian setting. The lower-density versions also fail, by the separate construction in Theorem 3 below.

The proof does not assume or violate the usual finite variation-diminishing theorem: every approximating finite block has at least enough coefficient sign changes for its finite interpolation pattern, but their positions in the integer support can have arbitrarily large gaps. The new issue is the localization of those sign changes, not their total finite number.

The lower-density counterexample is Theorem 3 in §5; it uses exact two-sided coefficient formulas and an integer sample set of lower density one.

## 2. A flexible sparse Gaussian sign-interpolation lemma

The following stronger form makes explicit that the examples are not consequences of accidental multiple zeros.

**Lemma 2 (sparse finite-pattern interpolation).** For each integer \(j\ge1\), let
\[
 t_{j,0}<t_{j,1}<\cdots<t_{j,m_j}
\]
be any finite nonempty list of real test points, and let \(\sigma_{j,l}\in\{+1,-1\}\) be any prescribed signs there. There exist integers \(K_j\) increasing without bound and a single real sequence \(c\) satisfying (3), supported on positive integers with successive support gaps tending to infinity, such that its Gaussian sum \(f\) satisfies
\[
                      \sigma_{j,l} f(K_j+t_{j,l})>0
                   \quad\text{for all }j,l.
\tag{6}
\]
The sequence and shifts can be chosen so that the finite test intervals of different blocks are disjoint and their mutual separations tend to infinity.

*Proof.* Fix any integers \(q_j\ge j\) tending to infinity. For each block \(j\), the map \(t\mapsto e^{2\pi q_jt}\) is strictly increasing. There is a real interpolation polynomial \(P_j\) of degree at most \(m_j\) such that
\[
                P_j(e^{2\pi q_j t_{j,l}})=\sigma_{j,l}.
\tag{7}
\]
This is ordinary Lagrange interpolation at distinct positive real numbers. Write \(P_j(z)=\sum_{r=0}^{m_j}d_{j,r}z^r\) and observe the identity
\[
 e^{-\pi t^2}P_j(e^{2\pi q_jt})
   =\sum_{r=0}^{m_j}d_{j,r}e^{\pi q_j^2r^2}\,
                           e^{-\pi(t-q_jr)^2}.
\tag{8}
\]
Indeed expanding \(-\pi(t-q_jr)^2\) gives exactly the exponent on the left, including the canceled \(e^{-\pi q_j^2r^2}\).

Let \(A_j=\sum_{r=0}^{m_j}|d_{j,r}|e^{\pi q_j^2r^2}>0\), a finite strictly positive scalar, and set
\[
 a_{j,r}=d_{j,r}e^{\pi q_j^2r^2}/A_j,\qquad
 H_j(t)=\sum_{r=0}^{m_j}a_{j,r}g(t-q_jr).
\]
Then \(\sum_r|a_{j,r}|=1\), all coefficients are real, and by (7)–(8),
\[
 \sigma_{j,l}H_j(t_{j,l})>0,\qquad
 \eta_j=\min_{0\le l\le m_j}|H_j(t_{j,l})|>0.
\tag{9}
\]
The possibly very small constant \(\eta_j\) depends only on the fixed template, and never on its forthcoming translation \(K_j\).

We now choose integer translations \(K_j\) inductively. The \(j\)-th block will be
\[
 F_j(x)=w_jH_j(x-K_j),\qquad
 w_j=2^{-j}\exp[-(K_j+q_jm_j)^{3/2}],
\tag{10}
\]
with \(K_j\ge1\). The only potential nonzero coefficient positions for this block are \(K_j+q_jr\), \(0\le r\le m_j\); its coefficient \(\ell^1\) mass is \(w_j\le2^{-j}\). For these indices, the coefficient magnitudes are at most \(w_j\), hence at most \(e^{-|k|^{3/2}}\).

Assume all earlier \(K_i,w_i,F_i\) are chosen, and write \(S_{j-1}=\sum_{i<j}F_i\). Select \(K_j\) sufficiently far to the right to satisfy all the following requirements:

* Its coefficient support interval starts at distance at least \(q_j\) beyond the preceding block's support interval, and its test interval starts at distance at least \(j\) beyond the preceding test interval.
* At all its own test points,
\[
 |S_{j-1}(K_j+t_{j,l})|<\tfrac14 w_j\eta_j .
\tag{11}
\]
* At each previous test point \(x_{i,l}=K_i+t_{i,l}\), for \(i<j\),
\[
 |F_j(x_{i,l})|\le2^{-(j-i+2)}w_i\eta_i.
\tag{12}
\]

We verify existence despite the dependence of \(w_j\) on the new translation. The first requirement comprises finitely many strict integer lower bounds. The earlier sum \(S_{j-1}\) is a fixed finite linear combination of Gaussian translates. Uniformly for the finitely many fixed offsets \(t_{j,l}\), for large \(K\) it has a bound \(C_j e^{-\pi(K-B_j)^2}\) with constants depending on the earlier blocks and the new template offsets. This is \(o(2^{-j}\eta_j e^{-(K+q_jm_j)^{3/2}})\) as \(K\to+\infty\), because the quadratic exponent dominates \(K^{3/2}\). Therefore (11) holds for all sufficiently large \(K\). For (12), \(H_j(x-K)\to0\) at each of the finitely many previous points \(x\) as \(K\to+\infty\), being itself a fixed finite combination of Gaussian translates. Also \(w_j\le2^{-j}\). Since every existing \(w_i\eta_i>0\), all inequalities (12) hold for sufficiently large \(K\). We can thus make all requirements simultaneous at an integer \(K_j\). This completes the induction, including the first block with the empty prior sum.

Define \(c\) by placing the coefficients \(w_j a_{j,r}\) at the disjoint positions of block \(j\) and zero elsewhere. The decay bound (3) holds, and \(\sum_k|c_k|\le\sum_j2^{-j}<\infty\). All gaps between nonzero positions in block \(j\) are at least \(q_j\), and those between consecutive nonempty blocks are at least the corresponding later \(q_j\). Since every template is nonzero and \(q_j\to\infty\), successive gaps in the ordered positive support tend to infinity.

The resulting sum \(f=\sum_j F_j\) converges uniformly on each bounded complex set. In fact for \(z=x+iy\),
\[
 |e^{-\pi(z-k)^2}|=e^{\pi y^2}e^{-\pi(x-k)^2}\le e^{\pi y^2},
\]
and the absolute coefficient sum is finite. Thus \(f\) is entire, by the uniform-on-compact convergence theorem for holomorphic functions, and real on the real axis.

At a test point \(x_{i,l}\), the error from earlier blocks is \(<w_i\eta_i/4\) by (11), and that from all later blocks is at most
\[
 w_i\eta_i\sum_{j>i}2^{-(j-i+2)}=w_i\eta_i/4.
\]
By (9) its own block has the prescribed sign with magnitude at least \(w_i\eta_i\). The total error is less than half this margin, so (6) follows. In particular the entire function is not identically zero. Finally it is Schwartz on the real line: every derivative of \(g\) is Schwartz, and for any nonnegative integer \(M\), (3) implies \(\sum_k|c_k|(1+|k|)^M<\infty\). Use \(1+|x|\le(1+|k|)(1+|x-k|)\) in each differentiated summand; the resulting uniform bound on \((1+|x|)^M|f^{(d)}(x)|\) is finite for every derivative order \(d\). The same estimates justify termwise differentiation. This proves the lemma. \(\square\)

The support property in Lemma 2 implies \(D^+(\operatorname{supp}c)=0\). To prove it explicitly, for any integer \(L\ge1\) remove a finite initial support set beyond which every successive gap is at least \(L\). An interval of length \(R\) contains at most \(1+R/L\) of these later support positions and at most the cardinality of the fixed initial set. Taking the supremum, dividing by \(R\), and letting \(R\to\infty\), gives upper density at most \(1/L\). Let \(L\to\infty\). In view of (2), \(M(c)\subseteq\operatorname{supp}c\), so \(D^+(c)=0\) as well. This proves the first part of (4) for every choice of the test templates.

## 3. One function with zero clusters and maximal lattice sign-change density

We apply the lemma with test patterns specified as follows. Choose odd integers \(N_j\ge3\) tending to infinity, for example \(N_j=2j+1\). First consider the increasing list of primary test points
\[
           0,\ 1/N_j,\ 2/N_j,\ldots,1,\ 2,3,\ldots,N_j.
\tag{13}
\]
Assign alternating signs in this order, with a positive first sign. Its first \(N_j+1\) entries lie in \([0,1]\) and their signs alternate. Since \(N_j\) is odd, the signs at 0 and 1 are opposite, and the signs also alternate at every subsequent integer. Thus the signs prescribed at the integer points \(0,1,\ldots,N_j\) alternate.

We can also include extra test points at \(l+1/4\) and \(l+3/4\) for each integer \(1\le l<N_j\), with the first sign equal to that prescribed at \(l\) and the second sign equal to that prescribed at \(l+1\). They are different signs. These are additional distinct ordered points; Lemma 2 permits arbitrary signs and so they create no consistency condition beyond the stated prescription. The primary points remain unchanged.

Let \(c,f,K_j\) be given by Lemma 2 for the augmented patterns. Each adjacent pair in the first part of the translated list (13) has opposite function signs. By continuity of \(f\), the open interval between them contains a zero. Since the entire function is not identically zero, its zeros are isolated; in a closed bounded real interval they are finite. There must be a sign-changing zero between two opposite signs (otherwise every zero encountered would preserve the sign on its two sides). Thus we obtain at least \(N_j\) distinct sign-changing zeros inside \((K_j,K_j+1)\). Accordingly, for every fixed \(R\ge1\),
\[
 \sup_{x\in\mathbb R}\#(Z(f)\cap[x,x+R])
 \ge\sup_j N_j=+\infty.
\]
This proves \(D^+(Z(f))=+\infty\), even when only sign-changing zeros are counted.

At the integer points \(K_j,K_j+1,\ldots,K_j+N_j\), the signs of the integer-sample sequence \(F=(f(m))_{m\in\mathbb Z}\) alternate strictly, with no zero sample in those intervals. Every one of the indices
\[
                       K_j,K_j+1,\ldots,K_j+N_j-1
\]
is therefore in \(M(F)\). Their lengths tend to infinity, so the upper Beurling density of \(M(F)\) is at least one. It is at most one because it is a subset of the integer lattice. This proves (5).

Finally in each block, between the additional pair \(K_j+l+1/4,K_j+l+3/4\) there is a sign-changing zero for \(1\le l<N_j\). Choose one in each open interval. The selected zeros within each block are mutually separated by at least \(1/2\), and the interblock test gaps tend to infinity and can all be taken at least one by the induction. Their union is a uniformly separated subset of the sign-changing zeros. The number per block divided by its block length tends to one, hence its upper Beurling density is at least one. This is not a claim that the full zero set of the constructed function is uniformly separated; indeed the clustered zeros intentionally show that it is not.

Theorem 1 is proved. The sign-alternating integer samples and separated zero subsets distinguish the counterexample from one relying solely on counted multiple zeros or solely on infinitely compressed real points.

## 4. Strict total positivity of the sampled example

For the discrete matrix part of the source question, define \(A_{jk}=e^{-\pi(j-k)^2}\), \(j,k\in\mathbb Z\). The row sums of absolute values are constant and finite, so \(A\) acts boundedly on \(\ell^\infty(\mathbb Z)\), and its action on \(c\) is exactly the sequence \(F\) in Theorem 1. Moreover it is strictly totally positive.

The latter is the classical Gaussian Pólya frequency fact [4]. For completeness, for any strict real orders \(x_1<\cdots<x_m\) and \(y_1<\cdots<y_m\), its minor is, up to positive row and column scalings, the determinant of \((e^{2\pi x_i y_l})_{i,l=1}^m\). This determinant never vanishes. Indeed a nonzero linear combination of \(m\) exponentials with strictly ordered real exponents has at most \(m-1\) distinct real zeros: factor out its smallest exponential and differentiate, applying Rolle's theorem and induction on the number of nonzero terms. A zero determinant would give such a nonzero combination vanishing at all \(m\) distinct \(x_i\). The sign of the determinant is positive: it is continuous and nonzero on the connected domain of increasing \(x_i\), and for \(x_i=x_0+\epsilon i\) with \(\epsilon>0\) small its first nonzero term is positive. To see the latter directly, expand each exponential in powers of \(\epsilon i\). The first nonzero determinant term uses distinct powers \(0,1,\ldots,m-1\), because equal powers give proportional columns in the expansion. Its leading coefficient is a positive factor (the product of \(e^{2\pi x_0 y_l}\) and reciprocal factorials) times the Vandermonde determinant in \(1,\ldots,m\) and the Vandermonde determinant in the increasing exponents \(2\pi y_l\). Both are positive. Therefore every ordered minor has positive determinant. Specializing the two lists to integers proves strict total positivity of \(A\).

Thus the same construction gives a bounded, highly structured, strictly totally positive \(\ell^\infty\) matrix and a sequence \(c\) for which
\[
                            D^+(Ac)=1>0=D^+(c).
\tag{14}
\]
This directly disproves the upper-sign-density form of [1, Eq. (9)] in the lattice setting, not merely the continuous-zero formulation with clustered zeros.

It does not contradict the known ordinary finite variation-diminishing inequality. The sparse coefficient blocks have finite but increasing numbers of potential sign changes; their positions are pushed apart, and they can affect signs at test points whose translated interval is much shorter than the block's support diameter. The construction deliberately imposes no positive lower bound on the magnitudes of its nonzero coefficients or on the amplitudes of the oscillating values.

## 5. The lower-density versions fail at their maximal possible output

Use the lower counterpart of (1):
\[
 D^-(S)=\liminf_{R\to\infty}\inf_{x\in\mathbb R}
              \frac{\#(S\cap[x,x+R])}{R},\qquad
 D^-(c)=D^-(M(c)).
\tag{15}
\]
For sequences of integer indices this agrees with the integer-interval definition of [1, §4.3, Eq. (8)]. We now give a different coefficient sequence for this version. It does not use the gliding-hump construction; its signs can be determined directly throughout a nearly full integer sampling grid.

**Theorem 3.** For the same Gaussian \(g\), there is a rapidly decaying real two-sided sequence \(c\), with
\[
 D^-(\operatorname{supp}c)=D^-(c)=0,
\]
whose nonzero real entire Schwartz sum \(f=\sum_k c_k g(\cdot-k)\) satisfies
\[
 \boxed{D^-(Z(f))=1,\qquad
 D^-((f(m))_{m\in\mathbb Z})=1.}
\tag{16}
\]
There is a subset of the sign-changing real zeros with lower density at least one. The lower bound on the zero-set density is our construction; the equality uses the prior Gaussian lower zero-count theorem quoted as [1, Theorem 4.11], proved in [2, Theorem 4.3] even counting zeros with multiplicities for every nonzero bounded-coefficient Gaussian shift-invariant function. Our constructed function meets those hypotheses. The second equality is the maximal possible lower sign-change density on the integer lattice.

*Proof.* For positive integers \(j\) define
\[
 k_j=j+\sum_{\substack{m\ge1\\2^m\le j}}m,\qquad
 s_j=j+\lfloor\sqrt j\rfloor,
\tag{17}
\]
put \(k_0=s_0=0\), and extend both sequences oddly, \(k_{-j}=-k_j,\ s_{-j}=-s_j\). They are strictly increasing integer sequences indexed by all of \(\mathbb Z\). The increments \(\Delta k_j=k_{j+1}-k_j\) are at least one, and the gaps in the \(k\)-sequence are unbounded: when the positive index passes \(2^m\), the increment is \(1+m\). Also
\[
               k_j=j+O((\log(2+|j|))^2)
\tag{18}
\]
in the sense that the absolute difference is bounded by a constant times the squared logarithm. These properties follow directly from the finite sum in (17).

By contrast the \(s\)-sequence has increments only one or two. Its missing integer positions, on the positive side, are exactly \(s_{m^2}-1=m^2+m-1\), \(m\ge1\); their reflection describes the negative omissions. Successive positive omissions have distance \(2m+2\) and similarly on the negative side. Their upper Beurling density is zero, by the same finite-initial-part and long-gaps count used after Lemma 2 (now remove a finite central interval). Therefore
\[
                        D^-(\{s_j:j\in\mathbb Z\})=1.
\tag{19}
\]

Place the desired crossings of adjacent exponential terms at the midpoints
\[
 x_j=\tfrac12(s_j+s_{j+1}).
\]
Let \(a_0=1\) and define positive amplitudes \(a_j\) for all integer \(j\) by the adjacent recursion
\[
        \frac{a_{j+1}}{a_j}=\exp(-2\pi\,\Delta k_j\,x_j).
\tag{20}
\]
Every \(a_j\) is a product of finitely many positive real numbers or their reciprocals and is well-defined. Define the real coefficient sequence
\[
                    c_{k_j}=(-1)^j a_j e^{\pi k_j^2},
              \qquad c_k=0\quad(k\notin\{k_j\}).
\tag{21}
\]

We first verify boundedness and strong decay, including at negative indices. Odd symmetry gives
\[
       \Delta k_{-j-1}=\Delta k_j,\qquad x_{-j-1}=-x_j.
\]
Running recursion (20) from 0 in both directions therefore yields \(a_{-j}=a_j\) for \(j\ge0\). Also for nonnegative \(l\), \(x_l\ge l+\lfloor\sqrt l\rfloor+1/2>0\), because \(s_{l+1}\ge s_l+1\). With \(\Delta k_l\ge1\), for \(j\ge1\) we have
\[
 \begin{aligned}
 \log a_j
 &= -2\pi\sum_{l=0}^{j-1}\Delta k_l x_l\\
 &\le-\pi j^2-2\pi\sum_{l=0}^{j-1}\lfloor\sqrt l\rfloor.
 \end{aligned}
\tag{22}
\]
The last sum is at least a positive constant times \(j^{3/2}\) for all large \(j\); for instance use the summands with \(j/2\le l<j\). By (18), \(\pi k_j^2=\pi j^2+O(j(\log(2+j))^2+(\log(2+j))^4)\), with that error \(o(j^{3/2})\). Thus (21)–(22) give, for some absolute \(c_0>0\),
\[
          |c_{k_j}|\le e^{-c_0 |j|^{3/2}}
                     \quad\text{for all sufficiently large }|j|.
\tag{23}
\]
The negative indices obey the same bounds by the exact amplitude symmetry. Since \(|k_j|/|j|\to1\), the coefficient sequence is bounded, absolutely summable and rapidly decaying in its integer index. It could be scaled by a fixed positive constant to impose a specific uniform bound without changing any sign or zero. The same compact-uniform and derivative convergence argument as in Lemma 2 shows that its Gaussian sum is entire, real on the real line, and Schwartz on the real axis.

Every listed coefficient is nonzero and adjacent listed signs are opposite. By (2), \(M(c)\) is therefore exactly \(\{k_j:j\in\mathbb Z\}\). Since this integer set has arbitrarily large gaps by (17), intervals of arbitrarily prescribed length can avoid it completely. Consequently both its lower support density and its lower sign-change density are zero.

Now evaluate the real Gaussian sum after factoring out its positive Gaussian:
\[
                e^{\pi x^2}f(x)
                  =\sum_{i\in\mathbb Z}(-1)^i a_i e^{2\pi k_i x}.
\tag{24}
\]
The series is absolutely convergent by the established coefficient decay and its exact equality to the Gaussian translate series multiplied by the positive scalar.

At the integer test point \(s_j\), the magnitude of term \(j\) strictly dominates the sum of all other term magnitudes. Indeed for \(i>j\), by (20),
\[
 \log\frac{a_i e^{2\pi k_i s_j}}{a_j e^{2\pi k_j s_j}}
      =2\pi\sum_{l=j}^{i-1}\Delta k_l(s_j-x_l)
      \le-\pi(i-j).
\tag{25}
\]
Here \(x_l\ge x_j\ge s_j+1/2\) and \(\Delta k_l\ge1\). For \(i<j\), reversing the same product gives
\[
 \log\frac{a_i e^{2\pi k_i s_j}}{a_j e^{2\pi k_j s_j}}
      =-2\pi\sum_{l=i}^{j-1}\Delta k_l(s_j-x_l)
      \le-\pi(j-i),
\tag{26}
\]
since \(x_l\le x_{j-1}\le s_j-1/2\). Summing these relative bounds over \(i\ne j\) gives at most
\[
              2\sum_{h=1}^\infty e^{-\pi h}
                =\frac{2e^{-\pi}}{1-e^{-\pi}}<1.
\]
Thus the sign in (24) is exactly \((-1)^j\) at \(s_j\). In particular \(f\) is nonzero and its zeros are isolated.

In each open interval \((s_j,s_{j+1})\), the continuous entire function has at least one sign-changing zero, as its endpoint signs are strictly opposite. These intervals are disjoint. For every finite real interval \(I\), the number of consecutive \(s\)-pairs both of whose endpoints are in \(I\) is at least \(\#(\{s_j\}\cap I)-1\), whenever the right side is nonnegative. Each such pair contributes a distinct sign-changing zero inside \(I\). By (19), taking infima over intervals of length \(R\), dividing by \(R\) and taking lower limits proves that the set of these selected sign-changing zeros has lower density at least one, and the full zero set does as well. The cited Gaussian lower zero-count upper bound [1, Theorem 4.11] is \(D^-(Z(f))\le1\), so equality follows.

For the integer sample sequence \(F_m=f(m)\), the two integer sample indices \(s_j,s_{j+1}\) have nonzero opposite signs. Between them in the nonzero integer-sample subsequence there must be a consecutive opposite-sign pair. Its first index belongs to \([s_j,s_{j+1}-1]\), and these half-open integer intervals are pairwise disjoint. Thus the same counting over consecutive \(s\)-pairs in \(I\), followed by (19), proves \(D^-(F)\ge1\). As \(M(F)\subseteq\mathbb Z\), the opposite bound is automatic. This proves (16). \(\square\)

The two theorems use different coefficients, as is entirely sufficient to refute the two universal inequalities. Together they give an input upper sign-change density zero with infinite upper real zero density and maximal upper lattice sign-change density, and an input lower sign-change density zero with maximal lower Gaussian zero and lattice sign-change densities. This completely answers both signs of the literal Problem 4.12 and both signs of Eq. (9) negatively, using the same fixed Gaussian generator and ordinary integer sampling. It does not assert any contradiction to finite variation diminishing, to the lower Gaussian zero-count bound one, or to modified questions with quantitative amplitude restrictions.

## 6. References and scope

[1] Karlheinz Gröchenig, *Infinite totally positive matrices: some open problems*, Acta Scientiarum Mathematicarum (Szeged), published August 17, 2026, DOI 10.1007/s44146-026-00264-3, https://link.springer.com/article/10.1007/s44146-026-00264-3. Actual §4.3 defines the sign-change sets and densities, poses the matrix question in Eq. (9), and poses the shift-invariant zero-density question as Problem 4.12. Its actual Theorem 4.11 quotes a lower-density zero count for selected kernels. Those statements and its uniformly spaced alternating-coefficient examples are expressly credited.

[2] K. Gröchenig, J. L. Romero and J. Stöckler, *Sharp results on sampling with derivatives in shift-invariant spaces and multi-window Gabor frames*, Constructive Approximation 51 (2020), 1–25. DOI 10.1007/s00365-019-09456-3, https://link.springer.com/article/10.1007/s00365-019-09456-3. Actual Theorem 4.3 explicitly bounds the weighted-by-multiplicity lower Beurling density by one for every nonzero member of the Gaussian shift space with bounded coefficients. Theorem 4.6 treats the hyperbolic secant, and Theorem 4.9 the general Gaussian-type generator. These results are cited by [1, Theorem 4.11]. Counting distinct zeros is bounded by counting them with multiplicity. Nothing in our example contradicts those lower-density theorems.

[3] *Open Problems in Numerical Linear Algebra*, MF-39, actual December 30, 2026 editorial statement of the upper Beurling density version for nonzero functions with distinct isolated real zeros, https://github.com/ajt60gaibb/OpenProblemsInNLA/blob/main/matrix-functions-and-stability/MF-39/README.md. Equations (4)–(6) answer that precise version negatively.

[4] I. J. Schoenberg, *On Pólya frequency functions. I. The totally positive functions and their Laplace transforms*, J. Analyse Math. 1 (1951), 331–374. The Gaussian's Pólya frequency/strict total positivity property and the ordinary variation-diminishing theorem belong to this classical theory. The elementary exponential-minor verification in §4 is included for self-containment; it is not a novelty claim about Gaussian total positivity.

The new scope is the sparse gliding-hump finite-sign interpolation lemma and its upper-density counterexamples, and the explicit adjacent-exponential-dominance lower-density counterexample, for both formulations of [1]. Theorem 3 also answers both lower-density formulations negatively. The constructions do not settle uniform-amplitude variants, or variants that count only suitably persistent oscillations. Current direct primary searches under Gröchenig's problem, infinite total positivity and Gaussian sign-change density found [1–4] and sampling/zero-count antecedents, but no exact corresponding upper- or lower-density counterexample. Fresh exact and broad WRS 14,045-record and AIRR 5,212-record catalogue searches found no matching result. Our own fresh full repository tree at a2913e6c (86,278 paths) likewise found no corresponding Gröchenig, MF-39, Gaussian sign-change density or infinite totally positive variation-diminishing counterexample; only unrelated radial-weight work appeared among broader hits. Two independent full cold mathematical audits reconstructed both the upper and the lower constructions, including the real/complex convergence, exact coefficient estimates and lower-density counts. This is a scoped source and proof audit, not an externally refereed priority or formal-verification claim.
