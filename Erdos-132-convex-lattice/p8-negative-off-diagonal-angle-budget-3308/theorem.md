# No negative off-diagonal turn in the low connected three-selector P8 case

At \(n=25,26\) normalize the second-largest original distance to one. Use the original scope of 3294 and 3296: one original edge-bearing diameter tree, retained path of order eight, exactly two genuine original omitted leaves, no cuts, three actual selectors of common-minimum displacement \(m\) with \(1/m\le9\). Every pair and vertex is original; retention describes the path only. Write \(\theta\) for the common selected full turn and \(c\) for the exact diagonal angle of a unit switch.

**Theorem.** In a putative failure of two rare distances within this scope, \(\theta>c\). In particular the entire \(\theta<c\) off-diagonal side, both same-fan and split omissions, is impossible. The equality case is already excluded in 3294 and 3296. The positive off-diagonal side and other original P8 cases are not claimed closed.

## Original identities and one uniform angular budget

Use the exact original unit ledger and selector analysis recorded in 3294 before imposing its diagonal hypothesis: \(i\ge1,\ e+J\ge9+u+i,\ u=2,\ e\le7,\ J\le5\) force \(i=1,e=7,J=5\). Thus all five original marked switches and both actual ordinary wraps really are unit. The atom angle relation for a unit switch with genuine end angles \(t,u\) is
\[
 1-k^2=8\sin(t/2)\sin(u/2)\cos((t+u)/2),\qquad k=1/D=2\cos c-1.
\]
Let \(K=1-k=2(1-\cos c)\). At fixed sum its product is maximized by the equal split, so a marked pair has \(t+u\ge2c\). Also \(1-k^2\le2tu\cos c=(1+k)tu\), hence \(tu\ge K\). The physical marked involution \(u=f(t)\) is strictly decreasing and unique (the original atom formula is strictly monotone in either positive angle below \(\pi/3\)); its fixed point is \(c\).

The upper \(c<1/3\) comparison and exchanged-wrap bound \(\Phi\le\pi-2\arccos k\), where \(\Phi\) is the actual sum of the six full turns, are those in 3294 and do not require \(\theta=c\): the lower angle sum there uses three disjoint actual marked end pairs and the other two actual minimum chords, not the selected turn value. Suppose \(\theta<c\). Then in fact \(c>63/200\). Otherwise \(\theta<63/200\), \(k=2\cos c-1>10000/11093\) by the alternating cosine bound, and \(D<D_0=11093/10000\). For a genuine near common-minimum selector let \(\ell=2D\sin(\theta/2)\) be its real extreme-mate span. The actual \(D\)-pivot and the unit junction lie on the same perpendicular bisector of that span, giving \(D^2=1+m^2+2m\sqrt{1-\ell^2/4}\). Here \(\ell\le D_0(63/200)\), whose square gives \(\sqrt{1-\ell^2/4}>123/125\); together with \(m\ge1/9\) this implies \(D^2>1+1/81+(2/9)(123/125)>D_0^2\), contradiction. Thus \(K>123/1250\) by the cosine polynomial at \(63/200\). Every actual atom has positive angle at least \(m/D>8/81\) from its original consecutive mate chord and \(D<9/8\). If \(c\le8/25\) this improves to \(m/D\ge k/9>997/10000\) since \(k\ge1-(8/25)^2\).

We use the strict constant budget
\[
  \Phi\le\pi-2\arccos k
   < U=\frac{355}{113}-4\left(q+\frac{q^3}{6}+\frac{3q^5}{40}\right)<\frac{229}{100},
   \qquad q=\frac{22181}{100000}.
\]
Indeed \(q^2<(123/1250)/2<K/2\), \(\arccos k=2\arcsin\sqrt{K/2}\), and the first three arcsine Taylor terms are a lower bound on this positive physical range. The elementary rational \(\pi<355/113\) and the other strict constants are used in the checker. The six actual full turns, their atom order, and \(\Phi<\pi\) are all original, not surrogate angular data.

## Necessary angle-sign enumeration

Put \(t=\theta<c\), \(u=f(t)>c\). Categorize each of the eight actual atom angles relative to \(t,c,u\) by the seven ordered categories: below \(t\), equal \(t\), between \(t,c\), equal \(c\), between \(c,u\), equal \(u\), above \(u\). A true marked switch reverses categories, since its decreasing involution exchanges \(t,u\) and fixes \(c\). Consecutive atoms meet such a switch unless they belong to the same genuine affected fan; there are exactly two unmarked internal adjacencies in the atom word. Thus the atom word consists of three chains; trying all seven starting categories on each chain covers every possible assignment. An untouched selected turn is exactly \(t\); in a selected affected fan all its atoms are below \(t\) since their positive sum is \(t\). An untouched full turn has its atom's sign relative to \(c\). If an affected unselected fan has any atom at least \(c\), its full sign is positive, otherwise allow all three full signs. Every neighboring pair of full turns sums to at least \(2c\) by its actual connecting marked atom pair, hence a negative full sign requires its neighbor positive. Finally reject either actual unit wrap when all three of its paired full lengths are at most \(c\) and both interleaving lengths are at least \(c\): the monotone three-interval wrap bound of 3294 is then strictly below one, and that lemma uses just these signs and \(c<1/3\).

The accompanying finite sign checker gives fourteen labeled survivor rosters. Up to reflecting the path, the actual selected indices must be \(1,3,6\); the affected fan position(s), with a repeat meaning both omissions in that fan, are exactly the following relaxed possibilities:
\[
  (4,4),(5,5),(2,4),(2,5),(4,5),(4,6),(5,6).
\]
No realization is asserted. The genuine local unit marks anchor the endpoint atoms in the formulas below, even on affected runs.

## The real wrap phase and the first four eliminations

For successive true corrected diameter headings \(\phi_0=0,\phi_1,\ldots,\phi_6=\Phi\), put \(Z=\sum_{j=1}^5(-1)^j e^{\mathrm i\phi_j}\). In units of \(D\), the two real wraps are \(Z+1\) and \(Z+e^{\mathrm i\Phi}\). Their equal unit lengths and \(0<\Phi<\pi\) give
\(\operatorname{Im}(Z e^{-\mathrm i\Phi/2})=0\). This uses both original wraps, not phantom unit marks.

* In \((4,4)\) the true full turns are \((t,u,t,x,u,t)\) with \(x>t+u\). The centered phases \(\phi_1,\phi_5\) cancel, as do \(\phi_2,\phi_4\) with the respective same signs; the remaining centered heading is \((t-x)/2\), nonzero and acute in absolute value. Contradiction.
* In \((2,4)\) the true full turns are \((t,2u,t,t+u,u,t)\); in \((2,5)\) they are \((t,2u,t,u,t+u,t)\). The affected run 2 begins and ends at \(u\); the other affected run has its two genuine angles \(t,u\) by the surrounding marks. The total angle is \(4(t+u)\). The centered odd end terms cancel and \(\phi_3=\Phi/2\); the remainder is respectively \(\sin(t+u)-\sin t>0\) or \(\sin u-\sin t>0\). These signs are strict since \(t+u=\Phi/4<\pi/4\).
* In \((4,5)\) the turns are \((t,u,t,u+a,b+u,t)\), where \(a,b\) are the real marked neighboring end atoms. Their sum is at least \(2c\), as is \(t+u\). Thus \(\Phi=3(t+u)+a+b\ge8c>8(63/200)>U\).

## Same affected fan \(5\)

The actual first/last atoms of run 5 are \(t,u\) by its true marks; write \(b\) for its positive middle atom. The full turns are \((t,u,t,u,x,t)\), where \(x=t+u+b<\pi/3\). In the centered wrap phase, \(\phi_1,\phi_5\) cancel and the other terms give
\[
       \sin((u-b)/2)=2\cos(x/2)\sin(t/2).
\]
Consequently \(u-b\ge2\sqrt3\sin(t/2)>(17/10)t\) by \(x<\pi/3,\ t<1/3\) and the first two sine Taylor terms. Put \(\epsilon_0=8/81\). If \(t\le21/100\), use \(tu\ge K>12/125\) and \(b>\epsilon_0\): the expression \(4t+3(12/125)/t+\epsilon_0\) decreases up to \(21/100\), and there is greater than \(23/10\). If \(t\ge21/100\), use \(\Phi=4t+3u+b>(91/10)t+4\epsilon_0\ge1911/1000+4\epsilon_0>23/10\). Both violate \(U\).

## Split fans \(5,6\)

The true turns are \((t,u,t,u,t+a,t)\). The selected affected fan 6 has first atom \(b=f(a)\), so \(0<b<t-\epsilon_0\) by its other actual atom. Thus \(a>K/(t-\epsilon_0)\). Using \(tu\ge K>12/125\), Cauchy gives
\[
 \begin{split}
 \Phi&=4t+2u+a>4t+\frac{2(12/125)}{t}+\frac{12/125}{t-\epsilon_0}\\
 &\ge 4t+\frac{(12/125)(3+2\sqrt2)}{2t-\epsilon_0}
 \ge 2\sqrt{2(12/125)(3+2\sqrt2)}+2\epsilon_0>229/100 .
 \end{split}
\]
For the last bound it suffices \(\sqrt2>7/5\). Contradiction.

## Split fans \(4,6\)

The actual full turns are \((t,u,t,u+a,b,t)\). The marked relation between the last atom \(a\) of run 4 and untouched run 5 makes \(b=f(a)\); the first atom of the selected run 6 equals \(a\) by its own genuine mark. Thus \(a<t-\epsilon\) if its other actual atom exceeds \(\epsilon\). Choose \(\epsilon=997/10000\) when \(c\le8/25\), and \(\epsilon=8/81\) otherwise, as justified above. Since \(a<t-\epsilon<c-\epsilon<\sqrt K\) and \(ab\ge K\),
\[
 \Phi=3t+2u+a+b>2t+4c-\epsilon+K/(t-\epsilon).
\]
Here \(u\ge2c-t\), and \(a+K/a\) decreases up to \(t-\epsilon\). The displayed expression decreases in \(t\) up to \(c\) because \(K>2(c-\epsilon)^2\). To verify the latter uniformly even for the smaller \(\epsilon_0\), \(K(c)-2(c-\epsilon_0)^2\) has derivative \(2\sin c-4(c-\epsilon_0)<0\) on the interval; at \(1/3\) the lower bound \(107/972\) for \(K\) exceeds \(2(1/3-\epsilon_0)^2\). Hence \(\Phi>6c-\epsilon+K/(c-\epsilon)\). For either chosen fixed \(\epsilon\) this expression increases in \(c\), since \(K\le c^2\), \(c/(c-\epsilon)<2\), and its derivative is greater than \(6-c^2/(c-\epsilon)^2\).

If \(63/200<c\le8/25\), evaluate the resulting lower bound at \(c=63/200\) with \(K>123/1250\):
\[
 \Phi> 6(63/200)-997/10000+
             \frac{123/1250}{63/200-997/10000}>U.
\]
For \(c>8/25\), instead use \(c=8/25,\ \epsilon=\epsilon_0\), and \(K>203/2000\) (same cosine polynomial) to obtain a still larger lower bound \(>U\). The exact strictly positive margins are in the checker. This is the final roster, so no \(\theta<c\) original branch remains. The diagonal 3294 and 3296 results exclude equality, but nothing here excludes \(\theta>c\).

[Immutable source pins](antecedents.tsv). Reproduce the exact sign roster and rational checks with `node verify.js`; see [replay.txt](replay.txt). No numerical search is needed by this proof.
