# Complete same-fan two-omission closure in the low connected P8 slice

At \(n=25,26\) normalize the second-largest original distance to one. Work in an original single diameter tree of retained path order eight, no cuts, three actual selected pivots of common-minimum displacement \(m\), scale \(1/m\le9\), and exactly two actual original omitted leaves, both in one actual fan. All vertices and pairs remain in the original problem.

**Theorem.** Under those hypotheses two original distances each occur on at most \(n\) pairs. This completes the same-fan part of the original low common-minimum three-selector slice (including the positive off-diagonal). The positive off-diagonal with split omissions, other original P8 slices, and unrestricted Erdős #132 are not covered.

Let \(t=\theta\) be the selected full turn, \(u=f(t)\) its actual unit-switch partner, and \(c\) the exact diagonal unit-mark angle. Use the original ledger, both actual unit wraps and the short genuine marked-atom geometry from 3294 and 3308. The former closes \(t=c\) and the latter closes \(t<c\), so assume \(t>c>u>0\), \(c<1/3\). Write \(k=1/D=2\cos c-1,\ K=1-k\). Any genuine marked atom pair \((z,w)\) has \(z+w\ge2c\) and \(zw\ge K\), by the marked product in 3308. The original total full angle satisfies \(\Phi\le\pi-2\arccos k\). Put \(\epsilon_0=8/81\); every actual atom is at least \(m/D>\epsilon_0\) because of its genuine mate chord and \(D<9/8\). A true near-selector with span \(\ell=2D\sin(t/2)\) has \(D^2=1+m^2+2m\sqrt{1-\ell^2/4}\).

## Elementary scale, needed only on the positive side

First \(D>109/100\). In the near identity use \(t<\pi/3\), \(\ell<D<9/8\) and \(\sqrt{1-\ell^2/4}>4/5\). Thus \(D^2>1+1/81+8/45>(109/100)^2\). In particular \(K>9/109\), and \(\arccos k\ge\sqrt{2K}>17/42\). Hence \(\Phi<22/7-2(17/42)=7/3\), so \(t<7/9\) since three true selected turns have size \(t\). If \(c\le3/10\), the cosine lower bound gives \(D\le100/91<1099/1000\). Then \(\ell\le D t <(1099/1000)(7/9)\) makes the square root in the near identity greater than \(9/10\), and \(D^2>1+1/81+1/5>(1099/1000)^2\), impossible. Consequently \(c>3/10\), \(K>893/10000\), and the angular budget improves to \(\Phi<231/100\): use \(\sqrt K>149/500\), \(\sqrt2>7/5\) and \(\pi<22/7\).

We use two exact near-selector refinements:
* \(c\le5/16\) implies \(t>1/2\).
* \(c\le31/100\) implies \(t>3/5\).

For the first, bound \(D<55363/50000\) by the cosine polynomial at \(5/16\). If \(t\le1/2\), bound \(\ell/2\) by this \(D\) cap times the upper sine polynomial at \(1/4\). The resulting square root exceeds \(9617/10000\), so the near identity contradicts that \(D\) cap. For the second use \(D<5527/5000\), upper sine at \(3/10\), and the square-root lower bound \(189/200\) in exactly the same near identity. The strict rational comparisons are in the checker.

## All genuine same-fan rosters

Use the 3308 seven-category relaxation, now ordering the categories about \(u<c<t\). The exact marked involution exchanges categories in reverse order. A selected untouched run is category equal to \(t\); a selected affected run has all atoms strictly below \(t\) and full sign positive relative to \(c\). The other local sign rules and the three-interval rejection for actual wraps are unchanged. Try all seven starting categories on each of the three atom chains (the two omitted leaves are the two unmarked internal chain breaks), every same-fan position, and all choices of three actual selectors. The exact chart leaves 28 labeled rosters, 14 under reflection. The following table lists their reflected forms. Each full-turn expression follows by anchoring the true marked atom endpoints using the untouched selected turns; an undetermined affected turn or anchor is explicitly indicated:
\[
\begin{array}{c|c|l}
\text{affected run}&\text{selected runs}&\text{actual full turns}\\\hline
1&124,\ 126,\ 146 &(t,t,u,t,u,t)\\
1&246 &(x,t,u,t,u,t)\\
2&123,\ 125 &(t,t,t,u,t,u)\\
2&135 &(t,x,t,u,t,u),\ x\ge 2u+\epsilon_0\\
2&146 &(t,x,u,t,u,t),\ x=t+u+b\\
2&235 &(v,t,t,u,t,u),\ f(v)+u+\epsilon_0\le t\\
3&146 &(t,u,x,t,u,t),\ x=t+u+b\\
3&234,\ 236 &(u,t,t,t,u,t)\\
3&246 &(u,t,x,t,u,t),\ x\ge 2u+\epsilon_0\\
3&346 &(v,w,t,t,u,t),\ w=f(v),\ v+u+\epsilon_0\le t
\end{array}
\]
Here \(b\) is an actual middle atom. These formulas are necessary conditions, not replacement mark equations on full affected turns. For example in row \(2,235\), the run-2 selected full turn has endpoints \(f(v),u\) and the other atom is at least \(\epsilon_0\); in row \(3,346\) its endpoints are \(f(w)=v,u\).

## Thirteen reflected rosters excluded analytically

As in 3308, set \(\phi_0=0,\phi_1,\ldots,\phi_6=\Phi\) with actual full turns the consecutive differences. The two real wraps of unit length imply that the imaginary part of \(\sum_{j=1}^5(-1)^j e^{\mathrm i(\phi_j-\Phi/2)}\) vanishes. For \((t,t,u,t,u,t)\) this part is \(\sin t-\sin u>0\); for \((t,t,t,u,t,u)\) it is \((2\cos t-1)(\sin u-\sin t)<0\); for \((u,t,t,t,u,t)\) it is \(\sin(2t)-\sin(t+u)>0\) since \(0<t+u<2t<\Phi/2<\pi/2\). This eliminates the seven rosters in those three rows.

For \((t,u,x,t,u,t)\) it reduces to \(\sin((t-x)/2)=0\), impossible since \(x=t+u+b>t\). For \((t,x,u,t,u,t)\) it gives
\(\sin((u-b)/2)=2\cos(x/2)\sin(t/2)\). As \(x<\pi/3\), the right side is \(>\sqrt3\sin(t/2)\), forcing \(u-b>t\) by \(t<7/9\) and the sine lower bound. This contradicts \(u<t\). Thus both \(146\) cases with affected fan 2 or 3 are excluded.

In the two rows with \(x\ge2u+\epsilon_0\) the actual angular total is at least \(3t+4u+\epsilon_0\). If \(c\le5/16\) then \(t>1/2\); \(3t+4(893/10000)/t\) is increasing there, so this total exceeds \(231/100\). If \(c\ge5/16\), put \(K_0=4843/50000\), so \(K>K_0\) by the cosine polynomial and \(\epsilon\ge m/D\ge k/9=(1-K)/9\). The total is at least \(2\sqrt{12K}+(1-K)/9\), increasing in \(K\) for the relevant range, and greater than \(2(539/500)+(1-K_0)/9\). But
\[
 \Phi\le\pi-4\arcsin\sqrt{K/2}
 <\frac{355}{113}-4(q+q^3/6+3q^5/40),\quad q=11003/50000<\sqrt{K_0/2},
\]
and this last bound is strictly smaller. These exact rational comparisons are in the checker.

For row \(2,235\), let \(a=f(v)\). Then \(va\ge K,\ tu\ge K,\ t\ge a+u+\epsilon_0\), and \(\Phi=3t+2u+v\). If \(c\ge31/100\), \(K>19/200\) and
\[
 \Phi\ge2\sqrt{(21/4)K}+2\sqrt{(3/2)K}+(3/2)\epsilon_0>231/100.
\]
This follows by using half of \(3t\) to replace by \((3/2)(a+u+\epsilon_0)\), then applying the product bounds. If \(c\le31/100\), \(t>3/5\). With \(K_1=893/10000\), the total is at least
\[
 3t+2K_1/t+\frac{K_1}{t-\epsilon_0-K_1/t}.
\]
The denominator is positive by the actual atom condition. This lower envelope is increasing for \(t\ge3/5\): the denominator exceeds \(7/20\), its derivative is below \(5/4\), and \(2K_1/t^2<1/2\). At \(3/5\) the envelope is already greater than \(231/100\).

For row \(3,346\), \(vw\ge K,\ tu\ge K,\ t\ge v+u+\epsilon_0\) and \(\Phi=3t+u+v+w\). If \(c\ge31/100\) the same split of \(3t\) gives
\[
 \Phi\ge2\sqrt{(15/4)K}+2\sqrt{(5/2)K}+(3/2)\epsilon_0>231/100.
\]
For \(c\le31/100,\ t>3/5\), use \(3t+K_1/t+2\sqrt{K_1}\), increasing on that interval and greater than \(231/100\) at its lower bound. The rational lower checks for these square roots are in the checker. Thus only the affected end fan, selected \(246\), could remain.

## The last end-fan profile has at least thirteen actual visible lengths

Now the original turns are \((x,t,u,t,u,t)\). The original retained path vertices are \(P_0,\ldots,P_7\). The actual even wrap from \(P_1\) to \(P_7\), in normalized \(D\)-units, consists of three equal pair vectors of size \(2\sin(t/2)\), successive directions separated by \(t+u\). Since \(t+u<7/9+1/3<\pi/2\), its modulus equation is
\[
 2\sin(t/2)[1+2\cos(t+u)]=k .
\]
Its argument is \(x+3t/2+u+\pi/2=\Phi/2+x/2+\pi/2\) from the real alternating vectors (the first even pair uses a negative edge then a positive edge). Comparing the other real unit wrap, which differs by the first and last unit-normalized diameter vectors, gives
\(\sin(\Phi/2)=k\cos(x/2)\), or, with \(T=3t/2+u\),
\[
   e^{\mathrm i x/2}
   = \frac{\cos T+\mathrm i(k-\sin T)}{\sqrt{\cos^2T+(k-\sin T)^2}} .
\]
This is the actual root: \(\cos T>0\) since \(2T<\Phi<\pi\), \(x/2>0\), and the phase equation follows by expanding the two unit square lengths. The original last atom of run 1 is \(u\); the other two actual atoms sum to \(x-u\), and each has chord at least \(m\).

It suffices to use the eight real path vertices and the three real selected sites at pivots \(P_2,P_4,P_6\). Neither omitted leaf is assigned a replacement position. In a putative rarity failure all nondiameter lengths have at least \(n+1\) original pairs, and the original diameter tree has ten actual vertices and exactly nine edges. The whole original set therefore has at most
\[
 1+\left\lfloor\frac{\binom n2-9}{n+1}\right\rfloor=12
\]
distinct lengths at either order.

The exact interval certificate in [verify.js](verify.js) proves at least thirteen distinct lengths among these eleven actual sites in every allowed parameter cell, as follows:

1. Its only free parameters are \(k\in[8/9,100/109]\) and \(s=\sin(t/2)\in[7/50,2/5]\), containing the true ranges by the scale above. Set \(C=\sqrt{1-s^2}\); the true marked relation gives \(\sin(u+t/2)=s+(1-k^2)/(4s)\) by expanding the actual three-edge unit mark. Its cosine is the positive root since \(u+t/2<\pi/2\). Complex multiplication therefore produces \(e^{\mathrm i t}\), \(e^{\mathrm i u}\), \(e^{\mathrm i(t+u)}\) and \(e^{\mathrm i T}\) without approximate inverse trigonometry. The preceding wrap equations give the tested modulus and the expression for \(e^{\mathrm i x/2}\). A cell is discarded only when strict interval separation rules out a necessary true relation, including \(m\ge1/9\) with \(m=D C-\sqrt{1-D^2s^2}\). The two actual omitted fan atoms each have chord at least \(m\); hence
\(\sin((x-u)/2)\ge (m/D)\sqrt{1-(m/(2D))^2}\), using \(x<\pi/3\). This is one more necessary test, not a location assigned to an omitted leaf.
2. Form the actual alternating edge vectors from the true six full turns and \(D=1/k\); their sums are \(P_0,\ldots,P_7\). For a selected pivot \(P_i\), \(i=2,4,6\), the near unit junction is \(P_i+(m/(D C))((P_{i-1}+P_{i+1})/2-P_i)\). These three points exist by the original selector hypothesis. Greedily select pairwise separated closed intervals of their 55 actual squared distances in order of upper endpoint. Thirteen separated intervals guarantee thirteen distinct original distances. No estimate for other original points is used.
3. All arithmetic is signed outward fixed point at denominator \(2^{44}\). Addition is exact at this scale; products and positive-denominator divisions enclose their corner extrema by integer floor/ceiling. Squares use zero if the input contains zero; square roots use floor/ceiling exact integer square root after scaling. Clipping a true sine to its known range or a radicand to its nonnegative range is only done for an actual constrained quantity. Nonseparated cells are bisected with shared closed endpoints. There are 611 infeasible leaves, 209 rank-exclusion leaves, 819 splits, depth 23 and zero live cells. This encloses all possible original parameters and contradicts the twelve-length cap.

The last end-fan roster is therefore impossible. With the earlier analytic branches this proves the complete same-fan assertion.

[Immutable antecedents](antecedents.tsv). Run `node verify.js` to reproduce the sign rosters, rational margins and outward interval certificate; compare [replay.txt](replay.txt).
