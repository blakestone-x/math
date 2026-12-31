# Intrinsic bosonic Gaussian Bures geometry: exact displacement distances and strict nonconvexity

## Abstract

The recent Gaussian Uhlmann theorem of Falco et al. shows that optimal pairwise purification fidelity can be attained with Gaussian unitaries. We prove that this does **not** make the Gaussian state manifold geodesically convex: every nontrivial triple of finite-mode bosonic Gaussian states satisfies a strict Bures-angle triangle inequality, and the intrinsic Gaussian length distance between any two distinct states is strictly larger than the ambient Bures angle. We also determine an exact intrinsic distance for arbitrary multimode Gaussian states with common covariance and different means. It is a hyperbolic Fisher distance depending only on the Mahalanobis displacement, with a globally optimal Gaussian curve. The construction uses one noiseless quadrature of a fixed completely positive Gaussian channel to embed a classical one-dimensional Gaussian statistical manifold exactly isometrically in Bures angle. The results are geometric statements about finite-mode quantum states, not hardware or control-cost assertions.

## 1. Statements and conventions

Consider $n\ge1$ bosonic modes with canonical quadrature column $R=(Q_1,P_1,\ldots,Q_n,P_n)^\top$, $[R_j,R_k]=i\Omega_{jk}$, where $\Omega$ is the standard block-diagonal real symplectic matrix. A Gaussian state has real mean $m=\langle R\rangle$ and real covariance $V_{jk}=\langle\{R_j-m_j,R_k-m_k\}\rangle/2$, with $V+i\Omega/2\succeq0$. The vacuum has covariance $I/2$. Write
$$F(\rho,\sigma)=\|\sqrt\rho\sqrt\sigma\|_1^2,\qquad D(\rho,\sigma)=\arccos\sqrt{F(\rho,\sigma)}.$$
The ambient Bures angle $D$ takes values in $[0,\pi/2]$. Define $D_{\rm G}$ to be the intrinsic length distance in the set of Gaussian states, where the length of a continuous rectifiable Gaussian curve is calculated from $D$ by the supremum of partition sums. It is equivalent to the usual local Bures Riemannian length wherever the latter coordinates are smooth; no ambient chordal/angle confusion is intended.

**Theorem 1 (strict nonconvexity).** For three pairwise distinct finite-mode bosonic Gaussian states $\rho,\tau,\sigma$,
$$D(\rho,\sigma)<D(\rho,\tau)+D(\tau,\sigma). \tag{1}$$
In particular every ambient minimizing geodesic between distinct Gaussian endpoints has no Gaussian interior point, and
$$D_{\rm G}(\rho,\sigma)>D(\rho,\sigma). \tag{2}$$

**Theorem 2 (exact common-covariance distance).** Suppose $\rho,\sigma$ have the same covariance $V$ and displacement difference $d=m_\sigma-m_\rho$. Put $a=\sqrt{d^\top V^{-1}d}$. Then
$$
D_{\rm G}(\rho,\sigma)=\sqrt2\operatorname{arsinh}\frac{a}{2\sqrt2},\qquad
D(\rho,\sigma)=\arccos e^{-a^2/8}. \tag{3}
$$
An optimal Gaussian curve for the first distance is constructed explicitly below. The result holds for mixed or pure states, multimode correlations, and covariance matrices with pure symplectic modes. For coherent states, $a=\sqrt2\,|d|$ in our quadrature conventions, so $D_{\rm G}=\sqrt2\operatorname{arsinh}(|d|/2)$.

The starting point for Theorem 1 is Falco, Albarelli, Giovannetti, Hahn, Hu, Koukoulekidis, Marvian and Lami, *A Gaussian Uhlmann theorem*, [arXiv:2612.47410v1](https://arxiv.org/abs/2612.47410v1), abstract and Eq. (2): for any prescribed bosonic Gaussian purifications of two states on a common finite-mode ancilla, the maximum square overlap over Gaussian ancillary unitaries equals the fidelity. In particular this holds when some modes are pure. We use that theorem as an antecedent; pairwise Gaussian Uhlmann attainability is not claimed new. The classical Fisher metric of normal distributions and the Gaussian channel complete-positivity criterion used in Theorem 2 are also antecedents. Ruan, *Purification complexity without purifications*, JHEP01(2021)092, [arXiv:2006.01088](https://arxiv.org/abs/2006.01088), examines Gaussian-restricted Bures metrics and geodesics, with a squeezed/thermal example (actual Eq. (3.7)--(3.12)); this is related geometry, not a claim of a first Gaussian Bures metric. The new distance formula concerns global multimode optimization allowing all Gaussian states along the curve, with equal endpoint covariances and arbitrary displacements.

## 2. No Gaussian point between two distinct Gaussian states at ambient equality

We first record an elementary pure-state fact. The position wavefunction of any finite-mode pure bosonic Gaussian is, up to a nonzero constant, $\exp(P(x))$ with $P$ a complex polynomial of degree at most two and strictly confining real quadratic part. Three distinct such rays are linearly independent. To see this, for each pair the exponent polynomials differ by a nonconstant polynomial (otherwise the rays coincide). There exist a real base point and real direction such that restriction to that affine line preserves each difference as a nonconstant polynomial: the vanishing of every nonconstant coefficient is a proper polynomial condition on the line parameters, and finitely many such proper algebraic sets do not cover the parameter space. A linear identity of the continuous wavefunctions almost everywhere would hold everywhere and restrict to an identity of entire functions $\sum_j c_j e^{a_j z^2+b_j z}=0$ with distinct pairs $(a_j,b_j)$, absorbing constant terms into $c_j$. Choose a complex ray $z=s e^{i\varphi}$ such that for every unequal pair of quadratic coefficients the real parts of their differences times $e^{2i\varphi}$ are nonzero, and when the quadratic coefficients coincide the real parts of the unequal linear coefficients times $e^{i\varphi}$ are nonzero. Only finitely many angles are excluded. Lexicographically order the terms by these real quadratic and real linear growth rates. Dividing by the fastest-growing exponential and sending $s\to\infty$ proves its coefficient zero; repeating proves all zero. This also shows the corresponding finite-family statement.

Fix Gaussian purifications of $\rho,\tau,\sigma$ on a common ancillary system with enough finite modes (for instance $n$ additional bosonic modes). Keep the purification of $\tau$ fixed. By Gaussian Uhlmann, separately transform the ancillary purifications of $\rho$ and $\sigma$ by Gaussian unitaries to realize maximum overlaps with $\tau$. Choose their global phases so these overlaps are positive real numbers whenever the fidelity is nonzero. Finite-mode Gaussian states always have positive pairwise fidelity: their Hilbert--Schmidt product trace is proportional to the integral of the product of their strictly positive Gaussian Wigner densities, and $\|\sqrt\rho\sqrt\sigma\|_1\ge\|\sqrt\rho\sqrt\sigma\|_2>0$.

Write the resulting unit vectors as $r,t,s$, with real Hilbert sphere angles $a_0=D(\rho,\tau)$ and $b_0=D(\tau,\sigma)$ between $r,t$ and $t,s$. If equality held in (1), then $a_0+b_0=D(\rho,\sigma)<\pi/2$. But
$$
D(\rho,\sigma)\le\arccos|\langle r,s\rangle|
\le\arccos\operatorname{Re}\langle r,s\rangle
\le a_0+b_0.
$$
The first inequality is Uhlmann's bound for any purification, the second elementary, and the last the real sphere triangle inequality. Therefore all inequalities are equalities. Explicitly decompose $r=\cos a_0\,t+\sin a_0\,u$ and $s=\cos b_0\,t+\sin b_0\,v$ with $u,v$ real-unit-orthogonal to $t$. Equality requires $\operatorname{Re}\langle u,v\rangle=-1$, so $v=-u$. Since the three states are pairwise distinct, $a_0,b_0>0$, and this gives a nontrivial linear dependence among the three Gaussian pure vectors, contradicting the previous lemma. Hence (1) holds.

## 3. Compact angle balls and the strict intrinsic gap

We show that for a fixed Gaussian reference $\rho$ the set of Gaussian states with $D(\rho,\sigma)\le r_0<\pi/2$ is compact in trace norm (and thus in Bures angle).

Apply the heterodyne measurement. In suitable real units its output is a classical Gaussian with mean $m$ and covariance $A=V+I/2$ (a fixed invertible convention rescaling has no effect here). Fidelity is nondecreasing under a quantum channel, so the Bhattacharyya coefficient of any such output $\sigma$ against the reference is at least $\cos r_0>0$. For two nondegenerate Gaussians of covariances $A_0,A$ and mean difference $\delta m$, that coefficient is
$$
\frac{\det(A_0)^{1/4}\det A^{1/4}}{\det((A_0+A)/2)^{1/2}}
\exp\left(-\frac18\delta m^\top((A_0+A)/2)^{-1}\delta m\right).
$$
The determinant prefactor is a product over eigenvalues $\lambda_j$ of $A_0^{-1/2}AA_0^{-1/2}$ of factors $(2\sqrt{\lambda_j}/(1+\lambda_j))^{1/2}\le1$. Since the full coefficient is bounded below by $\cos r_0$, each factor is bounded below by the same positive number. Thus the eigenvalues of $A$ are uniformly bounded above and below relative to $A_0$, and the exponential factor forces a uniform bound on the mean difference. Consequently the covariance and mean parameters remain in a bounded closed physical set after taking their closure.

Here are details of trace-norm compactness in these parameters. A physical covariance satisfies $V\succ0$: the uncertainty inequality for a unit vector $v$ and conjugate unit vector $-\Omega v$ gives $v^\top Vv\,(-\Omega v)^\top V(-\Omega v)\ge1/4$, so a uniform upper bound on $V$ implies a uniform positive lower bound. On parameter-convergent subsequences the Gaussian characteristic functions converge pointwise and are dominated in square by a common integrable Gaussian. The Weyl Plancherel identity gives Hilbert--Schmidt convergence. The means and covariances also give a uniform bound on mean total photon number, which is finite-dimensional in the parameters. Truncate to total photon number at most $N$ by the finite-rank projection $P_N$. Markov's bound gives $\operatorname{Tr}[(1-P_N)\sigma]\le C/(N+1)$; the trace distance between $\sigma$ and $P_N\sigma P_N$ is at most $2\sqrt{C/(N+1)}$ by factoring through $\sqrt{\sigma}$ and applying the Hilbert--Schmidt Cauchy--Schwarz inequality to $(1-P_N)\sigma+P_N\sigma(1-P_N)$. On the fixed finite-rank range trace-norm convergence follows from Hilbert--Schmidt convergence. Sending $N$ to infinity proves trace-norm convergence to the Gaussian limit. Fidelity, hence angle, is continuous in trace norm. This proves compactness of the angle ball.

Suppose $D_{\rm G}=D(\rho,\sigma)=d_0>0$ for distinct Gaussian endpoints. Take continuous rectifiable Gaussian curves with lengths tending to $d_0$. On each curve select a point at half its total length, so its distances to both endpoints are at most half that length. These points lie in a fixed Gaussian angle ball of radius less than $\pi/2$. By compactness a subsequence converges to a Gaussian state $\tau$, with both endpoint distances at most $d_0/2$. The ambient triangle inequality forces both to equal $d_0/2$, contradicting (1). Hence (2). Finite Gaussian curves between endpoints exist: use any common finite Gaussian purifications and a smooth finite-mode Gaussian unitary path connecting the pure Gaussian purifications (the symplectic group and displacements are connected, and the finite parameters give finite pure-state length), then trace out the ancilla. Equivalently Williamson decomposition and finite thermal two-mode-squeezed purifications give such paths constructively.

## 4. Exact lower bound for common covariance

Assume $d\ne0$ and take the homodyne quadrature $l^\top R$ with $l=V^{-1}d$. Its endpoint distributions are one-dimensional normals with exactly the same variance $t_0=l^\top Vl>0$ and mean difference $\Delta=l^\top d$. Under any continuous Gaussian curve the measured laws remain one-dimensional normals. Monotonicity of fidelity implies their Bures-angle path length (the angle of probability square roots) is no greater than the original Gaussian-state path length.

The classical one-dimensional normal family with mean $\mu$ and variance $t>0$ has local square-root sphere metric one quarter of the standard Fisher metric,
$$ds^2=\frac{d\mu^2}{4t}+\frac{dt^2}{8t^2}. \tag{4}$$
This follows by differentiating the positive square root of the normal density in $L^2$. With $y=\sqrt{2t}$ it is the hyperbolic upper-half-plane metric $(d\mu^2+dy^2)/(2y^2)$. Its intrinsic distance between equal-height endpoints is
$$d_{\rm cl}=\sqrt2\operatorname{arsinh}\frac{|\Delta|}{2\sqrt{2t_0}}.$$
The metric and hyperbolic distance are classical antecedents. This is a lower bound even for arbitrary continuous rectifiable normal-law curves: on compact subsets of the parameter half-plane the local angle metric and Riemannian metric have uniform first-order equivalence, and subdivision of the path yields its Riemannian length lower bound; any continuous normal-law path has compact parameter image because the normal family is parameter-embedded in square-root distance. The latter also follows directly from the Gaussian Bhattacharyya coefficient and parameter bounds as in Section 3. Thus no differentiability restriction is needed on candidate Gaussian curves. Since $\Delta^2/t_0=d^\top V^{-1}d$, this proves the lower bound of (3).

## 5. A fixed completely positive Gaussian channel attains the optimum

We construct a Gaussian lift of the classical hyperbolic plane that is exactly isometric for all pairwise Bures angles. Take a symplectic coordinate system whose first quadrature is $q=l^\top R$ and conjugate row is
$$k=\frac{\Omega^{-1}d}{l^\top d},\qquad p=k^\top R.$$
It satisfies $l^\top\Omega k=1$ and $k^\top d=0$ (inverse symplectic form is skew). Complete the symplectic pair by a symplectic basis of its complement. Every other row $r^\top$ satisfies $r^\top\Omega k=0$, hence $r^\top d=0$. Moreover $Vl=d$, so all q-to-other covariance entries vanish, including that of $p$. The transformed common covariance and difference of means therefore have the form
$$
V_0=\begin{pmatrix}t_0&0\\0&W\end{pmatrix},\qquad
\Delta m=(\Delta,0,\ldots,0)^\top.
$$
We may subtract all common mean offsets by a fixed Gaussian displacement. These changes are unitary and preserve all distances.

In the coordinates $(q,p,R_{\rm rest})$ write $e_p$ for the first coordinate vector in the block of size $2n-1$ after $q$, and $\Omega_r=0\oplus\Omega_{n-1}$ for the symplectic block there. From $V_0+i\Omega/2\succeq0$, the Schur complement of its upper-left entry yields
$$W-\frac{e_p e_p^\top}{4t_0}+\frac i2\Omega_r\succeq0.\tag{5}$$
Let $X:\mathbb R^2\to\mathbb R^{2n}$ be the inclusion into the $q,p$ coordinates, and let the Gaussian noise matrix be
$$
Y=0\oplus\left(W-\frac{e_p e_p^\top}{4t_0}\right).
$$
The standard Gaussian channel criterion in our convention is $Y+\tfrac i2(\Omega-X\Omega_1 X^\top)\succeq0$, with real $X,Y$ and symmetric $Y$. Equation (5) is exactly this criterion, because the symplectic difference has no $q,p$ block and is $\Omega_{n-1}$ on the remaining modes. Thus this is a valid fixed Gaussian completely positive trace-preserving channel, even if the inequality is singular. This criterion is standard, e.g. Heinosaari, Holevo and Wolf, *The semigroup structure of Gaussian channels*, Quantum Inf. Comput. 10 (2010), 619--635, [arXiv:0909.0408](https://arxiv.org/abs/0909.0408), §2, with the convention for vacuum rescaled if necessary.

For $(\mu,t)\in\mathbb R\times(0,\infty)$, feed the channel the one-mode pure Gaussian with real positive position wavefunction
$$\psi_{\mu,t}(q)=(2\pi t)^{-1/4}\exp[-(q-\mu)^2/(4t)].$$
Its covariance is $\operatorname{diag}(t,1/(4t))$ and mean $(\mu,0)$. The output covariance and mean are
$$
V(t)=t\oplus\left(W+\left(\frac1{4t}-\frac1{4t_0}\right)e_p e_p^\top\right),\qquad
m(t,\mu)=(\mu,0,\ldots,0)^\top. \tag{6}
$$
At $t=t_0$ and the two appropriate means this gives exactly the two specified Gaussian endpoints. The output $q$ homodyne distribution is precisely $N(\mu,t)$ for every input, because the output q coordinate is copied without added variance or displacement.

For any two points of this family the root fidelity of the pure inputs is their positive overlap, exactly the classical Bhattacharyya coefficient of the two $q$ normals. Fidelity monotonicity under the fixed Gaussian channel gives at least this value for the output pair; homodyne measurement of $q$ gives at most the same value. Therefore equality holds for all pairs of output points. The map (6) is an isometric embedding of the classical normal family with its square-root angle metric into bosonic Gaussian states. It follows that the hyperbolic geodesic of (4) maps to a Gaussian curve of exactly its intrinsic length, attaining the lower bound from Section 4. It is explicit: in coordinates $(\mu,y=\sqrt{2t})$, take the upper-half-plane semicircle centered at the midpoint of the endpoint means on the real axis, passing through the two equal-height endpoints. Its maximum variance is $t_0+\Delta^2/8$; substituting along the circle in (6) gives the full covariance evolution. Transform back by the fixed original symplectic transformation and displacement.

Finally the common-variance classical Bhattacharyya coefficient is $e^{-\Delta^2/(8t_0)}$. Equality of endpoint fidelities just established gives the ambient formula in (3). The case $d=0$ is trivial with both distances zero. This completes the exact result without optimizing over only a unitary orbit or fixing the covariance along the path.

## 6. Scope

The strict triangle result is a downstream geometric consequence of the new Gaussian Uhlmann theorem and elementary Gaussian pure-state rigidity. It concerns the Bures **angle** and its length, not failure of pairwise Gaussian purification attainability. The exact common-covariance distance additionally uses an explicit fixed Gaussian-channel realization and a homodyne lower bound; its minimization is global over all Gaussian curves, including mixed and correlated intermediate states. No general closed form for different arbitrary covariances, fermionic analogue, infinite-mode limit, energetic control cost, or hardware claim is made.
