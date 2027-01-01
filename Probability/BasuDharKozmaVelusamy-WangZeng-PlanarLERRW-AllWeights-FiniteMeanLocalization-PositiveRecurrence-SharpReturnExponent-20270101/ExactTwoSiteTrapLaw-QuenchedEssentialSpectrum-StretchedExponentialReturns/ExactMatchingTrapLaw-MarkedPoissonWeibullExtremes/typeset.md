# Exact matching laws and a marked Poisson extreme process for two-site traps in planar linearly edge-reinforced random walk

Blake Stone — January 1, 2027

## Abstract

For every initial weight \(a>0\) in the localized planar linearly edge-reinforced random walk, the exceptionally strong two-site traps form an exact one-dependent hard-core process on the edge line graph, with a multivariate matching-polynomial probability generating function. Even traps on adjacent but vertex-disjoint edges have independent deficits, while sufficiently strong traps sharing a vertex are mutually exclusive. Conditional on the exact occupied matching, the active deficit marks are independent truncated copies of the one-edge law, and their endpoint potential marks are independent Gamma variables. We obtain the marked Poisson limit of extreme two-site traps, including location, orientation, deficit, endpoint potentials and the original Gamma conductance, and the exact Weibull limit of the smallest deficit in any fixed-shape growing region. For a fixed scaled cutoff the entire rare labeled marked process is within \(O(R^{-2})\) total variation of its independent version in a region of lattice diameter of order \(R\) and area of order \(R^2\). The normalized-edge independence theorem of Ding and the abstract one-dependent hard-core/matching-polynomial laws are credited; the new result identifies the exact marked process arising from these reinforced-walk transition traps and its extreme law. We do not infer an exact extreme law for multi-site traps or the optimal quenched first-return exponent.

## 1. Setting and the one-edge law

Let \(a>0\), and work with the joint localized pinned field of [1,2] on the nearest-neighbor graph of \(\mathbb Z^2\), with \(o=0\). The edge weights \(W_e\) are iid \(\operatorname{Gamma}(a,1)\), the potential is \(\beta_x>0\), and \(U_x>0\) is the pinned field with \(U_o=1\). The reversible mixing chain of the linearly edge-reinforced random walk has conductance \(c_{xy}=W_{xy}U_xU_y\), stationary numerator \(\pi_x=\sum_y c_{xy}\), and transition probabilities
\[
 p_{xy}=c_{xy}/\pi_x.
\]
Localization in [1] ensures the total stationary mass is finite; the field equation in the same joint law is
\[
 2\beta_xU_x=\sum_{y\sim x}W_{xy}U_y,\qquad x\ne o.
\]
Thus for every undirected edge \(e=\{x,y\}\) with both endpoints different from \(o\),
\[
 \rho_e=\frac{W_e}{2\sqrt{\beta_x\beta_y}},\qquad
 D_e=1-p_{xy}p_{yx}=1-\rho_e^2\in(0,1).
 \tag{1}
\]
The quantity \(D_e\) is called its two-site deficit: when it is small, the transition product for bouncing between the two sites is close to one. We exclude edges touching the pin whenever claiming an equality with the discrete transition product. The normalized field itself is defined on all edges.

The exact single-edge law [3, Theorem 1], using the Sabot–Tarrès–Zeng potential density and the finite Gamma normalization underlying Ding [D], is
\[
 \rho_e^2\stackrel d=B_1B_2,\qquad
 B_1\sim\operatorname{Beta}(a/2,3a/2+1/2),\quad
 B_2\sim\operatorname{Beta}((a+1)/2,3a/2),
 \tag{2}
\]
where the two Beta variables in this representation are independent. Put
\[
 q=2a+\tfrac12,\qquad \zeta=3a+\tfrac12,\qquad
 c_a=\frac{\Gamma(q)^2}
   {\Gamma(a/2)\Gamma((a+1)/2)\Gamma(\zeta+1)} .
 \tag{3}
\]
Then the deficit law \(F(u)=\Pr(D_e\le u)\) satisfies
\[
 F(u)\sim c_a u^\zeta\quad(u\downarrow0).
 \tag{4}
\]
This constant is the beta-simplex integral in [3, §2.2]. We take (2)–(4) as already proved: they are not new single-edge assertions of this companion. Our additional input is a stronger joint independence property for every vertex-disjoint collection, not just sufficiently separated pairs.

## 2. Joint Gamma normalization and matching independence

We give a direct derivation for arbitrary finite sets of vertices of the infinite potential law, including vertices with no external edges. This also explains exactly how Ding's prior finite-graph independence theorem carries into the joint torus limit.

Let \(S\subset\mathbb Z^2\) be finite and nonempty. Its internal edges are \(E(S)\), and for each \(x\in S\) write \(b_x=a(4-\deg_S(x))\), where \(\deg_S(x)\) counts its internal nearest neighbors. Conditional on all edge weights, \((\beta_x)_{x\in S}\) has the law
\[
 H_S=2\operatorname{diag}\beta-W_S,\quad
 d\nu_S^{W_S,\eta}
 =(2/\pi)^{|S|/2}
 {\bf1}_{\{H_S>0\}}
 \frac{\exp(-\tfrac12{\bf1}^{\mathsf T}H_S{\bf1}
       -\tfrac12\eta^{\mathsf T}H_S^{-1}\eta
       +\eta^{\mathsf T}{\bf1})}{\sqrt{\det H_S}}
 \prod_{x\in S}d\beta_x,
 \tag{5}
\]
with \(W_S\) the symmetric adjacency restricted to \(S\) and \(\eta_x=\sum_{y\notin S:y\sim x}W_{xy}\). The circular constant in \((2/\pi)^{|S|/2}\) is unrelated to the stationary numerator. This is the standard finite marginal law [4,5], also justified in the joint limit in [3, §1]: its Laplace transform depends only on the incident weights, and the same exact finite-coordinate joint marginal holds on large tori and hence in the subsequential limit. The random internal weights and the external sums \(\eta_x\) are independent; for \(b_x>0\), \(\eta_x\) is Gamma\((b_x,1)\), while for \(b_x=0\) it is exactly zero. Indeed the outside-edge sets of different vertices in \(S\) are disjoint as sets of edges, irrespective of whether they share an external endpoint.

Change variables \(u_x=2\beta_x\), \(w_e=W_e\) for \(e\in E(S)\). Multiply (5) by the Gamma densities of the internal weights \(w_e\) and the nonzero external sums. The terms \(\exp(\sum_{e\in E(S)}w_e)\) in \(\exp(-{\bf1}^{\mathsf T}H_S{\bf1}/2)\) exactly cancel the Gamma factors \(\exp(-\sum_e w_e)\); the terms \(\exp(\sum_x\eta_x)\) cancel the external Gamma factors \(\exp(-\sum_x\eta_x)\). Up to a positive constant depending on \(S,a\), the remaining joint density is therefore
\[
 {\bf1}_{\{H_S>0\}}
 (\det H_S)^{-1/2}e^{-\sum_xu_x/2}
 \prod_{e\in E(S)} w_e^{a-1}
 \prod_{x:b_x>0}\eta_x^{b_x-1}
 e^{-\eta^{\mathsf T}H_S^{-1}\eta/2}.
 \tag{6}
\]
It is a density with respect to \(du\,dw\) and the \(d\eta_x\) on coordinates with \(b_x>0\); the zero-external coordinates remain fixed at zero. The factor \(2^{-|S|}\) from changing \(d\beta\) to \(du\) is absorbed in the constant.

Normalize each internal weight by
\[
 w_{\{x,y\}}=\rho_{\{x,y\}}\sqrt{u_xu_y}.
\]
For fixed \(u\) the Jacobian of this weight change is \(\prod_{\{x,y\}\in E(S)}\sqrt{u_xu_y}\). Write \(R_S\) for the symmetric matrix with off-diagonal internal entries \(\rho_e\) and zero diagonal, and \(J_S=I-R_S\), so
\[
 H_S=\operatorname{diag}(\sqrt u)\,J_S\,\operatorname{diag}(\sqrt u).
\]
Consequently \(H_S>0\) is exactly \(J_S>0\), independently of \(u\), and \((\det H_S)^{-1/2}=(\prod_xu_x^{-1/2})(\det J_S)^{-1/2}\). For each \(b_x>0\) also change \(\eta_x=\sqrt{u_x}\,z_x\); set \(z_x=0\) if \(b_x=0\). Its density power and Jacobian contribute \(u_x^{b_x/2}\), and its exponent becomes \(-z^{\mathsf T}J_S^{-1}z/2\). The internal-weight powers including their Jacobians contribute \(u_x^{a\deg_S(x)/2}\) at vertex \(x\). Combining the powers yields
\[
 u_x^{-1/2+a\deg_S(x)/2+b_x/2}=u_x^{2a-1/2}=u_x^{q-1}.
\]
When \(b_x=0\), the same identity holds with no external variable, since then \(\deg_S(x)=4\). Thus the joint law factorizes as
\[
 \left(\prod_{x\in S}u_x^{q-1}e^{-u_x/2}\,du_x\right)
 \,d\Lambda_{S,a}((\rho_e)_{e\in E(S)},z),
 \tag{7}
\]
where the second positive measure involves only the normalized weights and the external scaled variables \(z\), not \(u\). Explicitly it contains the condition \(J_S>0\), the factor \((\det J_S)^{-1/2}\prod_e \rho_e^{a-1}\), and the remaining external powers times \(\exp(-z^{\mathsf T}J_S^{-1}z/2)\). Tonelli and the known normalization of (6) prove that its total mass is finite and nonzero, after the displayed product of Gamma integrals is taken out. Thus (7) is an actual independence statement, not a formal factorization of a divergent expression.

It follows for any finite \(S\) that \(\beta_x\), \(x\in S\), are independent Gamma\((q,1)\), and independent of the normalized internal edge array. Enlarging \(S\) to cover any finite lists of potential and normalized edge variables therefore gives independence of the full countable potential array and full normalized-edge array, by the usual cylinder monotone class argument. This result is exactly in the spirit of and is already implicit in the finite normalization of Ding [D, Lemmas 4.4.6–4.4.8, equations (4.37)–(4.38)]: in his notation the normalized conductance is \(2\rho_e\). On finite tori the same global density transform has no external variables at all; its finite-dimensional independence passes directly to the joint limit by continuity on positive coordinates. We credit that structural antecedent, and include (6)–(7) to make the marginal and zero-external cases explicit rather than claim a new field normalization theorem.

Now take any finite matching \(M\) of nearest-neighbor edges not incident to \(o\); a matching here means the edges have disjoint endpoint sets. Their endpoints may nonetheless be adjacent across different edges, and no extra separation is imposed. For integers \(m_e\ge0\), use \(W_e=2\rho_e\sqrt{\beta_x\beta_y}\) and the just-proved independent Gamma potential array to obtain
\[
 \begin{aligned}
 \prod_{e\in M}\frac{\Gamma(a+2m_e)}{\Gamma(a)}
  &=\mathbb E\!\prod_{e\in M}W_e^{2m_e}\\
  &=\mathbb E\!\prod_{e\in M}\rho_e^{2m_e}\,
       \prod_{e\in M}
          \left[2^{2m_e}\frac{\Gamma(q+m_e)^2}{\Gamma(q)^2}\right].
 \end{aligned}\tag{8}
\]
The first equality uses independence of the original weights; the second uses independence of the normalized field from all potentials and, because the edges are a matching, each potential appears in exactly one factor. Comparing with the one-edge moment formula gives
\[
 \mathbb E\!\prod_{e\in M}\rho_e^{2m_e}
       =\prod_{e\in M}\mathbb E\rho_e^{2m_e}.
\]
All \(\rho_e^2\) lie in \([0,1]\) by positive definiteness of their normalized two-vertex matrices. Polynomials are uniformly dense in continuous functions on \([0,1]^{|M|}\); hence equality of the mixed moments with those of the independent product law proves that the \(\rho_e^2\), and therefore the deficits \(D_e\), are mutually independent on **every** matching. Together with (7), their endpoint potentials are independent Gamma\((q,1)\) marks, independent of all those deficits. This includes vertex-disjoint but immediately adjacent edges, a stronger assertion than disjoint incident-weight-array factorization from [3].

For arbitrary nonmatching edge sets we do **not** claim independent deficits or normalized edges. Rather their sufficiently extreme indicators have an exact exclusion relation.

## 3. Exact finite marked matching law

Let \(E_0\) be any finite set of edges neither of whose endpoints is \(o\). Give each edge a cutoff \(0\le u_e<1/2\), and call it active if \(I_e={\bf1}_{\{D_e\le u_e\}}=1\). Let \(p_e=F(u_e)\) be its one-edge probability. The set of active edges is almost surely a matching. Indeed for an active edge \(e=\{x,y\}\), the product \(p_{xy}p_{yx}\ge1-u_e>1/2\), so each directed probability exceeds \(1/2\) because the other is at most one. Two active edges sharing an endpoint would require the outgoing transition probabilities to two different neighbors from that endpoint to sum to more than one, impossible.

If \(A\subseteq E_0\) is a matching, the deficits on \(A\) are independent by §2; if it is not a matching, the event they are all active is impossible. Hence the exact inclusion law is
\[
 \Pr(I_e=1\ \forall e\in A)
   ={\bf1}_{\{A\text{ matching}\}}\prod_{e\in A}p_e.
 \tag{9}
\]
Inclusion-exclusion uniquely determines the finite indicator law from (9), and gives the full probability generating function
\[
 \mathbb E\prod_{e\in E_0} z_e^{I_e}
    =\sum_{\substack{A\subseteq E_0\\ A\text{ matching}}}
                \prod_{e\in A}p_e(z_e-1).
 \tag{10}
\]
This is the matching polynomial in its multivariate independence-set convention, i.e. the independence polynomial of the line graph of \(E_0\) evaluated at activities \(p_e(z_e-1)\). In particular
\(\Pr(\text{no active edge in }E_0)=\sum_{A\ {\rm matching}}(-1)^{|A|}\prod_{e\in A}p_e\).
The classical abstract one-dependent hard-core process is characterized by exactly (9) on an arbitrary dependency graph: see Holroyd–Liggett [H, §7], who relate it to Shearer's measure [Sh] and the independence polynomial by inclusion-exclusion. The new identification here is of this specific reinforced-walk **trap process** as the hard-core process on its line graph, with the exact continuous deficit and potential marks. We do not claim the generic matching-polynomial identity as new.

For clarity the indicator process has the one-dependence property in the line graph, not just that any two nonincident indicators are independent. Let \(E_1,E_2\) be two finite edge sets with no shared endpoint between the sets. Any subsets \(A_i\subseteq E_i\) have union matching exactly when both subsets are matchings. Equation (9) proves factorization of all their joint inclusion probabilities. Inclusion-exclusion in both sets then proves independence of the two restricted indicator vectors. This extends by cylinder approximation where appropriate.

There is an exact marked refinement. Orient each edge canonically from \(x\) to \(x+e_i\) for \(i=1,2\); this only orders its endpoint marks and is not a stochastic jump direction. On an active edge retain the triple
\[
           M_e=(D_e,\beta_x,\beta_y).
\]
For \(p_e>0\) write \(\tau_e\) for the probability measure on triples that has first-coordinate law \(D\mid D\le u_e\) from (2), with independent Gamma\((q,1)\) second and third coordinates. Edges with \(p_e=0\) never activate. By §2 for every matching \(A\), the joint law of the marks on \(A\) together with the event all of \(A\) is active is the finite product measure \(\bigotimes_{e\in A}p_e\tau_e\). For a nonmatching \(A\) this measure is zero.

**Theorem 1.** Conditional on the actual active set in \(E_0\) being any matching \(A\) of positive probability, the marks on its edges are independent with laws \(\tau_e\), \(e\in A\).

To prove it, for \(B\supseteq A\) consider the measure of the marks of \(A\) on the event all of \(B\) is active. It is zero if \(B\) is not a matching, and otherwise its mark marginal on \(A\) is \(\left(\prod_{e\in B}p_e\right)\bigotimes_{e\in A}\tau_e\) by the above independent matching law and marginalization. Inclusion-exclusion over the condition that all edges in \(E_0\setminus A\) are inactive therefore gives the unnormalized joint mark measure on the event that **exactly** \(A\) is active:
\[
 \left(\sum_{\substack{B\supseteq A\\B\text{ matching}}}
           (-1)^{|B|-|A|}\prod_{e\in B}p_e\right)
               \bigotimes_{e\in A}\tau_e.
 \tag{11}
\]
The scalar factor is exactly the probability of this event by (9). Dividing proves the statement. Notice that conditioning on the absence of all other traps has not spuriously introduced correlations or altered the truncated deficit marks; equation (11) proves the precise assertion. This is stronger than a claim conditional only on the positive events of \(A\). It also shows the marked restrictions of two edge sets with no shared endpoints are independent.

For each active edge its original weight is determined by the marks:
\[
       W_e=2\sqrt{1-D_e}\sqrt{\beta_x\beta_y}.
 \tag{12}
\]
Consequently one may add the original Gamma conductance as a fourth mark. Its conditional law in the trap is not its original unconditional Gamma\((a,1)\) law; (12) gives the exact tilted value.

## 4. Quantitative approximation by independent rare marked variables

We give a finite total-variation comparison, useful for deriving the extreme law without assuming that **all** the deficits are independent. Use on the labeled edge set \(E_0\) a random variable that equals an absent symbol when the edge is inactive and equals its triple \(M_e\) when it is active. Let \(\mathbb P\) be the actual joint law of these variables, and let \(\mathbb P_{\rm ind}\) be the product law with the same one-edge marginals. Put \(\lambda=\sum_{e\in E_0}p_e\). Use the convention that total variation distance of probabilities is one half the total-variation norm of their signed difference.

**Theorem 2.** With the finite cutoff conditions of §3,
\[
 \|\mathbb P-\mathbb P_{\rm ind}\|_{\rm TV}
 \le 2 e^{2\lambda}
       \sum_{\substack{\{e,f\}\subseteq E_0\\ e,f\ \text{share a vertex}}}
                     p_ep_f .
 \tag{13}
\]

For proof, decompose the state space by its exact active set \(A\), a disjoint partition also used for \(\mathbb P_{\rm ind}\). Write \(\mu_B\) for the joint finite measure of active marks on a prescribed edge set \(B\) on the event all its edges are active, with no restriction on the rest; define \(\mu_B^{\rm ind}\) similarly. On matching \(B\) these measures are identical by §3. On nonmatching \(B\), \(\mu_B=0\), while the product-law measure has mass \(\prod_{e\in B}p_e\). The measure on the active-set-\(A\) stratum is
\(\sum_{B\supseteq A}(-1)^{|B|-|A|}\operatorname{pr}_{A}\mu_B\), where \(\operatorname{pr}_{A}\) means projection to the marks of \(A\). This is inclusion-exclusion on the remaining edges, now as an identity of measures; for \(A=\varnothing\) it is the scalar probability formula. Projection does not increase total-variation norm. Subtract the two stratum measures and use the triangle inequality, then sum over all \(A\). A fixed nonmatching \(B\) appears for exactly \(2^{|B|}\) subsets \(A\). Thus
\[
 \|\mathbb P-\mathbb P_{\rm ind}\|_{\rm TV}
 \le \frac12\sum_{B\ \mathrm{not\ matching}}2^{|B|}
                          \prod_{e\in B}p_e .
\]
Every nonmatching set contains at least one pair of edges sharing a vertex. Counting each such pair (overcounting only increases this nonnegative upper bound), the last expression is bounded by
\[
 \frac12\sum_{\{e,f\}\ \mathrm{adjacent}}(2p_e)(2p_f)
        \prod_{g\in E_0\setminus\{e,f\}}(1+2p_g)
 \le 2e^{2\lambda}\sum_{\{e,f\}\ \mathrm{adjacent}}p_ep_f .
\]
This proves (13) for the whole rare labeled **marked** process. In particular every bounded function of that marked process has the usual corresponding total-variation error control. We have made no independence assumption for adjacent edges.

On the square lattice each edge has at most six other edges sharing an endpoint. Therefore in a region with \(O(R^2)\) edges with a common cutoff \(u_R\) of probability \(p_R=O(R^{-2})\), (13) is \(O(R^{-2})\) uniformly over that finite set. The constants may depend on a fixed upper bound for \(R^2p_R\) and the region size, not on its individual shape details.

One can also replace the independent Bernoulli active-edge process there by independent Poisson numbers of marks at each labeled edge of respective mean \(p_e\); conditional on each number use iid marks with the same law \(\tau_e\). The total-variation distance for one label is \(O(p_e^2)\), since Bernoulli\((p_e)\) and Poisson\((p_e)\) differ by at most this order in their zero and one probabilities and the Poisson probability of at least two is at most \(p_e^2/2\). Use a maximal coupling of the counts and the same conditional marks when they agree. Independence across labels and a union bound give total error \(O(\sum_e p_e^2)\). In the sparse regime above this is \(O(R^{-2})\) as well. This directly strengthens (13) to comparison with a Poisson process on the **same discrete labeled edge space** with its given mark intensity. It is not a total-variation comparison to a continuum point process, whose spatial support differs.

## 5. Marked continuum extreme law

Let \(K\subset\mathbb R^2\) be bounded, of positive area, and with boundary of planar Lebesgue measure zero (for example the closed diamond \(|x|_1\le1\)). For a positive integer \(R\), take all lattice edges with both endpoints in \(RK\), excluding those incident to \(o\); write this set \(E_R\). Each edge is canonically oriented \(e=(x,x+e_i)\), \(i\in\{1,2\}\), with rescaled midpoint \(z_e=(x+e_i/2)/R\). Its orientation is a label \(i\), not an oriented sample path. Define the random counting measure of all these edge marks,
\[
 \mathcal N_R=\sum_{e\in E_R}
       \delta_{(z_e,i(e),\,R^{2/\zeta}D_e,\,\beta_x,\beta_{x+e_i})}.
 \tag{14}
\]
It is a point measure on the product of ambient location space, the two discrete orientation labels, the nonnegative real deficit mark coordinate, and two positive real potential mark coordinates. The mark coordinate zero may be included although the finite-\(R\) variables are strictly positive. We use convergence on bounded deficit intervals, or equivalently vague convergence on compact sets in this product space.

**Theorem 3 (marked extreme process).** The laws of \(\mathcal N_R\) converge, as \(R\to\infty\), to a Poisson point process with intensity
\[
 {\bf1}_{K}(z)\,dz\ \otimes\
       (\delta_1+\delta_2)(di)\ \otimes\
       c_a\zeta u^{\zeta-1}du\ \otimes\
       \gamma_q(dv_1)\ \otimes\ \gamma_q(dv_2),
 \tag{15}
\]
where \(\gamma_q=\operatorname{Gamma}(q,1)\) is a *probability* law and \(dz\) is ordinary two-dimensional Lebesgue measure. In particular for the additional original conductance mark \(W_e\), the limiting law is given by the deterministic map \(w=2\sqrt{v_1v_2}\) of the two potential marks in (15), independent of the location, orientation and deficit. The assertions concern the random mixing field distribution; no claim is made that the resulting continuum Poisson process describes the order of traps *visited by the walk*.

Fix \(T>0\) and first restrict (14) to deficits \(R^{2/\zeta}D_e\le T\). This is exactly the cutoff of §3, \(u_R=T R^{-2/\zeta}<1/2\) for all sufficiently large \(R\). By (4), \(p_R=F(u_R)\sim c_a T^\zeta/R^2\). There are \(O_K(R^2)\) edges, with at most six incident neighbors as used above. The finite marked law in the restricted process therefore differs from the independent and the discrete-Poisson marked processes of §4 by \(O_{a,K,T}(R^{-2})\) total variation, after the measurable rescaling of marks. Those comparisons retain the actual one-edge deficit distribution, so do not assert a rate of convergence of that distribution to its continuum asymptotic.

Here is the exact limiting intensity calculation for the discrete-Poisson approximation. The measure \(R^2\mathcal L(R^{2/\zeta}D)\) restricted to \([0,T]\) converges weakly to \(c_a\zeta u^{\zeta-1}\,du\) restricted to \([0,T]\). Indeed its cumulative mass at \(t\in[0,T]\) is \(R^2F(tR^{-2/\zeta})\to c_a t^\zeta\) by (4), a continuous limit including zero and \(T\), and the measures are finite. The one-edge conditional mark law on this event is exactly the truncated deficit law times \(\gamma_q\otimes\gamma_q\) by Theorem 1, so the corresponding joint intensity factors. Its spatial sum for each orientation has rescaled measure
\[
       R^{-2}\sum_{\substack{e\in E_R\\i(e)=i}}\delta_{z_e}
        \ \Longrightarrow\ {\bf1}_K(z)\,dz.
 \tag{16}
\]
To see this, lattice Riemann sums give the convergence for the midpoint lattice in \(K\), since its boundary has zero area. Requiring both endpoints to lie in \(RK\) changes only edges whose rescaled midpoint is within \(O(1/R)\) of the boundary; their normalized count tends to zero by the same Riemann upper estimates on any fixed neighborhood of the compact boundary, shrunk to zero. If \(K\) is not closed, replace its boundary by the boundary of its closure, which is contained in the original boundary; membership at individual boundary lattice points contributes at most the same vanishing normalized count. Removing the at-most-four pin edges also makes no difference. Formula (16) has one count per lattice site per orientation, explaining the counting measure \(\delta_1+\delta_2\), not a half-weight orientation measure.

The intensity of the discrete-Poisson process at cutoff \(T\) is exactly the tensor product of the spatial counting measure and the one-edge marked probability submeasure of deficits restricted to \([0,T]\), times the Gamma probabilities. Inserting the factors \(R^{-2}\) in (16) and \(R^2\) in the one-edge mark measure cancels, proving weak convergence of these finite intensities to (15) restricted to \([0,T]\). For bounded continuous tests this also follows by approximating product-space integrands by finite sums of separated functions on compact sets and using tightness of the two Gamma mark probabilities; the spatial and deficit domains are already bounded. The Laplace functional of a Poisson point process with finite intensity \(\Lambda\) is \(\exp(-\int(1-e^{-g})d\Lambda)\) for nonnegative continuous \(g\); its convergence under these intensity limits proves convergence of the discrete-Poisson restrictions. The TV bound from §4 transfers the same convergence to the actual restrictions of (14). Finally every continuous compactly supported test in the full product space is supported in a bounded deficit interval, so these Laplace-functional conclusions give the stated marked process convergence.

For the weight mark in (12), on the cutoff event the factor \(\sqrt{1-D_e}\) converges uniformly to one as \(R\to\infty\); tightness of the Gamma marks, or the weak intensity calculation after this continuous map on compact subsets of the Gamma coordinates, gives the claimed limiting weight law. This is a convergence-in-law assertion. The limiting \(w\) is generally not distributed as the original unconditional Gamma edge weight, because selecting a deep trap changes that law.

## 6. Weibull law, order statistics and locations

Write \(d_R(K)=\min_{e\in E_R}D_e\), which is well-defined for all large \(R\) since positive area implies \(|E_R|\to\infty\) by (16). Theorem 3 yields directly
\[
 \Pr(R^{2/\zeta}d_R(K)>t)\longrightarrow
       \exp(-2|K|c_a t^\zeta),\qquad t\ge0.
 \tag{17}
\]
For the diamond \(|z|_1\le1\) used in the almost-sure logarithmic exponent in [3], the area is \(2\). Thus the Weibull survival constant is \(4c_a\) in this convention. At \(t=0\) the formula is immediate since every finite deficit is strictly positive. For \(t>0\), the event in (17) is precisely no actual edge in the chosen cutoff, whose probability tends to that of zero Poisson count from Theorem 3. It may equally be deduced from the exact alternating matching polynomial (10) and the quantitative TV approximation. More generally the rescaled \(k\)-th smallest deficit has survival
\[
 \Pr(R^{2/\zeta}d_R^{(k)}(K)>t)\longrightarrow
 e^{-2|K|c_a t^\zeta}
             \sum_{j=0}^{k-1}\frac{(2|K|c_a t^\zeta)^j}{j!}
 \tag{18}
\]
for every fixed positive integer \(k\). This follows because the event is that fewer than \(k\) active edges lie beneath the cutoff. The transform \((2|K|c_a)U^\zeta\) of the limit deficit \(U\) has the usual exponential or Gamma order law, with independent uniform spatial marks in the region and equal-probability orientation labels, since the intensity is a product. Potential marks of the limit traps remain independent Gamma\((q,1)\) as in (15). If one also records the location and other marks of the \(k\) smallest traps, one obtains their joint limiting law as the first \(k\) points ordered by deficit in this Poisson process: on each fixed cutoff this is the continuous order statistic map at configurations without ties (almost surely the case for (15)); the probability of fewer than \(k\) cutoff points tends to the explicit Poisson lower tail, arbitrarily small as \(T\uparrow\infty\). Ties among finite-lattice deficits can be broken by any deterministic rule; in fact the deficits on disjoint edges have independent continuous laws, and the strong-cutoff process excludes pairs of adjacent edges, so ties there have probability zero already.

This supplies the missing distributional refinement beyond the logarithmic almost-sure extreme exponent of [3]. It neither proves a matching asymptotic for quenched first returns nor identifies among more complex traps the deepest ones. The field-dependent walk hitting costs and the choice of where a random walk travels are different questions from the spatial extreme distribution.

## 7. Sources and scope

[1] B. Stone, *Planar linearly edge-reinforced random walk: all weights, finite-mean localization, positive recurrence and sharp return exponent*, January 1, 2027. Immutable source https://github.com/blakestone-x/math/blob/5a2c00a995aaf02aa673d6e432e37976072268de/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/paper.md .

[2] B. Stone, *Logarithmic growth of the entire planar edge-reinforced random walk range at every initial weight*, January 1, 2027. Immutable source https://github.com/blakestone-x/math/blob/8224acf4765c3d1ae4c98cab62dc313d0bde2cb1/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/ExactLogarithmicRange-AroundOriginBallSandwich/paper.md . The joint field limit with retained positive potential is the one used throughout.

[3] B. Stone, *Exact two-site trap law and full quenched essential spectrum for all-weight planar edge-reinforced random walk*, January 1, 2027. Immutable source https://github.com/blakestone-x/math/blob/3300ed3b27db86fe41189a60603cab9821a966e1/Probability/BasuDharKozmaVelusamy-WangZeng-PlanarLERRW-AllWeights-FiniteMeanLocalization-PositiveRecurrence-SharpReturnExponent-20270101/ExactTwoSiteTrapLaw-QuenchedEssentialSpectrum-StretchedExponentialReturns/paper.md . Sections 1–3 gives the same off-pin transition identity, exact one-edge Beta-product law and its constant, logarithmic minimum-deficit exponent and quenched stretched-exponential lower bounds.

[4] J. Wang and X. Zeng, *Exponential decay of fractional moments in the \(H^{2|2}\) model on \(\mathbb Z^2\)*, arXiv:2610.10982v2, https://arxiv.org/abs/2610.10982v2 , equations (7)–(8) and the finite marginal density of the potential.

[5] C. Sabot and X. Zeng, *A random Schrödinger operator associated with the Vertex Reinforced Jump Process on infinite graphs*, J. Amer. Math. Soc. 32 (2019), 311–349, https://arxiv.org/abs/1507.07944 . Infinite VRJP representation and standard marginal potential law. The original Gamma conductance representation of LERRW is Sabot–Tarrès, https://arxiv.org/abs/1111.3991 , Theorem 1.

[D] Q. (Devon) Ding, *Aspects of Local Time Processes with Applications*, PhD dissertation, University of California Berkeley, UCB/EECS-2026-169, May 15, 2026, https://www2.eecs.berkeley.edu/Pubs/TechRpts/2026/EECS-2026-169.pdf . Chapter 4, Lemmas 4.4.6–4.4.8 and equations (4.37),(4.38), printed pp.93–95, give the independent Gamma vertex marginal and normalized edge array independent of the potential, and adjacent moments. These structural identities are direct antecedents; we do not claim a new field-factorization theorem.

[H] A. E. Holroyd and T. M. Liggett, *Finitely dependent coloring*, Forum of Mathematics, Pi 4 (2016), e9, https://arxiv.org/abs/1403.2448 , §7 on one-dependent hard-core processes and independence polynomials; DOI https://doi.org/10.1017/fmp.2016.7 .

[Sh] J. B. Shearer, *On a problem of Spencer*, Combinatorica 5 (1985), 241–245. Classical extremal dependency-graph law and independence-polynomial antecedent. The exact trap indicator law (9) is an instance of this abstract hard-core structure, rather than a new general probability-generating identity.

The direct primary/current source checks distinguish [D]'s exact finite normalization from the present matching trap-process identification, and the classical hard-core identity from the explicit LERRW marked extreme limit. The mechanisms for bounded dependent rare-point Poisson limits are classical. Here the finite discrepancy is proved directly by mark-measure inclusion-exclusion, requiring no nontrivial Poisson approximation theorem. The scope is the all-weight planar discrete LERRW mixing field, not the environment unconditioned on localization in arbitrary dimension, nor the law of all possible traps.

