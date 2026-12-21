# Overlapping ST lists at bounded transition degree

**Theorem.** In the revised [Du–Zhan ST problem](https://arxiv.org/html/2612.21926v1#S3), let \(G\) be the simple permitted-transition graph on \(m\) outside labels, with maximum degree \(\Delta\), \(d=2e(G)-3m\), and first and last attachment lists \(A,B\). Each outside label occurs in at least three lists, and the lists are allowed to overlap. If
\[
m>8\Delta+7d+2,
\]
there is a longer path that preserves the old endpoints and retains every old vertex. More precisely it suffices that
\[
\frac{m+d}{2}>
d+|A\cap B|+
\left\lfloor\frac{3(|A|+|B|+2d)+3}{2}\right\rfloor .
\]
In particular bounded maximum transition degree and average transition degree bounded strictly below \(22/7\) suffice for all large \(m\). This is an overlapping-list result with no restriction on the number of degree-four labels. The maximum and average degrees are of the permitted-transition graph only. The full conjecture remains open.

## Proof

Use the [residual-cycle principle of 4263](../residual-cycle-sparsity-4263/theorem.md). If there is an adjacent common label or a repeated oriented pair at two different cuts, we already have a one- or two-center splice. Exclude those cases. As in 4263 let \(E=\sum_\lambda(\operatorname{occ}(\lambda)-3)\ge0\), let \(M\) count originally missing orientations, let \(a_i=|L_i|-1\), and let \(I=\sum_{i\text{ interior}}a_i+\sum_i a_i a_{i+1}\). Then \(E+M+I=d+1\), so \(d\ge-1\).

Write \(D_+=\sum_{\lambda}(\deg_G(\lambda)-3)_+\). Each occurrence of \(\lambda\) other than in the last list has at least one outgoing direction, and these directions are distinct across cuts; reverse for incoming directions. Thus
\[
\deg_G(\lambda)\ge \operatorname{occ}(\lambda)-\mathbf1_{\{\lambda\in A\cap B\}} .
\]
The total degree shortfall below three is at most \(|A\cap B|\), giving \(D_+\le d+|A\cap B|\).

Select one label per list and complete its directed trail to the symmetric tour as in 4263. It has \(t=M+\sum_i a_i+I\) virtual directions. Since the interior list excess is at most \(I\), the budget gives
\[
t\le |A|+|B|-2+M+2I
   = |A|+|B|+2d-M-2E
   \le |A|+|B|+2d .
\]
Let \(S\) be the virtual support, \(s=|S|\), and \(r\) the number of its distinct underlying virtual edges. The balanced and possibly one imbalanced weak components of the missing digraph give \(2s-r\le\lfloor(3t+3)/2\rfloor\): on a balanced component with \(t_i\) arcs, \(2\le s_i\le t_i\), \(r_i\ge s_i-1\), so \(2s_i-r_i\le 3t_i/2\); on an imbalanced component \(s_i\le t_i+1\), giving \(2s_i-r_i\le3t_i/2+3/2\). If \(t=0\), the bound remains true with \(s=r=0\).

Delete \(U=S\cup C\), with \(C\) the outside vertices having at least two neighbors in \(S\). Since \(e(G[U])\ge r+2|C|\) and \(\sum_{u\in U}(\deg_G(u)-1)\le 2|U|+D_+\),
\[
e(G-U)-|V(G-U)|
\ge (m+d)/2-D_+-(2s-r).
\]
The refined hypothesis makes the right side strictly positive, so \(G-U\) is nonempty and contains a cycle. The residual-cycle principle produces the splice (or a smaller one already exists). Finally \(|A|,|B|\le\Delta\), since all labels in either endpoint list neighbor every fixed label in the adjacent list. Thus \(t\le2\Delta+2d\), \(D_+\le d+\Delta\), and \(\lfloor(3t+3)/2\rfloor\le3\Delta+3d+1\). These bounds give the stated simpler sufficient inequality.

**Verification.** Internal independent derivations checked the oriented occurrence estimate, the overlap budget, and the residual cycle. The proof is analytical and requires no finite enumeration. Prior-art screen: Du–Zhan Conjecture 4 and 4259, 4262, 4263 in this repository, December 21, 2026. No external peer review or claim of priority.
