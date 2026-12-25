# Independent cold mathematical audit: random Josephus R1

Date 25 December 2026. Reviewer Taranenko2. Exact frozen source paper.tex, 11,797 bytes, SHA256 9ebd13b85ee99f9564c9998485bc4305edafea0eed9c1be139d694f8b0063b9e (actual byte/hash replay). Mathematical PASS, not external expert review or Lean formalization.

## Source match

Direct primary arXiv:2403.18110v4 pp. 3–6, 25–26 (https://arxiv.org/pdf/2403.18110v4). Proposition 2.1 starts N>=4 and base N=3 law (0,1-p,p). The inverse branches for target h=0,1,N-1 are respectively g_(N-1)(N-2), (1-p)g_(N-1)(N-3), p g_(N-1)(N-3), and interior h has p*g(h-2)+(1-p)*g(N-h-2). These are exactly the pushforward of j to ±(j+2) mod N. Start size 3 using the true base law; manuscript allows any finite source size and claims no arbitrary initial law equals source law. The source's theorem 1.1 first part support {0,1/2}, second midpoint for 1/3<p<2/3, third independent aggregate CLT only unbiased. Section 4 explicitly identifies c(p)=1 as the numerically suggested unknown beyond middle range. Thus manuscript settles precisely that question if proof valid; alternative R2/R3 not included.

## Independent reconstruction

Let b=3/2,r=2p-1 and x=j-(N-1)/2. For j<=N-3, j+2 lies in [2,N-1]; positive and negative representatives are j+2 and N-j-2, so centered output is ±(x+b). For j=N-2, x=(N-3)/2, both labels are 0, giving -N/2 instead of +N/2 for the positive branch. This changes odd conditional power by exactly -2p(N/2)^odd and even by zero. There is no other wrap. Full recurrence (3) exact including negative r, because p-(1-p)=r. 

Choose F_k=x^(2k)+a x^(2k-1), a=2kb/(1-r)>0. Without wrap the degree 2k increment cancels and coefficient degree 2k-1 is 2kb + (r-1)a=0. Remainder real polynomial degree at most 2k-2, so uniformly bounded above by C(1+|x|^(2k-2)); for k=1 it is constant. At wrap the extra term is strictly nonpositive because a,p positive and N/2 positive. F_k>=|x|^(2k)/2-C' globally: leading even positive degree dominates lower term. No sign assumption on r required. Telescoping and induction via the previous even moment produce E|x_N|^(2k)=O(N^k); for k=1 directly. Arbitrary positive order follows from Lyapunov inequality with larger even exponent. At wrap x=(N-3)/2; for N>=6 this is >=N/4. Markov bounds wrap probability O(N^-K) for every fixed K, i.e. any fixed odd wrap correction tends to zero faster than any polynomial by choosing K large. Midpoint convergence already by Chebyshev E|J_N/N-1/2|²=O(1/N).

Odd recurrence at 2k-1 has leading forcing r*(2k-1)b*mu_(2k-2)(N-1), all lower terms o(N^(k-1)), including k=1 where no lower powers exist. Since |r|<1 the contracting-forcing limit follows via dominated convergence after iteration, including r=0 and negative r. Even increment then 2kb*mu_(2k-1)+k(2k-1)b²*mu_(2k-2)+o(N^(k-1)); coefficient after substitution k(2k-1)b²(1+r)/(1-r) times c_(2k-2). Integrating discrete power sum gives c_2k=(2k-1)*sigma²*c_(2k-2), sigma²=b²(1+r)/(1-r)=9p/[4(1-p)]. Odd centered moment normalization by N^(k-1/2) vanishes. This matches all Gaussian moments; tightness and UI from larger even bounds, Gaussian moment determinacy, weak convergence, and convergence of absolute positive moments follow. No hidden exchange of conditional and marginal laws. The exact single-size variance and all-bias CLT are stronger than the original independent aggregate statement.

## Priority and scope

I independently verified original theorem and open clause, no priority guarantee. Author's direct WRS and internal repo gates reported clear; independent conventional exact source inspection confirms source itself lacks this theorem. No p endpoint, no coupling path theorem, and no R2/R3 claim. Mathematical PASS.
