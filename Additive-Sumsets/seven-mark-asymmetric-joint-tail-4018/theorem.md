# Seven-mark joint tails with support-asymmetric coefficients: \(2+2/75\)

[Batch 4016](../seven-mark-explicit-joint-haar-gain-4016/theorem.md) proves \(2+2/93\). This note strengthens the all-weight limiting tail to \(O(N^{-2-2/75}(1+\log N)^C)\), so every moment strictly below \(2+2/75\) is finite. Here §2 and §3 refer to batch 4016. For the split \(3+4\), choose \(s_A=c\Delta_A\in(0,1]\) on the 3-label support and \(s_B=c\Delta_B\in(0,1]\) on the 4-label support, with \(s_*=\min(s_A,s_B)\). The normalized eligible chart has a robust global column pair (3880/3956). If both \(\Delta_A,\Delta_B\) were sufficiently small, the same argument with \(Z\) in §2 for both supports would place every normalized column within \(O(\max(\Delta_A,\Delta_B))\) of the common line of \(Z\), contradicting the robust pair. Thus \(\max(s_A,s_B)\gg1\). In split \(2+5\), only the 5-label support is needed and \(s_*=s_B\) is its minor coefficient. On the good set \(\sigma\ge N^{-\beta}\), all these \(s_S\gg N^{-\beta}\), by the support span. In addition, if \(j\) labels form a relevant support, then \(\Pr(s_S<x\text{ and chart/sign eligible})\ll x^{j-1}\), again by minimum \(j\)-mark span. This bound is uniform in deterministic chart, including when restricting to either weak-support case.

In §2 use split \(M\gtrless\epsilon s_* m\), use each \(s_S m\) in its own polar construction, and in the rank-two strip use \(s_B\) because that displacement has the smaller outside support. The large-\(M\) branch now costs \(s_B^{-1}s_*^{-13/3}\) times \(L^{-16/3}R^{15}\). In the shared-shortest branch, the graph-plane bound still uses \(h=CM/(s_*m)\), because both the frame's angles and its full-space thinness follow from \(\rho_S\lesssim M/(s_Sm)\) and \(\|P_{W_S}y_S\|\lesssim(s_Sm)^{-1}\). But strip smallness now imposes the sharper \(Q_2/(s_B m)\) on the least singular value of its 2-by-2 block. Thus the bound before \(M\)-summation is
\[
 R^{-6}M^{-4}\left(\frac{M}{s_*m}\right)^5
 \frac{(RM)^{-1/3}}{s_Bm}
 =R^{-19/3}M^{2/3}(s_*m)^{-5}(s_Bm)^{-1}.
\]
Summing \(M\ll s_*m\) gives the same coefficient \(s_B^{-1}s_*^{-13/3}\). The shared nonshort branch retains the coarse \(s_*^{-6}\) already proved in §2.

For the independent polar branch, the two conditional factors in the 4011 angular integration are now \(B_A=R^{-1}(s_A m)^{-4}\) and \(B_B=R^{-1}(s_B m)^{-4}\). The small support of dimension one gives \(O(B_A^{1/3})\), and the larger support of dimension two gives \(O(B_B\log(2+B_B^{-1}))\); their combination costs \(s_A^{-4/3}s_B^{-4}\) times the original first shell term and logs. If only \(A\) is weak, integrating it is free (\(4/3<2\)); if only \(B\) is weak, its cost is at most \(N^\beta\) (\(4-3=1\)). Thus it is dominated by the following integrated cost of the other two branches.

For \(s_B^{-1}s_*^{-13/3}\), on \(s_*=s_A\) the weak support has size 3 and \(s_B\gg1\), giving good-set integrated cost \(N^{(13/3-2)\beta}=N^{7\beta/3}\). On \(s_*=s_B\) in the \(3+4\) split the weak support has size 4, giving \(N^{(16/3-3)\beta}=N^{7\beta/3}\); in \(2+5\) it has size 5 and the cost is smaller. All use the dyadic version of the integration in §3 with its corresponding marginal. The second low shell retains \(N^{4\beta}\) by \(s_*\gtrsim\sigma\). Consequently with \(\beta=2/25\), \(\alpha=26/125\),
\[
  2+\beta/3=4/3+10\alpha/3=16/3-15\alpha-7\beta/3=2+2/75,
 \qquad 6-(35/2)\alpha-4\beta=51/25>2+2/75.
\]
All chart logarithms and the treatment of the bad set are unchanged. This yields a joint \(O(N^{-2-2/75}(1+\log N)^C)\) tail, or \(O(N^{-2-1/38})\) with logs absorbed. An independent cold audit checked the robust global minor, both support-specific angular factors, the shared polar estimates, and the crossover. Neither upper exponent is claimed sharp, and no finite-degree moment convergence follows.
