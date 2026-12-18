# Balanced stochastic masks in the 145-weight K8 entropy inequality

The result uses fixed coset supports and conditional entropy, without requiring the satellite law to be Haar, a homomorphism for the mask, or independence between inputs. It uses the exact original row weights and does not settle unrestricted K8.

Let \(G\) be a finite abelian group, \(L=\log|G|\), \(Y\in G^8,\ T\in G^{28}\), and \(X=Z+M\) for any jointly distributed \(Y,T,Z,M\). Core rows are \(X+\sum_{i\in F}Y_i\), \(|F|\le2\), with weights 1 for size zero and one and \(6/7\) for pairs; their total weight is \(1+8+28(6/7)=33\). Each edge \(e\) has four unit rows \(X+T_e+\sum_{i\in F}Y_i\), \(F\subseteq e\), for 112 more weight, total 145.

Assume only that \(M\in H_0\) and \(M+T_e\in H_e\) almost surely for fixed subgroups \(H_0,H_e\le G\). Put \(Q_i:G\to G/H_i\), \(\ell_i=\log|G/H_i|\), and order the edges, with index zero preceding all of them. Define
\[
J_e=Q_e\!\left(H_0\cap\bigcap_{f<e}H_f\right),\quad
j_e=\log|J_e|,\quad
\gamma_e=\ell_e-j_e,\quad
\sigma=\sum_e(L-\gamma_e)-H(T),
\]
\[
D=33\,[\log|H_0|-H(M\mid Y,Z)]
 +4\sum_e[\log|H_e|-H(M+T_e\mid Y,Z)].
\]
Then \(\sigma\ge0\), and
\[
\sum_R w_R H(R)\ \ge\
4H(Y,T)+H(X\mid Y,T)
+4\sigma+4I(Y;T)+I(QZ;T\mid Y)
+2\sum_e[8j_e-H(Q_eY\mid Q_{<e}Y)]
-D .
\]
Here every bracket in the sum is nonnegative. In particular the original weighted K8 conclusion holds whenever \(D\) is at most the displayed surplus. A simpler sufficient hypothesis is that conditionally on \((Y,Z)\) each mask \(M\), \(M+T_e\) is uniform on its fixed \(H_i\) (not jointly independent); then \(D=0\). There is no requirement that \(T\) be Haar, that \(M\) be deterministic or homomorphic, or that any of these inputs be independent. Here \(Q=(Q_0,(Q_e)_e)\) is the joint quotient map. The same conclusion holds if each mask is supported in one fixed coset of the stated subgroup, with balance interpreted as uniformity on that coset: the support proof takes differences and the corresponding fixed translations in the quotient tests do not change entropy.

## Support bound without Haar

For any two satellite vectors \(t,t'\) in marginal support with equal earlier coordinates, choose any supported witnesses \(m,m'\) for their masks. By subgroup support \(m-m'\in H_0\) and \(m-m'=(m+t_f)-(m'+t_f')\in H_f\) for every earlier edge \(f\). On the current edge \(Q_e(t_e-t_e')=-Q_e(m-m')\), which belongs to \(J_e\). Thus, given earlier satellite coordinates, \(T_e\) ranges over only one coset of \(Q_e^{-1}(J_e)\), whose cardinality is \(|H_e||J_e|\). Consequently \(H(T_e\mid T_{<e})\le L-\gamma_e\) and \(\sigma\ge0\). This step uses witnesses in the marginal support; the witnesses can arise at different \((Y,Z)\).

## Entropy quotas and masks

Each row in group \(i\) maps under \(Q_i\) to its quotient test of the relevant \(Y,Z\). By conditioning on \(Y,Z\), its admissible original-group entropy is at least
\[
H(\text{quotient test})+H(\text{mask}_i\mid Y,Z).
\]
Indeed the quotient test is determined by \((Y,Z)\), and conditional on those variables the original row is a translate of its mask. Its deficit from \(L\) is therefore at most its quotient deficit from \(\ell_i\) plus \(\log |H_i|-H(\text{mask}_i\mid Y,Z)\). Summing discrepancies over the 33 core weight and four per edge gives \(D\).

The core weighted quotient tests have entropy at least \(4H(Q_0Y)+H(Q_0Z\mid Q_0Y)\). One derivation pairs tests differing in one vertex, splitting in reverse order: at vertex \(j\) the charge is \(1+(6/7)(8-j)\) with conditional entropy given the earlier vertices (the empty suffix uses the singleton and each single later vertex uses one \(6/7\) pair). Average over vertex orders. The mean charge is 4 and the conditional entropy averages are nonincreasing by coupling uniform nested conditioning sets; Chebyshev's sum inequality gives the claimed core quota. This is also the weighted core bound used in [3690](https://github.com/blakestone-x/math/blob/ce76c82ce39b4ca34fdd9854c8641cf19b7a06fa/Katz-Tao/sharp-cubical-entropy-k8-3690/theorem.md). We may condition the core anchor's deficit on \(Y\) instead of \(Q_0Y\).

For edge \(\{i,j\}\) with \(i<j\), the four quotient tests give total entropy at least
\[
H(Q_e Z\mid Y)+2H(Q_eY_i)+H(Q_eY_j\mid Q_eY_i).
\]
Pair by the first input, then pair the conditional anchors by the second, using the conditional version of \(H(W)+H(W+U)\ge H(U)+H(W\mid U)\). In the deficits replace each \(\ell_e\) by \(j_e\), incurring a total \(4\gamma_e\). Condition the anchor additionally on \(Q_{<e}Z\), and the vertex terms on \(Q_{<e}Y\) and earlier \(Q_e\)-vertices. This increases the deficits. Every corresponding one-vertex deficit is nonnegative because given prior quotient coordinates \(Q_e x\) lies in a coset of \(J_e\). The two weighted deficits (of weights two and one) are thus at most \(2[8j_e-H(Q_eY\mid Q_{<e}Y)]\) by the vertex chain rule.

The joint quotient map \(Q=(Q_0,(Q_e)_e)\) has logarithmic image size \(\rho=\ell_0+\sum j_e\) by successive constant fibers: given the earlier quotient values, the new one ranges over a full coset of \(J_e\). Any fiber of the whole map has cardinality \(|G|/|\operatorname{im} Q|\). The scalar anchor deficits telescope **exactly** to \(\rho-H(QZ\mid Y)\); keep this quantity rather than replacing it by \(L-H(Z\mid Y)\). The vector vertex deficits, if weighted four in every quotient, telescope to at most \(4(8L-H(Y))\), by the fiber size for \(Q\) applied coordinatewise. Because satellite vertex contributions actually carry coefficient two, retain their unused two each as surplus. Finally \(4\sum\gamma_e=4(28L-H(T))-4\sigma\).

The group supports force \(Q_0M=0\) and \(Q_eM=-Q_e T_e\) for every edge. Thus \(QX\) equals \(QZ\) plus a vector determined by \(T\). No determinism assumption on the unobserved part of \(M\) is needed. In detail,
\[
H(X\mid Y,T)
\le H(QX\mid Y,T)+L-\rho
=H(QZ\mid Y,T)+L-\rho.
\]
So the term \(H(QZ\mid Y)+L-\rho\) available after subtracting total deficit from \(145L\) pays the anchor and \(I(QZ;T\mid Y)\). Similarly \(4[H(Y)+H(T)]\) pays \(4H(Y,T)+4I(Y;T)\). These give the claimed formula.

## Example and scope

Take \(G=\mathbb Z/10\mathbb Z\), \(U=2G\) of order five, and put every \(T_e\) in \(U\). Let two satellites be independent uniform in \(U\), independent of all other variables, and let the other satellite coordinates have arbitrary joint dependence with \((Y,Z)\), with values in \(U\); for example one may have an unequal two-atom law and depend on \(Y\). With any nonaffine permutation \(\pi\) of \(U\) set \(M=\pi(T_{e_1})+\pi(T_{e_2})\). Given \(Y,Z\), the mask and each translate by one satellite are uniform in \(U\), because one of the two uniform terms survives independently. Thus \(X=Z+M\) meets the sufficient condition despite non-Haar satellite law, possible vertex-satellite dependence, and nonaffine mask. This illustrates the stated regime and is not a counterexample to prior bounds.

The special case of a Haar satellite subgroup, independent of (Y,Z), and a homomorphic mask is recovered by taking each \(H_i\) an image subgroup and noting the image of Haar measure is uniform. The extension uses the support-fiber argument in place of Haar filtration. No assertion of unrestricted 145 or external priority.

A further special case allows `(M,T)` to be independently drawn from Haar measure on an arbitrary subgroup of `G×G^28`; the subgroup need not split as a graph over its satellite projection. Each relevant linear image is Haar on its image, giving the conditional balance criterion. Prior context: [Pohoata–Zakharov, *Generalized Arithmetic Kakeya*](https://arxiv.org/abs/2411.13395) and [3699's profile and synergy criteria](https://github.com/blakestone-x/math/blob/dfe308fe08486d761475d4b2327d3a8ca2f0a0f2/Katz-Tao/single-uniform-vertex-k8-3699/theorem.md). We make no novelty or priority claim for the original target or the existing cube inequalities.
