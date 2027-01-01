# General tensor equilibrium fluctuating Fourier law for periodic stochastic energy exchange

## All lattice dimensions, heterogeneous Gamma equilibrium and degenerate reversible collision kernels

Blake Stone — January 1, 2027

### Abstract

We prove an equilibrium functional fluctuation theorem for reversible stochastic energy exchange on any connected periodic graph with finitely many site types in arbitrary lattice dimension. Sites have their own Gamma equilibrium shapes and bonds have arbitrary reversible angular redistribution kernels with bounded rates and positive conditional form gaps. The total-energy rate power may vary by bond type. No pointwise lower bound on the redistribution density, uniform large-system gap, or gradient condition is assumed. The energy fluctuation process and integrated vector-current distribution converge jointly to the conserved Ornstein–Uhlenbeck field and its coupled Gaussian current with the full positive definite conductivity tensor. We prove tensor positivity by explicit winding-polynomial certificates and give a fixed-shell comparison applicable to arbitrary mixtures, without a global gap estimate. The previous mixed-Gamma dual polynomial approximation theorem supplies the exact local divergence witnesses for each direction. Together these yield a general constructive fluctuating Fourier law for anisotropic periodic networks, including mechanically motivated stochastic collision kernels. No deterministic mechanical limit or nonlinear nonequilibrium fluctuation law is asserted.

## 1. Model, normalization and theorem

Fix \(d\ge1\), a finite nonempty type set \(T\), and a connected undirected translation-periodic graph on \(\mathbb Z^d\times T\), with a finite list \(\mathcal E\) of bond orbits. List each orbit once with chosen oriented representative \(e:u_e\to v_e\), endpoints distinct. Denote the cell and type by \(c(u)\in\mathbb Z^d,t(u)\in T\), and put \(\ell_e=c(v_e)-c(u_e)\). At temperature \(\theta>0\) the equilibrium product law and cell statistics are
\[
 \mu_\theta=\bigotimes_{z,t}\Gamma(k_t,\theta),\qquad k_t>0,\qquad
 \kappa_0=\sum_{t\in T}k_t,\quad
 E_z=\sum_{t\in T}x_{z,t},\quad
 \bar E_\theta=\theta\kappa_0,\quad \chi_\theta=\theta^2\kappa_0 .
\tag{1}
\]
Here Gamma's second parameter is scale. For a pair let \(S_e=x_{u_e}+x_{v_e}\) and \(r=x_{v_e}/S_e\). A jump changes the right proportion to \(r'\), preserving the total and exterior, at rate
\[
 Q_e(x,dr')=S_e^{\alpha_e}q_e(r,dr'),\qquad
               0\le\alpha_e< k_{t(u_e)}+k_{t(v_e)} .
\tag{2}
\]
The finite measurable kernel \(q_e\) is reversible for
\(\pi_e=\operatorname{Beta}(k_{t(v_e)},k_{t(u_e)})\), and satisfies
\[
 \sup_r q_e(r,[0,1])\le M_e<\infty,\qquad
 \langle f,A_e f\rangle_{\pi_e}\ge\lambda_e\|f\|_{\pi_e}^2
       \quad(\pi_e f=0),\qquad
 A_e f(r)=\int q_e(r,dr')[f(r)-f(r')],\quad\lambda_e>0.
\tag{3}
\]
An essential row bound suffices: exceptional rows can be changed to zero; reversibility implies no incoming mass from ordinary rows to the null exceptional set. Angular kernels may include atoms or forbidden transfers. These are exactly the assumptions of the earlier general mixed-Gamma conductivity theorem [1, Eqs. (3)–(4)].

Take a torus of \(N^d\) cells with all types and periods \(N\) in every direction. For all sufficiently large \(N\) every fixed finite representative support embeds in it. Write \(L_N\) for the sum of its bond generators and accelerate time by \(N^2\). On a finite total-energy shell \(S\) its total exit rate is at most \(N^d\sum_e M_e\max(1,S^{\alpha_e})\), hence paths are nonexplosive. The product law (1) on the torus is reversible by (2)–(3) and the conditional Gamma/Beta law.

For a local function \(f\), let \(D_e f=f(x')-f(x)\) on the representative jump, and \(\mathscr D_e f=\sum_zD_e\tau_z f\), where \(\tau_z x_{0,t}=x_{z,t}\). Only finitely many terms contribute. The jump Hilbert norm is \(\|v\|_\theta^2=\sum_e\mathbb E_{\mu_\theta}\int Q_e v_e^2\); denote the closed span of admissible local gradients by \(\mathcal G_\theta\). Set
\[
 d_e=x_{u_e}-x'_{u_e}=-D_ex_{u_e},\quad
 J_e^{(i)}=\ell_{e,i}d_e,\quad
 b^{(i)}=\operatorname{Proj}_{\mathcal G_\theta^\perp}J^{(i)},\quad
 \mathsf K_{\theta,ij}=\tfrac12\langle b^{(i)},b^{(j)}\rangle_\theta,\quad
 \mathsf D_\theta=\mathsf K_\theta/\chi_\theta .
\tag{4}
\]
Thus \(\xi^{\mathsf T}\mathsf K_\theta\xi=\frac12\inf_f\|\sum_i\xi_iJ^{(i)}+\mathscr D f\|_\theta^2\), with bounded local functions or local polynomials giving the same value by [1, Theorem 1]. The temperature-gradient conductivity normalization is \(\mathsf K_\theta/\theta^2\), and its energy diffusivity is (4) since cell heat capacity is \(\kappa_0\). The theorem uses the exact variational definition (4) and does not require a separate nonlinear constitutive-law result.

For a scalar smooth periodic \(\varphi\) and a vector smooth periodic \(w\), define respectively the energy field and integrated current distribution
\[
 \begin{aligned}
 Y_t^N(\varphi)&=N^{-d/2}\sum_z\varphi(z/N)(E_z(t)-\bar E_\theta),\\
 C_t^N(w)&=N^{-d/2-1}\sum_{z,e}w(z/N)\cdot\ell_e\,U_{z,e}(t),
 \end{aligned}\tag{5}
\]
where \(U_{z,e}(t)\) is the accumulated signed scalar transfer \(d_e\) of bond \(z+e\) by accelerated time \(t\). This samples the test at the bond's anchor \(z\) and weights by its cell displacement.

**Theorem 1.** Under (1)–(3), \(\mathsf K_\theta,\mathsf D_\theta\) are symmetric positive definite. At canonical equilibrium, for every finite time horizon, \(s>d/2+1,\ r>d/2\),
\[
 (Y^N,C^N)\Longrightarrow(Y,C)
 \quad\text{in }D(H^{-s}(\mathbb T^d)\times H^{-r}(\mathbb T^d;\mathbb R^d))
\tag{6}
\]
with the \(J_1\) topology, and the limit has continuous paths. The initial field is white noise of variance \(\chi_\theta\), including its Gaussian constant mode. Introduce a vector cylindrical Brownian random measure \(\mathcal W_t(w)\), independent of the initial field, with covariance \((t\wedge u)\int w\cdot v\). Then the jointly Gaussian field and current are
\[
 \begin{aligned}
 C_t(w)&=\chi_\theta^{-1}\int_0^t
       Y_a\left(\sum_{ij}\mathsf K_{\theta,ij}\partial_j w_i\right)da
                    +\mathcal W_t(\sqrt{2\mathsf K_\theta}\,w),\\
 Y_t(\varphi)-Y_0(\varphi)&=C_t(\nabla\varphi),\\
 \mathbb E[Y_t(\varphi)Y_u(\psi)]&=\chi_\theta\int_{\mathbb T^d}
                 \varphi\,e^{|t-u|\nabla\cdot\mathsf D_\theta\nabla}\psi .
 \end{aligned}\tag{7}
\]
Equivalently \(dY=\nabla\cdot(\mathsf D_\theta\nabla)Y\,dt-\nabla\cdot\sqrt{2\mathsf K_\theta}\,d\mathcal W\), with an immaterial white-noise sign. The spatially constant vector of winding currents is Brownian with covariance matrix \(2t\mathsf K_\theta\), independent of the entire energy field. More generally current tests satisfying \(\sum_{ij}\mathsf K_{\theta,ij}\partial_j w_i=0\) give Brownian noises independent of the energy field. Finite-volume fixed-time energy/current covariance products converge to those of (7).

For a common exponent \(\alpha_e=\alpha\), the same conclusions hold at deterministic-energy microcanonical equilibrium on the torus conditioned on total \(N^d\bar E_\theta\), except that the energy field's constant mode is zero and its two-time covariance subtracts \(\chi_\theta\int\varphi\int\psi\). For unequal exponents the assertion is canonical only. With common exponent, \(\mathsf K_\theta=\theta^{2+\alpha}\mathsf K_1\). In general (4) is the physical-temperature definition, equivalently \(\theta^2\) times the unit-temperature tensor computed with kernels \(\theta^{\alpha_e}q_e\).

The finite periodic cell graph need not consist only of nearest-neighbor coordinate bonds. The proof of positivity, fixed-shell comparison and tensor BG/drift identification is given below. We neither claim a first general nongradient OU framework nor assume a system-size gap bound.

## 2. Explicit winding certificates and tensor positivity

Work first at unit temperature. The exact input from [1, Theorem 1, Eqs. (6)–(14)] is as follows. For local polynomial tuples \(h_e,\zeta_j\) satisfying
\[
 R_eh_e=0,\qquad
 \sum_e h_e=\sum_{j=1}^d(\zeta_j-\tau_{\mathbf e_j}\zeta_j),
\tag{8}
\]
where \(R_e\) conditions on the pair total and exterior and \(\mathbf e_j\) is the coordinate unit vector, there are orthogonal dual flows
\[
 B_e(h)=-S_e^{-\alpha_e}D_e(A_e^{-1}h_e)\in\mathcal G^\perp_e,\qquad
 \|B_e(h)\|^2=2\mathbb E S_e^{-\alpha_e}h_e A_e^{-1}h_e .
\tag{9}
\]
The notation \(\mathcal G^\perp_e\) here means the \(e\)-component of the summed field \(B(h)\in\mathcal G^\perp\), not a separate orthogonality requirement for each bond. The inverse acts on centered angular functions. These fields obey
\[
 \int Q_e B_e(h)=h_e,\qquad \langle B_e(h),D_e F\rangle=-2\mathbb E h_e F.
\tag{10}
\]
This follows from the conditional Poisson equation and reversible polarization. Norm finiteness holds by \(\alpha_e<k_u+k_v\). The projected minimizing field of every polynomial drive is the strong limit of such polynomial-divergence fields, and also of \(J+\mathscr D f\) for local polynomial \(f\). We rely on the full proved prior graph approximation theorem [1] for this density property.

Let \(a_e\) be a signed deterministic flow on the finite edge-orbit list satisfying type balance
\[
       \sum_{e:t(u_e)=t}a_e-\sum_{e:t(v_e)=t}a_e=0\quad(t\in T).
\tag{11}
\]
Take \(h_e=a_e(x_{u_e}/k_{t(u_e)}-x_{v_e}/k_{t(v_e)})\). Pair centering holds because the conditional means of the two normalized energies are both \(S_e/(k_u+k_v)\). In \(\sum_e h_e\) the total coefficient over spatial sites of each type is zero by (11); every such finite-support linear polynomial is a divergence (8), by subtracting the corresponding \(x_{0,t}\) to each term and then telescoping along coordinate paths from zero to its cell offset. Hence (9) produces a legitimate orthogonal field. At unit scale \(\mathbb E h_e x_{u_e}=a_e\), since \(\operatorname{Var}(x_{u_e})=k_u\) and the site variables are independent. Formula (10) gives
\[
                    \tfrac12\langle J^{(i)},B(h)\rangle
                                      =\sum_e a_e\ell_{e,i} . \tag{12}
\]
Fix a type \(t_0\); since the infinite periodic graph is connected, for each \(j\) there is a finite graph path from \((0,t_0)\) to \((\mathbf e_j,t_0)\). Its signed edge-orbit traversal counts \(a^{(j)}\) obey type balance and have summed displacement \(\sum_e a_e^{(j)}\ell_e=\mathbf e_j\). The corresponding certificate \(B_j=B(h^{(j)})\) satisfies \(\langle J^{(i)},B_j\rangle=2\delta_{ij}\). Cauchy–Schwarz on the projected drive in any direction \(\xi\), choosing \(j\) with \(|\xi_j|\ge|\xi|/\sqrt d\), proves
\[
 \xi^{\mathsf T}\mathsf K_1\xi\ge
                       \frac{2|\xi|^2}{d\,\max_j\|B_j\|^2}>0. \tag{13}
\]
The denominator is nonzero and finite. Moreover it has the explicit bound
\[
 \|B_j\|^2\le
 \sum_e\frac{2(a_e^{(j)})^2}{\lambda_e k_u k_v(k_u+k_v+1)}
               \frac{\Gamma(k_u+k_v+2-\alpha_e)}{\Gamma(k_u+k_v)}.
\tag{14}
\]
Indeed the centered normalized-energy difference has conditional variance \(S^2/[k_u k_v(k_u+k_v+1)]\) by the Beta variance formula, and the remaining factor is its Gamma moment; apply (9) and \(\|A_e^{-1}\|\le1/\lambda_e\). This proves positivity with an explicit tensor lower eigenvalue bound from reproducible finite paths and pair constants, independently of global gap estimates.

### Exact finite-cell resistor reduction for linear angular drift

There is an instructive subclass in which the full variational tensor requires only a finite graph calculation, rather than the infinite local hierarchy.

**Corollary 2.** Suppose all \(\alpha_e=0\) and the centered linear angular observable is an eigenfunction,
\[
 A_e(r-\bar r_e)=\eta_e(r-\bar r_e),\quad
 \bar r_e=k_{t(v_e)}/(k_{t(u_e)}+k_{t(v_e)}),\qquad \eta_e>0.
\]
This holds in particular for independent Beta resampling of rate \(\eta_e\). At every temperature the exact tensor is
\[
 \xi^{\mathsf T}\mathsf K_\theta\xi
   =\theta^2\min_{a\in\mathbb R^T}
       \sum_e g_e(\xi\cdot\ell_e+a_{t(v_e)}-a_{t(u_e)})^2,\qquad
        g_e=\eta_e\frac{k_{t(u_e)}k_{t(v_e)}}{k_{t(u_e)}+k_{t(v_e)}} .
\tag{14a}
\]
This is exactly the usual periodic resistor cell energy with these microscopic conductances, not a first claim about classical resistor homogenization. The conclusion identifies the full stochastic variational coefficient and hence the fluctuation tensor for this linear-angular-drift subclass.

*Proof.* It suffices to take unit temperature. A linear local trial \(f=\sum_t a_t x_{0,t}\) has \(\mathscr D_e f=(a_{t(v_e)}-a_{t(u_e)})d_e\). Denote \(s_e=\xi\cdot\ell_e+a_{t(v_e)}-a_{t(u_e)}\). The candidate corrected drive \(v_e=s_e d_e\) has outgoing integral
\[
 h_e=s_e\eta_e S_e(\bar r_e-r)
     =s_e g_e(x_{u_e}/k_u-x_{v_e}/k_v).
\]
Reversible polarization and the linear eigenfunction yield
\(\mathbb E\int Q_e d_e^2=2\eta_e\mathbb E[S_e^2\operatorname{Var}_{\pi_e}(r)]=2g_e\),
using \(\mathbb E S_e^2=(k_u+k_v)(k_u+k_v+1)\). Hence the proposed trial norm squared divided by two is precisely the quadratic objective in (14a). This finite convex quadratic attains its minimum: it is the squared distance to the finite-dimensional linear image of the type potentials, in the weighted Euclidean edge norm. The normal equations at a minimizer are exactly the balance condition (11) for edge coefficients \(s_e g_e\). The corresponding centered outgoing polynomials \(h_e\) therefore satisfy the divergence condition (8) by the linear telescoping argument. The corrected drive \(v_e=s_e D_e x_{v_e}\) is the unique pair-gradient inverse of its own outgoing divergence, by the conditional gap and (9)–(10). So \(v=B(h)\in\mathcal G^\perp\). As \(v=J^\xi+\mathscr D f\), it is the orthogonal projection of \(J^\xi\), and no nonlinear local trial can improve its norm. This proves (14a); the temperature factor is \(\theta^2\) since the rate exponent is zero. \(\square\)

For example take two types \(A,B\) of shapes \(1,2\) on \(\mathbb Z^2\), with edges \(A_z\to B_z\), \(B_z\to A_{z+\mathbf e_1}\), \(B_z\to A_{z+\mathbf e_2}\) of constant independent resampling rates \(3,6,9\). The three conductances are \(2,4,6\). With \(a=a_A-a_B\), (14a) minimizes \(2a^2+4(\xi_1+a)^2+6(\xi_2+a)^2\), giving
\[
 \mathsf K_1=\begin{pmatrix}8/3&-2\\-2&3\end{pmatrix},\qquad
             \mathsf D_1=\mathsf K_1/3 .
\]
Both diagonal and off-diagonal parts are fixed by this exact finite-cell computation. The determinant of \(\mathsf K_1\) is \(4\), illustrating strict positivity and anisotropic tensor diffusion even when every individual bond mechanism is scalar.

## 3. Fixed-shell equilibration for heterogeneous blocks

For any fixed finite connected vertex set \(B\) of \(m\ge2\) sites, use its internal edges and let \(\mu_{B,S}\) be the conditional mixed-Gamma Dirichlet shell of total \(S>0\). We prove
\[
 \operatorname{Var}_{B,S}(F)\le C_B\max(1,S^{-\alpha_+})\,\mathcal D_{B,S}(F),
                        \quad \alpha_+=\max_e\alpha_e.
\tag{15}
\]
The constants may depend on the block; we assert no lower gap scaling in \(m\). Conditionally on the pair total \(s_e\) and exterior, (3) bounds the original reversible form below by \(\lambda_e\) times independent Beta resampling at rate \(s_e^{\alpha_e}\). On rescaling the shell to unit total, each factor \(S^{\alpha_e}\ge\min(1,S^{\alpha_+})\). Thus it suffices to prove positive gap for the unit-shell weighted independent-resampling process on a fixed connected finite graph.

Choose a spanning tree with designated root and uniformize the resampling generator at twice the number of internal edges. All pair sums on the unit simplex are at most one, so the holding probability is at least \(1/2\). We prove that a fixed iterate of this kernel dominates a common measure of positive mass. Pick \(\varepsilon>0\) small with \(10m^2\varepsilon<1/m\). Initially one vertex has energy at least \(1/m\). Starting at this chosen carrier, take a spanning-tree walk visiting every vertex and ending at the designated root, of length at most \(3(m-1)\) (a full tree traversal followed by a path to the root suffices). At each step to the next carrier prescribe leaving absolute energy in \([\varepsilon,2\varepsilon]\) at the departing vertex and transferring the remaining pair energy to the next. The carrier always has energy at least \(1/m-6(m-1)\varepsilon>1/(2m)\), since each step loses at most \(2\varepsilon\) and adds the next vertex's old energy. Thus the rate on each chosen edge is bounded below, and the prescribed departure proportion lies in a compact subset of \((0,1)\) with interval length at least \(\varepsilon\), since the pair total lies in \([1/(2m),1]\). All the finitely many relevant Beta densities have a positive infimum there. Every prescribed step therefore has a success probability bounded below independently of the initial shell point. At the end the nonroot sites have energy in \([\varepsilon,2\varepsilon]\), since their last departures left these values, and the root carries the rest. Holding steps pad to the same total number of steps for all possible starting carriers. The gathering success probability is uniform, including on the shell boundary.

Now fix a common target box of nonroot coordinates \(u_i\) with \(|u_i-1/m|\le1/(10m^2)\), and let the root target be the remaining volume. All target coordinates are between \(9/(10m)\) and \(11/(10m)\). Process the rooted tree top-down, one edge into each nonroot site, in a fixed order with parents processed before children. At the edge into child \(v\), assign its new energy
\[
 y_v=\sum_{i\in\operatorname{subtree}(v)}u_i
     -\sum_{i\in\operatorname{subtree}(v)\setminus\{v\}}x_i^{\rm gathered}.
\]
The descendants have not yet been processed and retain their small gathered energies. This makes the entire child's subtree have the prescribed target total. The parent's post-split energy equals its own positive target plus the target deficits of its as-yet-unassigned child subtrees, which are positive because their gathered energies were tiny. Thus both post-split energies are bounded below uniformly over the target box and gathered states, as are the selected pair rates and the Beta densities for the relevant splits. The transformation from the nonroot target coordinates to the \(m-1\) chosen absolute child energies is the affine triangular subtree-sum map with determinant one (the earlier gathered descendant values are fixed constants). Consequently the \(m-1\) successive assignments produce a joint density bounded below on the same target box in simplex coordinates, independently of the gathered state. All final coordinates have their prescribed values. Combining the two phases proves that a fixed kernel power \(P^q\) dominates a positive multiple of a common probability measure on that box. No pointwise density lower bound on the original collision kernel has been used.

Integrating the squared test difference against the common measure and the invariant shell measure gives the Dirichlet form of \(P^q\) at least a fixed positive multiple of the variance, since \(\int(f(x)-c)^2d\mu(x)\ge\operatorname{Var}_\mu f\) for every constant \(c\). Reversibility and the scalar inequality \(1-t^q\le q(1-t)\) on \([-1,1]\) bound that form above by \(q\) times the form of \(P\). This proves the positive gap for the uniformized independent-resampling process and hence (15) by the comparisons above. Truncation extends the estimate to all shell \(L^2\) tests in the form domain.

For replacement below choose enclosing blocks rather than assuming that induced cubes of an arbitrary periodic graph are connected. Fix finite paths joining \((0,t_0)\) to every type in cell zero and to \((\mathbf e_j,t_0)\) for all \(j\). Translate the type paths throughout \([-L,L]^d\), and the directional paths between adjacent cube cells, and take the union of their vertices as \(B_L\). This is connected, contains all cube sites, and lies in a fixed enlargement of that cube (independent of \(L\)). Its type counts \(m_{L,t}\) and total Gamma shape \(a_L\) satisfy
\[
 m_{L,t}=(2L+1)^d+O(L^{d-1}),\quad
 a_L=\sum_t k_t m_{L,t}=\kappa_0(2L+1)^d+O(L^{d-1}).
\tag{16}
\]
Every fixed local support fits for sufficiently large \(L\), and each bond belongs to at most \(O(L^d)\) translated blocks.

## 4. Equilibrium Boltzmann–Gibbs principle in all dimensions

At unit temperature write \(\chi=\kappa_0\). For a local polynomial \(\zeta\), put \(m=\mathbb E\zeta\) and \(c(\zeta)=\sum_{j\in\mathbb Z^d}\operatorname{Cov}(\zeta,E_j)\), a finite sum. For deterministic arrays \(v^N_z\) uniformly bounded with coordinate-neighbor differences \(O(N^{-1})\), we prove the following replacement in time-integrated expected maximal square on every finite diffusive-time horizon:
\[
 N^{-d/2}\sum_z v_z^N(\tau_z\zeta-m)
       \ \longmapsto\ \frac{c(\zeta)}{\chi}N^{-d/2}
                                     \sum_z v_z^N(E_z-\chi).
\tag{17}
\]
Use the unaccelerated reversible torus form \(\mathcal D_N(F)=\frac12\sum_{z,e}\mathbb E\int Q_{z,e}(D_{z,e}F)^2\) and the square negative norm \(\|V\|_{-1,N}^2=\sup_F(2\mathbb E VF-\mathcal D_N(F))\). The stationary reversible additive-functional maximal estimate at speed \(N^2\) is
\[
 \mathbb E\sup_{t\le t_*}\left|\int_0^t V(\eta(a))\,da\right|^2
                        \le C t_*N^{-2}\|V\|_{-1,N}^2. \tag{18}
\]
This is the standard forward/backward martingale/resolvent estimate, including possible nontrivial invariant kernel, as in [5, Eq. (13)]. If \(V=\sum_{z,e}\int Q_{z,e}u_{z,e}\) is an outgoing antisymmetric divergence,
\[
                  \|V\|_{-1,N}^2\le
                    \tfrac12\sum_{z,e}\mathbb E\int Q_{z,e}u_{z,e}^2
\tag{19}
\]
by reversible integration by parts and Cauchy–Schwarz. We use (19) only when \(V\in L^2\), guaranteed by polynomial-growth jump integrals or the exact polynomial outgoing dual divergences. Orthogonality to the invariant kernel follows from the same integration by parts.

Let \(B_z=z+B_L,\ S_z=\sum_{i\in B_z}x_i\), and \(r_z=\tau_z\zeta-\mathbb E[\tau_z\zeta\mid S_z]\). It has zero conditional mean at fixed shell total and exterior. By (15) and conditional Cauchy–Schwarz,
\[
 |\mathbb E r_zF|\le
  (C_{B_L}\mathbb E[r_z^2\max(1,S_z^{-\alpha_+})])^{1/2}
                                  \mathcal D_{N,B_z}(F)^{1/2}.
\tag{20}
\]
For \(L\) sufficiently large \(a_L>\alpha_+\); the weighted expectation is finite since \(S_z\sim\Gamma(a_L,1)\) and the polynomial is bounded by a polynomial in the block total. Sum (20) by Cauchy–Schwarz, use \(\sum_z(v_z^N)^2=O(N^d)\) and that at most \(O(L^d)\) blocks contain each bond. The square negative norm of \(N^{-d/2}\sum_z v_z^N r_z\) is bounded by a finite constant depending on fixed \(L,\zeta\), independent of \(N\). Its additive time integral vanishes in expected maximal square by (18).

For a monomial \(M=\prod x_i^{m_i}\) of degree \(m_0\) supported in the block, the exact conditional Gamma moments and independent covariance recurrence give
\[
 \mathbb E[M\mid S_z]=(\mathbb E M)\frac{S_z^{m_0}}{(a_L)_{m_0}},
                       \qquad c(M)=m_0\,\mathbb E M. \tag{21}
\]
Expand around \(S_z=a_L\). The factor \(a_L^{m_0}/(a_L)_{m_0}=1+O_{m_0}(a_L^{-1})\); the \(2q\)-th moment of \((S_z-a_L)/a_L\) is \(O_q(a_L^{-q})\), by the Gamma centered moments or expanding the independent centered sum with no singleton indices. Summing finitely many monomials gives the mean-zero residual estimate
\[
 \left\|\mathbb E[\tau_z\zeta\mid S_z]-m
           -\frac{c(\zeta)}{a_L}(S_z-a_L)\right\|_2^2
                                     \le C_\zeta a_L^{-2}. \tag{22}
\]
At stationary times, residuals on disjoint blocks are independent, and each block overlaps only \(O(L^d)\) others. The variance of their weighted normalized sum is \(O_\zeta(L^d a_L^{-2})=O_\zeta(L^{-d})\), by covariance Cauchy–Schwarz; the same bound times \(t_*^2\) controls its time-integrated maximal square by stationarity.

Finally the weighted linear block sum in (22), at site \((y,t)\), has coefficient \(c(\zeta)m_{L,t}/a_L\) times the average of \(v_{y-\ell}^N\) over the block cells \((\ell,t)\in B_L\). For fixed \(L\), this average differs uniformly from \(v_y^N\) by \(O_L(N^{-1})\). Independent centered site energies give a vanishing integrated variance for this difference. Then \(m_{L,t}/a_L\to1/\chi\) for every type by (16); the normalized sum's remaining linear coefficient difference has variance tending to zero as \(L\to\infty\), again by the product law. Taking \(N\to\infty\) first, then \(L\to\infty\), proves (17). This handles nonrectangular enclosing blocks and unequal type counts without incorrectly assuming exact equality of the finite-block heat capacities.

## 5. Corrected drift and joint fluctuation martingales

For each \(i=1,\ldots,d\), the strong polynomial approximation input in Section 2 supplies local \(f_{n,i},h_{n,i,e},\zeta_{n,ij}\) such that
\[
 \begin{gathered}
 c_{n,i}=J^{(i)}+\mathscr D f_{n,i}\to b^{(i)},\qquad
 B_{n,i}=B(h_{n,i})\to b^{(i)},\\
 R_e h_{n,i,e}=0,\quad
 \sum_e h_{n,i,e}=\sum_{j=1}^d(\zeta_{n,ij}-\tau_{\mathbf e_j}\zeta_{n,ij}).
 \end{gathered}\tag{24}
\]
The two convergences are strong in the unit-temperature jump norm. For completeness, the upper hierarchy convergence selects gradients approaching the norm-minimizing field; lower convergence gives the dual approximation by the identity \(K-\frac12(2\langle J,B\rangle-\|B\|^2)=\frac12\|B-b^*\|^2\). The nested polynomial spaces give a single index sequence for all \(d\) directions. Equation (10) gives the exact outgoing integrals of \(B_{n,i}\).

Write \(\varphi_z=\varphi(z/N)\) and \(g_{i,z}=\varphi_{z+\mathbf e_i}-\varphi_z\). Correct the field and smooth integrated current by
\[
 \begin{aligned}
 Z^{N,n}(\varphi)&=Y^N(\varphi)
             +N^{-d/2}\sum_{z,i}g_{i,z}\tau_z f_{n,i},\\
 Z^{N,n}_t(w)&=C_t^N(w)+N^{-d/2-1}
              \sum_{z,i}w_i(z/N)[\tau_zf_{n,i}(\eta(t))-\tau_zf_{n,i}(\eta(0))].
 \end{aligned}\tag{25}
\]
Their corrections tend to zero in expected maximal square at fixed \(n\), even in large dimension. Subtract the constant mean of each \(f_{n,i}\), which cancels in both expressions. The translates of a fixed local centered polynomial have a dependency graph of bounded degree on every sufficiently large torus; color it with boundedly many colors so each color is a collection of independent variables. The even \(p\)-th moment expansion of the independent sum in one color, retaining only non-singleton multiplicities and using \(\sum|a_j|^q\le(\sum a_j^2)^{q/2}\) for \(q\ge2\), bounds its \(L^p\) norm by a fixed constant times the square-root sum of coefficient squares. Triangle inequality over the finitely many colors gives the same bound for the full sum. Since \(\sum_z g_{i,z}^2=O(N^{d-2})\) and \(\sum_z |w_i(z/N)|^2=O(N^d)\), each stationary correction has \(L^p\) norm \(O_{n,p}(N^{-1})\). At fixed time the total unaccelerated exit rate has \(L^2\) norm \(O(N^d)\) by Minkowski and Gamma moments. The jump compensator plus reversible swapping of pre/post states and Cauchy–Schwarz bound the probability that the correction exceeds \(u>0\) at some accepted jump up to \(t_*\) by \(C_{n,p,t_*}N^{d+2-p/2}u^{-p/2}\). The initial value has the same vanishing moment bound. Choosing even \(p>2d+4\), \(p>4\), integrating the tail above a fixed threshold and then sending the threshold to zero proves the expected maximal-square assertion, since the paths are piecewise constant. This dimension-uniform-in-\(N\) estimate uses independence of well-separated translates, rather than the sum of absolute coefficients.

On a representative translate \(z+e\) the field correction has exact leading jump
\[
 D_{z,e} Z^{N,n}(\varphi)=
                 N^{-d/2}\sum_i g_{i,z}\tau_z c_{n,i,e}
                         +\epsilon_{z,e}.
\tag{26}
\]
The bare field jump is \(N^{-d/2}(\varphi_{z+c(v_e)}-\varphi_{z+c(u_e)})d_e\), and its weight differs from \(\sum_i\ell_{e,i}g_{i,z}\) by \(O(N^{-2})\) by Taylor's formula with the fixed edge offsets. The correction uses finitely many contributing offsets; their weights differ from \(g_{i,z}\) by \(O_n(N^{-2})\), leaving precisely \(\mathscr D_e f_{n,i}\) to leading order. For the current the leading jump is \(N^{-d/2-1}\sum_i w_i(z/N)\tau_z c_{n,i,e}\), with differences of the finitely shifted smooth weights \(O_n(N^{-1})\). Both errors satisfy
\[
              N^2\sum_{z,e}\mathbb E\int Q_{z,e}\epsilon_{z,e}^2
                                         =O_n(N^{-2}). \tag{27}
\]
Indeed they are finite sums of polynomial-growth local jump fields with coefficients \(O_n(N^{-d/2-2})\). All such jump moments are finite: energies during a pair update are bounded by the pair sum, the rates by \(M_e S_e^{\alpha_e}\), and the independent Gamma law has all positive moments.

The integrated drift errors from (27) vanish in maximal square by (18)–(19). Replacing \(c_{n,i}\) by \(B_{n,i}\) in the leading drift incurs a maximal-square cost at most \(C\sum_i\|c_{n,i}-B_{n,i}\|^2\), uniformly over sufficiently large \(N\) once the supports fit. This follows by (19) and the weight-square sums in (25) together with the acceleration in (18); the outgoing integrals of the inverse dual fields are the ordinary polynomials \(h_{n,i,e}\), so no additional high moments of the inverse fields are imposed. The remaining accelerated field drift is exactly
\[
 N^{-d/2}\sum_{z,i,j}
               N^2(g_{i,z}-g_{i,z-\mathbf e_j})\tau_z\zeta_{n,ij}.
\tag{28}
\]
For the current it is the same expression with \(N(w_i(z/N)-w_i((z-\mathbf e_j)/N))\) in place of the displayed discrete Hessian. These arrays have zero sum, are uniformly bounded with \(O(N^{-1})\) coordinate differences, and tend uniformly to \(\partial_i\partial_j\varphi,\partial_j w_i\). At fixed \(n\), apply the BG replacement (17) to each witness in (28); constant means cancel exactly, the uniform test error vanishes by canonical variance and stationarity, and the drift coefficients are \(c(\zeta_{n,ij})/\chi\).

We identify these coefficients without an isotropy assumption. Taking cell-energy covariances of the literal divergence \(H_i=\sum_e h_{n,i,e}\) in (24) and summing with first spatial weight \(z_j\), a finite index shift gives
\[
 \sum_z z_j\operatorname{Cov}(H_i,E_z)=-c(\zeta_{n,ij}).
\]
Each pair-centered \(h_{n,i,e}\) correlates only with its two endpoint energies, and those two covariances are opposite by pair-total centering; if both endpoints share a cell their sum contributes zero. Therefore the left side equals
\(-\sum_e\ell_{e,j}\mathbb E[h_{n,i,e}x_{u_e}]\).
Using (10) this gives the exact tensor identity
\[
     c(\zeta_{n,ij})=\tfrac12\langle J^{(j)},B_{n,i}\rangle
           \longrightarrow \tfrac12\langle b^{(j)},b^{(i)}\rangle
                             =\mathsf K_{1,ij}. \tag{29}
\]
Thus the drift tensor is symmetric by the projection structure, not by imposed geometric symmetry.

The compensated martingales of (25) have leading predictable cross brackets that are spatial averages with factor \(N^{-d}\) of weights \(N g_{i,z}\) or \(w_i(z/N)\), times translates of the local observable \(\sum_e\int Q_e c_{n,i,e}c_{n,j,e}\). At fixed \(n\) these have finite \(L^2\) moments and disjoint-support covariance zero under stationary product law. The variance of each bounded weighted centered spatial average is \(O_n(N^{-d})\). Its mean tends by Riemann sums to the integral of the continuous weights times \(\langle c_{n,i},c_{n,j}\rangle\). Terms involving (27) vanish in \(L^1\) by Cauchy–Schwarz, and integration of the absolute error gives uniform-time \(L^1\) bracket convergence. The expected fourth jump sum is \(O_n(N^{-d-2})\) because a jump has coefficient \(O_n(N^{-d/2-1})\) times a fixed polynomial-growth local field and there are \(O(N^d)\) edges at speed \(N^2\). This is the Lindeberg condition for the martingale CLT.

Choose a deterministic index \(n=n(N)\to\infty\) so slowly that every fixed-\(n\) vanishing error above holds for each fixed finite family of scalar and vector real Fourier modes and pairs. This is the usual diagonal over the first \(n\) tests, all support embeddings, and sufficiently large \(N\). The errors uniform in \(N\) vanish by (24); (29) gives the limiting diffusion tensor, and \(\langle c_{n,i},c_{n,j}\rangle\to2\mathsf K_{1,ij}\). The joint martingale CLT therefore gives the Gaussian noises with covariance for any two vector weights \(a,b\) equal to \(2t\int a^{\mathsf T}\mathsf K_1 b\); a field test uses \(a=\nabla\varphi\), a current test \(a=w\). The initial finite energy-field vector converges by the independent canonical cell CLT to white noise of variance \(\chi\); deterministic limiting bracket and Lindeberg give the martingale CLT also with the initial sigma-field included, hence independence of the initial limit and Brownian noises. Together with (28)–(29), this identifies the drift and quadratic covariations in (7), including the cross brackets between current and energy and the exact tensor fluctuation–dissipation relation.

## 6. Path convergence and two-time covariances

For every fixed finite Fourier vector the energy drift is diagonal in those modes: \(\nabla\cdot\mathsf D_1\nabla\) acts on frequency \(k\) as \(-4\pi^2 k^{\mathsf T}\mathsf D_1 k\). The usual linear integral equation depends continuously on the driving continuous martingale and initial value, so the vanishing correction, drift and bracket errors above identify its unique stationary OU solution. The integrated drifts are themselves continuously tight by the time Cauchy bound \(|t-u|^{1/2}(\int_0^{t_*}|Y_a^N(\psi)|^2da)^{1/2}\) and stationary variance. Each finite vector of current tests is identified jointly by those energy coordinates and the common Brownian noise in (7), since derivatives of a Fourier test are in the same finite mode family. Both drift and noise give \(Y_t(\varphi)-Y_0(\varphi)=C_t(\nabla\varphi)\) exactly in the limit. No exact scalar-gradient identity for the particular sampled-gradient convention is required at finite \(N\).

For full tightness in the negative Sobolev spaces, a scalar real Fourier mode \(\varphi_k\) of \(L^2\) norm one satisfies
\[
             \mathbb E\sup_{t\le t_*}|Y_t^N(\varphi_k)|^2
                                     \le C_{t_*}(1+|k|^2). \tag{30}
\]
The forward/backward martingale representation of a stationary reversible field statistic, followed by Doob, bounds its maximal increments by \(C N^2t_*\mathcal D_N(Y^N(\varphi_k))\). Its exact jump on edge \(z+e\) is
\(N^{-d/2}(\varphi_k((z+c(v_e))/N)-\varphi_k((z+c(u_e))/N))d_e\),
whose coefficient is bounded by \(C|k|/N^{d/2+1}\) for fixed finite edge displacement. Summing the jump squares over \(O(N^d)\) edges at speed \(N^2\) proves the bound, including the bounded initial variance. The usual càdlàg time-reversal convention (or equality at deterministic times in a countable dense set) proves the same supremum bound for these finite jump paths.

For any vector Fourier mode \(w_k\) of bounded magnitude, the *uncorrected* additive current (5) has jump-square martingale cost at most a constant, uniformly in \(k,N\). Its outgoing drift has maximal-square cost of the same order by (18)–(19). Thus
\[
               \sup_{k,N}\mathbb E\sup_{t\le t_*}|C_t^N(w_k)|^2<\infty .
\tag{31}
\]
The scalar \(H^{-s}\) high-tail expected square supremum is bounded by \(C\sum_{|k|>m}(1+|k|^2)^{1-s}\to0\) for \(s>d/2+1\); the vector \(H^{-r}\) version is bounded by \(C\sum_{|k|>m}(1+|k|^2)^{-r}\to0\) for \(r>d/2\). Finite-mode joint convergence and these uniform projection tails prove (6) by the converging-together criterion for the Hilbert Skorokhod spaces, with continuous limits. The finite-volume paths are càdlàg in these spaces since delta masses belong to them and the finite shell process is nonexplosive.

The Gaussian energy-coordinate variances are stationary and equal to \(\chi\), since dissipative eigenfrequency \(4\pi^2 k^{\mathsf T}\mathsf D_1 k\) and squared noise intensity \(8\pi^2 k^{\mathsf T}\mathsf K_1 k\) satisfy the Einstein identity. This gives (7). The constant vector winding tests have zero drift; their Brownian noises have zero bracket with every energy noise since the integral of a gradient is zero. Independent initial field and jointly Gaussian noises give independence from the entire energy field. If \(\sum_{ij}\mathsf K_{ij}\partial_jw_i=0\) the current drift is zero and \(\int w^{\mathsf T}\mathsf K\nabla\varphi=0\) by integration by parts, proving the more general assertion.

For covariance convergence, at deterministic times the energy statistic has bounded fourth moment by the canonical independent-energy moment expansion. For the uncorrected antisymmetric additive current, write its forward martingale as \(M_t=U_t-\int V\), where \(V\) is its accelerated outgoing drift. On the reversed path over \([0,t]\), the integrated current changes sign and the drift integral is the same, so \(\widehat M_t=-U_t-\int V\), hence \(U_t=(M_t-\widehat M_t)/2\). The identity holds almost surely at prescribed deterministic times (no jump at the endpoint). Reversibility gives the same law for the two martingales. For (5) the jumps are polynomial-growth energy transfers times coefficients \(O(N^{-d/2-1})\). Minkowski bounds the bracket \(L^2\) norm uniformly because the rate-weighted sum at speed \(N^2\) is order one; the expected fourth jump sum is \(O(N^{-d-2})\). The predictable-bracket plus fourth-jump Burkholder bound used in [6, Eq. (23)] gives bounded fourth moments of both martingales. Thus all energy/current two-time covariance products are uniformly integrable, and convergence follows from joint path law at its continuous limit. This proof does not invoke high-moment bounds for slowly growing diagonal correctors.

## 7. Temperature, common-exponent microcanonical law, and examples

For any \(\theta>0\), rescale energies by \(1/\theta\) to unit equilibrium. In these variables the bond kernels are \(\theta^{\alpha_e}S_e^{\alpha_e}q_e\), satisfying the same hypotheses with correspondingly multiplied angular gaps and row bounds. The unit-temperature proof applies to this graph; then multiply both fields by \(\theta\). The tensor (4) equals \(\theta^2\) times the associated scaled-unit tensor: every signed drive is multiplied by \(\theta\) and the local gradient spaces transform linearly under the same change of variables. The susceptibility is \(\theta^2\kappa_0\), giving exactly (7). When exponents coincide, the rates multiply by \(\theta^\alpha\), so \(\mathsf K_\theta=\theta^{2+\alpha}\mathsf K_1\). If they differ, no common time-rescaling exponent is asserted.

For all \(\alpha_e=\alpha\), couple to the canonical total \(S_N\), putting \(r_N=S_N/(N^d\bar E_\theta)\). The normalized energy fraction vector is independent of \(S_N\) with its exact mixed Dirichlet law. The scaled path
\[
          X_{\rm mic}(t)=r_N^{-1}X_{\rm can}(t/r_N^\alpha)
\tag{32}
\]
has conditional on \(S_N\) precisely the required fixed shell initial law and generator \(N^2L_N\) in the new scaled coordinates: scaling energies by \(r_N^{-1}\) multiplies the rates by \(r_N^{-\alpha}\), the time speed on the right of (32). Thus its whole conditional path law is independent of \(r_N\). The current fields scale by \(r_N^{-1}\) with this time change. The energy field additionally subtracts its canonical conserved mode:
\[
 Y_{{\rm mic},t}^N=
       r_N^{-1}\big(Y^N_{{\rm can},t/r_N^\alpha}
                              -Y^N_{{\rm can},0}(1)m_N\big),
       \qquad m_N=N^{-d}\sum_z\delta_{z/N}. \tag{33}
\]
Here \(r_N\to1\) in probability, grid measures converge to Lebesgue measure in \(H^{-s}\) for \(s>d/2\) by dominated Fourier summation, and the canonical joint limits are continuous. Applying (6) on a doubled horizon and using composition continuity at continuous paths proves the shell assertion, removing only the energy constant mode. For covariance uniform integrability, the normalized shell field at time zero has bounded fourth moment by the independent fraction-total coupling in (33) and the canonical fourth moment (using \(\mathbb E r_N^4\ge1\)); stationary shell law gives the bound at every fixed time. Uniform fixed-local energy moments in the shell follow from
\[
  \mathbb E_{\rm mic}\prod_{i\in A}x_i^{m_i}
      =(N^d\bar E_\theta)^{\sum m_i}
             \frac{\prod_i(k_{t(i)})_{m_i}}{(N^d\kappa_0)_{\sum m_i}} .
\]
The reversible forward/backward uncorrected-current fourth-moment proof in Section 6 needs only these local moments, not independent sites, so applies to shell currents too. This gives all stated covariance consequences. We do not use (32) for different exponents, where this common time change is not available.

**Examples.** The independent Gamma/Beta resampling family, including KMP and heterogeneous Beta sharing under (2), has angular kernel a constant rate times its conditional Beta law, so (3) is immediate. The mechanically motivated stochastic hard-disk and hard-sphere angular kernels in [7] have verified bounded conditional rates and angular form gaps, with equal shapes and square-root total-energy exponents; their conductivity approximations are exact by that prior theorem. The present framework supplies their full equilibrium tensor field/current fluctuations on cubic lattices in arbitrary lattice dimension, also allowing anisotropic bond choices satisfying (2)–(3). The earlier ball–piston companion [5–6] treats that alternating Gamma(1), Gamma(1/2) model, with physical \(K_{\rm BP}=2K\) in its particular cell normalization. Those model-specific results are credited and are not claimed anew. The extra result here is the arbitrary-dimensional heterogeneous periodic framework, the tensor positivity via winding-polynomial certificates, and the independent proof of its general fixed-shell property. The theorem concerns stochastic energy transfer; it does not derive a mechanical fluctuation limit from Hamiltonian billiards.

## References and priority scope

[1] B. Stone, *Exact certified conductivity hierarchies for the stochastic ball–piston chain: General periodic mixed-Gamma energy exchange with reversible angular kernels, including forbidden transfers*, January 1, 2027, Theorem 1, Eqs. (3)–(14). https://github.com/blakestone-x/math/blob/37581355e88b038784ebdd61f3eff2feec449148/Mathematical-Physics/GaspardGilbert-BalintGaoPeng-BallPistonThermalConductivity-PeriodicMixedGamma-ExactCertifiedThomsonHierarchy-20270101/paper.md. The precise imported polynomial dual-density theorem under (2)–(3).

[2] A. Grigo, K. Khanin, D. Szász, *Mixing rates of particle systems with energy exchange*, Nonlinearity 25 (2012), 2349–2376. Classical stochastic energy-exchange gap framework.

[3] M. Sasada, *Spectral gap for stochastic energy exchange model with nonuniformly positive rate function*, Ann. Probab. 43 (2015), 1663–1711, https://arxiv.org/abs/1305.4066 ; *On the spectral gap of the Kac walk and other binary collision processes on \(d\)-dimensional lattice*, https://arxiv.org/abs/1308.5096. Quantitative homogeneous gap comparisons, not the arbitrary periodic tensor fluctuation conclusion or heterogeneous fixed-shell argument here.

[4] M. Sasada, *Thermal conductivity for stochastic energy exchange models*, https://arxiv.org/abs/1611.08866. Variational conductivity, gradient/non-gradient distinction and static comparisons. P. Gaspard and T. Gilbert, *Complementary variational principles for the thermal conductivity of stochastic energy exchange processes*, arXiv:2612.22591v1 §9, https://arxiv.org/abs/2612.22591. Complementary variational antecedents, exact lower hierarchy challenge; the local dual-density theorem [1] is the specific input here.

[5] B. Stone, *Equilibrium fluctuations of the stochastic ball–piston energy-exchange chain*, January 1, 2027. https://github.com/blakestone-x/math/blob/c8d027d61bd3d6cf496557bd28a581b1626c4ef1/Mathematical-Physics/BalintGaoPeng-BallPistonStochasticEnergyExchange-EquilibriumFluctuationField-ExactOrnsteinUhlenbeckLimit-20270101/paper.md. Earlier special-case field theorem with detailed reversible maximal/BG mechanism.

[6] B. Stone, *Equilibrium current fluctuations of the stochastic ball–piston chain: Joint winding and energy field, individual cut currents, and the exact fractional-to-Brownian crossover*, January 1, 2027. https://github.com/blakestone-x/math/blob/9e331db3a9549e088b1b971f3bc8fb2bed86950a/Mathematical-Physics/BalintGaoPeng-BallPiston-EquilibriumIntegratedCurrentField-CutCurrentGaussianCrossover-20270101/paper.md. Earlier particular-model joint current theorem.

[7] B. Stone, *Hard disk and hard sphere exact certified two-sided conductivity hierarchy*, January 1, 2027. https://github.com/blakestone-x/math/blob/f86a1f306d019e6c267ffd66499484d2bc6adaff/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101/HardDiskHardSphere-ExactCertifiedTwoSidedHierarchy/paper.md. Exact mechanical angular rate conditions in the stipulated stochastic models.

[8] F. Hernández, *Equilibrium fluctuations for a nongradient energy conserving stochastic model*, Comm. Math. Phys. 326 (2014), 687–711, https://arxiv.org/abs/1006.5861. Equilibrium OU theorem for a rotation diffusion. S. Olla and M. Sasada, *Macroscopic energy diffusion for a chain of anharmonic oscillators*, DOI 10.1007/s00440-012-0469-5. Energy fluctuation theorem for an anharmonic Hamiltonian chain with conservative noise and sector condition. F. Huveneers, *Energy fluctuations in simple conduction models*, SPA 123 (2013), 3753–3769, https://arxiv.org/pdf/1112.0512. Weakly coupled map lattices with auxiliary internal states. These are distinct and direct methodological antecedents; no first-general-nongradient-OU claim.

[9] C. Kipnis and C. Landim, *Scaling Limits of Interacting Particle Systems*, Springer, 1999. Standard reversible additive-functional maximal inequality and equilibrium fluctuation framework.

Primary prior scope: actual [1] theorem and source conductivity papers were read; current searches for mixed-Gamma, energy-exchange, nongradient equilibrium fluctuation and periodic tensor OU yielded the prior homogeneous gap and different fluctuation model sources [2–4],[8], not this all-dimensional heterogeneous theorem. Raw WRS (14,045 records) and AIRR (5,212 records) title/semantic queries with these terms yielded no matching theorem. Relevant full own-repository recursive subtrees were checked, finding the exact credited [1],[5],[6],[7] model-specific antecedents but not the present framework. The precise scope is (1)–(3), canonical equilibrium and the common-exponent shell extension. Corollary 2 is explicitly the classical resistor cell formula evaluated for the exact stochastic linear-angular-drift subclass; we do not claim a new resistor-network homogenization principle. No nonlinear nonequilibrium fluctuation theorem, deterministic mechanical derivation, or global spectral-gap assertion. Independent full cold proof checks of the exact 47,083-byte manuscript, including the resistor-network corollary, reconstructed the winding, finite-shell gap, replacement, tensor covariance, joint field tightness, and shell time-change arguments without identifying a mathematical blocker. An additional independent cold check reconstructed the 43,651-byte core.
