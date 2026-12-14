# An exact defect formula and a mixed equality theorem for truncated sumsets

**2883.** Take two unions of complete cosets, remove points from their interiors and add points outside. When the two error budgets preserve the truncation cut, the shortfall from the product bound is a sum of nonnegative terms: two quotient excesses, single-residue deletion and addition costs, and three pair-interaction counts. At prime index we classify equality when both kinds of error occur and both budgets have slack.

This is a direct calculation **given** the reference cosets. It does not assert that arbitrary inputs admit such a description. The bound has the form proposed in [Grynkiewicz–Wang, (2.43)][GW]; we do not prove the unrestricted numerical conjecture or assert that two different popular sumsets have the same stabilizer.

## 1. Reference cosets and physical errors

Let \(G\) be a finite abelian group, \(H\le G\) of order \(h\ge2\), and
\(\pi:G\to Q=G/H\) the quotient map. Assume \(Q\) has prime order \(p\), and identify it with \(\mathbb Z/p\mathbb Z\). For sets \(U,V\) in a common group write
\[
 r_{U,V}(z)=|\{(x,y)\in U\times V:x+y=z\}|,\quad
 F_j(U,V)=\sum_z\min(j,r_{U,V}(z)),\quad
 E_j(U,V)=F_j(U,V)-j(|U|+|V|-j).
\]
Use \(E_0=0\) even for empty inputs. Put \(t=sh+u\), where \(s\ge0\) and \(1\le u<h\) are integers. Our reference sets in \(G\) are \(\pi^{-1}X,\pi^{-1}Y\) for \(X,Y\subseteq Q\) with sizes \(a,b\). Write \(R=r_{X,Y}\) and suppose
\[
                   \varnothing\ne\Gamma=\{z:R(z)\ge s+1\}\ne Q .
\]
A pair of quotient residues has a **low** sum if their sum is outside \(\Gamma\).

For each reference input delete some of its points (**holes**) and add some points outside it (**extras**), obtaining \(A,B\), respectively. Count errors with their input side, even if a point of \(G\) occurs on both sides. Let the total numbers of holes and extras satisfy
\[
                    0\le\rho\le h-u,\qquad 0\le\ell\le u.       \tag{1}
\]
In particular \(t\le\min(|A|,|B|)\): the nonempty high cut requires \(a,b\ge s+1\). Define
\[
                 D_t=t(|A|+|B|-t)-F_t(A,B).
\]

Write \(E_j=E_j(X,Y)\). For each physical hole \(v\), \(E_s^-(v)\) means the level-\(s\) excess after deleting its **one quotient residue** from the corresponding reference set; for an extra \(v\), \(E_{s+1}^+(v)\) is the level-\(s+1\) excess after adjoining its quotient residue to that side. These are individual tests on the original quotient sets, never successive changes. Repeated residues are counted with their physical multiplicities.

Let \(L_{--},L_{++},L_{-+}\) count pairs of errors **on opposite inputs** with low quotient sum: respectively two holes, two extras, or one of each. Count each pair once; \(L_{-+}\) includes both orientations (hole on the first side or on the second).

**Theorem 1 (exact identity).** Under these assumptions,
\[
\begin{aligned}
 (u-\ell)(h-u-\rho)-D_t
  ={}&h\left[(h-u-\rho)E_s+(u-\ell)E_{s+1}
            +\sum_{v\ {\rm hole}}E_s^-(v)+\sum_{v\ {\rm extra}}E_{s+1}^+(v)\right]\\
     &+L_{--}+L_{++}+(\rho\ell-L_{-+}).                            \tag{2}
\end{aligned}
\]
Every term on the right is nonnegative. Thus \(D_t\le(u-\ell)(h-u-\rho)\), with equality exactly when every displayed contribution vanishes; an excess with coefficient zero need not vanish.

When \(\ell<u\), the actual set \(\{z:r_{A,B}(z)\ge t\}\) is \(\pi^{-1}\Gamma\), hence has stabilizer exactly \(H\). Dropping the extras gives \(A',B'\) with
\[
 A'+B'=\{z:r_{A',B'}(z)\ge u\}
       =\{z:r_{A,B}(z)\ge u\}=\pi^{-1}(X+Y).
\]
The last set can be all of \(G\). For \(\ell=u\) we claim the identity, not preservation of the actual level set: a low target may reach exactly \(t\).

## 2. Proof of the identity

Every physical target over \(z\) has \(hR(z)\) representations in the filled inputs. Each hole destroys at most one of them and each extra creates at most one additional pair for that target. Thus targets over \(\Gamma\) still have at least \((s+1)h-\rho\ge t\) representations, while the others have at most \(sh+\ell\le t\). This proves the level-\(t\) assertion for \(\ell<u\), using the trivial stabilizer of a proper nonempty subset of a group of prime order. The same argument above \(X+Y\) gives at least \(h-\rho\ge u\) representations without extras, and outside it at most \(\ell\) with extras, proving the level-\(u\) assertion.

For the filled inputs the truncated total is
\[
                  h(h-u) F_s(X,Y)+hu F_{s+1}(X,Y)
\]
by evaluating a single quotient target on each side of the cut. Subtract this from \(t(ha+hb-t)\) to obtain the filled deficit
\[
                      u(h-u)-h(h-u)E_s-huE_{s+1}.                \tag{3}
\]
For any error \(v\), let \(m_v\) count residues in the **opposite reference set** making a low sum with \(\pi v\). On deleting one quotient residue the count \(F_s\) falls by \(m_v\), because exactly the affected cells with original \(R\le s\) lose truncated mass. On adjoining a quotient residue \(F_{s+1}\) rises by \(m_v\). Thus
\[
       E_s^-(v)=E_s+s-m_v,\qquad
       E_{s+1}^+(v)=E_{s+1}+m_v-(s+1)                            \tag{4}
\]
in the respective cases. At \(s=0\) a hole has \(m_v=0\), as required.

Only low cells change the physical truncated total. Each hole costs \(h m_v\) and each extra adds \(h m_v\) against the filled opposite input. Correct the double count of deleted pairs by adding \(L_{--}\); add the new pairs of extras \(L_{++}\); subtract \(L_{-+}\), since those partners of extras are absent. This is exact even if a low cell reaches the threshold. The change in the size term of the deficit is \(t(\ell-\rho)\). Combining these changes with (3) and (4) gives (2).

Because \(\Gamma\ne Q\), the pigeonhole estimate \(R(z)\ge a+b-p\) yields \(a+b\le p+s\). By [Pollard's theorem][NOOS] the original two excesses are nonnegative. After one quotient deletion the smaller size is still at least \(s\) and the sum of sizes at most \(p+s-1\); after one addition the smaller size is at least \(s+1\) and the sum at most \(p+s+1\). These are exactly the required Pollard ranges. Use the zero convention at level zero. The pair terms are nonnegative since \(L_{-+}\le\rho\ell\). This proves Theorem 1.

**Two-sided holes.** For \(\ell=0\), (2) specializes to
\[
 D_t=u(h-u-\rho)
       -h\left[(h-u-\rho)E_s+uE_{s+1}+\sum_{v\ {\rm hole}}E_s^-(v)\right]-L_{--}.
\]
This includes \(\rho=h-u\). For example take \(X=Y=\{0,\ldots,s\}\) with \(p>2s+1\), and put holes at will over \(0\) on the first side and \(s\) on the second. Here \(\Gamma=\{s\}\); both original excesses vanish, every hole has \(m_v=s\), and all opposite hole pairs are high, giving equality. This includes \(s=0\).

## 3. Mixed equality: the complete list

**Theorem 2.** Assume in addition that
\[
                     0<\rho<h-u,\qquad 0<\ell<u .                \tag{5}
\]
Then equality in the product bound holds if and only if, after possibly swapping the inputs, **all holes are on the first input and all extras are on the second**, and one of the following applies.

1. **Small first input.** \(a=s+1\) and \(|\Gamma|=b-s\). Arbitrary holes over \(X\) and extras over \(Q\setminus Y\) are allowed.
2. **Complementary sets.** \(a>s+1,\ s=0,\ a+b=p\). For some \(g\in Q\),
   \(Y=Q\setminus(g-X)\). All holes lie over a single \(x\in X\); all extras lie over \(g-x\).
3. **Endpoint transfer.** \(a>s+1\) and we are not in the parameter range \(s=0,\ a+b=p\). There are \(x_0,y_0\in Q,\ d\ne0\) such that
   \[
        X=x_0+d\{0,\ldots,a-1\},\qquad Y=y_0+d\{0,\ldots,b-1\}.
   \]
   All holes lie over \(x_0\), all extras over \(y_0-d\). Reversing \(d\) allows the other end.

Within designated fibers there is no positional restriction beyond (5). Equality is possible for every feasible \(p,s,h,u,\rho,\ell\) here: \(p\ge s+2\) follows from \(2s+2\le a+b\le p+s\); take any \(X\) of size \(s+1\) and \(Y=-X\). Then \(\Gamma=\{0\}\) by triviality of the period of \(X\), and case 1 applies.

### 3.1. Necessary placements and small cases

The term \(\rho\ell-L_{-+}\) must vanish. Since both errors occur, all holes must be opposite all extras, and **every** hole-extra pair must have a low quotient sum. Orient the sides as stated. Then \(L_{--}=L_{++}=0\) automatically. The remaining conditions by (2), (4) and (5) are exactly
\[
 \begin{gathered}
 E_s=E_{s+1}=0,\qquad |\Gamma|=a+b-2s-1,\\
 m_v=s \text{ for every hole},\qquad m_v=s+1 \text{ for every extra}.
 \end{gathered}                                                   \tag{6}
\]
Here the cardinality is redundant: \(F_{s+1}-F_s=|\Gamma|\).

If \(a=s+1\), then \(F_{s+1}=ab\) and \(E_{s+1}=0\); the other original excess vanishes precisely when \(|\Gamma|=b-s\). Every high residue \(z\) then uses every \(x\in X\), so for each \(x\) the number of low partners in \(Y\) is \(b-|\Gamma|=s\). Any \(y\notin Y\) makes only low sums with \(X\), giving \(s+1\) low partners. This proves case 1.

If \(a>s+1,\ s=0,\ a+b=p\), then (6) demands \(X+Y=Q\setminus\{g\}\), forcing \(Y=Q\setminus(g-X)\) by sizes. Conversely this complement gives exactly that sumset by Cauchy–Davenport. Holes have no low partners in \(Y\); every extra has one low partner in \(X\). Every opposite error pair must sum to \(g\), precisely the simultaneous single-fiber restriction of case 2.

### 3.2. Why the remaining inputs are progressions

From now on \(a\ge s+2\) and the complementary parameter range is excluded. We use [Nazarewicz, O'Brien, O'Neill and Staples, Theorems 1–3][NOOS] for prime cyclic groups: Theorem 1 records the Vosper inverse at level one, Theorem 2 is Pollard's inequality, and Theorem 3 gives its higher-level equality cases. We also use this elementary observation: if a nonempty proper \(U\subset Q\) meets a nonzero translate in exactly \(|U|-1\) points, then \(U\) is a progression in the translation step. In the cyclic ordering by that step there is exactly one run of points of \(U\).

* If \(s=0\) and \(b=1\), write \(Y=\{y_0\}\). An extra over \(y\notin Y\) has exactly one low partner, so \(X+y\) meets \(\Gamma=X+y_0\) in \(a-1\) points. The observation applies. If \(s=0,\ b\ge2\), then \(a+b\le p-1\), so \(E_1=0\) forces common-step progressions by Vosper.
* Let \(s\ge1,\ b=s+1\). Here \(|\Gamma|=a-s\ge2\) and \(\Gamma-Y\subseteq X\), since a high sum must use every member of \(Y\). Cauchy–Davenport gives \(|\Gamma-Y|\ge|\Gamma|+b-1=a\), with \(a\le p-1\). Thus equality holds. If \(a\le p-2\), Vosper makes \(\Gamma,-Y\) common-step progressions, hence also \(X,Y\). If \(a=p-1\), let \(x_*\) be the omitted quotient residue of \(X\). Then \(\Gamma=Q\setminus(x_*+Y)\). A hole over \(x\in X\) has exactly \(s=b-1\) low partners, so \(x+Y\) meets \(x_*+Y\) in \(b-1\) points. Thus \(Y\) is a progression and \(X\), missing just one point, is a progression in the same step.
* Let \(s\ge1,\ b\ge s+2\). Apply the higher-level inverse theorem at \(j=s+1\) using \(E_j=0\). Both sizes exceed \(j\) and \(a+b\le p+j-1\). Aside from common-step progressions, the only possible case is \(a=b=j+1\) and \(Y=g-X\) for some \(g\). Then \(|\Gamma|=3\), and besides \(g\) a high sum gives an overlap of \(X\) with a nonzero translate in at least \(j=a-1\) points. The overlap cannot be full, so the same observation makes \(X,Y\) common-step progressions here as well.

All uses of the translate observation are on proper sets: a full input would make \(R\) constant, contrary to the chosen cut.

### 3.3. Which endpoints can transfer

Translate the inputs independently and scale the common step to one, so \(X=[0,a-1]\) and \(Y=[0,b-1]\) in integer representatives. Set
\[
               \alpha=a-s-1>0,\qquad \gamma=p+s-a-b\ge0 .
\]
We have \(\Gamma=[s,a+b-2-s]\). Indeed the ordinary integer convolution increases by one up to the smaller size, stays there and decreases by one. Any two entries merged by reduction modulo \(p\) total \(a+b-p\le s\), so they remain low. This also preserves \(F_s,F_{s+1}\): in the unwrapped convolution the \(j\)-th level set has \(a+b-2j+1\) entries for \(1\le j\le\min(a,b)\), giving both equalities \(E_s=E_{s+1}=0\).

For a hole over \(x\in X\) and an extra over \(b+j\notin Y\), \(0\le j\le\alpha+\gamma\), counting the entries outside the high interval gives
\[
 m_x=(s-x)_++(s-a+1+x)_+,\qquad
 m_{b+j}=a-(\alpha-j)_+-(j-\gamma)_+,
 \quad r_+=\max(r,0).
\]
For the first formula use the low tails below \(s\) and above \(a+b-2-s\). For the second, the low interval on the lifted sums is \([a+b-1-s,p+s-1]\), flanked by two high portions. The pair itself is low precisely when
\[
                       \alpha\le x+j\le a-1+\gamma.              \tag{7}
\]
If \(s>0\), the first margin in (6) forces \(x=0\) or \(a-1\); if \(\gamma>0\), the second forces \(j=0\) or \(\alpha+\gamma\). At least one of these endpoint restrictions applies since \(s=\gamma=0\) was excluded. When both restrictions hold, (7) excludes pairing the two lower or the two upper endpoints. If only the first holds then \(\gamma=0\), so \(x=0\) forces \(j=\alpha\) and \(x=a-1\) forces \(j=0\). If only the second holds then \(s=0\), so \(\alpha=a-1\) and again (7) determines the other coordinate. Thus the possibilities are just
\[
                     (x,j)=(0,\alpha+\gamma)\quad\text{or}\quad(a-1,0).
\]
Both pairs give the required margins, and every hole must be compatible with every extra. Thus one common endpoint choice is forced; conversely it suffices. As \(b+\alpha+\gamma=p-1\), the two choices are exactly case 3. This proves Theorem 2.

## 4. Reproduction and scope

Run \(\texttt{python3 -IB verify.py}\) and compare with [replay.txt](replay.txt). The script tests quotient placements up through prime 11, and directly convolves small cyclic lifts including closed-budget cases. Each input is normalized independently up to translation. These checks are diagnostics, not assumptions of the proof.

The ordinary and popular stabilizers need not coincide; compare the separate [counterexample][counter]. The proof here does not select the reference sets from an arbitrary pair, make a priority claim, or extend the inverse theorem to composite quotients.

**References checked 2026-12-14.** David J. Grynkiewicz and Runze Wang, [*Pollard's theorem in general abelian groups*, arXiv:2601.17922v1][GW], pp. 22–23. E. Nazarewicz, M. O'Brien, M. O'Neill and C. Staples, [*Equality in Pollard's theorem on set addition of congruence classes*, Acta Arith. 127 (2007), 1–15][NOOS], Theorems 1–3.

[GW]: https://arxiv.org/pdf/2601.17922v1#page=23
[NOOS]: https://www.impan.pl/shop/en/publication/transaction/download/product/82135#page=1
[counter]: https://github.com/blakestone-x/math/blob/3856b08d2c32d80afc6410f1dc3a5649f9f39d1c/Kneser-Pollard/stabilizer-counterexample-2828/theorem.md
