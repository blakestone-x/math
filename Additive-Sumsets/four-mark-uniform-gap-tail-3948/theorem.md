# Uniform polynomial convergence of four-mark gap tails and a moving lower edge

December 19, 2026 UTC. Independently internally audited. For the primitive fixed-degree model and \(G_b=(\sigma-\mathrm{reg})/\sqrt b\) of [3943](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/four-mark-regularity-sharp-edge-3943), let \(G\) be the Haar limit. There exists a fixed \(\gamma>0\) such that, through all integer degrees,
\[
 \sup_{z\ge0}\left|\mathbb P(G_b>z)-\mathbb P(G>z)\right|=O(b^{-\gamma}).
\]
Consequently for every \(\epsilon_b\to0\) with \(\epsilon_b\ge b^{-\kappa}\) for some sufficiently small fixed \(\kappa>0\),
\[
 \mathbb P(0<G_b\le\epsilon_b)
 \sim \frac{112-64\sqrt2}{\pi}\epsilon_b.
\]
Only positive gaps occur in this window, even though the limit has a large atom at zero and finite-degree negative values exist. No optimal exponent or individual lattice atom asymptotic is asserted.

## Fixed chart and smooth cutoffs

In the signed basis \((a,-w),(-c,d)\), put \(r=w/a,\ s=c/d,\ v=a/d\), and use normalized weights \(0<x<y<1\). Set
\[
 \alpha=x-r y,\qquad \beta=1-y-s(1-x),\qquad
 A_1=yw-xc,\qquad A_2=(1-x)c-(1-y)w.
\]
On the strict ACM chart \(\alpha,\beta>0\), the limiting gap is \(D=\max(0,\min(A_1,A_2))\); off ACM it is zero. For arithmetic samples on the same strict chart, [Chaudhary–Khandelwal's Corollary 4.4](https://arxiv.org/html/2610.24121v1) and the integer corners of 3931 give
\[
 D-2/\sqrt b\le G_b\le D.
\]
This includes nonstraddling ACM charts where \(D=0\) and \(G_b=-1/\sqrt b\). If \(\alpha<0\) or \(\beta<0\) in the signed lattice chart, the axial witness of 3830 excludes ACM and \(G_b=0\) exactly by Theorem A. No assertion about classifications on the ACM equality walls is needed: both tests below are global minorants and unclassified arithmetic samples need not be counted by them.

Use the trimmed chart in [3934](https://github.com/blakestone-x/math/tree/main/Additive-Sumsets/four-mark-regularity-effective-frequencies-3934), with parameter \(0<e\ll1\). Let \(\chi\) be a smooth cutoff, between zero and one, supported where \(r,s\in(e,1-e)\), \(v-s>e^5,\ 1/r-v>e^5\), and \(x,y-x,1-y>e\). Choose \(\chi=1\) when each lower-margin inequality is doubled (and use \(1-2e\) for upper cutoffs). It can be the product of elementary one-variable transitions on the displayed inequalities. From 3934 the limiting joint mass of the sorted chart outside \(\chi=1\) is \(O(e\log(2/e))\) and the retained chart has \(w+c\gg e^{3/2}\). In that chart the union \(\min(|\alpha|,|\beta|)\le 2e\) has mass \(O(e)\) by conditional integration over the weights since \(\partial_x\alpha=1,\ \partial_y\beta=-1\). Take \(h=e^3\). The union \(\min(|A_1|,|A_2|)\le 2h\) on the retained chart has mass \(O(h e^{-3/2})\): conditional on the lattice both linear forms have maximum absolute weight coefficient \(\max(w,c)\gg e^{3/2}\). The factors 2 in these collars are arbitrary fixed constants.

Let \(\Theta:\mathbb R\to[0,1]\) be smooth, zero for arguments \(\le0\) and one for arguments \(\ge1\), and put \(T_\ell(z)=\Theta(z/\ell)\). Write \(J(u_1,\dots,u_k)=1-\prod_i(1-u_i)\) for the smooth union of factors in \([0,1]\). For \(z\ge0\), define the two tests
\[
\begin{aligned}
 L_z={}&\chi\,T_e(\alpha)T_e(\beta)
           T_h(A_1-z-h)T_h(A_2-z-h),\\
 B_z={}&\chi\,J\!\left(T_e(-\alpha),T_e(-\beta),\
       T_e(\alpha)T_e(\beta) J(T_h(z-h-A_1),T_h(z-h-A_2))\right).
\end{aligned}
\]
Assume \(h>2/\sqrt b\). If \(L_z>0\) in an arithmetic sample, the strict ACM chart applies and \(D>z+h\); hence \(G_b>z\). If \(B_z>0\), either one negative ACM inequality gives \(G_b=0\), or the strict ACM chart holds and some \(A_i<z-h\). In the latter case \(D\le z\) (also if \(z<h\)), so \(G_b\le z\). Thus the tests are lower bounds for the tail and its complement on the sorted arithmetic sample. The same implications hold for \(G\) in the Haar chart. The tests extend by zero from the compact support in the matrix chart and torus and descend by the exactly injective chart of 3934, even at rational-axis lattices. Derivatives up to the fixed invariant order \(m\) of its uniform test estimate are \(O(e^{-K})\) for some fixed \(K<\infty\), uniformly in \(z\) since \(z\) is a constant shift of the arguments and the derivatives of \(\Theta\) are bounded. Chart coefficient derivatives have at most polynomial growth in \(1/e\) as in 3934, and the narrower \(h=e^3\) scale only changes \(K\).

## Correct comparison, including the atom at zero

Outside the cutoff and small-form collars above, these tests are saturated whenever the strict sign classification is decisive. If \(G>z\) and \(G\ge z+2h\), the lower test is one there. If \(G=0\), either a negative ACM inequality activates \(B_z=1\), or strict ACM holds with some \(A_i\le-2h\), also making \(B_z=1\) for every \(z\ge0\). If \(0<G\le z-2h\), the strict chart has \(D=G\) and the complement test is one. Therefore the only further mass not captured lies in the *positive* band \(0<G,\ |G-z|\le2h\). By the bounded positive-gap density of [3944](https://github.com/blakestone-x/math/tree/99766e8374a692cb65f612e8ff8b12c11d8fc4be/Additive-Sumsets/four-mark-positive-gap-density-3944), its mass is uniformly \(O(h)\). The Haar-and-sorted-weight expectations of \(L_z\) and \(B_z\) differ from their respective limiting probabilities by at most \(O(e\log(2/e))\), uniformly in \(z\ge0\). The limit's atom at zero is not charged to this error.

Apply the uniform smooth-test estimate of 3934 separately to both tests, before sorting and on the joint lattice-torus law. Its error is \(O(b^{-3/8}e^{-K})\); upon dividing by the sorting probability, the \(1/2+O(1/b)\) denominator adds \(O(1/b)\). The lower bound for \(L_z\) and the lower bound for the complement via \(B_z\) together give
\[
 \left|\mathbb P(G_b>z)-\mathbb P(G>z)\right|
 \ll e\log(2/e)+b^{-3/8}e^{-K}+b^{-1}
\]
uniformly on \(z\ge0\). Choose \(e=b^{-a}\) with \(0<a<1/6\) and \(Ka<3/8\), ensuring \(h=e^3>2/\sqrt b\) for all sufficiently large \(b\); decrease the resulting positive exponent to absorb the logarithm. Finally subtract the strict upper tails at \(z=0\) and \(z=\epsilon_b\). The two errors are \(O(b^{-\gamma})=o(\epsilon_b)\) if \(\kappa<\gamma\), and 3944 gives the asserted lower-edge equivalent.

The transfer and multiplication of cutoffs require no numerical search. Sources: 3931 for exact integer corner comparisons, 3934 for quantitative joint transfer, 3943 for normalization conventions, 3944 for the positive-gap density. No optimized exponent, no external review and no priority claim.