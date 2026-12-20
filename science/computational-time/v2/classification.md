# When one count per checkpoint is impossible

**A classification for finite matrix algebras.** The record theorem gives a common point model for questions of the form “Did all losses fall inside this interval?” What if the observer also keeps the number of losses? The following distinction holds even if individual probes have no observable labels.

## 1. The exact hypothesis

Consider an observable algebra given by a finite direct sum of complex matrix algebras of sizes $r_b$. Its effects are tuples $X=(X_b)$ of Hermitian matrices with $0\le X_b\le I_b$. Write $I$ for their common unit. The dimension of the real space of observables is $D=\sum_b r_b^2$. Use affine volume on the open unit interval. The normalized volume of an interval of increment $X$ is the product
$$
V(X)=\prod_b(\det X_b)^{r_b}
$$
by the Jacobian computation in the preceding note. The right side also defines a polynomial on arbitrary Hermitian tuples.

For each strict chain from zero to the unit, use its increments $D_j$ as the effects of a single measurement. Consider a fixed simultaneous preparation of $D$ probes on which this same measurement is made separately. Assume that the probability of all probes landing in any consecutive set of bins equals $V$ of the sum of their effects, for every chain. This is realizable. In each block $b$, use $r_b$ copies of the fully antisymmetric state on $r_b$ inputs supported on that block, with independent preparations across blocks. No spacetime coordinates enter.

Let $N_j$ count probes landing in bin $j$. The complete unlabelled count law is forced. Indeed its probability generating function is
$$
\mathbb E\prod_j z_j^{N_j}=V\left(\sum_j z_j D_j\right). \tag{1}
$$
To prove this, the expectation is evaluation of the joint preparation on the tensor power of $\sum_j z_j D_j$, by multilinearity. For $0<z_j<1$ this is an interior effect which can itself be used as the first bin of a two-bin measurement. The all-in-bin requirement therefore gives (1). Polynomial equality extends it to all real $z_j$. The fixed preparation and separate identical measurements are important here.

**Theorem.** A joint random integer $N(A)$ at each checkpoint, with $N(0)=0$, $N(I)=D$ and increments along every chain distributed according to (1), exists if and only if every block has size one. If some block has size at least two, then for any proposed shared model the supremum total variation error over just the middle-bin marginals of three-bin chains is at least
$$
3^{-9/8}-\tfrac14>0.0405.
$$
Total variation means the supremum of absolute event probability differences. A shared model may use arbitrary hidden variables. Its value at a shared checkpoint must be independent of which chain was chosen. The supremum bound allows the four chains witnessing it to depend on the desired tolerance.

## 2. Four chains and a count parity

If all blocks are scalar, draw one independent uniform threshold on $[0,1]$ per block. Count those below their respective checkpoint coordinates. Taking increments gives (1) by independence. This proves the positive direction.

Otherwise choose a block of size $r\ge2$ and a two-dimensional subspace in it. On that subspace define, for $x,y$ in $\{0,1\}$,
$$
E_x=\frac{I_2+\nu n_x\cdot\sigma}{4},\qquad
F_y=\frac{3I_2-\nu m_y\cdot\sigma}{4},\qquad 0<\nu<1.
$$
The vectors $n_x,m_y$ are unit vectors in a common plane, of angles $\alpha_x,\beta_y$, and $\sigma$ denotes the Pauli matrices. On the orthogonal complement and all other blocks use the scalar choices $E_x=I/2$ and $F_y=(1/2+\delta)I$ with $0<\delta<1/2$. All four chains $0<E_x<F_y<I$ are strict, since the smallest eigenvalue of the middle difference on the selected subspace is at least $(1-\nu)/2$.

In any shared model define $A_x=(-1)^{N(E_x)}$ and $B_y=(-1)^{r+N(F_y)}$. Their product is $(-1)^r$ times the parity sign of the middle count. Write $C_{xy}=\mathbb E[A_x B_y]$. Pointwise $A_0(B_0+B_1)+A_1(B_0-B_1)$ equals $2$ or $-2$. This is the familiar CHSH argument [4]. Hence
$$
S=C_{00}+C_{01}+C_{10}-C_{11}\le 2.
$$
This test requires just the distribution of the middle count on each route. No runs are discarded. There is no assumption that any measurements are separated in physical space.

For the required count laws, (1) at bin weights $1,-1,1$ gives
$$
C_{xy}=(-1)^r V(I-2(F_y-E_x))
=\nu^{2r}(1-2\delta)^{D-2r}\cos^{2r}\left(\frac{\alpha_x-\beta_y}{2}\right).
$$
Indeed the selected two-dimensional block of $I-2(F_y-E_x)$ equals $\nu(n_x+m_y)\cdot\sigma/2$ with determinant $-\nu^2\cos^2((\alpha_x-\beta_y)/2)$. All remaining eigenvalues are $1-2\delta$.

**Explicit qubit example.** Set $r=2,D=4$, $\alpha=(0,\pi/3)$, $\beta=(\pi/6,-\pi/6)$ and $\nu=0.99$. This gives
$$
S=0.99^4\left(\frac{17}{16}+\frac{3\sqrt3}{4}\right)>2.26.
$$
The file records_check.py evaluates these four complete distributions independently by enumerating loss labels with the two-singlet input. The analytic inequality is the proof. The calculation uses no physical observations.

## 3. A dimension-independent gap

Take $\alpha=(0,4u)$, $\beta=(2u,-2u)$ and $u=\arccos(3^{-1/(16r)})$. Then $0<u<\pi/6$. On this interval $\cos(3u)\le\cos^9 u$. Indeed the derivative of $\log\cos(3u)-9\log\cos u$ is $-3\tan(3u)+9\tan u\le0$ by convexity of tangent, and the difference vanishes at zero. Therefore
$$
\begin{aligned}
\frac{S}{\nu^{2r}(1-2\delta)^{D-2r}}
&=3\cos^{2r}u-\cos^{2r}(3u)\\
&\ge 3\cdot 3^{-1/8}-3^{-9/8}=8\cdot3^{-9/8}>2.
\end{aligned}
$$
For each fixed algebra choose $\nu$ sufficiently close to one and $\delta$ sufficiently close to zero to obtain a strict violation. A change of at most $\eta$ in total variation for each middle count law changes each parity expectation by at most $2\eta$. Thus $\eta\ge(S-2)/8$ for the worst of the four. Taking the supremum over strict chains and passing to the indicated parameter limits proves the theorem. The bound is a lower bound without an optimality claim.

## 4. Interpretation and prior work

The same family of chains admits one common latent point for all interval hits. Their joint law on each chosen chain follows from intersections as in the record theorem. But incorporating the parity of an interval count rules out any common cumulative count on the full effect domain of a noncommutative matrix algebra. One can simulate each selected route separately. Nothing here prevents a contextual simulation, excludes a static mathematical description, or establishes that time passes. The conclusion concerns a particular notion of shared records.

The four-sign inequality and parity tests with unresolved particles have substantial precedents [4–6]. The mathematical claim examined here is the classification under (1), including the gap for arbitrary finite direct sums. It has not received independent peer review. See context.md for a second qubit witness based on two resolved coarse windows.

[4] J. F. Clauser, M. A. Horne, A. Shimony and R. A. Holt (1969). [Proposed experiment to test local hidden-variable theories](https://doi.org/10.1103/PhysRevLett.23.880).

[5] J.-D. Bancal et al. (2008). [Testing a Bell inequality in multi-pair scenarios](https://arxiv.org/abs/0810.0942).

[6] H. S. Poh et al. (2017). [Experimental many-pairs nonlocality](https://arxiv.org/abs/1704.00969).
