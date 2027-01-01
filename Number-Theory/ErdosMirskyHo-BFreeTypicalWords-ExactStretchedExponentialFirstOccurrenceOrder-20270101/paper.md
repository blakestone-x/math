# The stretched-exponential first-occurrence scale of typical regularly varying B-free words

## 1. Statement

Let \(\mathcal B\) be an infinite pairwise coprime family of integers \(b\ge2\) with counting function \(B(x)\) regularly varying of index \(0<\alpha<1\). Write \(\eta(j)=1\) when \(j\ge1\) is divisible by no \(b\in\mathcal B\), and zero otherwise. Let \(W_N\) be a random length-\(N\) word drawn from the stationary Mirsky residue law, equivalently from the limiting natural frequencies of these words in \(\eta\). Define its first starting translate by
\[
 F_N(w)=\min\{a\ge1:(\eta(a+1),\ldots,\eta(a+N))=w\},
\]
with \(F_N(w)=+\infty\) if no such translate exists. Let \(J_N=B(N)\log N\) and let \(\mathcal J_{\mathcal B}>0\) be the exact information-spectrum constant in Pouly's Theorem 7.1 [E].

**Theorem.** There is a constant \(C_\mathcal B<\infty\) such that for each \(\delta>0\),
\[
 \Pr\{\exp((\mathcal J_{\mathcal B}-\delta)J_N)
               < F_N(W_N)\le \exp(C_\mathcal B J_N)\}
                         \longrightarrow 1                    \tag{1}
\]
when \(0<\delta<\mathcal J_{\mathcal B}\); for larger \(\delta\) the lower event can be weakened to \(\log F_N/J_N\ge\mathcal J_\mathcal B-\delta\), trivially from \(F_N\ge1\). Thus the first-occurrence logarithm has exact order \(B(N)\log N\) in probability, with a sharp information-theoretic lower coefficient. We do not assert that the upper coefficient in (1) is the same as the lower coefficient.

In particular for the \(r\)-free words, \(\mathcal B=\{p^r:p\text{ prime}\}\), \(r\ge2\), \(J_N\sim rN^{1/r}\). The result is the order \(\log F_N(W_N)=\Theta(N^{1/r})\) in probability, with the lower coefficient \(\mathcal E_r=r\mathcal J_\mathcal B\) in normalization \(N^{1/r}\).

The lower statement is solely the typical-dictionary consequence of Pouly's stronger sublinear asymptotic equipartition theorem [E, Theorem 7.1]. The upper statement requires an arithmetic construction and is not a consequence of entropy or of density alone. Pouly explicitly distinguishes his natural frequency estimates from first-return estimates in [E, p. 2], and his adjacent manuscript [A] likewise excludes first-occurrence bounds. The new arithmetic construction strengthens the initial-word translation approach of [T], itself a refinement of Erdős's 1979 translation question and Ho's 2026 squarefree bounds. We use the uniform relative sieve of [T] in its correct arbitrary-CRT-residue form, below proving explicitly its dependence on the new data. This is a typical-word assertion, not a uniform worst-case bound for every admissible word or a stationary first-return theorem.

## 2. Deterministic uniform extension lemma

Put \(L=B(N)\) and \(J=L\log N\) in this section. Regular variation gives \(L=N^{\alpha+o(1)}\), \(L\to\infty\), \(J=o(N)\), and
\[
 N\sum_{b>N}b^{-1}=O_\mathcal B(L).                            \tag{2}
\]
Indeed choose \(\lambda\in(\alpha,1)\) and for all sufficiently large \(x\) use \(B(2x)\le2^\lambda B(x)\), then sum dyadic bands. Also \(B(x)\ll_\mathcal B x^\lambda\) for sufficiently large \(x\), increasing the constant if necessary.

Fix constants \(D<\infty\), \(0<\rho<1\), independent of \(N\). Suppose a finite subfamily \(\mathcal D\subset\mathcal B\) contains all \(b\le N\), put \(M=\prod_{b\in\mathcal D}b\), and assume \(\log M\le DJ\). Let \(a_0\in\{0,\ldots,M-1\}\), and suppose a desired positive site set \(S\subset[N]\), \(|S|=s\le\rho N\), obeys
\[
 \begin{array}{ll}
 a_0+j\not\equiv0\pmod b& (j\in S,\ b\in\mathcal D),\\
 \text{there is a }b\in\mathcal D\text{ with }a_0+j\equiv0\pmod b
                                      &(j\in[N]\setminus S).
 \end{array}                                                  \tag{3}
\]
Every translate \(a=a_0+Mk\) preserves these included congruences. Let
\[
 V=\prod_{b\in\mathcal B\setminus\mathcal D}(1-s/b).
\]
**Lemma.** With constants depending only on \(\mathcal B,D,\rho\), uniformly over all data satisfying (3), and all integers \(K\ge \exp(CJ)\) with a sufficiently large fixed \(C\),
\[
 \#\{1\le k\le K:\eta(a_0+Mk+j)=\mathbf1_S(j)
                                 \text{ for all }j\in[N]\}
                       =(1+o(1))KV .                          \tag{4}
\]
In particular there is such a positive \(k\le\lceil e^{CJ}\rceil\).

**Proof.** For an omitted modulus \(b>N\), equation (3) means that only positive sites \(j\in S\) need to remain free. Its \(s\) excluded residues of \(k\), given by \(-M^{-1}(a_0+j)\bmod b\), are all distinct since \(b>N\). The inverse exists because \(b\) is coprime to \(M\). Write \(\omega_b=s/b\le\rho\). Then \(\Lambda=\sum_{b\notin\mathcal D}\omega_b=O(L)\) by (2), and \(V\ge e^{-D_1 L}\) with a uniform constant \(D_1\), using \(-\log(1-\omega)\le\omega/(1-\rho)\). For any finite set \(E\) of omitted moduli, exactly \(s^{|E|}\) classes modulo their product describe simultaneous exclusions. The number of such \(k\in[1,K]\) is
\[
                  K\prod_{b\in E}\omega_b+O(s^{|E|}).         \tag{5}
\]
This is elementary CRT rounding, with no dependence on the choices \(a_0,S,\mathcal D\).

Choose \(A>2/(1-\lambda)\), \(z=N^A\), and let \(V_0\) be the product over omitted moduli \(b\le z\). From the upper count \(B(x)\ll x^\lambda\) and dyadic summation,
\[
 \sum_{b>z}\omega_b\le N\sum_{b>z}1/b\ll N z^{\lambda-1}=o(1).
\]
Consequently \(V_0/V=1+o(1)\), uniformly. Use the consecutive even and odd Bonferroni truncations at \(R=2\lceil C_1L\rceil\) and \(R-1\). For the product model their gap is at most \((e\Lambda/R)^R\), because the degree-\(R\) elementary symmetric sum is at most \(\Lambda^R/R!\). Choose \(C_1\) so large that this gap is \(\le e^{-(D_1+2)L}\), uniformly, hence \(o(V_0)\). The aggregate absolute CRT rounding error in (5) is at most
\[
   (R+1)(1+N^{A+1})^R \le e^{C_2 J}.
\]
The upper bound counts at most \(N^A\) possible moduli and at most \(N\) excluded classes per modulus; it does not require the moduli product to be below \(K\). The count avoiding all omitted moduli through \(z\) is therefore
\[
                 K V_0+O(K e^{-(D_1+2)L})+O(e^{C_2J}).
\]
For \(K\ge e^{CJ}\) sufficiently large in this scale, the errors are \(o(KV_0)\).

For each omitted modulus \(z<b\le K^{1/4}\), apply the same even-order upper sieve with its single additional exclusion event. The CRT main term is multiplied by \(\omega_b\), and the rounding errors by at most \(N\), by (5). The number of regular small-sieve survivors eliminated by this modulus is bounded above by
\[
             K\omega_b(V_0+e^{-(D_1+2)L})+Ne^{C_2J}.
\]
Since the tail \(\sum_{b>z}\omega_b=o(1)\), summing the main terms gives \(o(KV_0)\). The summed rounding errors divided by \(KV_0\) are at most
\[
        \exp\big(\log N+C_2J+D_1L-\tfrac34\log K\big)=o(1)
\]
by enlarging \(C\) if necessary. This is the relative conditional upper sieve step from [T], preserved exactly for arbitrary CRT starts.

For \(b>K^{1/4}\), the union bound suffices. No relevant divisor exceeds \(a_0+MK+N\le M(K+1)+N\le3MK\) for large \(N\), since \(K\ge N\). For each omitted \(b\), the number of excluded \(k\) is at most \(s(K/b+1)\). Thus the union bound is at most
\[
          NK\sum_{b>K^{1/4}}b^{-1}+N B(3MK).
\]
Divide by \(KV_0\ge K e^{-D_1L}\). The first term is at most a constant times \(N e^{D_1L}K^{-(1-\lambda)/4}=o(1)\). The second is at most a constant times
\[
        \exp\big(\log N+D_1L+\lambda D J-(1-\lambda)\log K\big)
                             =o(1)
\]
for sufficiently large fixed \(C\), using the bound on \(M\). All these choices are uniform across the data in (3). Removing both tails leaves \((1+o(1))KV_0=(1+o(1))KV\) complete pattern realizations, as claimed. Since \(K V\ge e^{CJ-D_1L}\to\infty\), the existence statement follows. \(\square\)

Note that this proof did not impose \(a_0=0\), require \(\mathcal D\) to consist only of small moduli, or assume \(S\) is the initial \(\mathcal B\)-free prefix. Those restrictions were part of the historical translation application in [T], not part of the sieve mechanism.

## 3. Cover every residual zero with a fresh modulus

In the independent residue realization of \(W_N\), let \(A_b\) be the original uniform excluded residues. Preserve all small-modulus residues \(A_b\) with \(b\le N\), to account for every zero already produced by such a modulus. Let \(Z\subset[N]\) be the set of remaining zero sites, ones that survived all moduli \(b\le N\) but were removed by some \(b>N\). Every \(b>N\) hits at most one position of \([N]\). Hence \(|Z|\) is at most the number \(Q\) of all \(b>N\) labels hitting \([N]\), including hits at sites already removed by small moduli. For the independent residue variables this count is a sum of independent Bernoulli variables, with mean \(N\sum_{b>N}1/b=O_\mathcal B(L)\) and variance at most that mean. Since \(L\to\infty\), Chebyshev shows
\[
           \Pr\{|Z|\le C_3 L\}\longrightarrow1               \tag{6}
\]
for some sufficiently large fixed \(C_3\). The count is almost surely finite, since its mean is finite.

By regular variation there exists a fixed \(A_1>1\) such that \((A_1^\alpha-1)>2C_3\); then for sufficiently large \(N\) the interval \((N,A_1N]\) contains at least \(C_3 L\) distinct members of \(\mathcal B\). On the event in (6), assign one distinct such fresh modulus \(b(j)\) to every \(j\in Z\). These are merely freely chosen available labels, not a requirement that the same labels hit those sites in the original random configuration.

Let \(\mathcal D\) consist of all \(b\le N\) together with the assigned fresh moduli, and put \(M=\prod_{b\in\mathcal D}b\). Prescribe the shift residue \(a_0\bmod M\) by the CRT:
\[
 a_0\equiv-A_b\pmod b\quad(b\le N),\qquad
 a_0\equiv-j\pmod{b(j)}\quad(j\in Z).                          \tag{7}
\]
All these prescriptions are compatible because the involved moduli are distinct pairwise coprime. Choose the representative \(0\le a_0<M\). Preserving the original small residues preserves every small-produced zero and every site's original small-modulus survival. For a fresh modulus \(b(j)>N\), its assigned congruence cannot affect any other site \(j'\in[N]\setminus\{j\}\), since a nonzero difference \(j'-j\) has magnitude less than \(b(j)\). Thus it creates exactly the assigned residual zero and no positive-site exclusion. The original word's positive set \(S\) and these CRT data satisfy both relations of (3) exactly.

The fixed smallest modulus \(b_0=\min\mathcal B\) gives a deterministic bound \(s\le N-\lfloor N/b_0\rfloor\le (1-1/(2b_0))N\) for sufficiently large \(N\). Finally the size of \(\mathcal D\) is at most \((1+C_3)L\) and its moduli are at most \(A_1N\), so
\[
                       \log M\le D L\log N=D J
\]
with a fixed constant \(D\). These are precisely the hypotheses of the uniform lemma, with fixed \(D,\rho\). On the event (6), it produces a shift \(a=a_0+Mk\) with \(k\le\lceil e^{CJ}\rceil\), giving \(1\le a\le M(1+\lceil e^{CJ}\rceil)\le e^{C_\mathcal B J}\) for all sufficiently large \(N\) after adjusting the constant. This proves the upper side of (1). Nothing about a typical word's actual frequency beyond the residue model was needed.

For the lower side, [E] gives \(-\log p_N(W_N)/J\to\mathcal J_\mathcal B\) in probability. If \(0<\delta<\mathcal J_\mathcal B\), the set of words already seen at positive starting translates \(a\le e^{(\mathcal J_\mathcal B-\delta)J}\) is a deterministic dictionary with at most that many elements. With probability tending to one a random word has \(p_N(W_N)\le e^{-(\mathcal J_\mathcal B-\delta/2)J}\). Therefore that entire dictionary has mass at most \(e^{-\delta J/2}+o(1)\). This proves the lower side of (1), completing the proof.

## 4. References and scope

[E] B. Pouly, *How often do early blocks of the Möbius function recur?*, Hexagon 2612.02439v1, December 15, 2026, [original PDF](https://hexagonmath.org/pdf/2612.02439v1), [Zenodo DOI 10.5281/zenodo.25249576](https://doi.org/10.5281/zenodo.25249576), Theorem 7.1, pp.11–14. Exact general regular-variation coefficient, almost-sure and L1 information convergence and stretched-exponential deviations. Its original theorem is the explicitly imported lower-bound input, not new here. At p. 2 the author specifies that the paper computes frequencies rather than first-return estimates.

[A] B. Pouly, *Admissible sets in short intervals and extremal sums of the Möbius function*, Hexagon 2612.02420v1, December 15, 2026, https://hexagonmath.org/pdf/2612.02420v1. Its Theorem 1.3, p.3, explicitly excludes a first-occurrence estimate for signed maxima; §9 gives frequency estimates and §10 counts signs. These are distinct antecedents for qualitative occurrence and word frequencies.

[T] *A square-root exponential upper bound for Erdős's squarefree translation problem, with exact uniform Euler-product abundance and general coprime sieves*, January 1, 2027, [immutable source at 0b400ac2602348ce6e4c1ec9c8885e5e4248d51f](https://github.com/blakestone-x/math/blob/0b400ac2602348ce6e4c1ec9c8885e5e4248d51f/Number-Theory/ErdosHo-TranslationProperty-SquarefreeAndAllPowerFree-UniformStretchedExponentialUpper-ExactEulerAbundance-675-20270101/paper.md). The same prior relative Bonferroni and conditional tail sieve is explicitly reconstructed in §2 with the new arbitrary CRT hypotheses. The original historical source and Ho's stronger earlier lower comparison remain fully credited there.

P. Erdős, *Some unconventional problems in number theory*, Mathematics Magazine 52 (1979), 67–70, p.69, §5, https://www.renyi.hu/~p_erdos/1979-22.pdf#page=3 ; Erdős problem #675. B. S. Ho, *Squarefree translates and Erdős problem #675*, 2026, https://boonsuan.github.io/erdos675_squarefree.pdf , actual upper and lower amendments cited in [T]. These concern the translation of the initial pattern, rather than the first occurrence of a random word. The classical finite word law and qualitative pattern occurrence antecedents (L. Mirsky, Cellarosi–Sinai, and el Abdalaoui–Lemańczyk–de la Rue) are credited in [E,A]. The new result quantifies a high-probability family of all translated patterns with order on both sides, not a new qualitative existence theorem or a proof of optimal worst-case first occurrence.

The current exact-scope search explicitly included both Pouly manuscripts and targeted the author's first-occurrence/first-return/first-appearance terminology. No matching upper bound for first appearance of typical arbitrary B-free words was identified; Ho and our own initial-prefix translation theorem [T] remain important antecedents. Independent mathematical review pending. No broader first-priority claim.

## Final independent and prior review, January 1, 2027

Exact 14,680-byte mathematical and attribution source independently cold reviewed HARD by root and discovery: arbitrary CRT data tail sieve, fresh moduli, typical residual hit concentration, and imported Pouly AEP dictionary lower bound. No mathematical changes after these reviews. The exact primary antecedent Pouly, Hexagon 2612.02439v1, Theorem 7.1, and adjacent 2612.02420v1 were directly checked, as above; the stronger entropy theorem is credited in published amended base commit ad582dc0a2da83bf4a4fbbceabf747dd7999c6da. Live WRS 14,045 and AIRR 5,277 full records, 20:28 UTC, broad Mirsky, B-free, power-free, entropy, first-occurrence, first-appearance, return-time and dictionary semantic search no matching exact result. Current targeted exact queries and primary scope checks found no matching theorem; this is scoped, not an exhaustive first-priority claim. Fresh complete own main tree 46c6b722107590b5b92cee0103f13284ebc25bda: only corrected entropy base and unrelated first occurrence papers, no overlapping residual scope. Final gate GREEN. 
