# The thermodynamic limit of unrestricted equilibrium torus conductivity for Gamma–Beta energy exchange

Blake Stone — January 1, 2027

## Abstract

We identify the infinite-volume conductivity variational problem for a broad class of reversible Gamma–Beta energy-exchange models as the limit of unrestricted periodic finite-volume variational conductivities, in both the canonical and exactly fixed-energy microcanonical ensembles. The class includes the original Gaspard–Gilbert mesoscopic stochastic hard-disk and hard-sphere kernels, whose angular densities need not be bounded above. The key is that the exact local polynomial divergence certificates of our earlier work periodize to globally divergence-free finite-torus flows, without restricting the finite-volume corrector to be local. This gives a two-sided proof of the thermodynamic limit, not only its upper bound. The fixed-certificate ensemble error is \(O(1/V)\) in the number of sites \(V\); for the two normalized physical kernels, the same certificates yield an effective (though not quantitatively efficient) modulus of thermodynamic convergence. If the rates have a common homogeneity exponent, the finite-volume canonical and microcanonical conductivities satisfy an exact radial Gamma-moment relation. We also identify the finite-volume variational quantities with the usual equilibrium long-time additive-current variance. This is a statement about the stochastic jump models in periodic equilibrium; it does not justify exchange of space and time limits, nonequilibrium thermostat extrapolation, or a deterministic mechanical limit.

## 1. Definitions and main theorem

Fix \(d\geq1,k>0\). Let \(\mu=\operatorname{Gamma}(k,1)^{\mathbb Z^d}\). For an oriented positive nearest-neighbor bond \((z,z+e_i)\), total energy \(E=x_z+x_{z+e_i}\), and proportion \(s=x_z/E\), the updated pair is \(x'_z=Es',\,x'_{z+e_i}=E(1-s')\). Other energies are unchanged. With \(\nu=\operatorname{Beta}(k,k)\), the rate of that update is
\[
 \phi_i(E)q_i(E,s,s')\nu(ds'),\qquad
 c_iE^{\alpha_i}\leq\phi_i(E)\leq C_i E^{\alpha_i},
 \quad 0\leq\alpha_i<2k,\quad c_i>0,
 \tag{1}
\]
where \(q_i(E,s,s')=q_i(E,s',s)\), \(q_i\geq a_i>0\) almost everywhere and \(\int q_i(E,s,s')\nu(ds')\leq A_i<\infty\) essentially uniformly. All rate and angular assumptions are those of [2], Theorem 1. On a null exceptional set define the rate by any positive finite representative, for example the corresponding reference-rate value; this has no effect on any equilibrium integral below. We need only bounded row integrals, not a pointwise upper bound on \(q_i\).

Write \(D_{z,i}F=F(x')-F(x)\). The infinite vector-gradient closure is defined by \(\mathscr D_i f=\sum_{z\in\mathbb Z^d}D_{0,i}\tau_z f\), with local \(f\in L^2(\mu)\) and finite vector exchange norm
\[
 \|b\|^2=\sum_i\int \mu(dx)\int\nu(ds')\,
          \phi_i(E_i)q_i(E_i,s_i,s')b_i(x,x')^2 .
\]
Here \(E_i=x_0+x_{e_i}\). For \(v\in\mathbb R^d\), \(J_i=v_i(x_0-x'_0)\), and define
\[
 K_\infty(v)=\tfrac12\inf_{f\ {\rm local}}\|J+\mathscr Df\|^2 .
 \tag{2}
\]
This uses the precise local finite-norm domain of [2]; equivalently take the squared distance to its gradient closure.

On a discrete \(d\)-dimensional torus \(\Lambda_L=(\mathbb Z/L\mathbb Z)^d\), \(L\geq3\), let \(V=L^d\). The canonical equilibrium \(\mu_L^{\rm can}\) is the product of \(V\) independent \(\operatorname{Gamma}(k,1)\) variables. The microcanonical equilibrium \(\mu_L^{\rm mc}\) is their conditional law given \(\sum_z x_z=Vk\), explicitly the law of \(Vk\) times a Dirichlet\((k,\ldots,k)\) vector. This convention makes each microcanonical site have mean \(k\), the canonical mean. The conditional proportion of any pair, given its total and all other energies, is exactly \(\nu\) in both ensembles. We use the same direction-dependent rates on the torus. Conditional interchange symmetry shows reversibility of both ensembles.

For either \(\sigma\in\{{\rm can},{\rm mc}\}\) define the unrestricted equilibrium torus conductivity
\[
 K_L^\sigma(v)=\frac{1}{2V}\inf_{F}
 \sum_{z\in\Lambda_L}\sum_i \int \mu_L^\sigma(dx)\int\nu(ds')\,
   \phi_i(E_{z,i})q_i(E_{z,i},s_{z,i},s')
   [v_i(x_z-x'_z)+D_{z,i}F]^2 ,
 \tag{3}
\]
with \(F\) ranging over all \(L^2(\mu_L^\sigma)\) functions with finite summed exchange energy. No locality or polynomial restriction is imposed at finite volume. Observe that the \(dV\) positive directed descriptions index every undirected nearest-neighbor bond once for \(L\geq3\).

**Theorem 1.** Under (1), for every \(v\),
\[
     K_L^{\rm can}(v)\longrightarrow K_\infty(v),
 \qquad K_L^{\rm mc}(v)\longrightarrow K_\infty(v)
 \qquad (L\to\infty).
 \tag{4}
\]
Convergence holds uniformly on compact sets of \(v\). Each fixed pair of finite local upper and exactly divergence-free lower certificates from [2] gives, for all sufficiently large tori, identical upper and lower objective bounds in the canonical case. For the microcanonical case the corresponding bounds converge to those local infinite-volume objectives, with error \(O(1/V)\) for each fixed pair of certificates. The constants may depend on the certificates, \(k,d,v\), and the bounds in (1). No global finite-size rate for (4) is claimed.

**Theorem 2.** If additionally \(\phi_i(E)=c_i E^\alpha\) with a common exponent \(0\leq\alpha<2k\), and \(q_i\) is independent of \(E\), then for every finite torus
\[
 K_L^{\rm can}(v)=
 \frac{\Gamma(Vk+2+\alpha)}
      {\Gamma(Vk)(Vk)^{2+\alpha}} K_L^{\rm mc}(v).
 \tag{5}
\]
In particular the factor tends to one. For either originally normalized Gaspard–Gilbert hard-particle stochastic kernel, rational \(v\), and positive rational tolerance \(\varepsilon\), there is a terminating algorithm returning a rational interval of length less than \(\varepsilon\) and an integer \(L_0\) such that \(K_\infty(v), K_L^{\rm can}(v),K_L^{\rm mc}(v)\) all lie in that interval for every \(L\geq L_0\). There is no assertion of a feasible running time or explicit universal exponent in \(L\).

The original kernels are the actual normalized kernels in Sasada [3], Eqs. (1.2),(1.3),(1.5), corresponding to shape \(k=1\) for hard disks and \(k=3/2\) for hard spheres, \(\alpha=1/2\). Their exact lower and row bounds for (1) were proved in [2, Section 3]. The lattice dimension \(d\) is distinct from the single-cell mechanical dimension defining \(k\).

## 2. Exact periodization of finite certificates

We recall the density conclusion of [2] explicitly. For every target accuracy one can find a local polynomial \(f\), independent local polynomials \(p_i\), and local polynomial vectors \(h_i,\chi_\ell\) such that
\[
 R_i h_i=0,\qquad H:=\sum_i h_i
 =\sum_{\ell=1}^d(\chi_\ell-\tau_{e_\ell}\chi_\ell),
 \tag{6}
\]
where \(R_i\) is conditional expectation given \(E_i\) and all other sites. Define the conditional positive operator
\[
 T_i p_i=\int q_i(E_i,s_i,s')[p_i(x)-p_i(x')]\nu(ds'),
 \quad r_i=-\phi_i T_i p_i-h_i,
 \quad b_i=D_{0,i}p_i+\frac{D_{0,i}r_i}{\phi_i q_i}.
 \tag{7}
\]
These local flow fields are antisymmetric under exchange of old and new coordinates. Their bond divergence is exactly
\[
 \phi_i(E_i)\int q_i(E_i,s_i,s')b_i(x,x')\nu(ds')=h_i(x).
 \tag{8}
\]
Indeed \(R_i r_i=0\) by symmetry and centering; the divergence of the first gradient is \(-\phi_i T_i p_i\), the second is \(R_i r_i-r_i=-r_i\). Their norms are finite by (1), and their lower objective and the upper objective
\[
    l=\tfrac12(2\langle J,b\rangle-\|b\|^2),\qquad
    u=\tfrac12\|J+\mathscr D f\|^2
 \tag{9}
\]
obey \(l\leq K_\infty(v)\leq u\), with \(u-l\) as small as desired. This is precisely Theorem 1 of [2], whose lower-density input is the weighted Gamma–Laguerre polynomial-divergence theorem [1]. It applies also to heat-bath kernels by taking \(q_i=1\). The convergence theorem, rather than only infinite Hilbert duality, is important for the present argument: we need the pointwise spatial identity (6) for finite local fields.

Fix any such pair of certificates. For \(L\) large enough, embed all their sites in the torus via reduction modulo \(L\). More precisely, take a finite box containing all site supports needed for \(f,\mathscr D_i f,p_i,h_i,\chi_\ell,\tau_{e_\ell}\chi_\ell\), including pair endpoints and all shifted supports touching those endpoints. Take \(L\) larger than twice its diameter plus four, which is a sufficient (not necessary) bound avoiding all distinct-site identifications or accidental support intersections in these local calculations. Let \(f_L\) be the image of \(f\). The global torus corrector
\[
          F_L=\sum_{z\in\Lambda_L}\tau_z f_L
 \tag{10}
\]
is an admissible unrestricted trial of (3): its exchange norm is finite from the polynomial moments of the torus ensembles and the row bound. Its increment at a fixed anchor equals the periodization of \(\mathscr D_i f\). To check this, only shifts whose support touches that pair affect the difference; the embedding bound gives a unique infinite-lattice shift for each such torus shift. Thus the finite-volume upper objective at (10), after division by the torus size, is the local expression in (9) with the torus marginal in place of \(\mu\).

Periodize \(p,h,\chi\) similarly, and define the anchored torus fields by (7) using the actual rate and conditional expectation. Both ensembles have the same conditional Beta pair law, so \(R_i h_i=0\) persists, (8) holds, and (6) periodizes as a polynomial identity on the torus. Translate each anchor field to every positive bond, writing \(b_{z,i}=\tau_z b_i\). The global divergence then vanishes identically:
\[
 \sum_{z,i}\phi_i(E_{z,i})\int q_i(E_{z,i},s_{z,i},s')
      b_{z,i}(x,x')\nu(ds')
 =\sum_z\tau_zH
 =\sum_{z,\ell}\tau_z(\chi_\ell-\tau_{e_\ell}\chi_\ell)=0 .
 \tag{11}
\]
Thus it is a true admissible lower trial for the unrestricted finite problem, not merely orthogonal to periodized local correctors. To verify orthogonality to any admissible \(F\in L^2(\mu_L^\sigma)\), at each bond first center it conditionally as \(g=(I-R_{z,i})F\). The finite exchange norm and the lower bound on \(q\) imply \(\int\phi_i |g|^2<\infty\). Conditional interchange and Cauchy–Schwarz give \(\langle b_{z,i},D_{z,i}F\rangle=-2\int h_{z,i} g\,d\mu_L^\sigma\), with absolute integrability using the inverse weight and finite flow norm. Because \(h_{z,i}\) is a polynomial in ordinary \(L^2\) and \(R_{z,i}h_{z,i}=0\), this equals \(-2\int h_{z,i}F\,d\mu_L^\sigma\). The sum over all bonds is zero by (11). The finite Hilbert lower inequality now gives
\[
 \frac1{2V}\sum_{z,i}\int \mu_L^\sigma(dx)\nu(ds')\,\phi_i q_i
      [2J_{z,i}b_{z,i}-b_{z,i}^2]
 \ \leq\ K_L^\sigma(v)\ \leq\
 \frac1{2V}\sum_{z,i}\int \mu_L^\sigma(dx)\nu(ds')\,\phi_i q_i
      [J_{z,i}+D_{z,i}F_L]^2 .
 \tag{12}
\]
The proof uses only symmetry and (11); it works regardless of a finite-volume spectral gap and regardless of the spatial support of the optimizing \(F\).

By translation invariance, each side reduces to a sum over the \(d\) anchor bonds, with factor \(1/2\). In the canonical case the finite local joint law is exactly the corresponding product Gamma law, hence for all sufficiently large \(L\) the endpoints in (12) are exactly (9). The arbitrarily small gap of (9) proves canonical convergence in (4).

## 3. Microcanonical local comparison for these possibly singular rates

Suppose a fixed local observable uses \(r\) distinct old site energies. Denote their sum by \(S\). Under \(\mu_L^{\rm mc}\), \(V>r\), the marginal density relative to the product Gamma reference of those \(r\) energies is
\[
 R_{V,r}(S)=
 \frac{\Gamma(Vk)}{\Gamma((V-r)k)(Vk)^{rk}}
 e^S\left(1-\frac S{Vk}\right)^{(V-r)k-1}{\bf1}_{\{S<Vk\}}.
 \tag{13}
\]
Indeed the Dirichlet law implies that the \(r\) coordinates together with the sum of the \(V-r\) other coordinates are Dirichlet with parameters \(k,\ldots,k,(V-r)k\); changing to energies and dividing by the product Gamma density gives (13). The new proportion is integrated against \(\nu\) and does not change this marginal comparison.

We record a quantitative form that applies to fixed trials. For every fixed \(r,k\), there are constants \(C,M\) such that for all sufficiently large \(V\) (\(V\geq M\)) and all \(S\geq0\),
\[
 R_{V,r}(S)\leq C e^{S/2},\qquad
 |R_{V,r}(S)-1|\leq \frac C V(1+S^2)e^{S/2}.
 \tag{14}
\]
To prove it, set \(B=Vk\), \(D=rk+1\), and \(g_B=\Gamma(B)/(\Gamma(B-rk)B^{rk})\). The usual fixed-shift gamma-ratio asymptotic gives \(|\log g_B|\leq C_{r,k}/V\), with bounded \(g_B\). This estimate also follows from the Stirling formula with its explicit remainder bound \(|\log\Gamma(y)-(y-\frac12)\log y+y-\frac12\log(2\pi)|\leq1/(12y)\) for \(y>0\), by subtracting the two expressions and expanding \(\log(1-rk/B)\) for large \(B\). For \(S<B\), \(\log R=\log g_B+S+(B-D)\log(1-S/B)\). If \(B\geq2D\), \(\log(1-u)\leq-u\) gives \(\log R\leq C/V+DS/B\leq C/V+S/2\). This proves the first estimate; beyond \(S\geq B\) the density is zero. For \(S\leq B/2\), the elementary bound \(|\log(1-u)+u|\leq u^2\) for \(0\leq u\leq1/2\) shows \(|\log R|\leq C(1+S+S^2)/V\). The inequality \(|e^x-1|\leq |x|(1+e^x)\) and the first bound now prove the second in this range. For \(S>B/2\), use \(|R-1|\leq1+C e^{S/2}\) and \(V^{-1}(1+S^2)\geq c_k>0\) for \(V\geq1\). This proves (14). Constants can be chosen effectively when \(k\) is a fixed positive rational by the displayed Stirling and elementary estimates; no assumption of a computable parameter is needed for ordinary convergence.

Next we verify a domination estimate for the local *objective*, not just the probability marginal. For any fixed \(p,h,f\) as in Section 2, each pair energy \(E_i\) and every energy outside that pair used by the integrand belong to a fixed finite union of sites. This is also true for \(T_i p_i\) and \(D r_i\) from (7): the conditional update changes only the two bond energies, each between zero and their total. If \(S\) is the sum on that finite union, all old and updated polynomial values are bounded by \(C(1+S)^m\) for some fixed constants \(C,m\). In particular
\[
 |T_i p_i|\leq 2 A_i C(1+S)^m,\qquad
 |r_i(x)|+|r_i(x')|\leq C(1+S)^m(1+\phi_i(E_i))
 \tag{15}
\]
almost everywhere. The row bounds apply also to the updated proportion by symmetry; the exceptional sets have measure zero under the appropriate pair measures. For the microcanonical integrals this remains true because the joint law of any fixed finite union has absolutely continuous density (13) when \(V>r\); the conditional beta reference law is unchanged. Thus the unweighted conditional angular integral of the absolute upper objective is bounded by \(C(1+S)^{m'}\phi_i(E_i)\). For the lower trial use the estimate
\[
 \int\nu(ds')\,\phi_i q_i |b_i|^2
 \leq 2\phi_i \int\nu(ds')\,q_i|D_i p_i|^2
       +\frac{2}{\phi_i}\int\nu(ds')\,\frac{|D_i r_i|^2}{q_i}.
\]
By (15), \(q_i\geq a_i\) and the row bound, this is at most
\(C(1+S)^{m'}(\phi_i+\phi_i^{-1})\). Here
\((1+\phi_i)^2/\phi_i\leq 2(1+\phi_i+\phi_i^{-1})\), and the constant term is bounded by the sum of \(\phi_i\) and its inverse. The cross objective is controlled by \(2|J_i b_i|\leq J_i^2+b_i^2\), and \(J_i\) is polynomial in the old and new energies. Combining (1) gives in each case the local bound
\[
 C(1+S)^{m''}\big(E_i^{\alpha_i}+E_i^{-\alpha_i}\big).
 \tag{16}
\]
All exponents \(m,m',m''\) can be taken to be nonnegative integers by enlarging them.

The right side of (16) times \((1+S^2)e^{S/2}\) is integrable in the product Gamma marginal: the pair total has shape \(2k\), independent of the remaining site energies, and \(\alpha_i<2k\) gives integrability at zero; the factor \(e^{S/2}\) leaves exponential decay at infinity. This verifies domination even for the inverse-rate correction and unbounded angular \(q\). Equations (13)–(16) therefore show that each anchored integral in (12) differs from its infinite product counterpart by at most \(C_{p,h,f,v}/V\). The constant can be evaluated or overestimated effectively in the normalized physical examples: the polynomial sup bounds in (15) can be taken as coefficient sums times powers of \(1+S\), the angular constants are explicit in the proof of [2, §3], and the remaining expectation bound in (16) times \((1+S^2)e^{S/2}\) is a finite sum of ordinary Gamma moments of known powers and rate \(1/2\). The density-ratio constants are effective as after (14).

For each target tolerance choose the fixed certificates of (9) with gap less than that tolerance, then take \(V\) large enough in (12) for both endpoints to approach the endpoints in (9). This proves microcanonical convergence in (4). All the variational quantities are squares of Hilbert distances from a vector linear in \(v\) to a fixed closed gradient subspace (take its closure when needed). They are quadratic forms in \(v\). Pointwise convergence on \(e_i,e_i+e_j\) gives coefficient convergence by polarization, hence compact-uniform convergence. The fixed-certificate error and (4) prove Theorem 1.

## 4. Exact radial identity and effective convergence

Suppose the hypotheses for (5) hold. Under canonical equilibrium, the total \(T=\sum_z x_z\) has law \(\operatorname{Gamma}(Vk,1)\). Conditional on \(T\), the vector \(x\) has the distribution \(t y\) with \(t=T/(Vk)\) and \(y\) distributed according to \(\mu_L^{\rm mc}\), independent of \(T\). The bond update commutes with multiplication by \(t\). For any admissible canonical corrector \(F\), define its shellwise scaled corrector \(F_t(y)=t^{-1}F(t y)\). By integrability and disintegration, for almost every \(T>0\) it is in ordinary microcanonical \(L^2\) and has finite summed exchange norm. The canonical objective on this shell equals \(t^{2+\alpha}\) times the microcanonical objective of \(F_t\): current and increment each scale by \(t\), rates by \(t^\alpha\). Thus the canonical infimum is at least \(\mathbb E t^{2+\alpha}K_L^{\rm mc}(v)\).

Conversely, from any admissible microcanonical trial \(G\) define \(F(x)=t\,G(x/t)\) on the canonical configuration space, \(t=\sum x/(Vk)>0\). This is measurable, in canonical \(L^2\) because \(\mathbb E t^2<\infty\), and has finite summed exchange norm because \(\mathbb E t^{2+\alpha}<\infty\). The total \(t\) is unchanged by every exchange, so its canonical objective is exactly \(\mathbb E t^{2+\alpha}\) times the microcanonical objective of \(G\). Taking infimum over \(G\) proves the opposite inequality. Evaluating the Gamma moment gives (5). This assertion is for a common homogeneity exponent, not arbitrary different directional exponents.

For the normalized physical examples, [2, §4] proves that the upper and lower infinite objectives (9) for rational polynomial trials can be evaluated with certified rational error bounds tending to zero. It also proves that one can enumerate rational trials and rational divergence witnesses satisfying (6) exactly, densely enough that their objective gap goes to zero. For given positive rational \(\varepsilon\), use that algorithm to find a trial pair and certified rational endpoints \(a\leq l\leq u\leq b\) with \(b-a<\varepsilon/2\). Choose an effective embedding side length \(L_1\) as in Section 2. Choose an explicit rational bound \(C_*\) for the total fixed-certificate microcanonical comparison error in Section 3, overestimating all computable moment and polynomial constants. Choose \(L_0\geq L_1\) large enough that (14) applies with the fixed support and \(C_*/L_0^d<\varepsilon/4\). Then for every \(L\geq L_0\), the canonical bounds remain \([a,b]\) and the microcanonical bounds are contained in \([a-C_*/L_0^d,b+C_*/L_0^d]\). This enlarged rational interval also contains \(K_\infty(v)\) and has length less than \(\varepsilon\). It is an effective stopping bound and modulus of convergence, not a claimed efficient algorithm or a uniform power-law finite-size rate. This proves Theorem 2.

## 5. Finite equilibrium current variance and the order of limits

We justify its connection to equilibrium finite-volume transport. The variational formula and the variance identity are classical antecedents: see Gaspard–Gilbert [4, §§3–4], their Green–Kubo result from the Helfand moment and Eq. (27), and Sasada [3, Eq. (A.1)]. We include the finite proof to specify the normalization and order of limits.

On a fixed finite torus with either equilibrium law, construct the stationary jump process \(X_t\) with rates (1). The total energy is fixed along a path and finite almost surely; conditional on each total \(T\), the total jump rate is bounded by \(V\sum_i C_iA_i T^{\alpha_i}\). The conditional process is nonexplosive by this bound; the standard construction by bounded-rate jump attempts applies separately to each shell. Null exceptional rate versions in (1) can be defined with the same bounds; stationarity ensures no exceptional set changes the equilibrium process. Its conditional reversible invariant measure is the microcanonical Dirichlet law on that shell. This follows directly from the conditional Beta reversibility and rate symmetry on each bond. Mixing these stationary laws by the canonical distribution of \(T\) gives the canonical stationary process. The conditional generators are bounded self-adjoint negative operators on shell \(L^2\), since symmetry, the row bounds, and Cauchy–Schwarz bound the integral and multiplication parts; the corresponding semigroups are the usual continuous-time Markov jump semigroups.

Let \(A_t\) be the sum of the signed increments \(a_{z,i}(x,x')=v_i(x_z-x'_z)\) over all jumps, keeping the bond mark if needed. Let
\[
 j(x)=\sum_{z,i}\int \phi_i(E_{z,i})q_i(E_{z,i},s_{z,i},s')
                       a_{z,i}(x,x')\,\nu(ds'),\qquad
 Q=\mathbb E\sum_{z,i}\int\phi_i q_i\,a_{z,i}^2\nu(ds').
\]
On a fixed finite shell all rates and increments are bounded in the aggregate, and in the canonical mixture \(Q\) and \(\mathbb E j^2\) are finite by the Gamma moments of \(T\). Likewise \(A_t\) has a finite second moment for each finite \(t\): condition on the shell, dominate the number of jumps by a Poisson count with its bounded total rate and each increment by \(\|v\|_\infty T\), then use Gamma moments. Let \(P_t\) denote the stationary reversible semigroup, with nonnegative self-adjoint operator \(B=-\mathcal L\) and \(P_t=e^{-tB}\). For the canonical mixture these are the direct integral of the bounded shell generators and semigroups; strong continuity follows by dominated convergence on \(L^2\). Stationarity and the jump compensator give \(\mathbb E A_t=0\) and
\[
 \mathbb E A_t^2=tQ+2\int_0^t\mathbb E[A_s j(X_s)]\,ds .
\]
By path reversal under stationarity, every marked jump reverses sign, so
\(\mathbb E[A_s j(X_s)]=-\mathbb E[A_s j(X_0)]
=-\int_0^s\langle j,P_u j\rangle du\).
The last equality uses the conditional compensator and Markov property. Consequently
\[
 \mathbb E A_t^2=tQ-2\int_0^t (t-u)\langle j,P_u j\rangle\,du. \tag{17}
\]
All identities hold also in the canonical mixture, either directly by the stated moment bounds or by disintegration from bounded shells. The spectral theorem gives \(\langle j,P_u j\rangle\geq0\), its spectral measure is nonnegative, and the weighted integral divided by \(t\) increases to \(\int_0^\infty\langle j,P_u j\rangle du\). Since (17) is nonnegative, this integral is finite and at most \(Q/2\). In particular the spectral measure of \(j\) has no mass at zero. Write its integral as \(I=\int_{\lambda>0}\lambda^{-1}d\mu_j(\lambda)\).

For finite-energy \(F\), the sum of its exchange-square norm is \(2\|B^{1/2}F\|_2^2\). This follows for bounded shell generators by symmetry of the jump measure, and in the canonical direct integral by integrating the nonnegative shell identities; the form domain is exactly ordinary \(L^2\) with finite summed exchange norm. By exchange antisymmetry, \(\sum_{z,i}\mathbb E\int\phi_i q_i a_{z,i}D_{z,i}F\,d\nu=-2\langle j,F\rangle\). It holds first on bounded shell data and then by the form Cauchy–Schwarz and ordinary \(L^2\) approximation, or directly by conditional integration since \(\mathbb E j^2<\infty\) and the row bound times the bounded current controls its absolute conditional version by an \(L^2\) polynomial in the total energy. Expanding (3) gives the infimum of \(Q-4\langle j,F\rangle+2\|B^{1/2}F\|_2^2\). The spectral theorem yields exactly \(Q-2I\): the lower bound follows by completing the square against \(B^{-1/2}j\), whose norm squared is \(I\); the upper bound is approached by \(F_\epsilon=(B+\epsilon)^{-1}j\), in \(L^2\) and the form domain, using dominated convergence as \(\epsilon\downarrow0\). Thus from (17)
\[
   \lim_{t\to\infty}\frac{1}{2Vt}\mathbb E A_t^2
     =\frac{Q-2I}{2V}=K_L^\sigma(v).
 \tag{18}
\]
Theorem 1 and (18) give the same limit \(K_\infty(v)\) as \(L\to\infty\) after the long-time limit, in either equilibrium ensemble. The marked additive current includes transfers across the periodic seam; it is not a bounded coordinate moment on a compact torus, so its variance need not saturate. No assertion is made that the limits can be interchanged.

## 6. Scope and references

The periodic equilibrium thermodynamic limit (4) connects the actual unrestricted finite models to the infinite local variational formula. It relies on the constructive density results [1,2] and is not a new derivation of the general variational formula itself. Gaspard–Gilbert [7, Section III, printed p.5, Eqs. (19)–(20)] already defined the finite periodic microcanonical Helfand conductivity and its thermodynamic limit. Their following static-only value in Eq. (21) is not used; Sasada [3] subsequently identified the strict dynamic correction for the actual stochastic kernels. The proof above establishes the ordered periodic limit to the true variational coefficient, not that older static claim or its O(1/V) assertion. Earlier Gaspard–Gilbert [5] obtained numerical infinite-dimensional extrapolations of polynomial upper bounds in the hard-sphere model, and [4] treat finite-size estimates from two-temperature thermostats (Eq. (65) and their numerical study). The latter are *nonequilibrium* steady-state finite systems and are not covered by (4) or (18). Canonical/microcanonical equivalence for fixed local observables is classical; the additional point here is that exact local divergence certificates remain lower bounds even against *arbitrary* finite-volume correctors, and the two-sided approximation makes local equivalence sufficient for comparison of the optimizing global quantities. No general stochastic infinite-volume existence theorem, hydrodynamic limit, material performance, or deterministic billiard derivation is claimed.

[1] B. Stone, *Exact dual polynomial conductivity hierarchies for anisotropic Gamma–Beta redistribution on every Euclidean lattice*, January 1, 2027. Immutable companion, sections 3–7: https://github.com/blakestone-x/math/blob/0373e0ff507233287acb389820f954d04cde2a9f/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101/GammaBeta-AllDimensions-ExactDualPolynomialConductivityHierarchy/paper.md .

[2] B. Stone, *Certified convergence of two-sided conductivity hierarchies for the Gaspard–Gilbert hard-disk and hard-sphere stochastic kernels*, January 1, 2027. Immutable companion, Theorems 1–2 and §§2–4: https://github.com/blakestone-x/math/blob/f86a1f306d019e6c267ffd66499484d2bc6adaff/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101/HardDiskHardSphere-ExactCertifiedTwoSidedHierarchy/paper.md .

[3] M. Sasada, *Thermal conductivity for stochastic energy exchange models*, arXiv:1611.08866v1. https://arxiv.org/pdf/1611.08866 . Eqs. (1.2),(1.3),(1.5),(A.1), Theorem 1.

[4] P. Gaspard and T. Gilbert, *Complementary variational principles for the thermal conductivity of stochastic energy exchange processes*, arXiv:2612.22591v1. https://arxiv.org/abs/2612.22591 . Eq. (27), §§3–4 and Eq. (65), §8.4.

[5] P. Gaspard and T. Gilbert, *Dynamical contribution to the heat conductivity in stochastic energy exchanges of locally confined gases*, arXiv:1611.05809v3. https://arxiv.org/abs/1611.05809 . Sections 3–4.

[6] B. Stone, *Exact convergence of the Thomson lower hierarchy for uniform energy redistribution*, January 1, 2027. https://github.com/blakestone-x/math/tree/990ab8e991937472a42c8ec7bb6d31bc89eae97e/Mathematical-Physics/GaspardGilbert-ThermalConductivity-UniformRedistribution-ExactThomsonLowerHierarchyConvergence-20270101 .

[7] P. Gaspard and T. Gilbert, *A two-stage approach to relaxation in billiard systems of locally confined hard spheres*, arXiv:1111.6272. https://arxiv.org/pdf/1111.6272 . In particular Section III, p.5, Eqs. (19)–(21), the finite periodic microcanonical equilibrium Helfand definition, and Section IV for finite-size numerical studies.
