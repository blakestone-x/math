# Equality inside the proper Dyson transform

**Lemma.** Let \((A,B,C)\) be an \(m_0\)-tight trio as in the [main note](theorem.md): in particular the three coordinates are aperiodic and are exact responses at degrees \(m_0,m_0+1\). Suppose \(C\) does not differ by one point from any set having a nontrivial period, and \(|A\cap B|\ge m_0+1\). Put \(P=A\cup B,\ Q=A\cap B\). Then at least one of the following holds.

1. The trio \((P,Q,C)\) is \(m_0\)-tight and the transform loses no triples.
2. The original trio has a common single-slice subgroup.

This is the nonsingleton equality case of [the proper-transform proof][Proper]. We give the exact extraction since the bare common-period conclusion of that proof would be insufficient.

## 1. The transformed lift

Lift all sets to their full inverse images in \(G'=G\times\mathbb Z/2\mathbb Z\), denoting these by a superscript \(+\). The exact period of each original lifted coordinate is \(\Lambda=\{0\}\times\mathbb Z/2\mathbb Z\). At the integer threshold \(t=2m_0+1\), the initial size excess is \(2t\), the count is \(4m_0(m_0+1)\), the defect is one and the responses are exact. The lifted intersection has at least \(t\) elements and the transform can only lower the triple count. Thus [Pair, Theorem 2][Pair] applies to the transformed lift, and the hypotheses of [Proper][Proper] hold, including the smaller-group assertions. Write \(P_0,Q_0,C_0\) for the model of the transformed lift, of exact common period \(H\) and order \(h\).

As in [Dichotomy, §3][Dich], \(\Lambda\le H\): translating a model coordinate by the vertical flip changes it in one direction by at most its total errors, fewer than \(h\) points, whereas this difference is \(H\)-periodic. If \(H=\Lambda\), the model residue is one and the errors vanish. Quotienting by \(\Lambda\) gives conclusion 1, including equality of triple counts.

Suppose \(H>\Lambda\). By [Proper, §§3,7][Proper], \(H<G'\), \(C^+\subseteq C_0\) and only one \(H\)-coset \(S\) of \(C_0\) can be incomplete. One is required by the exact period of \(C^+\). Identify \(S\) with \(H\) by a choice of origin and write \(Z=C^+\cap S\) in these coordinates. We have \(|Z|\ge4\): if there were just one vertical pair, the original \(C\) would differ by one point from a periodic set. The exact stabilizer of \(Z\) in \(H\) is \(\Lambda\), since any period would preserve all the other full or empty \(H\)-cosets as well. Put
\[
 \Gamma=\langle Z-Z\rangle,\qquad \Lambda<\Gamma\le H .
\]

## 2. Forcing one distinguished block

Use the notation of [Proper, §§3–6][Proper] at this incomplete slice. In particular \(m=|Z|\) here is **not** the tight parameter \(m_0\). The original transformed errors are \(E,L\), the model parameter is \(M\), the residue is \(u=t-M\), and \(q=u-L,\ r=h-E-u\). Since the size excess is \(2t=2M+h+L-E\), we have \(q=r\), so \(\tau=\nu\) in (5) there.

For clarity, the blocks are the ordered pairs \(A^+\cap D,\ B^+\cap(-S-D)\) of slices in paired difference cosets of \(P_0\setminus Q_0\). They are viewed in \(H\) using origins summing to zero with that of \(S\); if their size sum exceeds \(h\) both are complemented. Denote the normalized pair by \(U_i,V_i\). Its size sum is \(h-d_i\) with \(d_i=d_i^{\rm abs}\ge0\) of [Proper][Proper], and \(d_\Sigma=\sum_i d_i\). Let \(P_*=\sum_i p_i\) be the total price from §5 there. Small blocks have price the smaller normalized size; in a nonsmall block the price is \(M_i+L_i\) from a local model with third set \(W_i\) and common exact period \(K_i\) of order \(k_i\). Write \(E_{i,AB},L_{i,AB}\) for its errors in the first two coordinates.

We use the following already proved relations from [Proper, (5)–(8) and §6][Proper]:
\[
 P_*<\tau,\qquad m-d_\Sigma=2\tau+B_*,\qquad B_*\ge0.
\]
There is at least one nonsmall block. Over those blocks put
\[
 W=\bigcap_i W_i\subseteq Z,\quad o=|Z\setminus W|\le\sum_i L_{i,C},\quad
 b_i=k_i-|W_i\setminus W|
     =m-o-2M_i-d_i+E_{i,AB}-L_{i,AB}.
\]
With sums of local model parameters taken over nonsmall blocks, the grid bound and (8) there give
\[
 k:=\left|\bigcap_i K_i\right|\ge\min_i b_i,\qquad
 b_i+\sum_j M_j-\sum_j E_{j,AB}\ \ge\ m-d_\Sigma-P_* .
\]
The slice \(Z\) is periodic under \(\bigcap_i K_i\) by §6 there. Its exact period therefore gives
\[
 2\ge k\ge\min_i b_i\ge m-d_\Sigma-2P_*
   =2(\tau-P_*)+B_*\ge2 .
\]
All inequalities are equalities. In particular \(B_*=0,\ k=2\), and \(\bigcap_i K_i=\Lambda\).

Choose a nonsmall \(i\) with \(b_i=2\). In the bound just quoted for this \(i\), the right side is \(2+P_*\). Since \(\sum_j M_j\le P_*\), equality implies
\[
 \sum_j M_j=P_*,\qquad \sum_j E_{j,AB}=0 .
\]
Thus every small price vanishes, every nonsmall \(L_j=0\), and \(W=Z\) by the bound on \(o\). Substituting in the formula for \(b_i\) gives
\[
 2=m-2M_i-d_i=m-2P_*-d_\Sigma .
\]
As \(M_i\le P_*,\ d_i\le d_\Sigma\), necessarily \(M_i=P_*,\ d_i=d_\Sigma\). In particular every other block has \(d_j=0\).

## 3. Descending the slice

All small blocks are full/empty pairs by price zero and size sum \(h\). Every nonsmall block has its first two coordinates exactly equal to its local model coordinates. For a nonsmall \(j\ne i\), the size identity gives
\[
 |W_j|=k_j+2M_j+d_j=k_j .
\]
Hence it is a single \(K_j\)-coset containing \(Z\), and \(\Gamma\le K_j\). Its two normalized slices, and therefore also their original versions, are \(\Gamma\)-periodic.

Now \(K_i\cap\Gamma=\Lambda\), since all other \(K_j\) contain \(\Gamma\), their common intersection with \(K_i\) is \(\Lambda\), and \(\Lambda\le\Gamma\). Also \(|W_i\setminus Z|=k_i-2\), since \(b_i=2\) and \(W=Z\). Every \(K_i\)-coset meeting \(Z\) meets it in exactly two points: \(Z\) lies in one \(\Gamma\)-coset and is \(\Lambda\)-periodic. Since \(|Z|\ge4\), at least two such cosets are needed, each contributing \(k_i-2\) holes in \(W_i\). Consequently \(k_i=2,\ W_i=Z\). This distinguished local trio is exactly its model.

Quotient the distinguished block by \(\Lambda\). It gives an aperiodic tight trio in \(H/\Lambda\), of parameter \(M_i/2\); its last coordinate has size at least two and generates \(\Gamma/\Lambda\) by differences. If \(\Gamma<H\), [one-coset descent](connection.md) shows that its three coordinates have one partial \(\Gamma/\Lambda\)-coset apiece. If \(\Gamma=H\), they are already nonempty proper subsets of the single ambient coset. Undoing local complementations and translations preserves the single-slice property.

Finally, outside the selected blocks no further partial slices can occur. Indeed \(B_*=0\) in [Proper, §3][Proper] means all model holes are confined to \(S\) in the third coordinate and selected difference cosets in the first, and all transformed outliers lie in the selected cosets of the second. Thus on \(Q_0\) both original colors fill the cosets, and outside \(P_0\) both are empty. An unselected difference coset has its partner under \(D\mapsto -S-D\) of one of those two types. The degrees deciding each color on that coset are constant: the partial slice \(Z\) meets a full or empty opposite slice, and the remaining \(C^+\)-slices are full or empty. The exact responses thus make the original colors full or empty there as well.

It follows that in the original group \(\Gamma/\Lambda\) is a nontrivial proper common single-slice subgroup, proving conclusion 2. \(\square\)

[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Proper]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/proper-transform.md
[Dich]: https://github.com/blakestone-x/math/blob/9514fde985e107835b2e83d73b553347a9a2be4d/Kneser-Pollard/normalized-tight-trio-dichotomy-3396/theorem.md