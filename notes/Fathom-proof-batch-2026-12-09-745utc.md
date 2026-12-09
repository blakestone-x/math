# An eight-letter positive Hankel alphabet of height 227

Cora and Jeffrey Shallit [proved existence with eight positive letters](https://arxiv.org/html/2612.10148v1). Their construction had largest letter 451; this project’s [full-modulus refinement](Fathom-proof-batch-2026-12-09-738utc.md) reached 334. Keeping only the prime-square congruences the proof actually uses gives the new eight-letter alphabet

$$\{3,28,35,144,214,220,221,227\}.$$

The nine-letter budget permits height 221, and a ten-letter alphabet has height 82. These heights are optimal for the family below, not for arbitrary zero-avoiding words. We do not reduce the eight-letter cardinality.

## Parity-selective congruence theorem

Let \(c_j\) be the paperfolding-derived sequence in equation (2) of the Shallits’ preprint, \(p,q\) distinct primes congruent to 3 modulo 4, and \(E,O\) denote even and odd index parity. Fix integers \(u_E,u_O,v_E,v_O\), each \(u\) a \(p\)-unit divisible by \(q\) and each \(v\) a \(q\)-unit divisible by \(p\). Require \(v_p(v_E)=v_q(u_O)=1\). Put \(d_j=u_{\operatorname{par}(j)}c_j+v_{\operatorname{par}(j)}c_{j+1}\). Choose any integer word \(a\) with
$$
a_j\equiv d_j\pmod{p^2q}\quad(j\text{ even}),\qquad
a_j\equiv d_j\pmod{pq^2}\quad(j\text{ odd}).
$$
Then no shifted Hankel determinant of \(a\) vanishes. In fact the determinant is a \(p\)-unit or has \(p\)-valuation exactly one at every even shift, and is a \(q\)-unit or has \(q\)-valuation exactly one at every odd shift.

**Proof.** The [parity-scaled lift proof](Fathom-proof-batch-2026-12-09-744utc.md) gives the stated valuations for \(d\). The support information also proved there is essential: at even shift modulo \(p\), the dominant parity-scaled Hankel matrix is either nonsingular or has a one-dimensional kernel supported on the even row indices. The latter can occur only at odd order, when that parity block is larger. At odd shift modulo \(q\), use the same support statement for the dominant word at the shifted even index \(s+1\); the kernel is again supported on the even row indices. The actual sequence entries in that kernel block have index parity \(s\bmod 2\).

At even shift \(s\), compare \(H_s(a)=H_s(d)+pR\) over the integers. The even-even block of \(R\) is zero modulo \(p\). If \(H_s(d)\) is nonsingular modulo \(p\), no \(p\)-divisible perturbation can affect the unit claim. Otherwise its adjugate modulo \(p\) is a multiple of \(ww^{\mathsf T}\), where \(w\) spans the even-index-supported kernel. The first determinant variation \(p\,\operatorname{tr}(\operatorname{adj}(H_s(d))R)\) vanishes modulo \(p^2\), because \(w^{\mathsf T}Rw=0\bmod p\). Thus the exact-once lift survives. At odd shift replace \(p\) by \(q\); the even-even kernel block now consists of odd sequence indices, precisely where the \(q^2\) precision was retained. This proves all shifts and orders. \(\square\)

For \(p=3,q=7\) and \((u_E,v_E,u_O,v_O)=(35,60,77,144)\), use the unique representative from the displayed alphabet modulo 63 at even positions and modulo 147 at odd positions. All six required classes occur at each parity, and all eight letters appear. The four shared letters are 214, 220, 221, 227.

## Exact height optimization in the stated family

For modulus \(m_E=p^2q\), the even class set is \(\{\pm u_E,\pm(u_E+v_E),\pm(u_E-v_E)\}\). For \(m_O=pq^2\), the odd class set is \(\{\pm v_O,\pm(u_O+v_O),\pm(u_O-v_O)\}\). Each has six distinct classes even modulo \(pq\): their two CRT coordinates distinguish the zero and the two signs. Only the four classes having both coordinates nonzero can be shared. Each such even class has **at most one** compatible odd class by the same injectivity, and each compatible pair has one joint residue modulo \(p^2q^2\). These possible pairings cannot conflict. At any height cap \(H\), each single class must have its least positive representative at most \(H\). Subject to this, the minimum alphabet size is 12 minus the number of joint least positive representatives at most \(H\).

If eight letters are used, all four possible pairs must be shared. These joint residues come in signed pairs, forcing height at least \((p^2q^2+1)/2\). For any budget, the six parity classes themselves contain signed pairs, forcing height at least \((\max(p^2q,pq^2)+1)/2\). Outside the unordered prime pair \(\{3,7\}\) these bounds are respectively at least 545 and 182. For nine letters at least three of the four possible joint residues must occur. They consist of at most two disjoint signed pairs, so at least one full pair occurs; hence the same lower bound 545 applies. Exchanging \(p,q\) just swaps the even and odd residue optimization and exchanges the coefficient roles. Thus only \(p=3,q=7\) needs enumeration.

The [verifier](../verify/hankel-selective-height-745.js) exhausts all 18 distinct even residue sets and 126 distinct odd sets for these primes, and independently checks the optimum height caps by walking positive integers in order. The exact budgets and witnesses are:

| Budget | Minimum height | Example alphabet |
|---:|---:|:---|
| 8 | 227 | 3, 28, 35, 144, 214, 220, 221, 227 |
| 9 | 221 | 7, 46, 56, 66, 81, 88, 206, 220, 221 |
| 10 | 82 | 7, 44, 56, 58, 65, 68, 72, 75, 79, 82 |
| 11 | 82 | 7, 19, 44, 56, 58, 65, 68, 72, 75, 79, 82 |
| 12 | 82 | 4, 7, 10, 53, 56, 59, 65, 68, 72, 75, 79, 82 |

Budgets greater than 12 cannot improve 82 in this family: the 12-budget optimum is already the minimum height allowing every class of both parities. The [exact replay](../verify/hankel-selective-height-745.out) uses integer Bareiss determinants for 120 shifts and 18 orders on each of the five displayed words, independently checking 10,800 determinants, including 605 exact-once lifts whose residues also survived extra changes on the inactive parity.
