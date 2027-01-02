# Complete canonical linear bosonic channel order with pure target noise: attenuators, amplifiers and conjugators

## Abstract

We give the exact output-postprocessing order for all finite labeled mode lists of canonical beam-splitter, two-mode-amplifier and phase-conjugating bosonic channels with arbitrary normal environmental noise on the source and arbitrary normal pure environmental noise on the target. The theorem includes correlated multimode environments, mixed canonical types across the mode lists, and no environmental energy assumptions. First, **a mixed-environment source can never simulate a pure-environment canonical target** within the strictly nonzero-gain, nonzero-defect parameter range. For two pure environments, an equal type and gain mode is unrestricted on its noise up to displacement of the joint unchanged-mode block; all other admissible mode comparisons must be loss to smaller loss gain, amplifier to larger amplifier gain, conjugator to smaller conjugator amplitude, or amplifier to conjugator at arbitrary gains. Every other cross-type comparison is impossible. In the admissible nontrivial modes, group them by equality of a scalar environmental transfer ratio: the two environments factorize across these groups and the unchanged block, with pure Gaussian factors having the same covariance within each active group. The proof imports the exact Weyl-multiplier radical disintegration from the preceding anisotropic attenuation theorem, extends it to signed conformal gain matrices, and obtains the full allowed-type table by simple symplectic-defect signs followed by passive product-output rigidity and an elementary moment-free active-mixer covariance obstruction. It yields exact degradability and antidegradability classifications for arbitrary multimode combinations of canonical types with arbitrary normal pure environment. It is not a positive-capacity theorem outside the previously proved subclasses.

## 1. Canonical model and exact statement

Let \(\mathcal H_s=L^2(\mathbb R^s)\) be a fixed finite collection of oscillator modes, with phase space \(\mathcal Z=\bigoplus_{i=1}^s\mathbb R^2\) and standard modewise symplectic form \(\omega\). Use Weyl unitaries
\[
 W(z)W(w)=e^{-i\omega(z,w)/2}W(z+w),\quad W(z)^*=W(-z),
 \qquad
 \chi_\rho(z)=\operatorname{Tr}(\rho W(z)).
 \tag{1}
\]
As throughout [1,2], a normal state is a positive trace-class operator of trace one, without moment assumptions. Define \(Z(q,p)=(-q,p)\), a fixed real anti-symplectic involution in each mode.

For each labeled mode \(i\), select one of the three canonical types below:
\[
 \begin{array}{c|ccc}
 &\text{loss L}&\text{amplifier A}&\text{conjugator C}\\ \hline
 p&0&0&1\\
 c&0<c<1&c>1&c>0\\
 d=1-(-1)^p c^2&1-c^2>0&1-c^2<0&1+c^2>0\\
 q=\mathbf1_{d<0}&0&1&0 .
 \end{array}
 \tag{2}
\]
The scalar \(c\) is the **amplitude** coefficient (its square is the usual loss transmissivity or amplifier intensity gain; for the conjugator it is the square root of the conjugate output intensity factor). The signal and environmental Weyl gain matrices for a canonical type are
\[
 X_i=c_i Z^{p_i},\qquad
 Y_i=\sqrt{|d_i|}\,Z^{q_i},\qquad
 X=\bigoplus_iX_i,\quad Y=\bigoplus_iY_i .
 \tag{3}
\]
All \(X_i,Y_i\) are invertible in the strict ranges (2). Their symplectic forms satisfy \(X_i^T\Omega_i X_i+Y_i^T\Omega_iY_i=\Omega_i\). A canonical linear bosonic channel with environment \(\sigma\) is
\[
 \mathcal C_{X,Y,\sigma}^*(W(z))=\chi_\sigma(Yz)\, W(Xz).
 \tag{4}
\]
These are actual normal CPTP maps, implemented using one independent **pairwise unitary** per labeled signal/environment mode pair, with a possibly correlated arbitrary normal noise state \(\sigma\) across the environmental modes. For \(\mathrm L\) use a beam splitter keeping the transmitted port; \(\mathrm A\) use a two-mode squeezer keeping its amplified port; \(\mathrm C\) use the second (phase-conjugating) port of a two-mode squeezer whose first amplitude gain is \(\sqrt{1+c^2}\). With \(Z\) as above and \(W(q,p)=e^{i(pQ-qP)}\), this yields exactly (3)–(4). The true complement for a pure environment is the collection of the other outgoing ports.

We compare two lists \(j=1,2\) with the same fixed labeled input and output mode count \(s\), but possibly different canonical types and coefficients in each mode. Define \(X_j,Y_j,p_{j,i},q_{j,i},c_{j,i},d_{j,i}\) by (2)–(3), and let the source environment \(\sigma_1\) be **arbitrary normal, possibly mixed**, while the target \(\sigma_2\) is normal pure. Output comparison means
\[
 \mathcal C_{X_2,Y_2,\sigma_2}
          =\mathcal D\circ\mathcal C_{X_1,Y_1,\sigma_1}
 \quad\text{for some arbitrary normal CPTP }\mathcal D
 \tag{5}
\]
on the full receiver system, with no restriction that \(\mathcal D\) be Gaussian, linear or modewise, and no input preprocessing. We exclude \(c=0\) and the unit-defect-zero phase-preserving \(c=1\) from the statement; they have different signal/noise degeneracies.

Call a mode **unchanged** if it has the same canonical type and same amplitude coefficient at source and target. For each changed mode, write
\[
 k_i=c_{2,i}/c_{1,i},\qquad
 \alpha_i=\sqrt{|d_{1,i}|}\,k_i/\sqrt{|d_{2,i}|}.
 \tag{6}
\]
The exact table of allowed nontrivial mode comparisons is
\[
 \begin{array}{c|ccc}
 \mathrm{source}\backslash\mathrm{target}
        &\mathrm L&\mathrm A&\mathrm C\\ \hline
 \mathrm L&c_2<c_1&\text{never}&\text{never}\\
 \mathrm A&\text{never}&c_2>c_1&\text{every }c_2>0\\
 \mathrm C&\text{never}&\text{never}&c_2<c_1 .
 \end{array}
 \tag{7}
\]
Unchanged entries are handled separately. Every allowed changed mode has \(0<\alpha_i<1\). Partition the changed modes into groups \(G\) by equality of the \(\alpha_i\); these groups may in general include several canonical types if their scalar environmental ratios happen to agree. Denote the entire set of unchanged modes by \(I_0\).

**Theorem 1 (canonical pure-target postprocessing order).** A comparison (5) exists if and only if:

(i) The modewise comparison is unchanged or belongs to (7) in every mode.

(ii) The source environment is itself pure, and both states factorize across the partition
\[
 \sigma_j=\sigma_{j,0}\otimes\bigotimes_G\sigma_{j,G},\qquad j=1,2.
 \tag{8}
\]
Here each factor is pure, and the unchanged-block factors \(\sigma_{1,0},\sigma_{2,0}\) are arbitrary normal pure states differing by a displacement.

(iii) In each changed group \(G\), the two factors are pure Gaussian states with the same centered covariance in the fixed physical mode coordinates (their means may differ).

Empty blocks are omitted. In particular **no mixed noise state on the source can be postprocessed to any of these pure-target-noise channels**, even when the target has a very different canonical type or gain. When all modes are phase-preserving loss, this extends the preceding anisotropic pure-to-pure theorem [1] by removing its source-purity assumption. When only one uniform gain is present, it includes the common-transmissivity scalar theorem [2]. Their earlier pure-to-pure attenuation statements are credited, not fresh claims here.

**Corollary 2 (canonical pure-environment degradability, antidegradability).** Let the environment \(\sigma\) be normal pure for one canonical list, and let \(I_b\) denote the loss modes with \(c_i^2=1/2\). Then:

* The channel is degradable if and only if there are no conjugator modes and no loss modes with \(c_i^2<1/2\), and \(\sigma\) factorizes across the balanced block \(I_b\) and the strict groups of equal canonical type and gain, with each strict-group factor pure Gaussian and the balanced factor arbitrary pure but displaced-parity invariant.
* The channel is antidegradable if and only if there are no amplifier modes and no loss modes with \(c_i^2>1/2\), and the analogous factorization across \(I_b\) and strict groups of equal canonical type and gain holds with pure Gaussian strict factors and displaced-parity-invariant balanced factor.

In particular an all-amplifier channel of arbitrary normal pure environment is degradable exactly if its environment factorizes into pure Gaussian equal-amplifier-gain blocks; it is never antidegradable. An all-conjugator channel has the reverse statement. These are statements about arbitrary correlated pure environments, not the familiar restriction to quantum-limited phase-insensitive Gaussian noise. For losses they reduce to exact prior [1]. At full balance they recover the previous arbitrary-normal pure balanced result [3]. No inference of positive quantum capacity merely from non-antidegradability is made.

**Corollary 3.** If comparison (5) is impossible, its infimum error over all normal CPTP postprocessors in any positive mean-signal-energy-constrained diamond norm is strictly positive, even if the supremum is restricted to unentangled inputs without a reference. This includes a mixed-environment source versus a pure-environment target. It is qualitative separation at any fixed positive energy budget, not a numerical universal lower bound.

The rest of this paper proves these assertions. The exact scalar/anisotropic attenuation counterparts [1,2] are essential structural antecedents. Our new steps are the signed conformal-gain table and pure-target maximality, together with their full mixed-type complement consequences.

## 2. Covariant reduction for signed conformal gain matrices

We apply the earlier twirling technique [1,2] in a convention-sensitive form because conjugating channels have anti-symplectic gain. For a real matrix \(L\) on phase space, define its symplectic adjoint \(L^\sharp=\Omega^{-1}L^T\Omega\), so
\[
 \omega(x,Lz)=\omega(L^\sharp x,z).
\]
For a conformal mode matrix \(c Z^p\), this gives \((cZ^p)^\sharp=(-1)^p c Z^p\). In particular a phase-conjugating channel's **state displacement gain** involves \(X^\sharp\), not \(X\); this distinction matters in taking a covariant comparison.

Suppose (5) holds. Define the invertible comparison Weyl gain
\[
 K=X_1^{-1}X_2=\bigoplus_i k_i Z^{r_i},
 \qquad r_i=p_{1,i}\oplus p_{2,i}
 \tag{9}
\]
where \(\oplus\) denotes addition modulo two. All rotations here are the fixed displayed \(Z\) and commute on the same mode; the inverse formula is also valid by matrix order. On states the input displacement relation is
\[
 \mathcal C_j\operatorname{Ad}_{W(x)}
 =\operatorname{Ad}_{W(X_j^\sharp x)}\mathcal C_j
 \tag{10}
\]
by (4). For \(y\in\mathcal Z\), \(X_1^\sharp\) is invertible and \(X_2^\sharp(X_1^\sharp)^{-1}=K^\sharp\). Thus every translated normal CPTP map
\[
 \mathcal D_y=\operatorname{Ad}_{W(-K^\sharp y)}
                 \circ \mathcal D\circ\operatorname{Ad}_{W(y)}
 \tag{11}
\]
still satisfies (5). Take normalized averages of the adjoints of (11) over growing symmetric phase-space boxes and a pointwise ultraweak subnet limit \(\Lambda^*\). This is the compactness argument of [1, Section 2]: UCP limits exist in the product of operator balls, normality of \(\mathcal C_1^*\) preserves its composition identity, and translating a box changes the integral by an operator-norm bound tending to zero (relative symmetric-difference volume). We do not assume \(\Lambda^*\) normal. It has the exact covariance
\[
  \operatorname{Ad}_{W(-y)}\Lambda^*
                  \operatorname{Ad}_{W(K^\sharp y)}=\Lambda^* .
\]
Because \(\omega(K^\sharp y,z)=\omega(y,Kz)\), irreducibility of the Weyl system as in [1] implies
\[
 \Lambda^*(W(z))=f(z)W(Kz),\qquad
 f(0)=1,\quad |f(z)|\le1,\qquad
 \chi_{\sigma_2}(Y_2z)=\chi_{\sigma_1}(Y_1Kz) f(z).
 \tag{12}
\]
The last identity follows by applying the exact channel adjoints; \(X_1 K=X_2\). The characteristic quotient near zero is well defined (only there is it needed), so \(f\) is continuous at zero.

Complete positivity tested on the operator Gram matrix of Weyl vectors as in [1, Section 3] gives
\[
 [f(z_j-z_i)e^{i\Delta(z_i,z_j)/2}]_{i,j}\succeq0,\qquad
 \Delta(z,w)=\omega(z,w)-\omega(Kz,Kw).
 \tag{13}
\]
The defect coefficient on each mode is
\[
 d_{K,i}=1-(-1)^{r_i}k_i^2 .
 \tag{14}
\]
It vanishes exactly in unchanged modes: if zero, \(r_i=0, k_i=1\), so \(p_{1,i}=p_{2,i},c_{1,i}=c_{2,i}\) and the canonical type is identical (because loss vs amplifier is determined by \(c_i\) for \(p_i=0\)). Thus all radical modes are precisely \(I_0\), and all other modes are nondegenerate after rescaling by
\[
 S_{\Delta,i}=\sqrt{|d_{K,i}|}\,Z^{q_{K,i}},\qquad q_{K,i}=\mathbf 1_{d_{K,i}<0}.
 \tag{15}
\]

Apply the exact mixed symplectic-defect representation of [1, Lemma 1]. Its hypotheses are precisely (13), normalization and continuity at zero, and its proof constructs a regular GNS representation, factors the nondegenerate Weyl part by Stone–von Neumann, then disintegrates the commuting radical group's spectral measure into a trace-class-valued positive measure with normal-state density via countably many ordinary matrix-entry Radon–Nikodym derivatives. It does not presuppose normality of the original twirled limit. Thus there exists a probability measure \(\mu\) on the dual inactive phase space and a trace-norm measurable family of normal states \(\eta_x\) on the active nondegenerate modes \(I_q=I_0^c\), such that
\[
 f(z)=\int e^{-i\omega_0(x,z_0)}
           \chi_{\eta_x}(S_\Delta z_q)\,d\mu(x).
 \tag{16}
\]
We use [1]'s exact regular quantum/classical disintegration here; it was proved for arbitrary mode-diagonal defect signs and radical and applies without change to (14). The cases of no active/no inactive modes are the ordinary classical/quantum Bochner specializations.

Set \(u=Y_2 z\), which is valid on all modes because \(d_{2,i}\ne0\). In active modes the environmental signal and noise transformation matrices in (12), (16) become respectively
\[
 A_i=Y_{1,i}K_iY_{2,i}^{-1}=\alpha_i Z^{\ell_i},
 \qquad
 B_i=S_{\Delta,i}Y_{2,i}^{-1}=\beta_i Z^{m_i},
 \tag{17}
\]
where
\[
 \ell_i=q_{1,i}\oplus r_i\oplus q_{2,i},\quad
 m_i=q_{K,i}\oplus q_{2,i},\quad
 \alpha_i=\frac{\sqrt{|d_{1,i}|}\,k_i}{\sqrt{|d_{2,i}|}}>0,
 \quad \beta_i=\frac{\sqrt{|d_{K,i}|}}{\sqrt{|d_{2,i}|}}>0 .
 \tag{18}
\]
On the inactive block \(Y_1KY_2^{-1}=I\). Absorb the fixed invertible scale/sign of \(Y_2\) there into the dual variable of the classical probability measure. We have obtained the exact environmental factorization
\[
 \chi_{\sigma_2}(u)=
 \int e^{-i\omega_0(x,u_0)}\,\chi_{\sigma_1}(Au)\,
               \chi_{\eta_x}(Bu_q)\,d\mu(x),
 \tag{19}
\]
where \(A_i=I\) on \(I_0\). The same symbol \(\mu,\eta_x\) denotes the scaled measure and its measurable density after change of variable. The characteristic phase is a displacement on the inactive block, with minus sign absorbed in its parameter convention. This factorization is a necessary consequence of arbitrary CPTP comparison for arbitrary normal \(\sigma_1,\sigma_2\), and its sufficiency follows by reversing the normal quantum/classical noise construction (as in [1, Section 4]). Only the later purity step restricts the target.

## 3. The environmental passive/active sign dichotomy

For every active mode, let \(s_j=\operatorname{sign}(d_{j,i})=(-1)^{q_{j,i}}\), \(s_K=\operatorname{sign}(d_{K,i})=(-1)^{q_{K,i}}\) and \(\epsilon_K=(-1)^{r_i}\). The signs of conformal symplectic form of \(A_i,B_i\) are \(s_1\epsilon_K s_2\) and \(s_K s_2\). From (14) and the definitions,
\[
 d_{1,i}\epsilon_K k_i^2+d_{K,i}=d_{2,i}.
 \tag{20}
\]
Indeed \(d_{1,i}=1-(-1)^{p_{1,i}}c_{1,i}^2\), so the left-hand side is
\(1-(-1)^{p_{1,i}}\epsilon_K c_{1,i}^2 k_i^2
=1-(-1)^{p_{2,i}} c_{2,i}^2\).
Dividing (20) by the nonzero signed \(d_{2,i}\) gives exactly
\[
 (-1)^{\ell_i}\alpha_i^2+(-1)^{m_i}\beta_i^2=1 .
 \tag{21}
\]
Both coefficients \(\alpha_i,\beta_i\) are positive. There are only three possible sign pairs.

* If both signs are positive, \(\alpha_i^2+\beta_i^2=1\) and \(0<\alpha_i,\beta_i<1\). The environmental transformation on mode \(i\) in (19) is a real nontrivial passive beam splitter, with first output having input gain matrices \(\alpha_i I,\beta_i I\).
* If \((-1)^{\ell_i}=+1,(-1)^{m_i}=-1\), then \(\alpha_i^2-\beta_i^2=1\). It is a nontrivial two-mode squeezer whose amplified output is the kept mode, with positive first-source gain \(\alpha_i>1\) and conjugated second-noise gain \(\beta_i Z\).
* If \((-1)^{\ell_i}=-1,(-1)^{m_i}=+1\), then \(\beta_i^2-\alpha_i^2=1\). It is the same kind of two-mode squeezer with the input roles switched on this mode, keeping the amplified output with gain \(\beta_i>1\) from the selected noise and conjugated source contribution \(\alpha_i Z\).

Both signs negative cannot satisfy (21). The overall physical interpretation of (19) is therefore: prepare the source environment \(\sigma_1\) on all \(s\) modes and the conditional state \(\eta_x\) on active modes; apply the independent pair mixers just listed (swapping the roles of the inputs in the last case); leave the inactive coordinates unchanged; keep the indicated \(s\) outgoing modes and displace the inactive block. These are Gaussian unitaries on the enlarged input with a normal, possibly non-Gaussian noise state. The conditional outputs depend trace-norm measurably on \(x\) because \(\eta_x\) does, channels are trace-norm continuous, and the displacement orbit is trace-norm continuous. They form an actual trace-class mixture, not merely a formal characteristic-function mixture. Its characteristic function is (19), hence its average is \(\sigma_2\) by Weyl uniqueness.

The modewise sign criterion for passive comparison is \(\ell_i=m_i=0\). To verify the exact table (7), use the three canonical sign types
\[
 \mathrm L:(p,q)=(0,0),\qquad
 \mathrm A:(p,q)=(0,1),\qquad
 \mathrm C:(p,q)=(1,0).
 \tag{22}
\]
If source and target have the same type, \(r_i=0\) and \(\ell_i=0\). For loss or conjugator \(q_{2,i}=0\), so \(m_i=0\) requires \(q_{K,i}=0\) or \(k_i<1\) for a changed mode. For amplifier \(q_{2,i}=1\), it requires \(q_{K,i}=1\) or \(k_i>1\). These are the three same-type conditions of (7). Loss/amplifier cross-types have \(r_i=0,q_{1,i}\oplus q_{2,i}=1\), so \(\ell_i=1\) always. Loss/conjugator cross-types have \(r_i=1,q_{1,i}=q_{2,i}=0\), again \(\ell_i=1\). For amplifier/conjugator cross-types \(r_i=1,q_{1,i}\oplus q_{2,i}=1\), so \(\ell_i=0\). The gain \(K_i\) is anti-symplectic, hence \(d_{K,i}=1+k_i^2>0\) and \(q_{K,i}=0\). Thus \(m_i=0\) occurs exactly when the **target** is a conjugator (\(q_{2,i}=0\)), giving amplifier to conjugator at all gains, and the reverse is forbidden. This exhausts the nine entries. We still must prove, using target purity, that active-squeezer sign cases really cannot occur, and that passive cases give precisely the grouped Gaussian condition.

## 4. Pure target implies no squeezer modes and a pure source

We use one elementary active impossibility lemma, strengthening the moment-free position-independence argument from [1,2].

**Lemma 1 (active obstruction without moments).** A nontrivial real two-mode squeezer on any active pair within a product of two pure oscillator subsystems cannot give a product of the full kept and discarded output subsystems. The initial subsystems may have arbitrary internal multimode correlations. The input positions may have infinite variance.

Proof. The two positions on the selected input pair have independent laws \(X,Y\) because the two entire input subsystems are independent. They are nondegenerate: a normal oscillator state has absolutely continuous position distribution, by expanding a trace-class density into pure \(L^2\) states and integrating their squared wave-functions over other coordinates (and summing spectral weights). There are no point masses. The two outgoing positions of the two-mode squeezer are \(c X+dY,dX+cY\), with \(c>1,d>0,c^2-d^2=1\), or with the roles of \(X,Y\) exchanged; the same argument applies either way. Product global outputs would make these two commuting position measurements independent.

Take bounded strictly increasing functions \(f,g:\mathbb R\to\mathbb R\), for example \(\tanh\). Conditional on \(Y=y\) the two random variables \(f(cX+dy)\) and \(g(dX+cy)\) are strictly increasing functions of the nondegenerate \(X\). Their covariance is strictly positive: with \(X'\) an independent copy it equals
\[
 \frac12\mathbb E\big[
 (f(cX+dy)-f(cX'+dy))
 (g(dX+cy)-g(dX'+cy))\big]>0 ,
\]
since the integrand is nonnegative and strictly positive when \(X\ne X'\), an event of positive probability. Their conditional means as functions of \(y\) are nondecreasing, hence have nonnegative covariance by the same independent-copy identity (strict positivity is not needed here). The total covariance formula therefore gives
\[
 \operatorname{Cov}\big(f(cX+dY),\,g(dX+cY)\big)>0 .
\]
Independence of the two output positions would instead give zero covariance for all bounded measurable functions. This contradiction needs no unbounded moments, classical Gaussian characterization, or restriction on other mode pairs. The sign convention for the real two-mode squeezer in Section 3 has positive position coefficients; any simultaneous role exchange has the same form. \(\square\)

This lemma supplies an elementary alternative to the classical Darmois–Skitovich argument used in [1,2]. It is an association inequality for ordinary commuting observables, not a new theorem on arbitrary quantum measurements.

Now suppose (5), with \(\sigma_2\) pure and \(\sigma_1\) arbitrary normal. As noted after (19), \(\sigma_2\) is a probability mixture of conditional mixer output states. For \(\mu\)-almost all \(x\) this conditional state must equal the same pure \(\sigma_2\), by testing the positive mixture against the orthogonal projection onto the complement of its rank-one support. Choose one such \(x\), and take a spectral pure component of the normal state \(\eta_x\) (or scalar vacuum if the active set is empty). Decompose the source state also:
\[
 \sigma_1=\sum_j \lambda_j|\psi_j\rangle\langle\psi_j|,
 \qquad \lambda_j>0
\]
with orthonormal eigenvectors; the sum may be finite or countable. The conditional output is a positive mixture over the independent spectral components of both input densities. Since this conditional output is pure, each component of positive product weight gives that exact same pure output. In particular, **with the selected noise spectral vector held fixed, every source eigenvector \(\psi_j\) yields the same target output** after the chosen inactive displacement. The full mixer is unitary with these two pure input subsystems, so for each \(j\) its global outgoing vector is a pure state whose first marginal is pure; it is therefore a product of the full kept and discarded vectors.

If any mode in (19) is a nontrivial two-mode squeezer (either one of the two opposite-sign cases of Section 3), Lemma 1 applied to that input pair contradicts the global product output. Thus all active modes must have both signs positive, i.e. exactly the allowed table (7).

In this remaining case, the physical environmental mixer is precisely a collection of nontrivial passive beam splitters of amplitudes \(\alpha_i,\beta_i=\sqrt{1-\alpha_i^2}\) and the identity on inactive modes, with one fixed selected pure noise vector on the active subsystem. Apply the **pure-state passive rigidity and block factorization of [1, Section 5]** to the selected input \(\psi_{j_0}\) and this selected noise. Its hypotheses match exactly: arbitrary normal pure vectors, independent active ancilla, real positive diagonal mixing, inactive source modes retained. We recall the core equations to make the dependence on \(\alpha_i\) and the noise state explicit.

Let \(F(e,u)\) denote the source input Bargmann function, inactive variables \(e\) and active variables \(u\), and \(G(v)\) the active pure noise function. The global product output implies
\[
 F(e,Cz-Sw)\,G(Sz+Cw)=H(e,z)J(w),
 \qquad C=\operatorname{diag}(\alpha_i),\ S=\operatorname{diag}(\beta_i).
 \tag{23}
\]
All functions are nonzero entire. Choose local nonvanishing points, differentiate logs, and use the invertible change \(u=Cz-Sw,v=Sz+Cw\) to vary \(e,u,v\) independently. A mixed derivative \(e_\ell,w_j\) makes \(\partial_{e_\ell}\partial_{u_j}\log F=0\), so \(F=F_0(e)F_q(u)\) locally and hence entire (construct each factor from a fixed slice). The \(z_i,w_j\) mixed derivatives give
\[
 -\alpha_i\beta_j(\partial_i\partial_j\log F_q)(u)
 +\beta_i\alpha_j(\partial_i\partial_j\log G)(v)=0 .
\]
These Hessians must be constant, so \(F_q,G\) are Gaussian quadratic exponentials. Symmetry of the two Hessians gives
\[
 (A_G)_{ij}=\frac{\alpha_i/\beta_i}{\alpha_j/\beta_j}(A_F)_{ij},\qquad
 \left(\frac{\alpha_i/\beta_i}{\alpha_j/\beta_j}
      -\frac{\alpha_j/\beta_j}{\alpha_i/\beta_i}\right)(A_F)_{ij}=0 .
 \tag{24}
\]
Bargmann integrability implies complex symmetric quadratic matrices have singular values \(<1\), so these are actual pure Gaussian states. The positive ratio \(\alpha_i/\sqrt{1-\alpha_i^2}\) is strictly increasing in \(\alpha_i\). Therefore cross-group entries vanish between different \(\alpha_i\), and within a common-\(\alpha\) group the source and noise quadratic blocks are identical. The inactive factor remains arbitrary pure. The output quadratic group matrices equal these same blocks by scalar passive mixing inside each group; only means change. These are exactly [1]'s rigorous block-factorization equations and moment-free passive purity proof.

In particular our **fixed selected noise spectral vector is Gaussian on the full active subsystem**, as a product of pure Gaussian factors in the \(\alpha\)-groups. This Gaussianity of the noise is true once any one source spectral component \(j_0\) is paired with it. Hold that selected noise and the selected displacement \(x\) fixed. The environmental mixer now gives an injective normal map of the source density: its characteristic transformation is
\[
 \chi_{\mathrm{out}}(u)=
             e^{-i\omega_0(x,u_0)}\chi_{\mathrm{src}}(Au)\,
                                   \chi_{\eta_{\rm pure}}(Bu_q).
 \tag{25}
\]
The last factor is a Gaussian characteristic function and hence **nowhere zero**, and the phase is nowhere zero. The matrix \(A\) has strictly positive diagonal amplitudes on all active modes and identity on the others; thus it is invertible. Equality of output states therefore implies equality of source characteristic functions on all phase space, hence equality of source densities. In the case with no active modes the same statement follows trivially from the fixed displacement, with scalar noise.

But every positive-weight source eigencomponent \(|\psi_j\rangle\langle\psi_j|\) has the same output for exactly this fixed noise selection and displacement, as established above. Injectivity (25) forces all these rank-one states to be identical. This is incompatible with two distinct orthogonal spectral vectors, so **\(\sigma_1\) itself is pure**. This is the source-purity maximality conclusion of the theorem, which does not assume the original postprocessor was Gaussian and does not require an injectivity property of the original source channel with its unknown noise.

For the now-pure source, (23)–(24) also prove that it factors across \(I_0\) and the groups of equal \(\alpha_i\), with pure Gaussian active factors and arbitrary pure inactive factor. The kept output has the same Gaussian centered covariances in each group and an unchanged inactive factor before displacement. The final selected inactive displacement gives exactly (8) and condition (iii) for the pure \(\sigma_2\). This completes the necessity proof of Theorem 1. In particular it rules out every mixed source at a pure target even for the cross-type amplifier-to-conjugator possibility, where the mere intuitive attenuation order would not capture the comparison.

## 5. Sufficiency

Suppose all conditions of Theorem 1 hold. On the unchanged block let the fixed displacement of \(\sigma_{1,0}\) yield \(\sigma_{2,0}\). In each active group \(G\), all \(\alpha_i=\alpha_G\in(0,1)\) and \(\beta_i=\sqrt{1-\alpha_G^2}\) under the permitted signs. Choose a pure Gaussian noise factor \(\eta_G\) with the common centered covariance of the two source/target factors and mean satisfying
\[
 \alpha_G m_{\sigma_{1,G}}+\sqrt{1-\alpha_G^2}\,m_{\eta_G}
 =m_{\sigma_{2,G}}.
 \tag{26}
\]
A displacement of the same pure Gaussian supplies every mean. The real passive mixer with equal covariance inputs yields exactly that target factor. Tensor the \(\eta_G\)'s to produce one fixed active Gaussian noise. Together with one fixed inactive displacement, this realizes exactly (19) because the environmental signs on the active modes are both positive.

Implement the postprocessing on the actual source output with \(K_i=k_i Z^{r_i}\) on each active mode and noise gain \(S_{\Delta,i}\) from (15). It is an ordinary canonical modewise transformation of the types in (2) (identity times displacement on the unchanged block), with the selected joint Gaussian environmental state; it is therefore normal CPTP. If \(K_i\) is phase-conjugating, its realization uses the appropriate discarded port of an active unitary as per (2); the environmental factorization need not have the same type as the actual comparator. The exact algebraic identities (17)–(21) and the inactive scale choice give the multiplier (12) and hence (4) for the target composition on every input. This proves sufficiency.

It is important that the Gaussian factor partition be by the environmental ratio \(\alpha_i\), not the comparator amplitude \(k_i\) or the source/target gains separately. The actual comparison is allowed to couple modes through the selected Gaussian environment even if their actual comparator type or \(k_i\) varies within one common environmental group. Conversely distinct environmental ratios force the block covariance obstruction of (24).

## 6. The exact (anti)degradability specialization

For a normal pure environment, taking the other outgoing port on each paired unitary gives its true complementary channel, with no additional purification needed. The complement is again a canonical list, after a harmless output parity on the loss complementary ports as in [2]. The modewise conversion is
\[
 \begin{array}{c|c|c}
 \mathrm{original}&\mathrm{complement\ after\ local\ phase}&
     \mathrm{environmental\ phase\ change}\\\hline
 \mathrm L,\ c\in(0,1)&\mathrm L,\ \sqrt{1-c^2}& \text{parity on that noise mode}\\
 \mathrm A,\ c>1&\mathrm C,\ \sqrt{c^2-1}&\text{none}\\
 \mathrm C,\ c>0&\mathrm A,\ \sqrt{1+c^2}&\text{none}.
 \end{array}
 \tag{27}
\]
For loss the discarded amplitude is \(-\sqrt{1-c^2}\) from the signal and \(c\) from the noise; output parity changes the signal to the canonical positive coefficient and flips the noise amplitude. For a two-mode squeezer, the amplified port has symplectic input gain \(c_A I\) and conjugated noise gain \(\sqrt{c_A^2-1}Z\); the complementary port has conjugated input gain \(\sqrt{c_A^2-1}Z\) and symplectic noise gain \(c_A I\). This is exactly (27), including its converse for a chosen conjugating port. These local output phase changes do not change degradability or antidegradability.

Thus the complemented environmental state \(\sigma'\) is the image of \(\sigma\) under parity on precisely the original loss modes, acting as identity on all amplifier/conjugator modes. The actual channels with pure environments are compared under Theorem 1 with this \(\sigma'\).

For degradability (original to its complement), (7), (27) allow loss modes only at \(c^2\ge1/2\), with equality the unchanged balanced modes. All amplifier modes are permitted by the amplifier-to-conjugator line; every original conjugator is forbidden (reverse conjugator-to-amplifier line). In the allowed strict loss modes the environmental ratio \(\alpha_i\) of (6) is \((1-c_i^2)/c_i^2<1\); in the amplifier modes it is \((c_i^2-1)/c_i^2<1\). Within either type, equality of this ratio is equivalent to equality of its gain \(c_i\), but a ratio group can a priori contain both types. Theorem 1 demands a pure Gaussian factor and the same centered covariance in each such active group for \(\sigma\) and \(\sigma'\). Parity in \(\sigma'\) flips both quadratures of the loss subset and leaves the amplifier subset unchanged. Therefore identical covariance holds if and only if all cross-covariance blocks between the loss and amplifier subsets of that group vanish: conjugating the covariance by the block sign changes the sign of exactly these off-diagonal blocks. For a Gaussian state, zero cross-covariance between two subsets means its full Gaussian characteristic function factorizes (also its linear mean terms always factor), hence the state factors across those subsets. Its factors are pure because the whole state is pure. The allowed groups in this specialization therefore reduce exactly to the groups of equal **type and gain**, as stated in Corollary 2. Parity leaves centered covariance of each pure Gaussian same-type factor unchanged (it is either total parity or identity).

On the unchanged balanced loss block \(I_b\), comparison requires \(\sigma_b\) and its total-parity image to differ by displacement (the equal-gain part of Theorem 1). This is exactly displaced-parity invariance, as proved in [2,3]. No Gaussian assumption on this arbitrary pure factor is required. This gives all necessary conditions for degradability and shows their sufficiency by the comparison theorem.

For antidegradability, reverse the comparison in (27). Loss modes now require \(c^2\le1/2\), with \(c^2=1/2\) unchanged. All conjugator modes are permitted because their complements are amplifiers and the amplifier-to-conjugator line is allowed; every original amplifier is forbidden since its complement would be the source conjugator. The strict environmental ratios in this direction are \(c_i^2/(1-c_i^2)\) for strict loss modes and \(c_i^2/(1+c_i^2)\) for conjugator modes (where \(c_i\) denotes the original conjugator amplitude). Both are injective in \(c_i>0\) on their respective ranges. The parity flip is still exactly on loss modes; the same covariance argument refines any shared ratio group to groups of equal type and gain. The balanced block again requires displaced-parity invariance. This proves the complete antidegradability criterion. It also proves the claimed all-amplifier and all-conjugator special conclusions.

For ordinary pure Gaussian attenuators, amplifiers and conjugators with vacuum or appropriately transformed vacuum noise, these familiar directions were part of the classical Gaussian channel classification [4]. The new obstruction is the arbitrary normal pure environment and the forced factorization when different canonical types or gains share a correlated noise state. The comparison theorem, and hence these consequences, permits arbitrary non-Gaussian degrading channels.

## 7. Approximate separation

The qualitative positive-error conclusion for failure of comparison follows by exactly the dense-input and box-average argument of [1,2], which applies to every invertible \(X_j^\sharp\) here. To specify why the hypotheses remain exact, suppose a sequence of postprocessors approaches the target uniformly on all unentangled input states with mean total photon budget \(E>0\). By testing vacuum and mixing any fixed finite-energy state with vacuum using a positive weight, the comparison error tends to zero on that state. Finite-energy states are trace-norm dense among normal states, and CPTP maps are contractions, so the comparison error tends to zero pointwise on all normal states.

For each growing box \(Q_n\), select a sufficiently accurate approximating normal map for the translated orbits of the first \(n\) states of a countable dense normal-state family (these orbits are trace-norm compact over a fixed box because the displacement action is norm-continuous on trace class). A finite net and the common Lipschitz bound on comparison error give a single choice with error at most \(1/n\) uniformly on these orbits. Use the translated normal maps (11), average over \(Q_n\), and take a pointwise ultraweak subnet limit of the UCP adjoints. The comparison identity is now exact on the dense set, therefore on all normal inputs and on bounded tests by normality of the source. Covariance follows from the same operator-norm Følner shift estimate independent of the approximating map. Sections 2–4 therefore force the exact canonical conditions and Section 5 supplies an actual normal comparator. This contradicts assumed impossibility. Hence the infimum error cannot be zero, even without using a reference, proving Corollary 3. No claim of norm compactness of channels or an optimal attained error value is needed.

## 8. Scope and attribution

Caruso and the classical Gaussian-channel literature [4] provide the ordinary one-mode Gaussian type classification, beam-splitter/amplifier compositions and complementary-channel forms. In particular Caruso's thesis [5, printed p. 81 footnote 4] explicitly states composition of two beam splitters or amplifiers with environmental states not necessarily Gaussian as a further environmental mixing. The finite-dimensional quantum Bochner criteria and general linear bosonic channel framework [6] are standard antecedents. The exact arbitrary-normal pure attenuator comparison [2] and its anisotropic extension [1] introduced our covariant-twirl, mixed quantum/classical defect disintegration and passive block arguments, and they are imported explicitly with their hypotheses. The present theorem's distinctive contribution is the **complete sign/type order including arbitrary source mixed noise and pure target noise**, the elementary active position-dependence obstruction and maximality of the pure-noise class, and the resulting arbitrary pure correlated canonical (anti)degradability criteria including the cross-type amplifier-to-conjugator relation. We do not claim the ordinary Gaussian vacuum-direction comparison rules, finite-mode linear CP classification, or balanced parity results as new.

No exact quantum capacity for general non-Gaussian noise has been derived here. In particular, a canonical channel may be neither degradable nor antidegradable; this alone does not imply positive quantum capacity. The preceding fixed coherent/finite-Fock capacity witnesses address particular subsets, not every such channel. Our target statement is entirely channel-comparison structure. It is restricted to the canonical real diagonal conformal gains (2)–(3), on strictly interior nonzero gains and nonzero defects and fixed labeled input/output modes; no arbitrary linear gain with general symplectic mixing, singular noise defect, varying mode counts, or general Gaussian additive-noise channel classification is implied. The actual complement for mixed environments requires a purifying register; the target-pure comparison theorem does not classify those mixed-channel complements.

## References

[1] *Complete anisotropic postprocessing order for pure-environment bosonic attenuation*, January 2, 2027, https://github.com/blakestone-x/math/blob/fbbb52f6ccc2c056ec98f3b0042bae555f33aab1/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-AnisotropicPureBosonicAttenuators-ExactPostprocessingPreorder-ModeDependentDegradabilityBlockRigidity-20270102/proof.md . Its Lemma 1 regular mixed symplectic-defect disintegration and Section 5 passive grouping theorem are the direct antecedent tools.

[2] *Exact postprocessing order of bosonic attenuators with arbitrary normal pure environments*, January 2, 2027, https://github.com/blakestone-x/math/tree/1fb13838ee32e218c3dd31ae1ee0e4d5570feeaa/Mathematical-Physics/CarusoGiovannettiHolevo-CuestaHe-ArbitraryNormalPureBosonicAttenuators-ExactPostprocessingPreorder-DegradabilityAntidegradability-20270102 . Scalar pure-to-pure attenuation comparator and exact approximate separation antecedent.

[3] *Exact single-use quantum-capacity classification at balanced bosonic attenuation with arbitrary normal pure environments*, January 1, 2027, https://github.com/blakestone-x/math/blob/b8c81a29afb92a2918a54e4ebfa9cb0c4fe356c3/Quantum-Information/XiongKimZhaoFei-LamiPlenioGiovannettiHolevo-He-BalancedBosonicAttenuation-ArbitraryNormalPureEnvironment-ExactSingleUseQuantumCapacityParityClassification-20270101/proof.md . Also Z. He, *Antidegradability and observable shadows of balanced bosonic channels*, WRS-P001513 v1, https://worldresearchstate.com/research/papers/WRS-P001513/v/1/paper.pdf .

[4] F. Caruso, V. Giovannetti, A. S. Holevo, *One-mode Bosonic Gaussian channels: a full weak-degradability classification*, New J. Phys. 8, 310 (2006), https://arxiv.org/abs/quant-ph/0609013v2 .

[5] F. Caruso, *Quantum Information transfer over Quantum Channels*, doctoral thesis, printed p. 81 footnote 4, https://ricerca.sns.it/retrieve/e3aacdfe-69b9-4c98-e053-3705fe0acb7e/Caruso_Filippo.pdf#page=87 .

[6] L. Lami, K. K. Sabapathy, A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New J. Phys. 20, 113012 (2018), https://arxiv.org/abs/1806.11042 , Lemmas 2–3. Also J. Cuesta, *A stable quantum Darmois-Skitovich theorem*, arXiv:1902.05298, https://arxiv.org/abs/1902.05298 , Theorem 7, standard passive rigidity credited in [1,2].

Audit record: root, prior, and discovery independently cold HARD on the full 41,419-byte mathematical manuscript, including the signed environmental defect identity, all nine gain types, radical decomposition, moment-free active obstruction, mixed-source purity and cross-type covariance grouping. Prior full live WRS14,045/AIRR5,340 and current primary scope GREEN (no exact canonical comparator/pure-target maximality match; ordinary Caruso environmental composition, Cuesta passive rigidity, and scalar/anisotropic parent proofs fully credited). Exact rational diagnostic PASS 196 signed comparisons + 14 complement cases. Immutable parents pinned. Final changes are references and this receipt only.
