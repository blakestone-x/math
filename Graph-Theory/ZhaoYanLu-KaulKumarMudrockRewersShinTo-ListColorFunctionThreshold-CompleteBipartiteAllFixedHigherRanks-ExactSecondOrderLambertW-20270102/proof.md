# Sharp second-order list-color function thresholds for complete bipartite graphs with a fixed part of size at least three

2 January 2027. Candidate for independent cold mathematical review.

## Abstract

Zhao–Yan–Lu (arXiv:2612.35800, December 2026) establish that the list-color function threshold of \(K_{h,t}\), for each fixed \(h\ge3\), has order \(t/\log t\), with lower leading coefficient \((h-1)/h\) and upper coefficient \(2h\). A December 29 manuscript in our repository already determines the leading coefficient and logarithmic correction with an O_h(1) remainder in the denominator. Here we determine the previously missing exact constant and sharpen the remainder to o(1):
\[
 \tau_\ell(K_{h,t})=
 \frac{(h-1)t/h}
 {\log t-\log\log t+\log(2^{h-1}-1)+o(1)}.
\]
The same formula holds for the list color function number (the first equality with the chromatic polynomial, rather than the beginning of the final equality interval). More precisely the asymptotic transition parameter is \(q\exp(-((h-1)/h)t/q)\), with critical value \((h-1)/(h(2^{h-1}-1))\). The lower-bound construction uses the already published balanced missing-color lists, with an exact first transition calculation. The upper bound analyzes an arbitrary list assignment: common-color omissions either compensate its deficits, or the exceptional colors force enough additional two-color tuples; near criticality any counterexample must have asymptotically maximally shared exceptional colors and a vanishing relative number of them. Exception-only pairs rule out the other cases. All estimates are uniform in the required integer range of \(q\).

## 1. Exact statements and prior

For a graph \(G\) and integer \(q\ge1\), a \(q\)-list assignment \(L\) assigns a set of exactly \(q\) colors to each vertex. Let \(P(G,L)\) be its number of proper list colorings, \(P(G,q)\) the ordinary chromatic-polynomial count with the same \(q\)-element list at every vertex, and
\[
        P_\ell(G,q)=\min_L P(G,L).
\]
Thus \(P_\ell(G,q)\le P(G,q)\). The list color function threshold \(\tau_\ell(G)\) is the least integer \(q\ge\chi(G)\) such that equality holds at every integer \(q'\ge q\). The list color function number \(\nu_\ell(G)\) is the least integer \(q\ge\chi(G)\) such that equality holds at \(q\) itself, whether or not at later integers. The eventual equality theorem is due to Donner (1992). We use these standard conventions; no monotonicity assumption \(\nu_\ell=\tau_\ell\) is made or needed. For \(K_{h,t}\) with both parts nonempty, \(\chi=2\).

The primary recent result is Xiamiao Zhao, Xuyang Yan, Mei Lu, *List-color function thresholds for \(K_{2,t}\) and general graphs*, [arXiv:2612.35800v1](https://arxiv.org/abs/2612.35800), 11 December 2026, actual full text https://arxiv.org/html/2612.35800v1 . Their Theorem 1.3 establishes \(\tau(K_{h,t})=\Theta(t/\log t)\) for every fixed integer \(h\ge3\); Proposition 5.4 gives the lower limit coefficient at least \((h-1)/h\), and the proof of Theorem 1.3 gives upper coefficient \(2h\) from Corollary 5.3. They resolve the previous order-of-growth questions of Kaul, Kumar, Mudrock, Rewers, Shin and To and give sharper results for \(h=2\). We make no first \(\Theta\) claim and do not extend the \(h=2\) result. We reuse exactly their \(h\)-exceptional-color balanced lists of Proposition 5.4 for the lower side, but calculate the exact transition and prove a matching upper side for every possible list assignment. Our December 29 manuscript [BS], read in full, uses the common/rare occupancy budget and deficit-compensation mechanism to prove the denominator \(\log t-\log\log t+O_h(1)\). We expressly credit that earlier result. The new contribution is the exact constant \(\log(2^{h-1}-1)\) with vanishing error, the all-q transition, and hence the same asymptotic precision for both threshold notions. New upper-bound rigidity determines the asymptotically extremal exceptional memberships and uses exceptional-only pairs to exclude a positive relative rare count.

Throughout fix \(h\ge3\) and put
\[
             a=\frac{h-1}{h},\qquad w=2^{h-1}-1,\qquad
             \kappa_*=\frac{a}{w},\qquad
             \kappa_t(q)=q\exp(-at/q).
\tag{1}
\]
All logarithms are natural. Constants in \(O_h\) may depend on the fixed \(h\), and in sequential arguments \(o(1)\) is along the sequences specified. Let \(W(x)\) denote the positive real Lambert \(W\)-function, uniquely defined by \(W(x)e^{W(x)}=x\) for \(x>0\).

**Theorem 1 (sharp transition).** For every fixed \(\epsilon>0\) there is \(t_0(h,\epsilon)\) such that for every integer \(t\ge t_0\) and every integer \(q\ge2\):
\[
 \begin{split}
 \kappa_t(q)\ge\kappa_*+\epsilon
       &\ \Longrightarrow\ P_\ell(K_{h,t},q)=P(K_{h,t},q),\\
 \kappa_t(q)\le\kappa_*-\epsilon
       &\ \Longrightarrow\ P_\ell(K_{h,t},q)<P(K_{h,t},q).
 \end{split}
\tag{2}
\]
The second implication is vacuous if its upper bound is nonpositive. In particular
\[
 \boxed{\displaystyle
 \nu_\ell(K_{h,t})=\frac{at}{W(wt)+o(1)},\qquad
 \tau_\ell(K_{h,t})=\frac{at}{W(wt)+o(1)} .
 }
\tag{3}
\]
Equivalently the two denominators are
\[
                 \log t-\log\log t+\log(2^{h-1}-1)+o(1).
\tag{4}
\]
This includes the exact leading coefficient \(a\) and an exact second-order transition constant. It does not assert equality of the two integer parameters for every \(t\), nor determine the sign inside the \(o(1)\)-scale transition window at \(\kappa_*\).

The list color function number and threshold (sometimes denoted \(v_\ell,\tau_\ell\)) are standard in the work of Kaul and collaborators; the threshold \(\tau\) is explicitly defined in Zhao–Yan–Lu at §1, lines 67–70 of the actual arXiv HTML, and the number \(\nu_\ell\) is defined in Kaul's author lecture notes, p.45, https://users.math.msu.edu/group/combinatorics-graph-theory-seminar/kaul.pdf and Mudrock's author statement, p.5, https://jmudrock.weebly.com/uploads/5/1/0/4/5104296/mudrock_research_statement_22.pdf . The fixed \(h\ge3\) restriction matters: when \(h=2\) the critical scale changes to \(\sqrt{t}\) and the arguments below involving \(2a-1>0\) do not apply.

## 2. Exact counting and notation for arbitrary assignments

Let the lists on the \(h\)-vertex part be \(A_1,\ldots,A_h\), and those on the \(t\)-vertex part be \(C_1,\ldots,C_t\), all of size \(q\). Write
\[
 H=\bigcap_{i=1}^h A_i,\quad C=|H|,\quad R=q-C,\quad
 E=\left(\bigcup_{i=1}^h A_i\right)\setminus H,\quad B=|E|.
\tag{5}
\]
For an exceptional color \(e\in E\) (i.e. not common to all the \(A_i\)), let \(m_e\) be its multiplicity among the left lists and \(F_e\) its multiplicity among the right lists. Every exceptional multiplicity satisfies \(1\le m_e\le h-1\), each \(A_i\) has \(R\) exceptional colors, and therefore
\[
  \sum_{e\in E}m_e=hR,\qquad B\ge\frac{hR}{h-1}=\frac R a,\qquad B\le hR.
\tag{6}
\]
Let \(Z=\sum_{\ell=1}^t|H\setminus C_\ell|\) be the total number of missing common-color incidences in the right lists. Every right list has size \(q\), so
\[
                         \sum_{e\in E}F_e\le tR+Z .
\tag{7}
\]
The inequality allows right-list colors outside the union of the left lists; it is valid without any list-reduction lemma.

For a left tuple \(\mathbf x=(x_1,\ldots,x_h)\in\prod_i A_i\), write \(U(\mathbf x)\) for its set of distinct colors. Its contribution to \(P(G,L)\) is
\[
                       \prod_{\ell=1}^t (q-|U(\mathbf x)\cap C_\ell|),
\tag{8}
\]
since each right vertex can choose its color independently of the others. Let \(S(h,j)\) be the number of partitions of an \(h\)-element set into \(j\) nonempty parts. For ordinary identical lists, grouping tuples by their \(j\) distinct colors gives
\[
 P(K_{h,t},q)=\sum_{j=1}^h S(h,j)(q)_j (q-j)^t
                   \qquad(q>h),
\tag{9}
\]
with the falling factorial \((q)_j=q(q-1)\cdots(q-j+1)\); set \((C)_j=0\) if \(C<j\). These elementary formulas are also in [ZYL, §§2 and 5.2].

Tuples all of whose colors are common give at least
\(\sum_j S(h,j)(C)_j(q-j)^t\). Indeed a right list containing fewer than their \(j\) colors has more available choices. Define the reference deficit for the loss of common tuples
\[
            D_j=S(h,j)\big((q)_j-(C)_j\big)(q-j)^t .
\tag{10}
\]
Since an ordered \(j\)-tuple of distinct colors chosen from a \(q\)-element set fails to lie in a fixed \(C\)-subset only if at least one of its \(j\) coordinates is outside that subset, we have
\[
                 0\le (q)_j-(C)_j\le jR q^{j-1}.
\tag{11}
\]
In particular \(D_1=R(q-1)^t\) exactly. If \(R=0\), every left list is identical, and every left tuple's contribution is at least the ordinary contribution, so the assignment cannot give fewer colorings. Thus we only consider \(R>0\).

### 2.1 Two useful compensation inequalities

For \(j\ge1\) and \(C\ge j\), a common-color subset of size \(j\) gives \(j!S(h,j)\) tuples. For such a subset \(U\), the product in (8) is at least
\[
 (q-j)^t\left[1+\frac{\sum_\ell |U\setminus C_\ell|}{q-j}\right],
\tag{12}
\]
by expanding the product of the nonnegative factors \(1+|U\setminus C_\ell|/(q-j)\) and retaining the constant and singleton terms. Summing over all \(j\)-subsets of \(H\), each omitted incidence of a common color is counted \(\binom{C-1}{j-1}\) times. Hence the gain in the all-common \(j\)-distinct class beyond its common-list baseline is at least
\[
       G_j=S(h,j) j! (q-j)^t\frac{ Z\binom{C-1}{j-1}}{q-j}.
\tag{13}
\]
In particular for \(j=1\) it is at least \((q-1)^t Z/(q-1)\).

For \(2\le j\le h\), each choice of an exceptional color \(e\) and a \((j-1)\)-subset \(U\subseteq H\) gives at least one valid left tuple using precisely \(e\) and those \(j-1\) common colors. To see this, assign \(e\) at one left index whose list contains it, distribute all \(j-1\) common colors among the \(h-1\) other positions with each used at least once, and fill any leftover positions by one of those common colors. The common colors are available at every position. Different choices of \(e,U\) use different color sets and so yield distinct tuples. For any tuple using that color set, each right list containing \(e\) removes at most \(j\) colors and one not containing \(e\) removes at most \(j-1\). Its contribution is therefore at least
\((q-j)^{F_e}(q-j+1)^{t-F_e}\).
Applying arithmetic-geometric mean to the \(B\) exceptional colors and (7), the total contribution of these at-least-\(B\binom C{j-1}\) chosen mixed tuples is at least
\[
       M_j=
 B\binom C{j-1}(q-j)^t
 \left(\frac{q-j+1}{q-j}\right)^{\,t-(tR+Z)/B}.
\tag{14}
\]
They are disjoint from the all-common tuples and from different \(j\)-classes. In using (14) below, when the exponent is bounded below by a positive function we exploit it; no positivity is assumed in the statement itself.

For \(j=2\) there is a more precise count important at the transition. For each \(e\in E,c\in H\), the left tuples using exactly these two colors number
\[
                                 w(m_e)=2^{m_e}-1 .
\tag{15}
\]
Indeed choose a nonempty subset of the \(m_e\) positions containing \(e\) to receive it, and assign \(c\) to everyone else. At least one position does not have \(e\) because \(m_e<h\), so \(c\) is always used. Therefore all such tuples contribute at least
\[
 (q-1)^t C\sum_{e\in E} w(m_e)
                           \left(\frac{q-2}{q-1}\right)^{F_e}.
\tag{16}
\]
There are no other restrictions on the right lists. Let
\[
           \ell_q=-\log\left(1-\frac1{q-1}\right)>0 .
\]
Using arithmetic-geometric mean on the products \(w(m_e)e^{-\ell_qF_e}\), and (7), the normalized bound from (16) is at least
\[
         C B\exp\left(\frac1B\sum_{e\in E}\log w(m_e)
                           -\ell_q\frac{tR+Z}{B}\right).
\tag{17}
\]
All \(w(m_e)\ge1\), so this bound is also useful before identifying their values. Equations (12)–(17) are exact finite estimates; we use them in different asymptotic regimes.

## 3. The lower side: an exact first transition evaluation of the known balanced construction

First consider any integer \(q\) with \(2\le q\le h\) and \(t\ge h^h\). The graph is not \(q\)-choosable: give the first \(q\) left vertices disjoint \(q\)-element lists, and on distinct right vertices place the \(q^q\) lists consisting of all possible selections of one color from each of these lists. Any left coloring makes one right list entirely unavailable. Other lists are arbitrary of size \(q\). Since \(q^q\le h^h\), there are enough right vertices. Thus the list color function is zero while the ordinary count is positive.

For \(q>h\) use the construction of [ZYL, Proposition 5.4]. Let \(H\) consist of \(q-h+1\) common colors and use \(h\) additional distinct colors \(e_1,\ldots,e_h\). On left vertex \(i\), assign
\[
               A_i=H\cup\big(\{e_1,\ldots,e_h\}\setminus\{e_i\}\big);
\tag{18}
\]
these are \(q\)-element sets. On the right, distribute these same \(h\) types as evenly as possible, so each type occurs \(\lfloor t/h\rfloor\) or \(\lceil t/h\rceil\) times. The parameters are \(R=h-1\), \(B=h\), \(m_{e_i}=h-1\), \(Z=0\), and \(F_{e_i}=at+O_h(1)\) with \(a\) as in (1). This construction is explicitly prior. We now calculate its exact asymptotic transition.

Suppose along a sequence \(t\to\infty\) that \(q\log t/t\to a\) and \(\kappa_t(q)\) remains bounded. Then \(q\to\infty\), \(t/q\to\infty\), and \(t/q^2\to0\). Normalize by \((q-1)^t\). The lost all-common contribution has a first term exactly \(R=h-1\); each higher lost term is \(o(1)\), since by (11) its normalized magnitude is
\[
 O_h(q^{j-1} e^{-(j-1)t/q})=o(1) \quad(j\ge2),
\tag{19}
\]
as \(q e^{-t/q}\to0\) when \(q\log t/t\to a<1\). All-common tuples here have exactly their baseline contributions because all right lists contain all of \(H\).

For a tuple with \(j\) distinct common colors and \(p\ge1\) distinct exceptional colors, each contribution satisfies the uniform expansion
\[
 \frac{\text{contribution}}{(q-1)^t}
    =\exp\left(-(j+ap-1)t/q+O_h(t/q^2+1/q)\right).
\tag{20}
\]
To check it, every right list contains the \(j\) common colors and omits at most one of the selected \(p\) exceptional colors. If \(r_\ell\) counts the selected colors present in its list, then \(\sum_\ell r_\ell=(j+ap)t+O_h(1)\) by the balanced multiplicities \(F_e\). Each \(r_\ell\le h\), so
\(\log((q-r_\ell)/(q-1))=-(r_\ell-1)/q+O_h(q^{-2})\), uniformly. Sum this identity over \(\ell\). This gives (20).

The class \(j=p=1\) consists of exactly \(C h w\) tuples by (15), where \(w=2^{h-1}-1\). Each has normalized contribution \(\exp(-at/q+o(1))\), so this class contributes
\[
                      hw\kappa_t(q)(1+o(1)).
\tag{21}
\]
Here \(C/q\to1\). Other classes are negligible. If \(j=0\), a tuple using only one exceptional color is impossible by (18), so \(p\ge2\); the number of such tuples is bounded in terms of \(h\) alone, and \(ap-1\ge2a-1>0\) since \(h\ge3\). Their normalized contributions vanish by (20). If \(j\ge1\), the number of tuples using \(j\) distinct common colors is \(O_h(q^j)\) for each \(p\). Equation (20) and
\[
 q^j e^{-(j+ap-1)t/q}
   =\kappa_t(q)^j
        \exp\left(-[(j-1)(1-a)+a(p-1)]t/q\right)
\tag{22}
\]
show that these contributions vanish unless \(j=p=1\). Summing the finitely many classes proves the exact expansion for the balanced assignment:
\[
 \frac{P(K_{h,t},L)-P(K_{h,t},q)}{(q-1)^t}
       =-(h-1)+hw\,\kappa_t(q)+o(1)
             \qquad(q\log t/t\to a,\ \kappa_t(q)=O(1)).
\tag{23}
\]
This extends the previously known leading-coefficient lower bound to the exact first transition parameter.

We also need strict failure uniformly if \(q\) is well below the transition, potentially bounded. Continue with (18), for \(q>h\). Let \(t_0=h\lfloor t/h\rfloor=t-O_h(1)\), so among \(t_0\) right lists each type occurs equally often. For a tuple as in (20), arithmetic-geometric mean on those factors gives normalized contribution at most
\[
 \left(\frac{q}{q-1}\right)^{t-t_0}
 \exp\left(-(j+ap-1)t_0/(q-1)\right).
\tag{24}
\]
This is the estimate already used by [ZYL, Proposition 5.4], equation (5.2). In the permitted classes \(j+ap-1>0\): for \(j=0\) one has \(p\ge2\), and otherwise \(j\ge1,p\ge1\). If \(q>h\) and \(q=O(t/\log t)\), the prefactor in (24) is \(O_h(1)\), and \(t_0/(q-1)\ge t/q\) for all sufficiently large \(t\) uniformly over this range (it is equivalent to \(t\ge q(t-t_0)\)). Thus the total exceptional contribution is bounded by the sum of \(O_h(1)\exp(-(2a-1)t/q)\) for \(j=0\) and the upper bounds (22), times \(O_h(1)\), for the finitely many classes \(j\ge1\). If \(\kappa_t(q)\to0\), they all vanish, since \(t/q\to\infty\). The lost common monochrome term is exactly \(h-1\) after normalization and the other deficits are nonnegative. The assignment then has strictly fewer colorings for all sufficiently large \(t\).

We can now prove the entire lower implication of (2) by contradiction and subsequences, avoiding any monotonicity assumption in \(q\). If infinitely many pairs \((t,q)\) with \(q\ge2\) and \(\kappa_t(q)\le\kappa_*-\epsilon\) were equal-count instances, take a sequence with \(t\to\infty\). The small-\(q\) construction eliminates \(q\le h\). Boundedness of \(\kappa_t(q)\) implies \(q=O_h(t/\log t)\), since \(q\mapsto\kappa_t(q)\) is strictly increasing and \(\kappa_t(C't/\log t)\to\infty\) for any fixed \(C'>a\). Pass to a subsequence on which \(\kappa_t(q)\) converges. If its limit is zero, (24) gives a contradiction. If its limit is positive, the identity \(\log\kappa_t(q)=\log q-at/q=O(1)\) implies \(q\to\infty\) and \(q\log t/t\to a\) (for instance \(at/q=\log q+O(1)\) together with boundedness \(q=O(t/\log t)\) gives \(q=at/(\log t+O(\log\log t))\)). Then (23) is strictly negative in the limit by \(hw\kappa_*=h-1\), again a contradiction. This proves the lower implication uniformly over all integer \(q\ge2\).

## 4. Upper side away from the narrow transition

We now show that there are no negative list assignments at or above the upper parameter in (2). In this section and §5 suppose to the contrary there is a sequence \(t\to\infty\), integers \(q\ge2\) with \(\kappa_t(q)\ge\kappa_*+\epsilon\), and list assignments for which \(P(K_{h,t},L)<P(K_{h,t},q)\). By the prior [ZYL, Corollary 5.3 and Theorem 1.3 upper-bound proof], for all sufficiently large \(t\) every \(q\ge 3h\,t/\log t\) has equality. (The source gives \(2h+o(1)\); we use the looser constant \(3h\) only as a uniform outer envelope.) Therefore
\[
                 q\le 3h\,t/\log t
\tag{25}
\]
along the counterexample sequence. The parameter lower bound implies \(q\log t/t\ge a-o(1)\): for any fixed \(\eta>0\), at \(q=(a-\eta)t/\log t\) the parameter tends to zero, and it is increasing in \(q\). In particular \(q\to\infty\), \(t/q^2=o(1)\), and \(t/q\) is bounded above and below by positive constants times \(\log t\). Pass to a subsequence on which
\[
                      q\log t/t\longrightarrow\lambda\in[a,3h] .
\tag{26}
\]
All uses of an \(o(1)\) in the upper proof can be taken along this subsequence. We will exclude every possible such sequence. This is sufficient for the uniform-in-\(q\) statement (2).

### 4.1 Small common intersection is always safe in the candidate range

Fix once and for all \(\delta=1/(2h)\). Suppose there is an infinite subsequence of the counterexamples for which \(C<\delta q\), so \(R>(1-\delta)q\). Use arithmetic-geometric mean across all \(q^h\) left tuples, chosen uniformly and independently from their left lists. For each right list \(C_\ell\), the expected number \(r_\ell=|U(\mathbf x)\cap C_\ell|\) of distinct selected colors in it is at most the expected number of selected positions whose color is in it. The latter is
\[
 \frac1q\sum_{c'\in C_\ell}|\{i:c'\in A_i\}|
       \le \frac{hC+(h-1)(q-C)}{q}=h-\frac Rq .
\tag{27}
\]
A right list may contain outside-union colors, with left multiplicity zero, so the same bound remains valid. Uniformly for \(0\le r_\ell\le h\),
\(\log(q-r_\ell)\ge\log q-r_\ell/q-O_h(q^{-2})\).
Summing expected logarithms and applying the arithmetic-geometric mean inequality to (8) gives
\[
 \frac{P(K_{h,t},L)}{q^t}
    \ge q^h \exp\left(-(h-R/q)t/q-O_h(t/q^2)\right).
\tag{28}
\]
On the other hand, from (9),
\[
 \frac{P(K_{h,t},q)}{q^t}
 \le \sum_{j=1}^h S(h,j)(q e^{-t/q})^j
 \le C_h\max\{q e^{-t/q},(q e^{-t/q})^h\},
\tag{29}
\]
as \(j\) ranges from one to \(h\). The ratio of the lower bound (28) to the second term in the maximum in (29) is at least \(\exp((R/q)t/q-o(1))\to\infty\), since \(R/q>1-\delta\) and \(t/q\to\infty\). Its ratio to the first term is at least
\[
             q^{h-1}\exp\left(-(h-1-R/q)t/q-o(1)\right).
\]
The logarithm of this tends to \(+\infty\), uniformly along the subsequence: after division by \(\log t\), its lower limit is at least
\[
               h-1-\frac{h-2+\delta}{a}>0,
\]
because \(a=(h-1)/h\) and \(\delta<1/h\). Here \(\log q/\log t\to1\) by (25)–(26), and \(\lambda\ge a\). Thus (28) eventually exceeds (29), a contradiction. We can henceforth assume every counterexample along the sequence has \(C\ge\delta q\).

### 4.2 Substantial omissions compensate every common deficit

Take \(K_h=(2/\delta)^{h-1}\), a fixed constant. If \(Z\ge K_h Rq\), (13)–(11) show \(G_j\ge D_j\) for all \(1\le j\le h\) when \(q\) is sufficiently large. Indeed \(C\ge\delta q\) implies
\[
 \binom{C-1}{j-1}\ge\frac{(\delta q/2)^{j-1}}{(j-1)!}
\]
for all these \(j\), once \(\delta q\ge2h\). Also \(1/(q-j)\ge1/q\). Substitution in (13) gives
\[
 G_j\ge S(h,j) j (q-j)^t(\delta q/2)^{j-1}Z/q
        \ge S(h,j) j R q^{j-1}(q-j)^t\ge D_j
\]
by the choice of \(K_h\). Thus common tuples alone meet the entire ordinary count, contrary to negativity. We may assume
\[
                            Z<K_h Rq .
\tag{30}
\]

### 4.3 Excluding all limits \(\lambda>a\)

From (7), (6), (30) we have the bound on exceptional mean frequency
\[
               (tR+Z)/B\le at + aK_h q .
\tag{31}
\]
For \(2\le j\le h\), formula (14) and \(C\ge\delta q\) show that the normalized ratio of its contribution to \(R q^{j-1}(q-j)^t\) tends to infinity. More explicitly,
\(B\binom C{j-1}\ge c_h Rq^{j-1}\) for a positive fixed constant \(c_h\), and
\[
 \left(\frac{q-j+1}{q-j}\right)^{t-(tR+Z)/B}
       \ge\exp((1-a)t/q-O_h(1))\to\infty .
\tag{32}
\]
For this inequality use (31), \(t-(tR+Z)/B\ge (1-a)t-aK_h q>0\) eventually, and
\(\log(1+1/(q-j))=q^{-1}+O_h(q^{-2})\). It follows that these classes can pay all deficits \(D_j\) for \(j\ge2\) by (11), with an arbitrarily large factor to spare.

It remains to pay \(D_1=R(q-1)^t\). The exact right-list-free lower bound from (16), using just one mixed tuple per \(e,c\) and averaging, is at least
\[
                         (q-1)^t C B e^{-\ell_q(tR+Z)/B}.
\tag{33}
\]
The ratio of (33) to \(D_1\) is at least a positive constant depending only on \(h\) times
\[
                         q e^{-at/q}\exp(-O_h(1)),
\tag{34}
\]
by \(C\ge\delta q\), \(B\ge R/a\), (31) and \(\ell_q=1/q+O(q^{-2})\), with \(t/q^2\to0\). For \(\lambda>a\), this ratio diverges, because \(q e^{-at/q}\to\infty\). The chosen two-color mixed tuple arguments in (14) at \(j=2\) and (33) are the same subset of the two-color mixed tuples, so we do **not** add their lower bounds as if disjoint. Rather that single class dominates both \(D_1\) and \(D_2\) by factors tending to infinity, hence eventually exceeds their sum. The classes for \(j\ge3\) are genuinely disjoint and each dominates its own deficit. Together with the common baseline this proves nonnegative difference, a contradiction. Thus all remaining counterexample sequences have
\[
                       \lambda=a .
\tag{35}
\]

## 5. The upper side at the exact transition

We are left with a potential negative sequence satisfying (25), (30), (35), \(C\ge\delta q\), and the parameter bound \(\kappa_t(q)\ge\kappa_*+\epsilon\). We show it is impossible, treating all possible limiting parameters and list combinatorics.

Normalize all differences by \((q-1)^t\). From (10)–(11) and \(q e^{-t/q}\to0\) when \(\lambda=a<1\),
\[
                       D/(q-1)^t=R(1+o(1)),
                      \qquad D:=\sum_{j=1}^h D_j ,
\tag{36}
\]
uniformly in \(R>0\); the higher \(j\)-terms are \(O_h(R(qe^{-t/q})^{j-1})\). Therefore a negative assignment must have, using just the monochrome gain (13),
\[
                            z:=Z/(Rq)\le1+o(1).
\tag{37}
\]
Indeed this gain divided by \(R(q-1)^t\) is \(z q/(q-1)\), and if it exceeded the total deficit in (36) no other contribution could restore negativity.

If \(\kappa_t(q)\to\infty\) along a subsequence, the same bound (33)–(34), or (17) dropping its nonnegative logarithmic term, immediately outweighs the full deficit (36). Hence after passing to a further subsequence we may assume \(\kappa_t(q)\to\kappa\) for some \(\kappa\ge\kappa_*+\epsilon\) finite. In particular
\[
                       \frac{t}{q}=\frac{\log q-\log\kappa_t(q)}{a}
                               \sim \frac{\log q}{a}.
\tag{38}
\]

### 5.1 Negativity forces maximal left membership almost everywhere among exceptional colors

We claim
\[
                                B/R\longrightarrow1/a .
\tag{39}
\]
The ratio is always at least \(1/a\). If it exceeded \(1/a+\eta\) on an infinite subsequence for some \(\eta>0\), there would be a fixed \(\xi>0\) with \(R/B\le a-\xi\). Using (37),
\[
             (tR+Z)/B\le(a-\xi)t+O_h(q).
\]
The two-color mixed contribution (33), after division by \(R(q-1)^t\), would then be at least a positive constant times \(q e^{-(a-\xi)t/q-O_h(1)}
=\kappa_t(q)e^{\xi t/q-O_h(1)}\to\infty\). This contradicts the total deficit (36). Thus (39) follows.

By (6), the total membership deficiency of exceptional colors relative to \(h-1\) is
\[
                         \sum_{e\in E}(h-1-m_e)=(h-1)B-hR=o(R).
\tag{40}
\]
All terms are nonnegative integers, so all but \(o(R)\) of the exceptional colors have membership exactly \(h-1\). Since \(B\asymp_h R\) and every \(1\le m_e\le h-1\), their bounded logarithmic weight average in (17) satisfies
\[
                      \frac1B\sum_{e\in E}\log(2^{m_e}-1)
                           =\log(2^{h-1}-1)+o(1)=\log w+o(1).
\tag{41}
\]
This remains valid if \(R\) is bounded: an \(o(R)\) integer count then vanishes eventually. Importantly, we take the geometric mean over **all** exceptional colors, not just the almost all maximally shared ones; this avoids losing a factor of exponential scale by discarding a small number of colors.

### 5.2 Exceptional-only pairs force \(R=o(q)\)

We claim
\[
                                      R/q\longrightarrow0 .
\tag{42}
\]
Suppose otherwise that along an infinite subsequence \(R\ge\eta q\) for some fixed \(\eta>0\); then \(R\to\infty\). Let \(E_*\) consist of the exceptional colors of multiplicity \(h-1\), those missing from exactly one left list. Partition them into \(h\) classes \(E_i^*\), according to the unique missing index \(i\). Each left list contains exactly \(R\) of the \(B\) exceptional colors, so exactly \(B-R\) exceptional colors are absent from it. By (40) its absent colors of nonmaximal multiplicity number at most \(o(R)\). Consequently using (39),
\[
          n_i:=|E_i^*|=B-R+o(R)=\frac{R}{h-1}+o(R)
                       \quad(1\le i\le h),\qquad
          |E_*|=\frac{hR}{h-1}+o(R).
\tag{43}
\]
The error is uniform in \(i\) since \(h\) is fixed.

Every unordered pair \(\{e,f\}\) from different classes \(E_i^*,E_j^*\) covers all left lists in its union of two colors: color \(e\) is absent only at \(i\), color \(f\) only at \(j\ne i\). Choose a left tuple using exactly \(e,f\), assigning \(f\) at position \(i\), \(e\) at position \(j\) and either permitted color in all other positions. These choices give at least one tuple per such unordered pair and distinct pairs yield distinct tuples. They are exceptional-only tuples, disjoint from the common and mixed classes.

The normalized contribution of any such fixed pair has logarithm
\[
 \sum_{\ell=1}^t\log\frac{q-\mathbf 1_{e\in C_\ell}
                                  -\mathbf 1_{f\in C_\ell}}{q-1}
                    =\frac{t-F_e-F_f}{q}+O(t/q^2).
\tag{44}
\]
This follows by expanding the logarithm for the exactly zero, one or two selected colors found in a right list; the error is uniform over pairs. The number of these cross-class unordered pairs is \(\sum_{i<j}n_i n_j=(h/(2(h-1))+o(1))R^2\) by (43). The average of \(F_e+F_f\) over these pairs is at most \((2a+o(1))t\). To check this carefully, every \(e\in E_i^*\) appears in \(|E_*|-n_i=R+o(R)\) pairs, uniformly in \(i\), hence the average is at most
\[
 \frac{(R+o(R))\sum_{e\in E_*}F_e}
              {(h/(2(h-1))+o(1))R^2}
      \le (2a+o(1))t ,
\tag{45}
\]
using (7), (37), \(Z=O(Rq)=o(Rt)\), and \(q=o(t)\). All terms are nonnegative, so replacing the sum on \(E_*\) by the sum over all \(E\) gives a legitimate upper bound.

By arithmetic-geometric mean using (44)–(45), these selected tuples contribute at least
\[
                 \Theta_h(R^2)\exp(-(2a-1+o(1))t/q)
\tag{46}
\]
after normalization. Divide by \(R\). Since \(R\ge\eta q\) and (38) holds, the result is at least a constant times
\[
        q \exp(-(2a-1+o(1))(\log q)/a)
                      =q^{1/a-1-o(1)}\to\infty .
\]
Because \(a<1\) this contradicts (36) even without any other exceptional contribution. This proves (42). We consequently have \(C/q=1-R/q\to1\).

### 5.3 The exact remaining inequality

By (17), (41) and (6), the normalized mixed contribution divided by \(R\) is at least
\[
 \frac{C B}{R}(w+o(1))
           \exp\left(-\ell_q\frac{tR+Z}{B}\right).
\tag{47}
\]
Now \(B/R\to1/a\), \(C/q\to1\), \(\ell_q=1/q+O(q^{-2})\), \(t/q^2\to0\), and \(z=Z/(Rq)\le1+o(1)\). Since \(R/B\le a\) exactly, the exponent in (47) is bounded below by
\[
                 -a\ell_q(t+zq)=-at/q-az+o(1).
\]
Using \(\kappa_t(q)=q e^{-at/q}\), the lower bound in (47) is therefore
\[
                         (w/a+o(1))\kappa_t(q)e^{-az}.
\tag{48}
\]
All error terms tend to zero along the chosen sequence. In particular (42) has removed the possibly order-one loss from \(C/q\); (41) used the total exceptional ensemble, so no small subset was discarded from the exponential mean.

Add this mixed contribution and the monochrome gain from (13) to the common baseline, and subtract the entire deficit (36). The normalized full difference divided by \(R\) is at least
\[
                     -1+z+(w/a)\kappa_t(q)e^{-az}-o(1).
\tag{49}
\]
The monochrome gain belongs to the common tuples whereas the mixed contribution belongs to tuples using an exceptional color, so these two gains are disjoint. The proof of (42) used other exceptional-only tuples only for excluding a separate regime; there is no need to count them again here.

Since \(0\le z\le1+o(1)\), the scalar case \(\kappa_* =a/w\) in (49) satisfies \(z-1+e^{-az}\ge(1-a)z\ge0\) by \(e^{-u}\ge1-u\). For \(\kappa_t(q)\ge\kappa_*+\epsilon\), the additional term is at least
\[
                   (w/a)\epsilon e^{-a(1+o(1))}>0
\]
uniformly over the possible \(z\). Hence (49) is strictly positive for all sufficiently large terms of the counterexample sequence, a contradiction. We have excluded the last remaining regime.

Combining §§4–5 proves the first implication of (2). The sequence argument is legitimate for uniformity: if the claimed uniform threshold implication failed infinitely often, the restriction (25) and the monotone parameter lower bound produce a sequence with a limit (26). We exclude small common intersection, large missing-common gain, all \(\lambda>a\), then all \(\lambda=a\) with unbounded parameter and all finite parameter subsequences. These cases exhaust the possible counterexamples. No fixed-list or fixed-\(q\) limit is being substituted for the universal list-count comparison.

## 6. Converting the sharp transition to the integer thresholds

For each \(t>0\), the real function \(q\mapsto q e^{-at/q}\) on \(q>0\) is strictly increasing, as its logarithmic derivative is \(1/q+at/q^2>0\). Set \(u_*(t)=W(wt)\). The real value \(q_*(t)=at/u_*(t)\) satisfies
\[
 \kappa_t(q_*)=(at/u_*)e^{-u_*}=a/w=\kappa_* .
\]
Fix \(\eta>0\), and for sufficiently large \(t\) let
\[
                 q_-(t)=\frac{at}{u_*(t)+\eta},
                  \qquad
                 q_+(t)=\frac{at}{u_*(t)-\eta}.
\]
Then
\[
 \kappa_t(q_\pm)/\kappa_*
                    =\frac{u_*}{u_*\mp\eta}\,e^{\pm\eta}
                       \ \longrightarrow\ e^{\pm\eta}.
\]
Rounding \(q_-\) downward or \(q_+\) upward changes this ratio by \(1+o(1)\), since \(q_\pm\asymp_h t/\log t\) and the logarithmic derivative on a unit neighborhood is \(O_h((\log t)^2/t)\). Thus for some fixed positive parameter gap \(\epsilon_\eta\), all integers \(q\ge\lceil q_+\rceil\) satisfy the upper implication of (2), and every integer \(2\le q\le\lfloor q_-\rfloor\) satisfies the lower implication, for all sufficiently large \(t\). It follows from the definitions, without assuming equality is monotone at all \(q\), that
\[
          \lfloor q_-\rfloor+1
              \le \nu_\ell(K_{h,t})
              \le \tau_\ell(K_{h,t})
              \le \lceil q_+\rceil .
\tag{50}
\]
Rearrange (50), noting \(at/(q_\pm+O(1))=u_*(t)\mp\eta+o(1)\) in the relevant signs. Because \(\eta>0\) was arbitrary, both thresholds have the form (3). The usual elementary expansion of \(W(wt)\) is
\(\log t-\log\log t+\log w+o(1)\): take logarithms of \(u_*e^{u_*}=wt\), giving \(u_*+\log u_*=\log t+\log w\), first deduce \(u_*/\log t\to1\), then substitute \(\log u_*=\log\log t+o(1)\). This proves (4) and completes the theorem.

## 7. Scope and references

[ZYL] X. Zhao, X. Yan, M. Lu, *List-color function thresholds for \(K_{2,t}\) and general graphs*, arXiv:2612.35800v1, 11 December 2026, actual §1 Theorem 1.3, §5.1 Corollary 5.3, §5.2 Proposition 5.4 and its equation (5.2). https://arxiv.org/html/2612.35800v1 . We expressly use their balanced missing-color lists, their broad fixed-\(h\) upper envelope, and the elementary complete-bipartite tuple formulas. The order of growth and prior lower leading coefficient are their results. The exact critical parameter and denominator constant are new relative to the earlier matching leading coefficient in [BS].

[BS] Blake Stone, *The sharp list-color threshold for complete bipartite graphs with a fixed small part*, December 29, 2026. Immutable prior manuscript: https://github.com/blakestone-x/math/blob/60fe06b002fc13891444a2e309762eec992dc3ba/Graph-Theory/Zhao-Yan-Lu-CompleteBipartiteListColorThreshold-SharpTwoTerm-20261229/manuscript.tex . Theorem 1 proves the denominator with O_h(1) error. The present argument imports its common/rare method and strengthens the precision to a specified constant plus o(1). No first leading coefficient or log-log correction claim is made.

[KKMRST] Kaul, Kumar, Mudrock, Rewers, Shin and To, source listed as [6] in [ZYL], prior questions about list color function thresholds and earlier work on \(K_{2,t}\). Their precise \(h=2\) conjecture is already resolved by [ZYL]; no novelty claimed there. The number/threshold distinction and eventual equality are classical in the list color literature (Donner 1992; see the original definitions in [ZYL, §1] and Kirov–Naimi's monophilic terminology).

The theorem is for each fixed \(h\ge3\). It does not claim uniform asymptotics when \(h\) grows with \(t\), the exact integer location of either threshold within the vanishing-parameter window, or the exact general extremal coefficient across all graphs with \(m\) edges. The all-assignment upper estimates do not require any structural restriction on the right lists. The lower construction's precise parameter threshold and the arbitrary-list upper proof agree; they establish genuine equality of the asymptotic constants for both threshold notions, not merely matching orders.

Independent cold mathematical audits, actual source provenance, and exact current-prior gate pending.


## 8. Verification and prior screening

The exact integer diagnostic `ListColorBipartite-FixedH-LambertWTransition-ExactDiagnostic-20270102.js` independently compares the balanced construction's inclusion-exclusion count against direct enumeration of every left tuple: 108 exact BigInt comparisons passed (h=3,4,5, q=h through h+3, t=1 through 2h+1). A supplementary numerical check compares the sign of the normalized difference to the proved limiting transition, for h=3 through 7 and parameter ratios 0.8 and 1.2 at q=10^7; all ten signs agree. These are diagnostics, not proof of the arbitrary-assignment upper theorem.

Independent mathematical audits on January 2, 2027: prior reviewer HARD, director HARD and geometry reviewer HARD, each reconstructing the full deficit/compensation argument and the new exceptional-only pair rigidity, all-q sequence uniformity, denominator inversion and both threshold definitions. The actual Zhao–Yan–Lu v1 full text and the December 29 own prior manuscript are read and credited above. Fresh focused claim-only dual ranking across WRS 14,045 and AIRR 5,391 records (13:53 UTC), direct Lambert W/loglog queries and actual nearest source checks found no exact fixed-h constant: the adjacent AIRR works concern proportional choice and ordinary chromatic polynomial real log-concavity, not the list-color function threshold; Zhao–Yan–Lu's work gives only fixed h≥3 order and lower coefficient. The December 29 own result already proves the two-term scale with unspecified O_h(1), and is not claimed anew. The new stated precision is the constant plus o(1) and all-q transition. This is a scoped priority search, not external peer review or absolute priority proof.
