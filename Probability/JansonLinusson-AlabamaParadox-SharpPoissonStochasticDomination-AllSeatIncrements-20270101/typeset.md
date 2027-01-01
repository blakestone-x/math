# Sharp Poisson domination for the Alabama paradox: the Janson–Linusson conjecture and every fixed house-size increment

Blake Stone — 1 January 2027

## Abstract

Hamilton's largest-remainder apportionment can make a state lose a seat when the total number of seats increases. Janson and Linusson (2011/2012) computed each state's asymptotic loss probability for rationally independent population shares and conjectured that the probability at least one state loses a seat is universally at most \(1-2/e\). We prove a stronger sharp stochastic-order result. For every fixed positive integer \(h\), the number \(X_h\) of states losing seats when the house grows from \(n\) to \(n+h\), with \(n\) asymptotically uniform, is stochastically dominated by \((Z_h-h)_+\), where \(Z_h\) is Poisson of mean \(h\). A finite-dimensional Poisson-binomial bound and a sharper finite-state one-step bound are explicit. In particular the conjectured upper bound \(1-2/e\) is valid, strictly for every fixed positive population vector. Moreover one common family of rationally independent shares achieves the upper law for all fixed integer \(h\), jointly: the vector of loss counts converges to the positive parts of a rate-one Poisson process centered at each time. The proof freezes the initial rounding cutoff in physical space, before moving it to the new cutoff. This turns possible losses into a one-sided occupancy excess and permits classical Bernoulli-sum comparisons. The result is unconditional and retains the source's rational-independence assumption.

## 1. Source and statement

For \(m\) states with positive shares \(p_1,\ldots,p_m\), \(\sum_i p_i=1\), Hamilton's method at integer house size \(n\) gives state \(j\) its lower quota \(\lfloor np_j\rfloor\), then rounds up the states with the largest fractional remainders until the total is \(n\). Write \(a_j(n)\) for its allocation. Assume throughout, except the trivial one-state case, that the \(p_i\) are linearly independent over \(\mathbb Q\). In particular every \(p_i\) is irrational, every pairwise difference is irrational, and the fractional remainders are pairwise distinct at every positive integer \(n\). The assumption is exactly that in Janson–Linusson [JL, Theorem 1.1 in the journal / Theorem 1.3 in arXiv v2]. It is not a statement about arbitrary rational populations.

For a fixed integer \(h\ge1\), let
\[
 X_h(n)=\#\{j:a_j(n+h)<a_j(n)\}.
\]
Each such state loses exactly one seat: lower quotas are nondecreasing, and the upper-quota adjustment is \(0\) or \(1\). Thus the same variable counts the total number of seats lost by losing states. Let \(X_h\) have the limiting law for \(n\) chosen uniformly from \(\{1,\ldots,N\}\) and \(N\to\infty\). The existence of this law, jointly for any finite collection of \(h\)'s, follows from the cutoff-coordinate representation below.

[JL] after Corollary 2.3 (journal p. 777; after Corollary 2.4 in arXiv v2 p. 6) proposes that the probability at least one state incurs the paradox is bounded above by \(1-2/e\), the value obtained asymptotically in its Example 7.2. The preceding corollary bounds the expected number of losing states by \(1/e\), not the probability of any loss by \(1-2/e\).

**Theorem A (all fixed increments).** Put
\[
 D_h=\sum_{j=1}^m\lfloor hp_j\rfloor,\qquad b_{h,j}=\{hp_j\},\qquad
 K_{h,i}=D_h+\sum_{j\ne i}B_{h,j},
 \quad B_{h,j}\ \text{independent Bernoulli}(b_{h,j}).
\]
For every integer \(r\ge1\),
\[
 \boxed{\quad
 \mathbb P(X_h\ge r)
 \le {1\over m}\sum_{i=1}^m\mathbb P(K_{h,i}\ge h+r)
 \le {1\over m}\sum_{i=1}^m
   \mathbb P(\operatorname{Pois}(h-b_{h,i})\ge h+r)
 <\mathbb P(\operatorname{Pois}(h)\ge h+r).
 \quad}                                                    \tag{1}
\]
The strict inequality holds for every fixed \(m\ge2,p,h,r\) under the stated hypotheses. For \(m=1\), \(X_h=0\) directly. Thus \(X_h\) is stochastically dominated by \((\operatorname{Pois}(h)-h)_+\).

For \(h=1\), \(m\ge2\), one additionally has
\[
 \mathbb P(X_1\ge r)
 \le {1\over m}\sum_i
  \mathbb P\!\left(\operatorname{Bin}\left(m-1,{1-p_i\over m-1}\right)\ge r+1\right)
 \le \mathbb P\!\left(\operatorname{Bin}\left(m-1,{1\over m-1}\right)\ge r+1\right).
                                                               \tag{2}
\]
In particular
\[
 \mathbb P(X_1>0)<1-2/e,\qquad
 \mathbb P(X_1>0)\le
 1-\left(1-\frac1{m-1}\right)^{m-1}
   -\left(1-\frac1{m-1}\right)^{m-2}
                                                               \tag{3}
\]
when \(m\ge3\); for \(m=2\) it is zero. Formula (3) is an explicit finite-\(m\) improvement on the universal Poisson bound; it is not claimed to be the exact optimum for fixed \(m\).

**Theorem B (sharpness, including joint law).** There is a sequence of strictly positive, rationally independent share vectors with \(m\to\infty\) such that, for every fixed integer \(H\ge1\), the limiting joint law for \(n\) uniform and then \(m\to\infty\) satisfies
\[
 (X_1,\ldots,X_H)
 \ \Longrightarrow\
 ((P(1)-1)_+,\ldots,(P(H)-H)_+),                              \tag{4}
\]
where \(P(t)\) is one rate-one Poisson counting process. Consequently for every fixed \(h,r\ge1\) the supremum in (1), over \(m,p\), equals the final Poisson tail. The same family attains the sharp supremum for every increasing nonnegative function of one \(X_h\) with finite expectation under the upper law. In particular the exact universal supremum of \( \mathbb P(X_1>0)\) is \(1-2/e\). The source [JL, Example 7.2] already identifies the one-step limiting law \((\operatorname{Pois}(1)-1)_+\) for a corresponding small/medium population regime. Our sharpness proof also verifies the common-process multi-increment extension.

## 2. One deterministic cutoff inequality

For integer \(t\) and a real cutoff \(x\), introduce
\[
 A_j(t,x)=\lfloor tp_j-x\rfloor+1,\qquad A(t,x)=\sum_j A_j(t,x).
                                                               \tag{5}
\]
If \(x\in(0,1)\), \(A_j(t,x)\) equals the lower quota plus \(1\) if and only if its fractional remainder is at least \(x\).

At any positive \(n\), the integer \(n-\sum_j\lfloor np_j\rfloor=\sum_j\{np_j\}\) lies between \(1\) and \(m-1\). With distinct remainders, let \(I_n\) be the unique state with the smallest rounded-up remainder, and set \(x_n=\{np_{I_n}\}\). Then
\[
 A_j(n,x_n)=a_j(n),\qquad A(n,x_n)=n.                           \tag{6}
\]
This is the flag used in [JL, Section 4].

Freeze \(x_n\), as a spatial cutoff, while increasing the house size to \(n+h\). Define its nonnegative integer quota increments
\[
 K_j(n,h)=A_j(n+h,x_n)-A_j(n,x_n)
 =\lfloor (n+h)p_j-x_n\rfloor-\lfloor np_j-x_n\rfloor,
 \qquad K(n,h)=\sum_j K_j(n,h).
                                                               \tag{7}
\]
At this old cutoff the total is \(n+K(n,h)\). The true new allocation is (5) evaluated at the new rounding cutoff, giving sum \(n+h\). At fixed \(t=n+h\), every coordinate in (5) is nonincreasing in \(x\). If \(K(n,h)\le h\), the new allocation is coordinatewise at least \(A_j(n+h,x_n)\): when the inequality is strict, the new cutoff lies weakly to the left, and when the totals agree monotonicity gives identical allocation vectors. Since (7) is nonnegative, there are no losses.

If \(K(n,h)>h\), the new cutoff lies to the right. The total number of removed intermediate seats is exactly \(K(n,h)-h\), and every state that loses a seat relative to its old allocation requires removal of at least one intermediate seat. Therefore
\[
 \boxed{\qquad X_h(n)\le (K(n,h)-h)_+.\qquad}                   \tag{8}
\]
No independence or crossing approximation enters this inequality. We only used distinct remainders so the Hamilton cutoff is unambiguous. In particular a state initially above the flag cannot suffer a loss merely because another crosses the spatial line; the necessary excess of crossings beyond the \(h\) new seats pays for every actual loss.

## 3. Law at the initial cutoff

For a specified state \(i\), let \(L_{n,i}\in\{0,\ldots,m-1\}\) be its circular position relative to the flag, position zero meaning that it carries the flag. The source [JL, Lemma 4.1] proves that, as \(n\) is uniformly sampled up to \(N\),
\[
 \left((\{n(p_j-p_i)\})_{j\ne i},L_{n,i}\right)
 \Longrightarrow (U_1,\ldots,U_{m-1},L),
                                                               \tag{9}
\]
where the \(U\)'s are independent Uniform\([0,1)\) and \(L\) is independent uniform on the \(m\) positions. In particular \(\mathbb P(I_n=i)\to1/m\), and conditional on \(I_n=i\) the remainders relative to \(x_n\) converge to independent uniforms for \(j\ne i\).

For completeness, the uniform position follows from Weyl equidistribution on the torus for the vector \((p_j-p_i)/m\), whose coordinates together with \(1\) are linearly independent. Writing \(y_j=p_j-p_i\), the residue class of the flag position satisfies
\(L_{n,i}\equiv n-\sum_{j\ne i}\lfloor ny_j\rfloor\pmod m\)
([JL, Eq. (4.6)]). On each residue class of \(n\bmod m\), Weyl makes the \(\{ny_j/m\}\) independent uniforms asymptotically, so their integer parts after multiplication by \(m\) are independent uniforms modulo \(m\), independent of their fractional parts. Their sum modulo \(m\) is uniform if \(m\ge2\), which proves (9). The same argument covers every bounded function continuous off a finite union of hyperplanes in these coordinates.

On \(I_n=i\), the fractional part of \(np_i-x_n\) is zero. It follows from (7) that
\[
 K_i(n,h)=\lfloor hp_i\rfloor,\qquad
 K_j(n,h)=\lfloor hp_j\rfloor+
 {\bf1}_{\{\{n(p_j-p_i)\}\ge 1-\{hp_j\}\}}
 \quad(j\ne i).
                                                               \tag{10}
\]
The threshold hyperplanes have zero measure in (9). Consequently the joint asymptotic law of \(I_n,K(n,h)\) is the mixture
\[
 I\sim\operatorname{Unif}\{1,\ldots,m\},\quad
 K_h\mid I=i\ \stackrel d=K_{h,i},\qquad
 \mathbb E K_{h,i}=h-b_{h,i}.                                  \tag{11}
\]

We also check that the loss variable itself, not just its bound, converges in law. In the cutoff coordinates (9) conditional on \(I_n=i\), start relative fractional positions at \(u_i=0,\ u_j=\{n(p_j-p_i)\}\). The fixed-cutoff increments are (10), and final relative fractional positions are
\(v_j=\{u_j+hp_j\}\). If \(K\le h\), the loss count is zero. If \(K>h\), advancing the cutoff first removes the intermediate seats from exactly the \(K-h\) states with the smallest (positive) \(v_j\), provided \(K-h<m\). Indeed \(K\le D_h+(m-1)\) and \(D_h\le h\), so \(K-h\le m-1\). The first loss occurs when the threshold passes a final relative remainder; one complete turn is unnecessary because each coordinate in (5) drops by one per unit shift. The new allocation is obtained by removing one from these states, and a state in this set loses a seat relative to time \(n\) precisely when its increment \(K_j(n,h)\) was zero. This constructs \(X_h(n)\) from the relative coordinates alone. Ties and endpoint events have limiting measure zero: conditional on \(i\) all other coordinates are independent continuous uniforms, and \(v_i=\{hp_i\}\) is fixed and nonzero by rational independence. For any finite list of \(h\)'s, the relevant threshold and order hyperplanes form a finite union of null sets. Thus (9) yields convergence of the bounded discrete variables jointly, as asserted.

Combining (8) and (11) proves the first inequality in (1).

## 4. Classical Bernoulli comparison, and an elementary one-step proof

We recall the following classical consequence of Hoeffding's theorem [H, Theorems 4 and 5]. For a sum \(S\) of \(d\) independent Bernoulli variables (success probabilities in \([0,1]\)), with mean \(\mu\), and an integer \(k\ge\mu+1\),
\[
 \mathbb P(S\ge k)
 \le \mathbb P(\operatorname{Bin}(d,\mu/d)\ge k)
 \le \mathbb P(\operatorname{Pois}(\mu)\ge k).                  \tag{12}
\]
The first comparison is the complementary cumulative bound at the integer \(k-1\ge\mu\) in [H]. It also applies to \(S\) padded by any number of deterministic zero Bernoulli variables, so letting the number of variables tend to infinity yields the second (Poisson) comparison. No general stochastic order for thresholds below the mean is asserted. For \(\mu=0\), both comparisons are immediate. The particular instance used here also follows directly from the primary theorem's statement that the equal-parameter binomial minimizes the probability of an interval with integer endpoints enclosing the mean, by taking the lower endpoint zero.

The variable \(K_{h,i}\) is a finite independent Bernoulli sum after viewing \(D_h\) as that many Bernoulli(1) variables. By (11) its mean is at most \(h\), and (12) applies at \(k=h+r\). Since each \(b_{h,i}>0\) for \(m\ge2\), its mean is strictly smaller than \(h\). For every fixed positive integer \(k\) the function
\[
 \lambda\mapsto\mathbb P(\operatorname{Pois}(\lambda)\ge k)
 =1-e^{-\lambda}\sum_{\ell=0}^{k-1}{\lambda^\ell\over\ell!}
\]
is strictly increasing for \(\lambda>0\) (differentiate), and continuous at zero. This proves the remainder of (1), including strictness. For \(h=1\), \(D_1=0\), \(b_{1,i}=p_i\), and the number of variables is \(m-1\); (12) gives (2) using monotone binomial coupling at \(p=(1-p_i)/(m-1)\le1/(m-1)\). Equation (3) follows by expanding the first two binomial masses. By (12) equality with the Poisson upper law is not needed for the strict universal bound, which already follows from the strictly smaller conditional mean \(1-p_i\).

Here is a short elementary proof of the Poisson comparison needed in the one-step argument, independent of the general Hoeffding theorem. Suppose \(\sum_j p_j=\mu\le1\) and \(S=\sum B_j\). Split a largest probability \(a>0\) into two independent probabilities \(a/2,a/2\), and let \(R\) denote the independent sum of the remaining variables. For integer \(k\ge2\), the change of the upper tail is exactly
\[
 {a^2\over4}\big[\mathbb P(R=k-2)-\mathbb P(R=k-1)\big].
\]
If \(a=1\) all other probabilities vanish, and the bracket is nonnegative. Otherwise the odds \(w_j=p_j/(1-p_j)\) of the remaining variables satisfy
\[
 \sum_j w_j\le {\mu-a\over1-a}\le1.
\]
The point probabilities of \(R\) are \(\prod_j(1-p_j)\,e_\ell(w)\), where \(e_\ell\) is the elementary symmetric polynomial, with zero values beyond the support. The identity
\((\ell+1)e_{\ell+1}=\sum_{|J|=\ell}\prod_{j\in J}w_j\sum_{i\notin J}w_i\)
gives \(e_{\ell+1}\le e_\ell\). Hence splitting never decreases any upper tail \(k\ge2\). Iterate the largest-halving step. The sum of squared probabilities falls by \(a^2/2\) at each step, so the maximal probability tends to zero. The mean stays fixed. The law of small numbers gives convergence to \(\operatorname{Pois}(\mu)\): directly, for \(0\le z\le1\), the generating function is \(\prod_j(1+p_j(z-1))\), whose logarithm tends to \(\mu(z-1)\) by the sum-of-squares bound \(\sum p_j^2\le\mu\max p_j\). Thus every upper tail at \(k\ge2\) is bounded by its Poisson counterpart. This elementary splitting calculation is included only to make the original one-seat answer self-contained, not as a claim of a new general comparison theorem.

## 5. One family attains the complete Poisson-process law

We give a direct limiting argument to verify (4) and the sharpness of every tail in (1), simultaneously across finitely many house-size increments. For integers \(q\to\infty\), take \(m=q^2\) states. Distinguish \(q\) medium states and \(m-q\) small states. Choose a strictly positive share vector, linearly independent over \(\mathbb Q\), with
\[
 \max_{j\ {\rm medium}}p_j\le {2\over q},\qquad
 \sum_{j\ {\rm small}}p_j\le {2\over q},\qquad
 \max_j p_j\le {2\over q}.
                                                               \tag{13}
\]
For example start with total small mass \(1/q\) distributed equally among the small states and total medium mass \(1-1/q\) equally among the medium states, then perturb within a sufficiently small relatively open neighborhood of the simplex to meet the strict versions of (13). The exceptional rationally dependent vectors are a countable union of proper hyperplane sections of the simplex (no nonzero homogeneous rational linear functional vanishes identically on the affine simplex), so a vector as required exists in every such neighborhood.

Fix \(H\ge1\) and let \(q\) tend to infinity only after the house-size limit of Section 3. The flag \(I\) is uniform, hence it belongs to the small states with probability \(1-q/m\to1\). Conditional on \(I=i\) small, put the initial cutoff at zero in the relative coordinates from Section 3, with \(u_i=0\) and independent uniform \(u_j\) for \(j\ne i\).

For all sufficiently large \(q\), \(Hp_j<1\) for every state, so within this fixed block any state other than \(i\) crosses the fixed cutoff at most once. For \(j\ne i\) this crossing occurs at time \((1-u_j)/p_j\). On the interval \([0,H]\) it has constant density \(p_j\), and otherwise does not occur in the interval. The flag bearer \(i\) itself does not cross again in this interval. Thus the count process
\[
 K(t)=\sum_{j\ne i}{\bf1}_{\{(1-u_j)/p_j\le t\}},
 \qquad 0\le t\le H,
\]
has limiting finite-dimensional distributions of a homogeneous Poisson process of rate one. To check this directly at \(t=1,\ldots,H\), for any \(0\le z_1,\ldots,z_H\le1\), independence across states gives the increment-count joint generating function
\[
 \prod_{j\ne i}\left(1+p_j\sum_{\ell=1}^H(z_\ell-1)\right)
 \longrightarrow
 \exp\!\left(\sum_{\ell=1}^H(z_\ell-1)\right),                  \tag{14}
\]
using \(\sum_{j\ne i}p_j=1-p_i\to1\) and \(\sum p_j^2\le\max p_j\to0\). The convergence is uniform in \(i\). This is the joint pgf of independent \(\operatorname{Pois}(1)\) increments. In particular \(K(H)\) is uniformly tight since its conditional mean is at most \(H\). The number of crossings by any small state is zero throughout \([0,H]\) with probability at least \(1-H\sum_{\rm small} p_j=1-o(1)\).

We claim that, with probability tending to one, for all \(h=1,\ldots,H\),
\[
 X_h=(K(h)-h)_+.                                               \tag{15}
\]
Let \(\delta_q=q^{-3/2}\), and consider final coordinates \(v_j^{(h)}=\{u_j+hp_j\}\) relative to the original spatial line. Conditional on flag \(i\) small, each medium state's final coordinate is uniform; by a union bound over \(qH\) such coordinates, the probability that any lies in \((0,\delta_q]\) is at most \(qH\delta_q=o(1)\). At each fixed \(h\), the number of small states other than \(i\) with final coordinate in this short interval is binomial with size \(m-q-1\) and success probability \(\delta_q\). Its mean tends to infinity (of order \(\sqrt q\)), and its variance is at most its mean, so for each fixed \(M\) this count exceeds \(M\) with probability tending to one. The union bound over fixed \(H\) permits this conclusion simultaneously. Independence across different \(h\)'s is not required.

Restrict to the event that no small state crosses the line in \([0,H]\), no medium final coordinate belongs to this short interval for any \(h\le H\), at least \(M\) small final coordinates belong to it at each \(h\), and \(K(H)\le M\). If \(K(h)\le h\), (8) gives \(X_h=0\). If \(K(h)>h\), the \(K(h)-h\) intermediate seats removed when the cutoff moves right are taken from states with the first \(K(h)-h\) positive final coordinates. All are small, and none had its intermediate allocation increased (it did not cross). All therefore actually lose one seat. This proves (15) on the restricted event. Its probability approaches one by first making \(M\) arbitrarily large and then \(q\) large: the only exceptional probability not already \(o(1)\) for fixed \(M\) is at most \(H/M\) by the tightness estimate.

By (14)–(15) and the asymptotically small probability of a medium flag, (4) follows. Since the variables are integer-valued the tail probabilities converge at every integer threshold, proving the sharp supremum assertion for every \(h,r\). For an increasing nonnegative function \(g\), the stochastic domination gives the upper bound on expectations. Truncate \(g\) at large integers and use (4) for the bounded truncations followed by monotone convergence to prove sharpness when the upper expectation is finite. For \(h=1\) this recovers exactly the already credited sharp example of [JL] and proves their conjectured upper bound, as well as the corresponding sharp upper law for every count of simultaneous losses.

## 6. Scope and references

The population hypothesis matters. For rationally dependent shares the flag-conditioned relative constitution need not be a product of independent uniforms. [JL, Section 7.2] explicitly discusses that distinction and gives rational examples violating its generic expected-loss bound. We do not claim the Poisson comparison in that setting. A recent separate exact formula for individual loss probabilities at arbitrary rational rank is [He]; it answers the other open problem in [JL, Remark 1.2 in arXiv v2], not the upper bound for the simultaneous-loss probability under rational independence.

The proof's new connection is the deterministic fixed-spatial-cutoff excess bound (8) and the subsequent unconditional sharp stochastic domination of the full loss count. The circular runner/flag representation and the joint uniformity lemma are directly from [JL]; the Bernoulli tail comparison is classical [H]; the source's own sharp one-step limiting example is explicitly credited. The multi-increment law concerns losses between the same \(n\) and \(n+h\), not the cumulative number of distinct or repeated losses at each intermediate house-size increment. No general joint stochastic comparison across different \(h\)'s is asserted, only the simultaneous sharpness law in (4).

- [JL] S. Janson and S. Linusson, *The probability of the Alabama paradox*, Journal of Applied Probability **49** (2012), 773–794. DOI: https://doi.org/10.1239/jap/1346955333 . Journal PDF: https://www.cambridge.org/core/services/aop-cambridge-core/content/view/B312B82C536CE2FA71229D35C7A00D1A/S0021900200009530a.pdf/the-probability-of-the-alabama-paradox.pdf . Preprint https://arxiv.org/abs/1104.2137v2 . The conjecture is immediately after journal Corollary 2.3 (p. 777), arXiv Corollary 2.4 (PDF p. 6); the existing flag analysis is in Section 4 and Example 7.2 gives the one-step sharp limit.
- [H] W. Hoeffding, *On the distribution of the number of successes in independent trials*, Annals of Mathematical Statistics **27** (1956), 713–721, Theorems 4–5. DOI: https://doi.org/10.1214/aoms/1177728178 . The theorem on the interval containing the mean is the primary classical input for (12).
- [He] Zixuan He, *A finite formula for Hamilton apportionment loss frequencies at every rational rank*, 13 December 2026, WRS-P008487 v1, https://worldresearchstate.com/research/papers/WRS-P008487/v/1/paper.pdf . This separate work treats individual Alabama-paradox probabilities with arbitrary rational relations; it is not the conjecture on the probability of any loss resolved here.
