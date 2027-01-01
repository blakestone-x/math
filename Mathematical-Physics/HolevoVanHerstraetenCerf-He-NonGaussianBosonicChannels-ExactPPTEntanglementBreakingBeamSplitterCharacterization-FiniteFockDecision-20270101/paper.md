# Non-Gaussian scalar-gain bosonic channels: exact PPT and entanglement-breaking classifications through beam-splitter states

## Abstract

For an arbitrary normal scalar-gain linear bosonic channel, of any finite number of modes, we identify complete copositivity and entanglement breaking with two concrete properties of a single associated state. Complete copositivity is equivalent to its existence as a normal quantum state; entanglement breaking is equivalent to its being a reduced output of a beam splitter fed by an arbitrary separable state. The transmission of this beam splitter is determined by the scalar gain. This works without moment hypotheses on the noise. A key technical point is that the class of separable-input beam-splitter outputs is actually trace-norm closed, even though neither input energy is bounded: opposite displacements can be removed without changing the observed output, after which tightness of the output Husimi laws gives compactness of the inputs. In one mode we characterize the intersection of this class with each finite Fock cutoff by a finite-dimensional compact convex hull, yielding an exact semialgebraic entanglement-breaking test for all such noise states. At balanced transmission, the two-photon phase-invariant slice agrees with the previously described four-vertex polygon, with a proof covering arbitrary infinite-dimensional inputs, all mixtures, and limits. A strictly Wigner-positive diagonal state on levels 0, 1, 2 gives an elementary explicit PPT but non-entanglement-breaking additive displacement channel, and in fact an explicit open interval of nonunit scalar gains with the same separation. It follows that finite-energy two-mode squeezed inputs can yield PPT entangled outputs of these channels. The previously established strict inclusion of the beam-splitter family inside the Wigner-positive states, and He’s explicit physical non-SOS state, are credited antecedents, not new claims of this paper.

## 1. Setting and exact statements

Let \(R=(Q_1,P_1,\ldots,Q_d,P_d)^T\) be the canonical quadratures, with \([R_j,R_k]=iJ_{jk}\), where \(J\) is the standard symplectic matrix. Write \(W(z)=e^{iz^TR}\), \(z\in\mathbb R^{2d}\), and \(\chi_\rho(z)=\operatorname{tr}(\rho W(z))\). The Weyl relation is \(W(z)W(w)=e^{-iz^TJw/2}W(z+w)\). The displacement \(D(x)\) is chosen so that \(D(x)^*RD(x)=R+x\). A transpose in the harmonic oscillator basis is denoted \(\Theta\); thus \(\chi_{\Theta\rho}(z)=\chi_\rho(Lz)\), with \(L=\operatorname{diag}(1,-1,\ldots,1,-1)\), \(LJL=-J\). Parity is denoted \(\Pi\); it sends \(R\) to \(-R\).

A normal scalar-gain linear channel \(\Phi\) satisfies
\[
 \Phi^*W(z)=f(z)W(gz),\qquad g>0,\quad f(0)=1.
 \tag{1}
\]
The multiplier is continuous: for example divide the continuous output characteristic function of the vacuum by its nowhere-zero input characteristic evaluated at \(gz\). A negative scalar gain is equivalent to its absolute value by an input parity, and a zero scalar gain is a replacement channel. We henceforth use (1). No Gaussian assumption on \(f\) is made.

A CPTP channel is called PPT here if \(\Theta\circ\Phi\) is CP; equivalently \(\Phi\circ\Theta\) is CP. The equivalence follows by transpose conjugation of a CP map (or conjugation of its Kraus operators). In finite or infinite dimension this definition ensures positivity of the partial transpose of every bipartite output; in the infinite-dimensional case the partial transpose is understood through the resulting normal trace-class positive operator. Entanglement breaking (EB) means that every bipartite output is separable, where separable states are the trace-norm closed convex hull of product states.

For \(0<T<1\) let \(U_T\) be the passive beam splitter between two \(d\)-mode systems. The two output quadrature columns are \(\sqrt T R_A+\sqrt{1-T}R_B\) and \(-\sqrt{1-T}R_A+\sqrt T R_B\). Put
\[
 B_T(\sigma,\eta)=\operatorname{tr}_B U_T(\sigma\otimes\eta)U_T^*,\qquad
 {\cal B}_T=\{\operatorname{tr}_B U_T\omega U_T^*: \omega\text{ separable}\}.
 \tag{2}
\]
The product formula is
\[
 \chi_{B_T(\sigma,\eta)}(z)=\chi_\sigma(\sqrt T z)\chi_\eta(\sqrt{1-T}z).
 \tag{3}
\]

**Theorem 1 (classification).** For (1) the following assertions hold.

(i) The channel is PPT if and only if there is a normal density operator \(\tau\) such that
\[
                  f(z)=\chi_\tau(\sqrt{1+g^2}\,z).
 \tag{4}
\]
This state is unique.

(ii) The channel is EB if and only if there is a state \(\tau\in{\cal B}_{1/(1+g^2)}\) satisfying (4). In particular EB implies PPT. The set \({\cal B}_T\) is trace-norm closed for every \(0<T<1\); it is exactly the closed convex hull of the pure-product outputs \(B_T(|u\rangle\langle u|,|v\rangle\langle v|)\).

(iii) If \(g\ne1\), a continuous \(f\) with \(f(0)=1\) defines a normal CPTP channel of the form (1) if and only if \(f(z/\sqrt{|1-g^2|})\) is the characteristic function of a normal state. At \(g=1\) the condition is that \(f\) be an ordinary probability characteristic function. Thus (4) imposes the two conditions in (i) and (iii) when one starts from an arbitrary proposed multiplier rather than an already CPTP channel. For \(g=1\) the conditions say exactly that \(\tau\) is Wigner-positive and that the displacement law is its Wigner probability distribution dilated by \(\sqrt2\).

The gain-dependent characterization, closure, and finite-cutoff theorem below are central. The Gaussian specialization, in contrast, has a classical independent theory: Holevo [1] proved the Gaussian EB decomposition into valid quantum covariances. In the scalar-gain Gaussian case, a centered Gaussian \(\tau\) satisfying (4) has the representation \(B_T(\tau,\tau)=\tau\), and general Gaussian means are obtained using opposite-compatible input means as described in Section 4. Thus the familiar PPT = EB conclusion for this covariant Gaussian class is recovered, without claiming a new Gaussian classification.

**Theorem 2 (finite Fock decision).** In one mode, write \(\mathcal H_N=\operatorname{span}\{|0\rangle,\ldots,|N\rangle\}\), and \(D_N\) for its density operators. For every \(0<T<1\),
\[
 {\cal B}_T\cap D_N
 =
 \operatorname{conv}\left\{
   B_T(|u\rangle\langle u|,|v\rangle\langle v|):
   u\in\mathcal H_j,\ v\in\mathcal H_{N-j},\
   \|u\|=\|v\|=1,\ 0\le j\le N
 \right\}.
 \tag{5}
\]
The right side is a compact finite-dimensional convex set. In particular all density operators in this face have a representation with at most \((N+1)^2\) pure-product terms. At algebraic \(T\), and for algebraically specified entries of \(\tau\in D_N\), membership in (5) is an exactly decidable semialgebraic problem. The same test applies to the EB property in Theorem 1. No assertion of efficient bit complexity is made.

For \(T=1/2\), every state in (5) has a Wigner function of the form \(e^{-|x|^2}\) times a sum of squared moduli of polynomials in the two real phase-space coordinates, up to the fixed positive normalization. At \(N=2\), the diagonal members of (5) are exactly
\[
 p_1,p_2\ge0,\qquad p_1\le\tfrac12,\qquad
                          p_1+2p_2\le1,\qquad p_0=1-p_1-p_2.
 \tag{6}
\]
In particular this result is an equality in the full, trace-norm closed, physically realizable beam-splitter family, not just a comparison among finite Fock inputs.

**Theorem 3 (explicit robust PPT non-EB family).** Let
\[
 \tau_*=\tfrac14 |0\rangle\langle0|
       +\tfrac25 |1\rangle\langle1|
       +\tfrac7{20}|2\rangle\langle2|,\qquad
 f_g(z)=\chi_{\tau_*}(\sqrt{1+g^2}\,z).
 \tag{7}
\]
For every \(g>0\) with
\[
                 \frac9{11}<g^2<\frac{11}{9},
 \tag{8}
\]
(1) with \(f=f_g\) is a normal channel, is PPT, and is not EB. This includes the non-Gaussian additive displacement channel \(g=1\). At this gain its displacement density (Lebesgue measure on \(\mathbb R^2\)) is
\[
 \frac{e^{-|x|^2/2}}{2\pi}
 \left(\frac15-\frac3{10}|x|^2+\frac7{40}|x|^4\right)>0.
 \tag{9}
\]
Every member of (8) gives a PPT entangled output from a two-mode squeezed vacuum of some finite squeezing. The construction is robust in the gain, and the bound-entanglement conclusion concerns entanglement of a finite-energy output, not any asserted positive quantum capacity.

## 2. The channel criterion

We first justify the familiar scalar Weyl positivity test, including its normalization and normality. The operator matrix \([W(z_j)^*W(z_k)]\) is positive. Apply complete positivity of a map \(W(z)\mapsto f(z)W(X^Tz)\) blockwise and conjugate by the block-diagonal Weyl unitaries \(W(X^Tz_j)\). The resulting scalar matrix is
\[
 \left[f(z_k-z_j)\exp\{i z_j^T(J-XJX^T)z_k/2\}\right]_{jk}.
 \tag{10}
\]
It must be positive for every finite list. The quantum and classical Bochner theorems (regular finite-dimensional Weyl systems) give precisely a normal state characteristic function on the nondegenerate symplectic part or a multiplication probability law on the zero symplectic part. Here only the pure cases occur: \(X=gI\), so the difference form is \((1-g^2)J\); for the CP condition of \(\Phi\circ\Theta\), \(X=gL\), so it is \((1+g^2)J\). For a negative nonzero multiple of \(J\), the characterization is equivalent to the positive-multiple case by applying \(L\) to the arguments, which merely transposes the state. The regular quantum Bochner theorem is applicable because \(f\) is continuous and equals one at zero. Normal realization in the Schrödinger representation is a consequence of the finite-mode Stone–von Neumann theorem; alternatively the regular representation of the finite-dimensional Weyl system is an amplification of this representation, and a vector state gives a density operator by partial trace.

For completeness, sufficiency in all these cases is concrete. If \(J-XJX^T=BJB^T\), choose \(B=\sqrt{|1-g^2|}I\) or \(\sqrt{|1-g^2|}L\) according to the sign for \(X=gI\), and \(B=\sqrt{1+g^2}I\) for \(X=gL\). The rows \([X\ B]\) have canonical symplectic Gram matrix and therefore extend to a full real symplectic matrix by choosing a symplectic basis in their symplectic orthogonal complement. A metaplectic implementer with the associated normal environment state gives the asserted multiplier. For \(X=I\) the ordinary Bochner measure gives the channel \(\rho\mapsto\int D(x)\rho D(x)^*\,d\mu(x)\). These constructions are normal channels, and characteristic functions uniquely determine states.

This proves Theorem 1(i),(iii), except the last Wigner formulation, which follows by Fourier inversion of distributions: the Wigner distribution of a trace-class operator has characteristic function \(\chi_\tau\), is a continuous bounded function (displaced parity formula), and is nonnegative with unit mass when \(\chi_\tau\) is an ordinary probability characteristic function. Conversely a nonnegative unit-mass Wigner function has the corresponding probability characteristic. At \(g=1\), scaling the argument by \(\sqrt2\) scales the random quadrature vector by that amount. The Weyl CP criterion used here is also the normal linear-channel criterion in [2]; the exact unit-gain non-Gaussian PPT multiplier statement is already Lemma 4 of Owari et al. [8, Appendix A, p. 18]. We do not claim a new Gaussian or non-Gaussian CP or PPT criterion.

## 3. Compactness modulo opposite displacements

We give details for every finite \(d\) and every fixed \(0<T<1\). They are useful independently of the channel connection.

Let \(\mathscr D\) be the density operators on \(d\) modes with trace norm topology, and \(\mathscr P\) its rank-one states. These are Polish spaces; in particular \(\mathscr P\) is closed since purity \(\operatorname{tr}(\rho^2)\) is trace-norm continuous and equals one precisely for rank one.

The Husimi probability of a state is the coherent-state POVM law, in quadrature coordinates \(x\), with density
\[
 Q_\rho(x)=(2\pi)^{-d}\langle x|\rho|x\rangle,\qquad |x\rangle=D(x)|0\rangle.
\]
Its ordinary characteristic function is \(\chi_\rho(z)e^{-|z|^2/4}\). The factor follows from the overlap formula or coherent-state Fourier transform. Thus \(Q_{B_T(\sigma,\eta)}\) is the law of \(\sqrt T U+\sqrt{1-T}V\) when \(U,V\) are independent random vectors with \(Q_\sigma,Q_\eta\) laws. Also \(Q_{D(a)\rho D(a)^*}\) is the translate by \(a\) of \(Q_\rho\).

We record two elementary compactness facts.

**Lemma 1.** A family of states is relatively trace-norm compact if and only if its Husimi probabilities are tight.

If states are relatively compact, contraction under the fixed quantum measurement gives relative total-variation compactness and hence tightness. Conversely set \(M_R=(2\pi)^{-d}\int_{|x|\le R}|x\rangle\langle x|\,dx\), the coherent-state effect for a ball. It is positive trace class, \(0\le M_R\le I\), and compact. For each \(\delta>0\), tightness gives an \(R\) with \(\operatorname{tr}\rho M_R\ge1-\delta\) uniformly. Choose a finite-rank spectral projection \(P\) of \(M_R\) with \(M_R\le P+\tfrac12(I-P)\). Then \(\operatorname{tr}\rho(I-P)\le2\delta\). The elementary compression estimate
\[
 \|\rho-P\rho P\|_1\le 2\sqrt{\operatorname{tr}\rho(I-P)}
\]
follows by expressing the difference as \((I-P)\rho+P\rho(I-P)\) and applying the Hilbert-Schmidt Cauchy--Schwarz inequality after factoring \(\rho^{1/2}\). Since finite-dimensional compressions lie in a compact ball, this proves total boundedness; \(\mathscr D\) is complete. This proof does not assume an energy bound.

**Lemma 2.** Suppose \(U_j,V_j\) are independent random vectors in Euclidean space for each \(j\), and the laws of \(U_j+V_j\) are tight. There are deterministic vectors \(a_j\) such that the laws of \(U_j-a_j\) and \(V_j+a_j\) are both tight.

Choose \(R_0\) so that \(\mathbb P(|U_j+V_j|\le R_0)\ge 9/10\) for every \(j\). Conditioning on \(V_j\), there is a vector \(a_j\) with \(\mathbb P(|U_j-a_j|\le R_0)\ge 4/5\). Independence gives
\[
 \frac45\mathbb P(|V_j+a_j|>R+R_0)
 \le \mathbb P(|U_j+V_j|>R).
\]
Hence the second translated family is tight. Choose \(R_1\) with \(\mathbb P(|V_j+a_j|\le R_1)\ge4/5\); the same argument with the two variables interchanged now proves tightness of \(U_j-a_j\). The choices are permitted to depend on \(j\) and no moment assumptions are used.

**Proposition 1.** The set
\[
 \mathscr S_T=\{B_T(p,q):p,q\in\mathscr P\}
\]
is trace-norm closed. Its closed convex hull consists precisely of the barycenters of probability measures supported on \(\mathscr S_T\). Every such barycenter is realized by a separable input in (2).

Take a convergent sequence \(B_T(p_j,q_j)\). Its Husimi laws are tight. Apply Lemma 2 to the scaled inputs \(\sqrt T U_j,\sqrt{1-T}V_j\). Translate \(p_j\) by \(-a_j/\sqrt T\), and \(q_j\) by \(a_j/\sqrt{1-T}\). The translations cancel in the first beam-splitter output by (3). By Lemma 1 the translated \(p_j,q_j\) are relatively trace-norm compact. A subsequence converges to pure states \(p,q\), and trace-norm continuity of tensor product, unitary conjugation, and partial trace proves the assertion.

Now let probability measures \(\mu_j\) of finite support in \(\mathscr S_T\) have barycenters \(\rho_j\to\rho\) in trace norm. Let \(P_N\) be the total Fock number cutoff on the \(d\)-mode output. Compactness of \(\{\rho_j\}\cup\{\rho\}\) implies \(\sup_j\operatorname{tr}\rho_j(I-P_N)\to0\) as \(N\to\infty\) (uniformity follows from a finite trace-norm net). Given \(\varepsilon>0\), choose an increasing sequence \(N_\ell\) such that this supremum is at most \(\varepsilon 2^{-2\ell}\). By Markov's inequality, simultaneously for all \(\ell\ge1\),
\[
 \operatorname{tr}s(I-P_{N_\ell})\le2^{-\ell}
\]
holds for \(s\) outside a set of \(\mu_j\)-measure at most \(\varepsilon\sum_\ell2^{-\ell}\le\varepsilon\). The set of states satisfying all these inequalities is trace-norm compact by the compression proof of Lemma 1, and its intersection with the closed \(\mathscr S_T\) is compact. Thus \(\{\mu_j\}\) is tight as a family of probability measures on the Polish space \(\mathscr S_T\). Prokhorov's theorem gives a subsequence weakly convergent to a probability \(\mu\) on \(\mathscr S_T\). For every bounded operator \(A\), \(s\mapsto\operatorname{tr}(As)\) is bounded continuous, so
\[
 \operatorname{tr}(A\rho)=\int_{\mathscr S_T}\operatorname{tr}(As)\,d\mu(s).
\]
The Bochner integral of the trace-class states exists (the space is separable and their norm equals one), hence \(\rho=\int s\,d\mu(s)\). Conversely such a barycenter is in the closed convex hull by approximation of the integrable state-valued function by simple convex combinations.

Finally \(B_T:\mathscr P\times\mathscr P\to\mathscr S_T\) is a continuous surjection between Polish spaces. Its inverse relation has a Borel graph. The standard Jankov--von Neumann measurable selection theorem yields a universally measurable choice of a preimage \((p(s),q(s))\). It is measurable for the completion of \(\mu\), which suffices for a Bochner integral. The normal separable state
\[
                   \omega=\int p(s)\otimes q(s)\,d\mu(s)
\]
is the trace-norm limit of simple mixtures; by bounded linearity its output is \(\rho\). This step is not an assumption that separable states admit countable product decompositions (not true in general). It proves actual realization by a separable density operator rather than only approximate realization.

Every separable input in (2) is itself a trace-norm limit of finite mixtures of pure products, by spectral decomposition of each local state and the definition of separability. Its output belongs to the closed convex hull of \(\mathscr S_T\). The converse was just proved, establishing all claims about \({\cal B}_T\) in Theorem 1. In particular no allowance for escaping common displacements or infinite squeezing is hidden in the definition of the closure.

## 4. Entanglement breaking: necessity and sufficiency

We prove necessity without assuming the existence of an infinite-energy Choi state. The characteristic-function description of teleportation with arbitrary normal resources is antecedent in Marian--Marian [9, §II], and asymptotic teleportation simulation of covariant channels is classical [10]; the closure step below is the additional exact normal-resource argument. Let \(\gamma_r\) be the product of \(d\) two-mode squeezed vacuum pairs, each with squeezing \(r\ge0\). The commuting EPR quadrature vector \(R_A-LR_B\) has centered Gaussian law of covariance \(e^{-2r}I\) in \(\gamma_r\). Thus its characteristic function is \(e^{-e^{-2r}|z|^2/2}\). This follows directly from the usual two-mode squeezing transformation \(Q_A-Q_B\mapsto e^{-r}(Q_A-Q_B)\), \(P_A+P_B\mapsto e^{-r}(P_A+P_B)\), and the independent vacuum variances \(1/2\).

If \(\Phi\) is EB, the normal state \(\omega_r=(\Phi\otimes{\rm id})(\gamma_r)\) is separable. Its transpose in system \(B\) is again a normal separable state. Indeed transpose on each product is an isometry on the second trace class, and a general separable state admits an integral product-state decomposition [3]; the integral after transposition defines a normal state having the transposed matrix coefficients. This argument avoids treating the partial transpose as a bounded map on the entire trace class. Equivalently the integral representation follows from the same barycenter/tightness argument as Proposition 1 applied to the product-state family in the full two-system state space.

Set \(T=1/(1+g^2)\). Apply parity to system \(B\) of \(\omega_r^{\Theta_B}\) and then \(U_T\); let \(\tau_r\) be the first reduced output. It belongs to \({\cal B}_T\). By (1), (3), and the EPR Gaussian law,
\[
 \begin{aligned}
 \chi_{\tau_r}(z)
 &=\operatorname{tr}\omega_r
       [W(\sqrt T z)\otimes W(-\sqrt{1-T}Lz)]\\
 &= f(\sqrt T z)\,
      \operatorname{tr}\gamma_r
       [W(g\sqrt T z)\otimes W(-\sqrt{1-T}Lz)]\\
 &=f(\sqrt T z)\exp\{-\tfrac12 e^{-2r}(1-T)|z|^2\}.
 \end{aligned}
 \tag{11}
\]
We have used \(g\sqrt T=\sqrt{1-T}\). The pointwise limit \(f(\sqrt T z)\) is continuous at zero. The Husimi characteristic functions of \(\tau_r\), obtained by multiplying (11) by \(e^{-|z|^2/4}\), thus converge as \(r\to\infty\). The classical continuity theorem gives a probability limit and tightness (one can take any sequence \(r_j\to\infty\)). By Lemma 1 there is a trace-norm convergent subsequence of \(\tau_{r_j}\). Its limit \(\tau\) is a normal state with \(\chi_\tau(z)=f(\sqrt T z)\). Uniqueness follows from the injectivity of the Weyl characteristic function; the full sequence converges because every subsequence with \(r\to\infty\) satisfies the same compactness and uniqueness. Proposition 1 gives \(\tau\in{\cal B}_T\), proving necessity.

The same proof, with “separable” replaced by “positive after transposition”, also proves the normal-state necessity in the PPT criterion without using quantum Bochner. Here positivity of \(\Theta_B\omega_r\) follows from \(\Theta\circ\Phi\) CP, since transposing the whole positive state obtained by transposing \(A\) gives the stated transpose in \(B\). No beam-splitter membership conclusion is obtained in this latter case.

For sufficiency take first \(\tau=B_T(\sigma,\eta)\) for two normal states. Equation (4) gives
\[
                         f(z)=\chi_\sigma(z)\chi_\eta(gz).
 \tag{12}
\]
For a normal seed \(\beta\) define the covariant phase-space POVM
\[
                  M_\beta(dx)=(2\pi)^{-d}D(x)\beta D(x)^*\,dx.
\]
It is normalized by the Weyl orthogonality relation (weak operator integration). For every input state \(\rho\), its measurement law has characteristic
\[
 \int e^{iz^Tx}\operatorname{tr}[\rho M_\beta(dx)]
                         =\chi_\rho(z)\chi_\beta(-z).
 \tag{13}
\]
One proof uses the Hilbert-Schmidt Wigner overlap formula \(\operatorname{tr}AB=(2\pi)^d\int W_A(y)W_B(y)\,dy\) for self-adjoint \(A,B\); translation of \(W_\beta\) gives convolution with reflection. Initially this can be verified on finite Fock matrices where all integrals are absolutely convergent, then extended to density operators by trace-norm approximation and contraction of measurements. The normalization follows either by the same orthogonality identity or by putting \(z=0\).

Measure \(M_{\Pi\eta\Pi^*}\) and prepare \(D(gx)\sigma D(gx)^*\) on outcome \(x\). Its output characteristic is
\[
 \chi_\sigma(z)\int e^{igz^Tx}\operatorname{tr}[\rho M_{\Pi\eta\Pi^*}(dx)]
      =\chi_\rho(gz)\chi_\sigma(z)\chi_\eta(gz).
\]
Hence this normal measure-and-prepare channel realizes (1),(12). It is EB by its explicit integral representation; on bipartite inputs the same POVM generates an operator-valued distribution on the untouched system, and the product-state integrals give a separable density operator, as in the standard result [1,3].

If \(\tau=\int B_T(p,q)\,d\mu\) is any member of \({\cal B}_T\), average the above measure-and-prepare channels over the measurable preimage pair furnished in Proposition 1. They are trace-norm measurable on all trace-class inputs. For example the map \((\sigma,\beta)\mapsto\) channel output on a trace-class input is trace-norm continuous: the prepared-state difference is at most \(\|\sigma-\sigma'\|_1\); the measurement difference in total variation is at most \(\|\beta-\beta'\|_1\) on a density input by (13)'s POVM definition and the covariant measurement with roles of seed and input swapped. For a general trace-class input use its linear decomposition; bipartite continuity follows from finite sums of simple tensor trace-class operators and the channel contraction. Alternatively the weakly measurable state-valued integrals are Bochner integrals by separability of the trace-class space. The averaged channel is EB and has multiplier (4) by (3). This proves Theorem 1(ii).

For Gaussian states the aside after Theorem 1 should allow nonzero first moments: if \(\tau\) has mean \(m\), use copies with means \(\sqrt T m\) and \(\sqrt{1-T}m\), changing their means by displacements while keeping their common covariance fixed. Their beam-splitter output has mean \(m\) and the same covariance. For centered Gaussian states the direct identical-copy formula holds literally. Thus no nonzero-mean restriction is intended.

## 5. Exact finite Fock faces

Let \(d=1\). We prove a rigidity fact for a pure product with output in \(\mathcal H_N\), which is the reason no infinite-input loophole survives in (5).

Under the Bargmann representation a normalized one-mode vector corresponds to an entire function \(F(z)=\sum_{k\ge0}f_k z^k/\sqrt{k!}\) satisfying \(|F(z)|\le e^{|z|^2/2}\) by Cauchy--Schwarz. Let \(F,G\) represent the two normalized inputs. Writing \(a=\sqrt T\), \(b=\sqrt{1-T}\), the output two-mode wavefunction is, up to a harmless choice of sign of the second output mode,
\[
                   H(x,y)=F(ax-by)G(bx+ay).
 \tag{14}
\]
This follows by transforming creation operators by the beam splitter and extending from finite Fock polynomials to the entire Bargmann functions. If the first reduced state has support in \(\mathcal H_N\), the full output vector has no components with first-mode index \(>N\): these squared norms sum to the reduced probability outside the cutoff. Thus (14) is a polynomial in \(x\) of degree at most \(N\), with entire coefficient functions in \(y\).

At \(y=0\), \(F(ax)G(bx)\) is a nonzero polynomial: neither factor is identically zero, and a product of nonzero entire functions cannot be zero identically. Since \(a,b>0\), both \(F,G\) have only finitely many zeros. Their growth bound is finite order at most two. The finite-zero form of Hadamard factorization for entire functions gives
\[
 F(z)=e^{Az^2+Bz+C}P(z),\qquad
 G(z)=e^{A'z^2+B'z+C'}Q(z)
 \tag{15}
\]
with polynomials \(P,Q\), and complex coefficients. This special case of the factorization theorem follows also by dividing by the finite zero polynomials, taking a holomorphic logarithm of the zero-free entire quotient, and applying the Borel--Carathéodory/Cauchy estimates to the polynomial growth bound on its logarithmic real part.

Since their product at \(y=0\) is a polynomial, exponential multiplication forces
\[
                        a^2 A+b^2 A'=0,\qquad aB+bB'=0.
 \tag{16}
\]
Indeed a polynomial multiplied by \(e^{u x^2+v x}\) is polynomial only when \(u=v=0\), by the logarithmic derivative or growth along complex rays. For each other fixed \(y\), the polynomial factor in (14) is nonzero and leading in \(x\), with degree \(\deg P+\deg Q\) and a nonzero constant leading coefficient independent of \(y\). The exponential factor using (16) has linear coefficient \(2ab(A'-A)y\) in \(x\). It must again vanish for every \(y\). Hence \(A=A'\) and then (16) forces \(A=A'=0\).

In the Bargmann representation a coherent displacement \(D_{\rm coh}(\alpha)\), for displacement complex amplitude \(\alpha\), sends \(P(z)\) to \(e^{-|\alpha|^2/2+\alpha z}P(z-\overline{\alpha})\). Consequently (15) now says each input is a coherent displacement of a finite polynomial vector of degree \(\deg P,\deg Q\); the displacements have amplitudes \(B,B'\). By (16) these displacements cancel in the first beam-splitter output, and the second-mode displacement has no effect on its reduced state. Finally (14) has degree \(\deg P+\deg Q\) in \(x\) after removing the exponential factor, so \(\deg P+\deg Q\le N\). Normalizing the undisplaced vectors does not change the original normalized states. This proves
\[
 \mathscr S_T\cap D_N
 =\bigcup_{j=0}^N
     \{B_T(p,q):p,q\text{ pure},\ \operatorname{supp}p\subset\mathcal H_j,\
                 \operatorname{supp}q\subset\mathcal H_{N-j}\}.
 \tag{17}
\]
Conversely every such finite product conserves total Fock number under the beam splitter, so its first reduced state is in \(D_N\).

If \(\rho\in{\cal B}_T\cap D_N\), Proposition 1 gives a barycentric representation \(\rho=\int s\,d\mu(s)\) on pure-product outputs. For the Fock cutoff projection \(P_N\) on the observed mode,
\[
                           0=\int\operatorname{tr}(I-P_N)s\,d\mu(s).
\]
The nonnegative integrand is zero almost everywhere. Positivity of a density operator then forces \(s=P_NsP_N\) (e.g., the off-diagonal blocks vanish by the positive Cauchy--Schwarz inequality). Thus the representing measure is supported on (17). Its support set is compact, as a finite union of continuous images of products of finite-dimensional unit spheres. Its convex hull is compact in the real affine space of trace-one Hermitian \((N+1)\) by \((N+1)\) matrices. Carathéodory's theorem bounds the required number of points by \((N+1)^2\). Every point of (5) is evidently realized by a separable mixture. This establishes (5), covering arbitrary input energy, arbitrary coherent displacements, arbitrary separable mixtures, and all trace-norm limits.

For the finite exact decision, each pure input of degrees \(j,N-j\) is a vector of complex coefficients on two finite spheres. The passive beam-splitter matrix on total level at most \(N\) has entries that are polynomials in \(a,b\) times square roots of factorial ratios, by expanding the transformed creation monomials. Hence reduced output entries are polynomials in real and imaginary input coefficients with real algebraic constants when \(T\) is algebraic. The existential statement that there exist at most \((N+1)^2\) such normalized pairs, a finite choice of \(j\)'s and nonnegative mixture weights summing to one and matching every real and imaginary entry of \(\rho\), is a finite first-order formula over a real closed field. Real quantifier elimination decides it on algebraic input. No truncation error, infinite quantification, or numerical separability relaxation is present. The complexity may be very large.

## 6. Balanced cutoff consequences and antecedents

At balanced transmission, the Wigner convolution and Hilbert-Schmidt overlap identities give for pure inputs \(p=|u\rangle\langle u|\), \(q=|v\rangle\langle v|\),
\[
 W_{B_{1/2}(p,q)}(x)
       =\pi^{-1}|\langle u,D(\sqrt2 x)\Pi v\rangle|^2
 \tag{18}
\]
in one mode. Here the Wigner function has quadrature coordinates \(x=(q,p)\), so the vacuum Wigner function is \(\pi^{-1}e^{-|x|^2}\), and the numerical constant in (18) is exact: the Wigner convolution at \(\sqrt2x\) has scaling factor 2, and the one-mode overlap formula contributes \(1/(2\pi)\). Formula (18) also directly proves Wigner positivity for all balanced product outputs and hence all separable outputs. In finitely many modes the analogous constant is \(\pi^{-d}\).

For finite Fock vectors in (17), the displacement matrix elements, by normally ordering \(D(\xi)\) with its scalar Gaussian factor, are \(e^{-|x|^2/2}\) times polynomials in \(x_1,x_2\) of total degree at most \(\deg P+\deg Q\). Therefore (18), followed by the finite convex representation (5), proves the claimed finite sum of squared moduli representation. In particular **any** physical finite-Fock Wigner-positive state whose polynomial is not SOS is not even in the full trace-norm closure of separable-input balanced beam-splitter outputs. He [4] gives an explicit rational such state of cutoff five, using a perturbed Motzkin polynomial with strict Wigner positivity and an exact moment-functional certificate against the degree-ten SOS cone. Van Herstraeten et al. [5, §3.1.3 after Eq. (23)] raised the physical non-SOS question, and their physicalization argument also supplies qualitative examples as explained in [4]. We do not claim that non-SOS existence, nor that every SOS state is a beam-splitter state.

The two-photon diagonal face gives an even simpler example, without non-SOS certificates. At \(T=1/2\), the four Fock-product outputs of total input level at most two have diagonal probability pairs
\[
       (p_1,p_2)=(0,0),\ (1/2,0),\ (1/2,1/4),\ (0,1/2).
 \tag{19}
\]
They are obtained from \(|0,0\rangle, |1,0\rangle, |2,0\rangle, |1,1\rangle\), with the swapped inputs giving the same diagonal result. Their convex hull is exactly the polygon (6).

To prove the converse for arbitrary states in the full face, we do not assume that individual product components are phase invariant. By (17), a pure product uses either a vacuum and a vector of degree at most two, or two vectors of degree at most one. In the first case the output expected photon number is at most one, and its one-photon probability is at most one-half, by the usual binomial splitting of the Fock diagonal (the diagonal is unchanged by input coherences within an individual number difference). Explicitly if the input vector has level probabilities \(u_0,u_1,u_2\), observed \(p_1=(u_1+u_2)/2\le1/2\), \(p_2=u_2/4\), and mean \((u_1+2u_2)/2\le1\).

In the second case write the input vectors \(b_0|0\rangle+b_1|1\rangle\), \(c_0|0\rangle+c_1|1\rangle\), with \(x=|b_1|^2,y=|c_1|^2\). The one-photon probability at balanced transmission is
\[
 p_1=\tfrac12|b_1c_0+b_0c_1|^2\le\tfrac12,
\]
by Cauchy--Schwarz of the two normalized vectors (the term from \(|1,1\rangle\) vanishes by the balanced Hong--Ou--Mandel identity). The output mean is at most \((x+y)/2+\sqrt{x(1-x)y(1-y)}\le1\), because \(xy\le1\) and \(\sqrt{(1-x)(1-y)}\le(2-x-y)/2\). These inequalities remain true under every convex mixture and need only the output diagonals. They give (6) and establish equality with (19). The original four-vertex polygon and strict inclusion in Wigner-positive states were described already by Van Herstraeten--Cerf [6, §III.D, pp.8--9, Eqs. (33)--(37)]. The present argument supplies the general infinite-input Bargmann reduction, control of arbitrary mixtures and closure, and a direct proof on diagonal probabilities not requiring phase invariance of each mixture term. We credit [6] for the polygon and the strict-inclusion observation.

More generally, for any \(T\in(0,1)\) and \(s\in{\cal B}_T\cap D_2\),
\[
                          \operatorname{tr}(\hat n s)
                          \le 2\max(T,1-T).
 \tag{20}
\]
Indeed a vacuum and degree-two vector give mean \(\le2\max(T,1-T)\) by photon-number conservation and the first moments of a vacuum; two degree-one vectors with \(x,y\) as above give mean
\[
 T x+(1-T)y+
 2\sqrt{T(1-T)}\operatorname{Re}(\overline{b_0}b_1\,c_0\overline{c_1})
 \le T x+(1-T)y+T(1-x)+(1-T)(1-y)=1,
\]
using \(xy\le1\) and \(2uv\le u^2+v^2\). The inequality is independent of all phases. Equation (5) extends it to all mixtures. This explicit gain-dependent bound will exclude the family in Theorem 3.

## 7. A robust PPT non-EB channel with an explicit multiplier

For the state \(\tau_*\) in (7), use the standard diagonal Fock Wigner formula in quadrature coordinates \(x\), with \(t=|x|^2\):
\[
 W_{\tau_*}(x)=\pi^{-1}e^{-t}
  \left\{\tfrac14-\tfrac25 L_1(2t)+\tfrac7{20}L_2(2t)\right\}
 =\pi^{-1}e^{-t}\left(\tfrac15-\tfrac35 t+\tfrac7{10}t^2\right).
 \tag{21}
\]
Here \(L_1(u)=1-u\) and \(L_2(u)=1-2u+u^2/2\). The quadratic is strictly positive on the real line: its discriminant is \(-1/5\) and its minimum is \(1/14\). It integrates to one with the indicated Gaussian factor. Thus scaling this probability density by \(\sqrt2\) gives (9), a normal additive channel. Its PPT property follows from (4).

For arbitrary gain \(g\), Theorem 1 gives PPT for (7) whenever the resulting map is CPTP. If \(T=1/(1+g^2)\) and \(g\) satisfies (8), then \(\max(T,1-T)<11/20\). But \(\tau_*\) has mean photon number \(11/10\). It is excluded from \({\cal B}_T\) by (20), and hence the channel is not EB. This is a strict obstruction in the full closed set, not an approximate finite-dimensional test.

It remains to prove normal complete positivity for \(g\ne1\) in (8). We establish it on the larger region \(1/3\le g^2\le3,\ g\ne1\). Put
\[
 r=\frac{1+g^2}{|1-g^2|}\ge2,\qquad s=|z|^2/2.
\]
The Fock characteristic formula \(\chi_{|j\rangle\langle j|}(z)=e^{-s/2}L_j(s)\) gives the desired scaled characteristic of Theorem 1(iii):
\[
 f_g(z/\sqrt{|1-g^2|})=
       e^{-rs/2}\left(1-\tfrac{11}{10}rs+\tfrac7{40}r^2s^2\right).
 \tag{22}
\]
We show (22) is a normal diagonal state characteristic by constructing its level probabilities. This is a specific phase-space rescaling positivity calculation within the general Narcowich--Wigner spectrum theory already developed by Bröcker--Werner [11] and Frigerio et al. [12, Appendix A.2, Eqs. (A20)--(A26), vacuum--two-photon discussion]; we do not claim Fock-rescaling positivity itself as a new framework. Write \(\lambda=(r+1)/2>1\) and
\[
 I_n(\lambda)=\int_0^\infty e^{-\lambda s}L_n(s)\,ds
              =(\lambda-1)^n/\lambda^{n+1}.
\]
The last identity follows by integrating the Laguerre generating function or the finite polynomial. Orthogonality \(\int_0^\infty e^{-s}L_m(s)L_n(s)\,ds=\delta_{mn}\) gives the expansion coefficients
\[
 q_n= I_n(\lambda)+\tfrac{11}{10}r I_n'(\lambda)
                     +\tfrac7{40}r^2 I_n''(\lambda).
 \tag{23}
\]
Set \(u=n/(\lambda-1)-(n+1)/\lambda\), \(u'=-n/(\lambda-1)^2+(n+1)/\lambda^2\). Then \(q_n/I_n=1+(11/10)ru+(7/40)r^2(u^2+u')\). With \(y=4n/r\), direct algebra yields
\[
 \frac{q_n}{I_n}
 = \frac{
  7r^4y^2+(-12r^4+28r^3-44r^2)y
   +8r^4-24r^3+64r^2-88r+40}
       {40(r-1)^2(r+1)^2}.
 \tag{24}
\]
The discriminant of the numerator as a quadratic in \(y\) is
\[
                       -16r^4(5r^4-3r^2-51).
\]
For \(r\ge2\) the bracket is at least 17 and increasing; the leading coefficient is strictly positive and the denominator is strictly positive. Therefore \(q_n>0\) for every \(n\ge0\). Moreover \(\sum_{n\ge0} I_n(\lambda)=1\) by the geometric series. It and its first two derivatives converge locally uniformly in \(\lambda>1\), since the terms are bounded by a geometric sequence times a quadratic in \(n\) on each compact parameter interval. Consequently (23) sums to one. 

Thus \(\rho_r=\sum_n q_n|n\rangle\langle n|\) is a normal state. By completeness of Laguerre polynomials in \(L^2(e^{-s}ds)\), its characteristic agrees with (22). To spell out the equality, the function \(e^{-(r-1)s/2}(1-(11/10)rs+(7/40)r^2s^2)\) lies in \(L^2(e^{-s}ds)\) and has the coefficients (23), by integration and differentiation. Hence its Laguerre expansion converges there; multiplying by \(e^{-s/2}\) gives equality in \(L^2(ds)\). Independently the series of state characteristics \(\sum_n q_n e^{-s/2}L_n(s)\) converges uniformly on \(s\ge0\), since each diagonal unitary expectation has modulus at most one and the \(q_n\)'s sum to one. Continuity lifts almost-everywhere equality to all \(s\). Theorem 1(iii) now proves normal CP. At \(g=1\) we already verified normal CP using (21). Equation (8) lies inside the larger region, so the whole claimed family is CPTP.

Finally, the TMS proof of Theorem 1(ii) shows more than failure of EB in the abstract. If a sequence of arbitrarily large finite squeezing values \(r_j\to\infty\) gave separable outputs, (11) and Proposition 1 would force \(\tau_*\in{\cal B}_T\), contradicting (20). Thus every sufficiently large finite squeezing gives a nonseparable output. Complete copositivity makes its partial transpose positive, i.e., the output is PPT entangled. The environment state \(\rho_r\) used for the CP realization in the preceding paragraph has geometric tails times a quadratic, so it also has finite number moments for each fixed finite \(r\). The additive density at \(g=1\) is a Gaussian times a polynomial and has all finite moments. No infinite input energy is needed for the entanglement conclusion, although we do not give an explicit squeezing threshold or a distillation-rate claim.

## 8. Scope and sources

The earlier beam-splitter and Wigner-positive-state work is essential context. Van Herstraeten--Cerf [6] gave the balanced pure-product construction and the strict-inclusion polygon, including the intended finite Fock reduction. He [4] gave the explicit physical non-SOS cutoff-five state from the 2025/26 program [5]. We use these as antecedents, not as novelty claims. Our contributions are the exact general scalar-gain channel-state equivalence with the full (actual, closed) separable-input beam-splitter family; independent infinite-dimensional closure and finite-Fock-face rigidity covering arbitrary separable mixtures and limits; exact finite algebraic EB decision on every cutoff; and the explicit robust non-Gaussian PPT/not-EB gain family. The Gaussian CP and EB criteria are classical. No classification for arbitrary real matrix \(X\) or every possible non-Gaussian state is asserted. The gain in (8) is a sufficient interval for this explicit example, not a claim of the optimal interval.

[1] A. S. Holevo, *Entanglement-breaking channels in infinite dimensions*, Problems of Information Transmission 44 (2008), 171--184, arXiv:0802.0235. https://arxiv.org/abs/0802.0235 . Gaussian EB criterion and general measure-and-prepare representation.

[2] L. Lami, K. K. Sabapathy and A. Winter, *All phase-space linear bosonic channels are approximately Gaussian dilatable*, New Journal of Physics 20 (2018), 113012, arXiv:1806.11042. https://arxiv.org/abs/1806.11042 . Standard Weyl multiplier CP criterion.

[3] A. S. Holevo, M. E. Shirokov and R. F. Werner, *Separability and entanglement-breaking in infinite dimensions*, arXiv:quant-ph/0504204. https://arxiv.org/abs/quant-ph/0504204 . Integral product-state representations and EB.

[4] Z. He, *An explicit rational certificate for a physical Wigner-positive non-SOS state*, WRS-P006067-v1 (10 December 2026). Direct manuscript: https://worldresearchstate.com/research/papers/WRS-P006067/v/1/paper.pdf . The exact state and SOS certificate are already his work.

[5] Z. Van Herstraeten, J. Davis, N. C. Dias, J. N. Prata, N. J. Cerf and U. Chabaud, *Extreme non-negative Wigner functions*, arXiv:2512.14831, §2.2 Definition 1, §3.1.2--3.1.3. https://arxiv.org/abs/2512.14831 . The beam-splitter polynomial square family and the physical non-SOS question discussed before the direct prior [4].

[6] Z. Van Herstraeten and N. J. Cerf, *Quantum Wigner entropy*, Physical Review A 104 (2021), 042211; arXiv:2105.12843, §III.A Eq. (22), §III.D Eqs. (33)--(37), Fig. 6. https://arxiv.org/abs/2105.12843 . Balanced beam-splitter outputs, two-Fock diagonal polygon and strict-inclusion observation.

[7] Z. Van Herstraeten and N. J. Cerf, *Wigner entropy conjecture and the interference formula in quantum phase space*, arXiv:2411.05562. https://arxiv.org/abs/2411.05562 . Wigner entropy for the beam-splitter-state family (distinct from the channel classification and finite-face closure proved here).

[8] M. Owari, M. B. Plenio, E. S. Polzik, A. Serafini and M. M. Wolf, *Squeezing the limit: quantum benchmarks for the teleportation and storage of squeezed states*, New Journal of Physics 10 (2008), 113014, arXiv:0808.2260. https://arxiv.org/abs/0808.2260 . Appendix A Lemma 4 explicitly already gives the unit-gain PPT multiplier characterization; their benchmark compares measures-and-prepares with the larger time-reversible class.

[9] P. Marian and T. A. Marian, *Continuous-variable teleportation in the characteristic-function description*, Physical Review A 74 (2006), 042306, arXiv:quant-ph/0607087. https://arxiv.org/abs/quant-ph/0607087 . Arbitrary resource characteristic-function factorization.

[10] S. Pirandola, R. Laurenza, C. Ottaviani and L. Banchi, *Fundamental limits of repeaterless quantum communications*, Nature Communications 8 (2017), 15043. https://doi.org/10.1038/ncomms15043 . Teleportation covariance and asymptotic Choi-state simulation in continuous variables.

[11] T. Bröcker and R. F. Werner, *Mixed states with positive Wigner functions*, Journal of Mathematical Physics 36 (1995), 62--75. Narcowich--Wigner spectra and nonnegative Wigner states.

[12] M. Frigerio, Z. Van Herstraeten, H. Herbi, J. Davis, N. C. Dias, J. N. Prata, M. Walschaers and U. Chabaud, *Unifying entanglement and nonclassicality via the Narcowich--Wigner spectrum*, arXiv:2611.03544v2 (22 December 2026), https://arxiv.org/abs/2611.03544v2 . Actual Appendix A.2 treats rescaling positivity, Fock-basis coefficients and the vacuum--two-photon family, building on [11]. This directly precedes the rescaling methodology of Section 7; it does not give our exact channel EB characterization or finite Fock-face criterion.

The accompanying arithmetic diagnostic `NonGaussianPPTEntanglementBreakingGainDiagnostic-20270101.py` and result `NonGaussianPPTEntanglementBreakingGainDiagnostic-20270101.txt` independently check the exact Wigner quadratic, discriminant, Laguerre coefficient identity, and non-EB gain endpoints by rational symbolic algebra. They are not a substitute for the analysis.

Proof and scope receipt: two independent cold mathematical reviews reconstructed the full proof, including closure, opposite-displacement compactness, TMS and covariance-measurement signs, arbitrary-input finite Fock rigidity, diagonal face and exact gain-family coefficients. The accompanying rational diagnostic was independently replayed with exact matching result. Direct primary old and 2025/26 sources [1--12] were checked, including the actual cutoff-two argument and the recent Fock rescaling antecedent [12]. Raw WRS and AIRR screening, targeted current literature, and fresh recursive own-repository screening at main 40fa8ba (87,088 paths) found the credited antecedents but not the scalar-gain EB characterization or full finite-face closure. No priority claim beyond this precise scoped comparison is made.
