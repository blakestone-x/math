# Fourier law and uniform local equilibrium with nonuniform reservoir couplings: the Bonetto–Lebowitz–Lukkarinen harmonic-chain conjecture

Blake Stone — 1 January 2027

## Abstract

In §6 of their 2004 harmonic-crystal paper, Bonetto, Lebowitz and Lukkarinen explicitly assume, rather than prove, that the self-consistency existence, uniqueness and local-equilibrium results persist when the Langevin bath couplings vary from site to site. Under that assumption they identify the limiting current using the arithmetic mean of the couplings, and the temperature profile via their cumulative sum. We prove this assertion for every sequence of deterministic nonuniform couplings bounded above and uniformly away from zero, without randomness, smoothness or slow microscopic variation of the couplings. The proof uses the exact Gaussian stationary covariance to identify a symmetric exponentially local conductance network, and the inverse of its uniformly positive bond-space matrix to obtain the sharp uniform nearest-neighbor temperature bound \(O(N^{-1})\). This gives \(O(N^{-1})\) covariance local equilibrium, a uniform \(O(N^{-1})\) temperature-profile approximation and an \(O(N^{-2})\) error in the current itself, on the full fixed-temperature interval and at arbitrary fixed bias. The same network proof gives a quenched homogenization theorem for a much larger class of stationary ergodic random harmonic chains, with arbitrary jointly stationary bounded positive random pinning, springs and thermostat friction.

## 1. Exact source and theorem

Consider the exact source model [1, Eqs. (2.1)–(2.5)] on sites \(1,\ldots,N\), with fixed exterior \(q_0=q_{N+1}=0\). The potential is
\[
 U(q)=\tfrac12 m^2\sum_{i=1}^N q_i^2+
      \tfrac12\omega^2\sum_{i=0}^N(q_{i+1}-q_i)^2,\qquad m,\omega>0.
\tag{1}
\]
Here m denotes the source's pinning coefficient \(\gamma\); we use m to avoid confusion with reservoir friction. Write \(\Phi=D^2U=\omega^2(-\Delta+\nu^2 I)\), \(\nu=m/\omega\), with the source Dirichlet tridiagonal Laplacian. At site i put a Langevin reservoir of temperature \(T_i\ge0\) and friction \(\lambda_i\), and assume
\[
 0<\lambda_-\le\lambda_i\le\lambda_+<\infty
\tag{2}
\]
uniformly over all sites and N. There is no stationarity or microscopic regularity assumption. The endpoint temperatures \(T_1=T_{\rm L},\,T_N=T_{\rm R}\) are prescribed and finite nonnegative numbers; in the interior the average reservoir energy transfer is required to vanish.

In [1], actual §6, printed pp.19–20 in the arXiv PDF, the authors write that when \(\lambda_i\) vary, the explicit covariance diagonalization is unavailable, and they leave the extension of existence, uniqueness and local equilibrium unjustified. They state that they expect it at least when an N-independent positive lower bound holds for every site, and then derive their Eqs. (6.5)–(6.7) conditional on local equilibrium. That is the precise hypothesis resolved here. We do not resolve the weaker case where positive couplings occur only on a positive fraction of sites.

Define \(r_a=(\lambda_a+\lambda_{a+1})/2\), \(R_j=\sum_{a=1}^{j-1}r_a\) for \(1\le j\le N\), and \(R_N=\sum_{a=1}^{N-1}r_a\). Write \(G_N=\Phi^{-1}\), and
\[
 A_N=\tfrac{\omega^4}{2}(G_N)_{11},\qquad
 A_\infty=\frac{\omega^2}{2+\nu^2+\sqrt{\nu^2(4+\nu^2)}} .
\tag{3}
\]
The source current on bond i→i+1 is \(j_i=\frac{\omega^2}{2}(p_i+p_{i+1})(q_i-q_{i+1})\). Set \(D=T_{\rm L}-T_{\rm R}\).

**Theorem 1.** Under (1),(2) for every N≥2:

1. There is a unique self-consistent interior temperature vector. It lies between \(T_{\rm L}\) and \(T_{\rm R}\); there is a unique Gaussian stationary law for it. Its mean current \(J_N\) is constant across all internal bonds.
2. For a fixed constant C independent of the entire coupling vector, N and boundary temperature values,
\[
 \max_{1\le a<N}|T_a-T_{a+1}|\le C|D|/N .
\tag{4}
\]
If \({\cal S}=\begin{pmatrix}U_0&Z\\Z^\top&V_0\end{pmatrix}\) is the self-consistent stationary covariance and \(B=U_0,Z,V_0\), then, uniformly in i,j,
\[
 |B_{ij}-B_{ij}^{\mathrm{eq},T_i}|\le C|D|/N.
\tag{5}
\]
Here the equilibrium covariance at temperature \(T_i\) uses the same finite physical chain, including its boundary: \(U_0^{\rm eq}=T_i G_N,\ V_0^{\rm eq}=T_i I,\ Z^{\rm eq}=0\). In particular all fixed local finite-dimensional moments converge to the corresponding local equilibrium moments as N grows, for fixed boundary temperatures. This is the source's local-equilibrium statement and a quantitative uniform improvement of its gradient scale in the constant-friction case.
3. The full profile and current satisfy
\[
 \left|T_j-\left(T_{\rm L}-D\frac{R_j}{R_N}\right)\right|
                \le C|D|/N,\qquad 1\le j\le N ,
\tag{6}
\]
\[
 \left|J_N-A_N\frac{D}{R_N}\right|\le C|D|/N^2 .
\tag{7}
\]
The finite Green boundary factor obeys \(|A_N-A_\infty|\le C e^{-cN}\).
In particular if \(R_N/(N-1)\to\overline{\lambda}>0\), then
\[
 (N-1)J_N\longrightarrow \frac{A_\infty}{\overline{\lambda}}
                         (T_{\rm L}-T_{\rm R}).
\tag{8}
\]
If \(R_{1+\lfloor (N-1)x\rfloor}/(N-1)\to L(x)\) uniformly on \([0,1]\), the rescaled profile converges uniformly to
\(T_{\rm L}-D L(x)/L(1)\). If L has a continuous derivative, the local conductivity is \(A_\infty/L'(x)\) wherever \(L'(x)>0\), precisely the source's formula (6.7). The case \(L(x)=\overline{\lambda} x\) includes bounded positive stationary ergodic friction couplings by Birkhoff.

The theorem is physically the harmonic chain, not the anharmonic linear-response problem [2]. Its proof below is self-contained and applies at finite bias. We then extend the existence, uniqueness, local-equilibrium scale and an exact quenched effective coefficient to disordered harmonic pinning and bonds in §6.

## 2. Uniform Gaussian covariance and a symmetric conductance network

Set \(\Lambda=\operatorname{diag}(\lambda_i)\) and write the linear deterministic matrix as
\[
 G=\begin{pmatrix}0&I\\-\Phi&-\Lambda\end{pmatrix},\qquad E_t=e^{tG}.
\tag{9}
\]
We use E for the deterministic semigroup to distinguish it from \(G_N=\Phi^{-1}\). The deterministic differential equation is \(\dot q=p,\ \dot p=-\Phi q-\Lambda p\). It is uniformly exponentially stable in N. Indeed for small \(\epsilon>0\) define the quadratic modified energy
\[
 {\cal E}(q,p)=\tfrac12 (|p|^2+q^\top\Phi q)+\epsilon q^\top p .
\]
Since \(m^2I\le\Phi\le(m^2+4\omega^2)I\), this is uniformly equivalent to \(|q|^2+|p|^2\) for small \(\epsilon\). Its derivative satisfies
\[
 \frac{d}{dt}{\cal E}
 =-p^\top\Lambda p+\epsilon |p|^2-\epsilon q^\top\Phi q
                                 -\epsilon q^\top\Lambda p .
\]
Bound the last term by \(\epsilon m^2|q|^2/2+
\epsilon\lambda_+^2|p|^2/(2m^2)\), and choose \(\epsilon\) so the remaining p coefficient is at most \(-\lambda_-/2\). Gronwall gives \(\|E_t\|\le C e^{-ct}\). Uniform spatial propagation is also elementary: G has only bounded site blocks of range one. Conjugating by \(e^{\eta|i-r|}\) site weights gives a bounded operator norm at most \(C_\eta\), uniformly in the center r and volume. Thus
\[
 |(E_t)_{i\alpha,j\beta}|
  \le\min(Ce^{-ct},e^{C_\eta t-\eta|i-j|})
                 \quad(\alpha,\beta\in\{q,p\}).
\tag{10}
\]
One can take \(\eta=1\); the conjugated norm bound follows directly from uniform row and column sums of the absolute matrix, by the Schur test.

The unique stationary covariance for any imposed vector \(\boldsymbol T\ge0\) is
\[
 {\cal S}(\boldsymbol T)=
     2\sum_{r=1}^N \lambda_r T_r
            \int_0^\infty E_t e_{rp}e_{rp}^\top E_t^\top\,dt .
\tag{11}
\]
Existence by the convergent stochastic integral and uniqueness by exponential stability hold also if some \(T_i=0\); a deterministic zero Gaussian law is permitted when all temperatures are zero. For equal T the stationary covariance, verified directly in the Lyapunov equation, is \(T\,\operatorname{diag}(\Phi^{-1},I)\).

Define \(P_{ir}=2\lambda_r\int_0^\infty (E_t)_{ip,rp}^2dt\). Then
\[
 (V_0)_{ii}=\sum_r P_{ir} T_r,\qquad P_{ir}\ge0,\quad
 \sum_rP_{ir}=1.
\tag{12}
\]
The crucial observation is the exact symmetry of the momentum-momentum propagator:
\((E_t)_{ip,rp}=(E_t)_{rp,ip}\).
For proof take deterministic initial \(q(0)=0,p(0)=w\). The Laplace transform of \(p(t)\), for real \(s>0\), is \(s(s^2I+s\Lambda+\Phi)^{-1}w\). This matrix is symmetric because \(\Phi,\Lambda\) are symmetric, so uniqueness of the Laplace transform of the continuous bounded propagator gives the asserted symmetry. Thus
\[
 k_{ir}:=\lambda_iP_{ir}=\lambda_rP_{ri}=k_{ri},\qquad
 k_{ir}\ge0,\quad \sum_r k_{ir}=\lambda_i .
\tag{13}
\]
The expected heat flow from bath i is exactly
\[
 R_i^{\mathrm{bath}}=\lambda_i(T_i-(V_0)_{ii})
                    =\sum_r k_{ir}(T_i-T_r).
\tag{14}
\]
This has become the exact symmetric conductance network relation.

There are uniform constants \(c_1,C_1,\eta_1>0\) such that
\[
 k_{i,i+1}\ge c_1>0,\qquad k_{ir}\le C_1 e^{-\eta_1|i-r|}.
\tag{15}
\]
For the upper bound, split the time integral at \(b_0|i-r|\) with \(b_0>0\) small enough that \(C_\eta b_0\le\eta/2\), using the spatial part of (10) on the first interval and the temporal part on the second. Polynomial distance factors are absorbed in a smaller exponential rate. For the lower bound, expand \(E_t=I+tG+t^2G^2/2+O(t^3)\) in operator norm, uniformly since \(\|G\|\le C\). Its pp block has \(G_{pp}=-\Lambda\) diagonal and \((G^2)_{pp}=-\Phi+\Lambda^2\), whose neighboring off-diagonal entry is \(\omega^2\). Consequently \((E_t)_{ip,i+1\,p}\ge\omega^2t^2/4\) for t in some fixed small \((0,t_0]\), uniformly. The integral in (13) and both lower friction bounds prove (15).

## 3. Exact bond matrix and uniform gradient

On site vectors define the quadratic Dirichlet network energy
\[
 {\cal Q}(\boldsymbol T)=\sum_{1\le i<r\le N}
                              k_{ir}(T_i-T_r)^2 .
\tag{16}
\]
Its unique minimizer under the endpoint temperatures exists, is the self-consistent solution by (14), and obeys the maximum principle. Indeed (15) implies strict positivity on nonzero vectors with zero endpoint data; the stationarity equations are precisely \(R_i^{\rm bath}=0\) at each interior site. If an interior maximum exceeds both prescribed endpoint temperatures, every neighbor with positive k must attain the same maximum by (14), so nearest-neighbor positivity propagates to an endpoint, contradiction. The corresponding minimum argument gives the stated bounds.

Put \(g_a=T_a-T_{a+1}\) for \(a=1,\ldots,N-1\), so \(\sum_a g_a=D\). Then by telescoping,
\[
 {\cal Q}=g^\top C_Ng,\qquad
 (C_N)_{ab}=\sum_{i\le\min(a,b),\ r>\max(a,b)}k_{ir}.
\tag{17}
\]
The matrix C has size \(N-1\) on the bond space, and is not the phase-space covariance. From the nearest-neighbor term in (16),
\[
 c_1 I\le C_N\le C_2 I,\qquad
 |(C_N)_{ab}|\le C_3e^{-c_3|a-b|},
\tag{18}
\]
where the entry bound follows by summing the two geometric tails of (15), and the upper operator bound follows from its row sums. In particular the inverse has uniform exponential entries as well:
\[
 |(C_N^{-1})_{ab}|\le C_4 e^{-c_4|a-b|}.
\tag{19}
\]
For a direct proof, conjugate C by the diagonal weights \(D_b(a)=e^{\delta|a-b|}\) (the notation D_b here is a matrix, not the boundary difference D). The difference \(D_b C D_b^{-1}-C\) has row/column sums bounded by \(C\delta\), since \(|e^{\delta(|a-b|-|a'-b|)}-1|\le\delta |a-a'| e^{\delta|a-a'|}\) and (18) is exponential. Choose a fixed small \(\delta>0\) so \(\|C^{-1}\|\|D_b C D_b^{-1}-C\|\le1/2\). The inverse conjugated matrix has norm at most \(2/c_1\) by the Neumann series. Taking its \(a,b\) component yields (19).

The unique minimizing gradient is explicitly
\[
 g=\frac{D}{\langle{\bf1},C_N^{-1}{\bf1}\rangle}
                             C_N^{-1}{\bf1}.
\tag{20}
\]
The denominator lies between \((N-1)/C_2\) and \((N-1)/c_1\), and (19) implies every row sum in absolute value is at most a uniform constant. This proves (4), also when D=0, and yields the exact finite response formula
\[
 J_N=\frac{D}{\langle{\bf1},C_N^{-1}{\bf1}\rangle}.
\tag{21}
\]
To check the latter normalization directly, for each cut at a the total heat input from the left is
\(\sum_{i\le a}R_i^{\rm bath}=\sum_{i\le a<r}k_{ir}(T_i-T_r)=(C_Ng)_a\).
In stationary state this equals the physical mean current through the cut by the local energy conservation identity, since fixed exterior positions carry no energy through their exterior bonds. This identity can alternatively be checked directly from the Lyapunov block relations in §5. Equation (20) makes the cut flux independent of a and proves (21).

## 4. Quantitative local equilibrium for arbitrary nonuniform friction

Formula (11) and (10) yield the covariance locality bound
\[
 \left|2\lambda_r\int_0^\infty (E_t)_{i\alpha,rp}
                          (E_t)_{j\beta,rp}dt\right|
                        \le C e^{-c|i-r|},
\tag{22}
\]
uniformly in j and all block choices. Indeed use \(\min(Ce^{-ct},e^{C_\eta t-\eta|i-r|})\) for the first factor and \(Ce^{-ct}\) for the second, splitting time as in (15). Therefore the sum of \(|i-r|\) times the absolute coefficients in (22) is bounded uniformly. By (4),
\[
 |T_r-T_i|\le C|D||r-i|/N.
\]
Subtract the equilibrium covariance at \(T_i\) from (11), using its exact formula at constant temperature and (22). This proves (5). All finite-dimensional local moment assertions follow from the Gaussian moment formula and the uniform covariance bound implied by (18) or by the covariance integral and \(0\le T_i\le\max T_{\rm L},T_{\rm R}\). For fixed-radius local blocks centered at i one may use \(T_i\) for the entire block since neighboring temperature differences are also \(O(|D|/N)\). At nonnegative temperatures including zero, convergence in distribution of the block follows directly by continuity of the finite-dimensional Gaussian characteristic function, even at a possibly singular limiting covariance.

## 5. Exact source current and profile, including quantitative rates

For the covariance blocks \((U_0,Z; Z^\top,V_0)\), the Lyapunov equation
\(G{\cal S}+{\cal S}G^\top+2\operatorname{diag}(0,\Lambda\boldsymbol T)=0\)
gives \(Z=-Z^\top\), \(\Lambda(\boldsymbol T-V_0)+(\boldsymbol T-V_0)\Lambda=\Phi Z-Z\Phi\), and
\[
 Z\Lambda+\Lambda Z=\Phi U_0-U_0\Phi .
\tag{23}
\]
In these formulas \(\boldsymbol T\) denotes the diagonal temperature matrix. The diagonal momentum covariance equation implies (14) equals \(\omega^2(Z_{i,i+1}-Z_{i-1,i})\), with \(Z_{0,1}=Z_{N,N+1}=0\), and the mean source current is \(J_i=\omega^2 Z_{i,i+1}\) by the same antisymmetry. This checks the sign and normalization used in (21). Taking the \(i,i+1\) entry of (23) using the constant tridiagonal spring matrix gives exactly the source Eq. (6.2):
\[
 (\lambda_i+\lambda_{i+1})Z_{i,i+1}
  =\omega^2[(U_0)_{ii}+(U_0)_{i,i+2}
                    -(U_0)_{i-1,i+1}-(U_0)_{i+1,i+1}].
\tag{24}
\]
Indices outside \(1,\ldots,N\) in these covariance blocks are zero. Self-consistency makes \(J_i=J_N\). Summing (24) over \(i=1,\ldots,j-1\) gives
\[
 2J_N R_j/\omega^4=(U_0)_{11}-(U_0)_{jj}+(U_0)_{j-1,j+1}.
\tag{25}
\]
The exact Dirichlet Green identity from [1, Eq. (4.22)] is
\[
 (G_N)_{jj}-(G_N)_{j-1,j+1}=(G_N)_{11}.
\tag{26}
\]
For completeness, with \(\alpha>0\) defined by \(2\cosh\alpha=2+\nu^2\), direct inversion of the tridiagonal equation gives for \(i\le j\),
\[
 (G_N)_{ij}=\frac{\sinh(i\alpha)\sinh((N+1-j)\alpha)}
                  {\omega^2\sinh\alpha\sinh((N+1)\alpha)}.
\]
Applying the product-to-sum hyperbolic identity proves (26), including the endpoints. At \(i=j=1\) this formula gives the exponentially fast limit
\[
 (G_N)_{11}=\frac{\sinh(N\alpha)}{\omega^2\sinh((N+1)\alpha)}
       =\omega^{-2}e^{-\alpha}+O(e^{-2N\alpha}),
\]
which is exactly (3).

Replacing each covariance in (25) by its equilibrium value using (5), and replacing \(T_{j-1}\) by \(T_j\) at the cross term using (4) and the uniform Green norm, yields
\[
 \left|2J_N R_j/\omega^4 - (G_N)_{11}(T_{\rm L}-T_j)\right|
                        \le C|D|/N .
\tag{27}
\]
Here at \(j=1,N\) the cross block outside the chain vanishes. At \(j=N\), note that \(R_N\ge(N-1)\lambda_-\) and \((G_N)_{11}\) is uniformly bounded below (also by the upper eigenvalue bound on \(\Phi\)). Divide (27) by \(2R_N/\omega^4\); this proves (7). Substituting this current into (27) for arbitrary j proves (6), because \(R_j\le R_N\). The slope and limiting expressions follow algebraically, and (8) uses the exponential control on \(A_N\).

This proves the entire source's §6 assertion in its stated every-site-positive-uniform regime, with explicit rates. For smooth cumulative L the local Fourier relation \(-\kappa(x)T'(x)=A_\infty D/L(1)\) follows from \(T'(x)=-D L'(x)/L(1)\) and L'(x)≥\lambda_->0 at derivative points. The same argument works for an absolutely continuous cumulative profile almost everywhere.

## 6. Disordered harmonic chains: exact quenched cell law without spring or pinning homogeneity

The network argument in §§2–4 does not require the constant-spring formula (24). We now allow
\[
 U(q)=\tfrac12\sum_{i=1}^N m_i^2q_i^2+
                 \tfrac12\sum_{a=0}^N b_a(q_{a+1}-q_a)^2 ,
\tag{28}
\]
where the complete bi-infinite environment
\(\xi=(m_i^2,b_i,\lambda_i)_{i\in\mathbb Z}\) is jointly stationary ergodic under site translation, and
\[
 0<m_-^2\le m_i^2\le m_+^2,\quad
 0<b_-\le b_i\le b_+,\quad
 0<\lambda_-\le\lambda_i\le\lambda_+ .
\tag{29}
\]
No independence, identical individual marginal types, or further mixing hypotheses are imposed. The finite interval is the restriction with fixed exterior positions, so its boundary spring entries use \(b_0,b_N\). The finite \(\Phi_N\) is the principal compression of the infinite-range-one matrix \(\Phi_\xi\) on \(\ell^2(\mathbb Z)\), with diagonal \(m_i^2+b_{i-1}+b_i\), nearest-neighbor entries \(-b_i\). The proof of §§2–4 applies verbatim with the resulting uniform Hessian bounds; at the only lower-bound use of the constant neighboring \(\omega^2\), replace it by \(b_i\ge b_-\). In particular unique self-consistency, (4)–(5), and (20)–(21) are exact in this disordered model.

Let \(E_t^\xi\) be the bounded operator exponential of (9) on \(\ell^2(\mathbb Z;\mathbb R^2)\), with the full infinite matrices. The same modified-energy and conjugation argument gives (10) and (15) uniformly. Define for \(i,r\in\mathbb Z\)
\[
 k^\xi_{ir}=2\lambda_i\lambda_r\int_0^\infty
                                 (E_t^\xi)_{ip,rp}^2\,dt ,
 \quad
 C^\xi_{ab}=\sum_{i\le\min(a,b),\ r>\max(a,b)} k^\xi_{ir},
                     \quad a,b\in\mathbb Z .
\tag{30}
\]
The momentum block is symmetric by the same Laplace identity for bounded self-adjoint \(\Phi_\xi,\Lambda_\xi\). The finite and infinite matrices obey the symmetric kernel bounds (18), with uniform \(c_1,C_2\). For the infinite coercivity, test finitely supported bond g, write its finite-interval telescoping sums \(T_i-T_r=\sum_{a=i}^{r-1}g_a\) without needing an \(\ell^2\) site primitive, and expand the absolutely summable expression \(\sum_{i<r}k^\xi_{ir}(\sum_{a=i}^{r-1}g_a)^2\). Nearest-neighbor contributions give the same lower bound. Extension by density gives a bounded strictly positive operator on \(\ell^2(\mathbb Z)\). Its inverse has the uniform exponential kernel (19), now proved by bounded truncated weights \(\exp(\delta\min(|a-b|,M))\) in the same conjugation proof and then \(M\to\infty\) in the fixed column estimate; the weights are bounded above and below at each finite M.

Put
\[
 \rho_a(\xi)=\sum_{b\in\mathbb Z}(C^\xi)^{-1}_{ab},
        \qquad \bar\rho=E_{\rm env}[\rho_0].
\tag{31}
\]
These are measurable bounded stationary random variables, as kernel entries of E and C are measurable limits of finite matrix operations, and the inverse is measurable via a norm-convergent Neumann polynomial series \(C^{-1}=\theta\sum_{k\ge0}(I-\theta C)^k\) with fixed \(0<\theta<1/C_2\). The sum in (31) is absolutely convergent by (19). We emphasize that individual \(\rho_a\) need not be positive; the macroscopic mean will be positive.

We prove the boundary estimate
\[
 \left|(C_N^{-1}{\bf1})_a-\rho_a(\xi)\right|
                  \le C e^{-c\, d_N(a)},\qquad a=1,\ldots,N-1,
\tag{32}
\]
where \(d_N(a)=\min(a,N-a)\). All constants are independent of the actual realization. Here \(C_N\) is the actual finite network matrix (17) computed with the finite dynamics, not simply the compression of \(C^\xi\).

First compare the finite and infinite propagators. Let \(\Pi\) denote coordinate restriction to sites \(1,\ldots,N\) of both q and p variables. Their generators satisfy \(G_N^{\rm dyn}=\Pi G^\xi\Pi^*\); crossing terms form a uniformly bounded matrix supported on a fixed number of sites across the two boundary edges. Duhamel gives
\[
 \Pi E_t^\xi\Pi^*-E_t^{N}
 =\int_0^t E_{t-s}^N\,\Pi G^\xi (I-\Pi^*\Pi)
                                     E_s^\xi\Pi^*\,ds.
\tag{33}
\]
This is justified by differentiating the bounded-operator exponentials, and its sign follows by the restricted evolution equation. Both propagators obey (10). In particular, for a row at site i inside the interval, the difference entry is bounded on \(0\le t\le b\,\operatorname{dist}(i,\{0,N+1\})\) by \(C t e^{Ct-c_0\operatorname{dist}(i,\{0,N+1\})}\), by the finite propagation from i to the boundary and the uniform norm bound on the other factors. Choose b sufficiently small. At all times the difference is bounded by \(Ce^{-ct}\) from the two stable propagators. Integrating its product with either bounded propagator as in the difference of the two squares in (30) therefore gives
\[
 |k^N_{ir}-k^\xi_{ir}|\le C e^{-c\,\operatorname{dist}(i,\{0,N+1\})},
                           \quad i,r\in[1,N].
\tag{34}
\]
In addition, each kernel is bounded by \(Ce^{-c|i-r|}\), so their difference is bounded by the geometric mean of that estimate and (34), reducing c if needed. For a crossing pair \(i\le a<r\),
\(\operatorname{dist}(a,\{0,N+1\})\le
\operatorname{dist}(i,\{0,N+1\})+|i-r|\). Also \(|a-b|\le|i-r|\) whenever the pair crosses both a and b. Summing the resulting product exponential estimates over pairs gives, after reducing c to reserve an exponential in \(|i-r|\) for the summation,
\[
 |(C_N)_{ab}-C^\xi_{ab}|
 \le C e^{-c d_N(a)}e^{-c|a-b|},\quad 1\le a,b<N .
\tag{35}
\]
The terms with a pair outside the finite site interval are included here: for such a pair crossing a, \(|i-r|\ge d_N(a)\), and the same geometric summation using the infinite exponential kernel gives the bound. These estimates require no approximation of the environment near the boundary.

Exponential summability makes the infinite identity \(C^\xi\rho={\bf1}\) valid entrywise. Indeed for each a, \(\sum_{b,c}|C^\xi_{ab}(C^\xi)^{-1}_{bc}|<\infty\) by the row bounds on both operators, so interchange of the absolutely convergent sums is legitimate and the kernel product is the identity. Let \(\rho^I\) be its restriction to \(1,\ldots,N-1\). From (35), the missing tail terms and the bounded row-sum \(\rho\),
\[
 |(C_N\rho^I-{\bf1})_a|\le C e^{-c d_N(a)}.
\]
Apply the finite inverse estimate (19) to this residual; the distance-to-boundary function is 1-Lipschitz and the exponential convolution is bounded by another exponential of that distance (reserve half the smaller exponent for summation). This proves (32).

Now (18), (31), (32) and the ergodic theorem give almost surely
\[
 \frac{\langle{\bf1},C_N^{-1}{\bf1}\rangle}{N-1}
     =\frac1{N-1}\sum_{a=1}^{N-1}\rho_a+O(N^{-1})
        \longrightarrow\bar\rho\in[1/C_2,1/c_1].
\tag{36}
\]
Thus \(\bar\rho>0\). The bounded stationary ergodic sequence also obeys the uniform partial-sum law
\(\max_{k\le N}|\sum_{a=1}^k(\rho_a-\bar\rho)|=o(N)\) almost surely: the usual Birkhoff convergence \(S_k/k\to0\) controls all sufficiently large k, and the finite initial maxima divided by N vanish. Summing (32) over any initial segment contributes only \(O(1)\). Applying these facts to (20) and (21) proves:

**Theorem 2.** Under (28),(29), for almost every stationary ergodic environment the unique self-consistent harmonic reservoir chain at any fixed boundary temperatures has
\[
 \max_j\left|T_j-\left(T_{\rm L}
                   -D\frac{j-1}{N-1}\right)\right|\longrightarrow0,
 \qquad (N-1)J_N\longrightarrow D/\bar\rho .
\tag{37}
\]
The exact quenched effective conductivity (deterministic by ergodicity) is
\[
 \boxed{\displaystyle \kappa_{\rm hom}=
       \left(E_{\rm env}\sum_{b\in\mathbb Z}
                              (C^\xi)^{-1}_{0b}\right)^{-1}.}
\tag{38}
\]
The finite local-equilibrium and gradient bounds (4),(5) hold uniformly in the environment. This includes jointly dependent mass-pinning, spring and friction disorders, but not unbounded or vanishing pinning/friction. In the special homogeneous spring and pinning setting, Theorem 1 identifies (38) explicitly with \(A_\infty/E\lambda_0\), because (37) and (8) are the same unique flux limit. Thus the simple formula for random bath friction alone is not misapplied to arbitrary random mechanical parameters.

The local Gaussian assertion concerns comparison to the equilibrium law of the *same* disordered sample, not its annealed average. No mixing rate of the environment or homogenization rate in (37) is claimed; the boundary approximation (32) is deterministic and uniform and the only remaining randomness is in the stationary summation. The formula (38) is a static inverse of the exact equilibrium response network, not a mean of independent effective nearest-neighbor conductances.

## References and prior scope

[1] F. Bonetto, J. L. Lebowitz, J. Lukkarinen, *Fourier's law for a harmonic crystal with self-consistent stochastic reservoirs*, J. Stat. Phys. 116 (2004), 783–813, DOI 10.1023/B:JOSS.0000037232.14365.10. https://arxiv.org/pdf/math-ph/0307035 . Actual §6 printed pp.19–20 explicitly leaves nonuniform-coupling existence, uniqueness and local equilibrium to an assumption; their conditional Eqs. (6.3)–(6.7) and original uniform-friction Eqs. (4.16),(4.18),(4.22) are credited. We prove the missing assumption under the explicit all-site positive lower bound and quantitative statements.

[2] F. Bonetto, J. L. Lebowitz, J. Lukkarinen, S. Olla, *Heat conduction and entropy production in anharmonic crystals with self-consistent stochastic reservoirs*, J. Stat. Phys. 134 (2009), 1097–1119, arXiv:0809.0953, https://arxiv.org/abs/0809.0953. Different anharmonic linear-response framework.

[3] B. Stone, *Linear-response Fourier law for uniformly convex anharmonic crystals with self-consistent reservoirs*, January 1, 2027, https://github.com/blakestone-x/math/blob/c808375f1fbc133c1c7a56d52d0c74baef7c2a50/Mathematical-Physics/BonettoLebowitzLukkarinenOlla-UniformlyConvexAnharmonicSelfConsistentReservoirs-ExactLinearResponseFourierLimit-20270101/paper.md. Homogeneous-reservoir anharmonic linear response, using a related inverse-localized bond-matrix idea. The present Gaussian-network proof is exact at full fixed bias and allows arbitrary nonuniform coefficients.

Source and current scope: the directly checked [1] original §6 conditional result is the precise antecedent, not a novelty claim on their predicted formula. Targeted current searches and broad own and WRS/AIRR titles found the original assumption, standard homogeneous models, related harmonic/disordered conductivity studies, and earlier perturbative anharmonic works. The claims here are the missing proof with uniform positive friction and arbitrary fixed-bias profile rates, and the stated exact jointly stationary ergodic cell formula; no first general disordered-harmonic transport claim is made.


Adjacent disordered-harmonic prior: M. Rich and W. M. Visscher, *Disordered harmonic chain with self-consistent reservoirs*, Phys. Rev. B 11 (1975), 2164–2170, https://doi.org/10.1103/PhysRevB.11.2164. Its actual abstract reports finite numerical calculations up to 50 atoms and conjectures a weak-coupling infinite limit. This is credited as the early disordered SCR model, not a proof of the present uniform quenched cell theorem.

The separate manuscript *Strict effective-mass Green–Kubo inequality for pinned noisy harmonic lattices* in the repository, December 27, 2026, https://github.com/blakestone-x/math/tree/main/Mathematical-Physics/Bernardin-Pinned-Disordered-Harmonic-GreenKubo-Remark2-20261227, uses Bernardin's neighboring-momentum rotation noise and explicitly credits the distinct single-site velocity-flip sources; it does not prove the present matched flip/OU theorem. The January 1 unpinned extension likewise uses the neighboring rotation noise.

Independent mathematical audits: both discovery and combinatorics reviewers independently reconstructed the deterministic 2004 §6 proof, including the exact uniform symmetric network, gradient inverse, finite covariance and current/profile telescoping, and disordered ergodic cell/infinite boundary comparison; no mathematical blocker was found. Final current primary/own/raw WRS 14,045 and AIRR 5,181 source and semantic checks found no direct matching nonuniform-coupling proof or general quenched inverse-row result; adjacent works are credited.

A shared deterministic numerical diagnostic is recorded separately as `BonettoDharBernardin-HarmonicReservoirFlip-ThreeIdentities-NumericalDiagnostic-20270101.py` (3819 bytes, SHA-256 b73976c114c8ec47ddfbcf09cb734493e28a4e64f6d46410cc3e5c3f4221faa4), with reference output `.txt` (697 bytes, SHA-256 584e88c4dc4da2838789c16bedb378a77baf74b9721ec1851ba27186ec768e01). Run `OPENBLAS_NUM_THREADS=1 python ...`. This is a finite numerical identity check only, not evidence for the infinite theorem or an experimental measurement.
The diagnostic's nonuniform friction trials for N=8,16,32 give scaled N×gradient 1.34750707, 1.30598541, 1.36337294 and N²×current error 0.01424346, 0.01301918, 0.01288685.

