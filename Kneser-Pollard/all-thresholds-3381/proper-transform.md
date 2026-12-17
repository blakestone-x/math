# Trial-trio induction: the proper Dyson branch at every threshold

**Scope.** This note supplies one inductive step. It assumes the model assertion for the transformed trio and for smaller groups. By itself it neither establishes the other induction cases nor claims a complete proof of the numerical Kneser–Pollard conjecture.

## 1. Model assertion and statement of the step

Let \(G\) be finite abelian of order \(N\). For an ordered triple \((A,B,C)\) of subsets put
\[
\sigma=|A|+|B|+|C|-N,\qquad T=\#\{(x,y,z)\in A\times B\times C:x+y+z=0\},\quad F_t=t(\sigma-t)-T .
\]
The **degree** of an element of any coordinate, present or absent, counts representations of its negative by the opposite pair. We use the following model assertion \(\mathcal M(t,G)\) for a positive integer \(t\), all three sizes at least \(t\), and \(F_t>0\).

There are three nonempty model sets with the same exact stabilizer \(H\), of order \(h\), and an integer \(M\ge0\) divisible by \(h\), such that
\[
 \sigma_0=2M+h,\qquad T_0=M(M+h),
\]
where subscript zero denotes model quantities. Degrees in the model are at most \(M\) inside each model coordinate and at least \(M+h\) outside. If \(L\) is the sum of the three numbers of actual points outside the corresponding model sets, and \(E\) the sum of the three numbers of missing model points, then with \(u=t-M\),
\[
 L<u<h-E,\qquad F_t\le (u-L)(h-E-u).
\]
Thus \(\sigma=2M+h+L-E\); actual degrees of points inside and outside their model coordinate are at most \(M+L\) and at least \(M+h-E\), respectively.

**Proper-transform lemma.** Let \(t\) be a positive integer. Suppose \(F_t(A,B,C)>0\), and each coordinate is exactly the set of elements of degree less than \(t\) for its opposite pair. Let \(P=A\cup B,\ Q=A\cap B\), with \(|Q|\ge t\). Suppose the model assertion holds for \((P,Q,C)\) at \(t\), and for every threshold \(1\le j\le t\) in every finite abelian group of order less than \(N\). Then \(C\), and therefore all three original coordinates, have a nontrivial common period.

One may first choose translations of the original three sets summing to zero; these preserve the original sizes, defect, degree rules and common periods. The intersection-size and transformed-model hypotheses must be checked for the chosen translates. When \(|Q|\) is smaller than both summand sizes, the transformed case has the same \(\sigma\), no smaller \(F_t\), and larger sum of squared sizes.

## 2. Periodic hull intersections

We use the following elementary grid bound. Let \(W=\bigcap_i W_i\) for a finite nonempty family of nonempty sets in a finite abelian group. Let \(K_i=\operatorname{Stab}(W_i)\), \(k_i=|K_i|\), and suppose
\[
 b_i=k_i-|W_i\setminus W|>0.
\]
Then \(W\ne\varnothing\), \(\operatorname{Stab}(W)=\bigcap_i K_i\), and
\[
 \left|\bigcap_i K_i\right|\ge\min_i b_i .
\]

Indeed every \(K_i\)-coset of \(W_i\) meets \(W\), so \(W_i=W+K_i\), giving the stabilizer identity. For any partial intersection \(U\) the same argument gives its stabilizer as the intersection of the corresponding subgroups. To prove the bound inductively maintain \(|\operatorname{Stab}(U)|-|U\setminus W|\ge\min b_i\) over the indices used. For two such partial intersections \(U,V\), write \(I,J\) for their exact stabilizers of sizes \(i,j\), and \(k=|I\cap J|\). Put \(e=|(U\cap V)\setminus W|\). If one set contains the other there is nothing to show since the smaller set is the new intersection.

Otherwise consider cosets of \(I+J\). Any occupied component meets both sets: an entire \(I\)-coset or \(J\)-coset outside the other would contradict strict deficiency. On a component, if \(U\) occupies \(x\) cosets of \(I\) and \(V\) occupies \(y\) cosets of \(J\), their two one-sided differences have sizes
\[
 kx(i/k-y),\qquad ky(j/k-x).
\]
There is a component where both are positive. Indeed, if every component has a full side, the two nonempty global differences would have sizes at least \(j\) and \(i\), respectively, forcing \(j<i\) and \(i<j\). On a common partial component the sum of these expressions is at least \(i+j-2k\): minimize the bilinear sum at the four corners of \(1\le x\le j/k-1,\ 1\le y\le i/k-1\). Thus
\[
 k-e\ge\tfrac12\left(i-|U\setminus W|+j-|V\setminus W|\right),
\]
proving the maintained bound.

## 3. The transformed model and its slack

Use the given model \(P_0,Q_0,C_0\) for \(P,Q,C\), with notation as in §1. Its period \(H\) is proper: if all three model sets were \(G\), then \(\sigma_0=2N=2M+N\), impossible for \(N\mid M\). We have
\[
 P\subseteq P_0,\qquad C\subseteq C_0,\qquad Q_0\subseteq P_0 .
\]
Indeed a \(P\)-outlier would have at least \(M+h-E>t\) neighbors through \(Q,C\); since \(Q\) lies in both original summands this contradicts an original included degree. A \(C\)-outlier is impossible since
\[
 r_{A,B}=r_{P,Q}+r_{A\setminus B,B\setminus A}.
\]
Each coset of \(Q_0\) meets \(Q\) since \(E<h\), giving the last inclusion. Thus the outliers are all in \(Q\setminus Q_0\), of size \(L\). Write
\[
 q=u-L,\qquad r=h-E-u,
\]
both strictly positive. Let \(T'\) count transformed triples, so \(T-T'\ge0\) counts the exclusive-color triples.

Fix an \(H\)-coset \(S\subseteq C_0\) with \(f=|S\setminus C|>0\), and write \(Z=C\cap S,\ m=|Z|=h-f>0\). Only such slices require work. A difference coset is an \(H\)-coset of \(P_0\setminus Q_0\). Let \(\mathcal D\) be the union of difference cosets whose partners under \(D\mapsto -S-D\) are also difference cosets. Put
\[
 a=|\mathcal D\setminus P|,\qquad w=|Q\cap\mathcal D|,\qquad
 B_*=(E-f-a)+(L-w)\ge0.
\]
In particular \(m=q+r+a+w+B_*\). Let \(z_*\) count pairs \((x,y)\in(Q\cap\mathcal D)\times(\mathcal D\setminus P)\) with \(-x-y\in Z\).

Split the selected cosets into orbits \(\mathcal O\) under the partner involution. Each orbit is a single coset or two partner cosets. Define \(a_o,w_o,z_o\) as above with both entries from the union of cosets in orbit \(o\). The respective totals are \(a,w,z_*\): a pair summing to the negative of a label in \(S\) necessarily uses partners.

We claim the following **orbit slack**:
\[
 T'\ \ge\ T_0-ME+L(M+h-E)+\sum_o (w_o a_o-z_o). \tag{1}
\]
First delete the model holes, losing at most \(ME\) triples, and then add the \(Q\)-outliers. Each has at least \(M+h\) model neighbors through \(P_0,C_0\), of which at most \(E\) are lost. The additional term counts pairs \((x,y)\) within one orbit with \(x\) a \(Q\)-outlier, \(y\) a \(P\)-hole, and \(-x-y\notin Z\). No pairs across different orbits are charged. To see the savings:

* If \(-x-y\notin C_0\), the allowance for deleting \(y\) at the addition of \(x\) does not destroy any model neighbor for this pair.
* If \(-x-y\in C_0\setminus C\), that neighbor is counted twice in the deletion allowance at the addition of \(x\), once for each of the \(P,C\) holes.

These savings are separate for the indicated pairs, since for fixed \(x\) each potential partner corresponds to one label. In the remaining case \(-x-y\in C\setminus S\), the two points must belong to the **same** difference coset \(D\) in a two-coset orbit, not to opposite cosets. Both \(-D-D\) and \(-D-D'\) lie in \(C_0\), where \(D'\ne D\) is the partner. Thus, for any \(v\in D\),
\[
 r_{P_0,C_0}(-v)-r_{Q_0,C_0}(-v)\ge2h,
\]
using \(D,D'\subseteq P_0\setminus Q_0\). Since the model degrees are multiples of \(h\), either \(r_{P_0,C_0}(-v)\ge M+2h\) or \(r_{Q_0,C_0}(-v)\le M-h\). These degrees are constant throughout \(D\). In the first case the model degree at each added outlier in \(D\) supplies at least \(h\) above its baseline allowance, enough for every such pair there. In the second, each \(P\)-hole in \(D\) saved at least \(h\) from its initial deletion allowance, again enough. Neither saving was used by the first two cases. This proves (1).

Since
\[
 t(\sigma-t)-[T_0-ME+L(M+h-E)]=qr,
\]
we get
\[
 (T-T')+\sum_o(w_o a_o-z_o)<qr. \tag{2}
\]

## 4. Matching the cosets and normalizing

In the original representation function on negatives of \(S\) retain all ordered blocks indexed by a coset \(D\subseteq\mathcal D\) and its partner \(D'=-S-D\). The block pair is \(A\cap D,\ B\cap D'\); both orientations occur when \(D\ne D'\), and a self-pair occurs just once. Choose coordinates in \(H\) with a common origin for \(S\), and in each block choose origins summing with it to zero. The same coset may use different origins in its two coordinate roles. These translations do not change the periods of the resulting subsets of \(Z\).

Let \(A_i,B_i\) be these pairs in \(H\). Put
\[
 e_i=|A_i|+|B_i|-h,\qquad d_o=\sum_{i\in o}(e_i)_+,\qquad
 \gamma_o=w_o-d_o,\qquad d_i^{\rm abs}=|e_i|.
\]
Since the partner map permutes the cosets within each orbit,
\[
 \sum_{i\in o} e_i=w_o-a_o,\qquad
 \gamma_o\le\min(w_o,a_o),\qquad
 D_o:=\sum_{i\in o}d_i^{\rm abs}=a_o+w_o-2\gamma_o.
\]
When \(e_i>0\) replace both local sets by their complements in \(H\), and otherwise keep them. The resulting \(U_i,V_i\) have size sum \(h-d_i^{\rm abs}\) and
\[
 r_{A_i,B_i}=(e_i)_++r_{U_i,V_i}.
\]
Write \(T_i\) for the triple count of \((U_i,V_i,Z)\), and \(T_o=\sum_{i\in o}T_i\). The original block counts through \(Z\) in orbit \(o\) total \(T_o+md_o\). Their transformed counterparts total \(mw_o-z_o\), since in this orbit every \(Q\)-point is an outlier and for each such point and label the partner belongs to \(P\) unless missing. Restricting the union/intersection identity to the orbit and \(Z\), the difference is nonnegative and counts exclusive-color triples. These differences sum to at most \(T-T'\). Hence (2) gives
\[
 J_o:=T_o-m\gamma_o+w_o a_o\ge0,\qquad \sum_o J_o<qr.
\]
In particular \(T_o<qr+\gamma_o m-w_o a_o\). Define
\[
 \tau_o=q+\gamma_o,\quad \nu_o=r+\gamma_o,\quad
 B_o=m-q-r-a_o-w_o\ge0.
\]
Both thresholds are positive, since \(\gamma_o\le-\min(q,r)\) would contradict \(T_o\ge0\) and \(m\ge q+r\). Also \(\tau_o\le u\le t\). For \(i\in o\),
\[
 \sigma_i=m-d_i^{\rm abs}\ge m-D_o=\tau_o+\nu_o+B_o,\qquad
 T_o<\tau_o\nu_o-(a_o-\gamma_o)(w_o-\gamma_o)+\gamma_o B_o . \tag{3}
\]
Here \(\sigma_i\) denotes the size excess of \((U_i,V_i,Z)\) over \(h\).

## 5. Local prices

Write \(R_i(z)=r_{U_i,V_i}(-z)\) for labels in the \(H\)-coordinates of \(S\). For each block in orbit \(o\) we choose a nonnegative **price** \(p_i\) satisfying
\[
 T_i\ge p_i(\sigma_i-p_i),\qquad p_i<\tau_o . \tag{4}
\]

If the smaller of \(|U_i|,|V_i|\) is below \(\tau_o\), take this size for \(p_i\). Then \(0\le R_i\le p_i\), and (4) follows since every point of the smaller set has at least \(\sigma_i-p_i\) partners through \(Z\), by pigeonholing. Call these blocks small.

For any other block the three sizes are at least \(\tau_o\), and (3) gives \(T_i<\tau_o(\sigma_i-\tau_o)\), since \(\gamma_o<\tau_o\). Use the induction assumption in \(H\) at \(\tau_o\). Write \(U_i^0,V_i^0,W_i\) for its model, \(K_i\) for their exact period, \(k_i=|K_i|\), \(M_i\) for the model parameter, \(L_i,E_i\) for the local errors. Use subscripts \(AB\) and \(C\) to split these errors between the local pair and the label set \(Z\). Put \(p_i=M_i+L_i\); this is less than \(\tau_o\). The product estimate is exactly (4), by
\[
 F_{\tau_o}\le(\tau_o-p_i)(\sigma_i-\tau_o-p_i).
\]

We first show \(P_o:=\sum_{i\in o} p_i<\min(\tau_o,\nu_o)\). If \(\nu_o\le p_i<\tau_o\), then \(T_i\ge p_i(\tau_o+\nu_o+B_o-p_i)\ge\tau_o\nu_o+\nu_o B_o\), contradicting (3) since \(\gamma_o<\nu_o\). Thus all prices are below both thresholds. If their sum in this orbit were at least the smaller threshold, summing (4) over the orbit would give at least \(\tau_o\nu_o+\min(\tau_o,\nu_o)B_o\), again impossible.

Now put \(x_o=P_o-\gamma_o<\min(q,r)\). By (4), \(T_o\ge P_o(m-D_o-P_o)\); consequently
\[
 J_o\ge x_o(m-a_o-w_o-x_o)+(w_o-\gamma_o)(a_o-\gamma_o).
\]
When \(x_o>0\), this yields \(J_o\ge x_o(q+r-x_o)>x_o\max(q,r)\). Since the \(J_o\) are nonnegative with sum below \(qr\), the sum of the positive \(x_o\) is below \(\min(q,r)\). With
\[
 d=\sum_o d_o,\quad \gamma=\sum_o\gamma_o=w-d,\quad
 d_\Sigma=\sum_oD_o=a+w-2\gamma,\quad
 \tau=q+\gamma,\quad \nu=r+\gamma,
\]
we have proved the global bounds
\[
 P_*:=\sum_i p_i<\min(\tau,\nu),\qquad
 m-d_\Sigma=\tau+\nu+B_* . \tag{5}
\]
These statements also hold if there are no selected blocks, by taking all empty sums to be zero.

## 6. The joint period and the missing labels

For \(y\in S\) let \(R_{\rm rest}(y)\) count the original representations of \(-y\) outside the selected blocks. On \(S\) the transformed model contributes a constant \(M-nh\) for some integer \(n\ge0\): it is at most \(M\), is constant on each \(H\)-coset and is a multiple of \(h\). None of it uses a selected block, since \(Q_0\) avoids \(\mathcal D\). We have
\[
 M-nh+(L-w)-B_*\le R_{\rm rest}(y)\le M-nh+(L-w). \tag{6}
\]
For the lower bound, transformed model counts lose at most \(E-f-a\) from \(P,Q\) holes outside the blocks. The union/intersection identity on the complement of \(\mathcal D\) makes actual counts at least these remaining counts. For the upper bound, a pair of \(Q_0\)-cosets contributes at most its model count. When a \(Q_0\)-coset is matched with a difference coset, sum both orientations: the actual count is at most the sum of the two actual color sizes in the difference coset, hence at most \(h\) plus its doubled points, while the transformed model contributes \(h\). These doubled points total at most \(L-w\). Cosets outside \(P_0\) contribute nothing.

As
\[
 r_{A,B}(-y)=R_{\rm rest}(y)+d+\sum_i R_i(y)
\]
using the common slice coordinates, every missing \(y\in S\setminus Z\) satisfies \(\sum_i R_i(y)\ge nh+\tau\). Conversely a label with sum at least \(nh+\tau+B_*\) must be missing. In all nonsmall blocks let \(R_i^0\) be the representation functions of \(U_i^0,V_i^0\) on the same labels. Then
\[
 R_i^0-E_{i,AB}\le R_i\le R_i^0+L_{i,AB}.
\]
By (5), at a missing label we have
\[
 \sum_{\rm nonsmall} R_i^0(y)>nh+\sum_{\rm nonsmall} M_i . \tag{7}
\]
In particular there is a nonsmall block, and \(W=\bigcap_{\rm nonsmall} W_i\) is contained in \(Z\), since every \(R_i^0\le M_i\) on \(W_i\). Put \(o=|Z\setminus W|\le\sum_{\rm nonsmall} L_{i,C}\).

In the rest of this section sums involving model parameters run over nonsmall blocks only. From \(|U_i|+|V_i|=h-d_i^{\rm abs}\) and the local model size identity we obtain
\[
 |W_i|=k_i+2M_i+d_i^{\rm abs}-E_{i,AB}+L_{i,AB}.
\]
Moreover \(|W_i|\ge k_i+2M_i\), since it is a multiple of \(k_i\) and \(E_{i,AB}<k_i\). Thus \(E_{i,AB}\le d_i^{\rm abs}+L_{i,AB}\). For
\(b_i=k_i-|W_i\setminus W|\) we have
\[
 b_i=m-o-2M_i-d_i^{\rm abs}+E_{i,AB}-L_{i,AB}.
\]
Consequently, for every nonsmall \(i\),
\[
 b_i+\sum M_j-\sum E_{j,AB}\ \ge\ m-d_\Sigma-P_* . \tag{8}
\]
Indeed use \(E_{j,AB}\le d_j^{\rm abs}+L_{j,AB}\) for \(j\ne i\), \(o\le\sum L_{j,C}\) and \(2M_i-\sum M_j\le\sum M_j\). This implies \(b_i\ge m-d_\Sigma-2P_*>0\) by (5). Apply §2 to obtain \(K=\bigcap K_i\) of order \(k\ge\min b_i\).

All terms on both sides of (7) are multiples of \(k\) and the left side is invariant under \(K\). Thus on the entire coset \(y+K\) of a missing label,
\[
 \sum_{\rm all} R_i\ \ge\ nh+\sum M_i+k-\sum E_{i,AB}
 \ \ge\ nh+m-d_\Sigma-P_*\ >\ nh+\tau+B_*,
\]
by (8) and (5). Hence the entire coset is missing. This proves \(Z\) is \(K\)-periodic. In fact \(k\ge m-d_\Sigma-2P_*\ge2\) since both \(\tau,\nu\) strictly exceed the integer \(P_*\).

## 7. Only one incomplete slice

A missing label now entails \(f\ge k\ge m-d_\Sigma-2P_*\). Since \(m=h-f,\ d_\Sigma=a+w-2\gamma\) and \(P_*<\min(q,r)+\gamma\), it follows that
\[
 2f+a+w+2\min(q,r)>h .
\]
Let \(E_C\) be the total number of holes in \(C_0\). Every such slice has \(a+w\le E-E_C+L\). Two distinct incomplete slices, with hole counts \(f_1,f_2\), would therefore give
\[
 h<f_1+f_2+E-E_C+L+2\min(q,r)
 \le E+L+q+r=h,
\]
a contradiction. Thus either \(C=C_0\), already periodic under \(H\), or the only incomplete slice is periodic under the nontrivial subgroup \(K\) just obtained. All other slices are full or empty, so \(C\) is globally periodic under \(K\). The exact degree rules make \(A,B\) periodic under the same subgroup. This proves the proper-transform lemma. \(\square\)
