# The proper-transform step at a strict tangent

This is the equality-case companion to [the positive-defect transform][Proper]. The price inequalities are now weak and a model may have zero margin. We isolate the resulting equality cases explicitly.

## 1. Setting and claim

All groups here are finite abelian. Use the terminology of [the main proof](theorem.md). A strict tangent at a positive integer \(t\) has size excess \(\sigma=2t\), triple count \(T=t^2\), and all three coordinates have degrees \(<t\) on members and \(>t\) off them. We assume the main proof's smaller-group conclusion: **no** trio in a strictly smaller group, at any positive integer \(\lambda\), has \(\sigma=2\lambda,\ T=\lambda^2\) and a nonempty proper aperiodic third coordinate with this strict degree rule. We also use the local model assertion of [Pair, Theorem 2][Pair] and its half-integral version by duplication, as explained in the main proof.

**Claim.** Suppose \((A,B,C)\) is a strict tangent in \(G\) with \(C\) aperiodic. Let \(P=A\cup B,\ Q=A\cap B\) and suppose \((P,Q,C)\) has a weak model at \(t\). This is impossible.

Here a **weak model** consists of nonempty proper sets \(P_0,Q_0,C_0\) of common exact period \(H\), \(h=|H|\), with \(M\) a nonnegative multiple of \(h\),
\[
 \sigma_0=2M+h,\quad T_0=M(M+h),\quad
 \text{model degrees }\le M\text{ on members and }\ge M+h\text{ elsewhere}.
\]
Let \(E,L\) count total holes and outliers, i.e. model points missing and actual points outside the model, respectively, tagged by coordinate. We require
\[
 q:=t-M-L=M+h-E-t\ge0. \tag{1}
\]
The equality follows from \(\sigma=2t\). In particular \(E+L=h-2q\). Actual degrees are \(\le t-q\) on the corresponding model coordinate, and \(\ge t+q\) off it, by changing one point at a time.

We have
\[
 P\subseteq P_0,\qquad Q_0\subseteq Q,\qquad C\subseteq C_0 .
 \tag{2}
\]
Indeed \(Q\) lies in both original inputs, so \(P\)-members have transformed degree \(<t\); both original inputs lie in \(P\), so \(Q\)-nonmembers have transformed degree \(>t\). Finally
\[
 r_{A,B}=r_{P,Q}+r_{A\setminus B,B\setminus A},
\]
so members of \(C\) have transformed degree \(<t\). Thus outliers occur only in \(Q\), and \(Q_0\subseteq P_0\). Let \(T'\) be the transformed triple count. The basic deletion and addition bound gives
\[
 t^2\ge T'\ge T_0-ME+L(M+h-E)=t^2-q^2. \tag{3}
\]

If \(h=1\), then \(q=0,\ E+L=1,\ T'=t^2\). The model is an ordinary \(M\)-tight trio. There is either a single hole in \(P\) or \(C\), with \(M=t\), or a single outlier in \(Q\), with \(M=t-1\). Equality in (3) forces this edit at an inner or outer contact, respectively. It is the **unique** contact of its kind there, by the strict member inequalities in \(P,C\) or the strict nonmember inequality in \(Q\) used in (2), since the other coordinates are unchanged. The [boundary lemma](boundary.md) makes the edited set periodic. Since \(C=\{y:r_{P,Q}(-y)<t\}\) in each of these cases (off \(C_0\) the degree is at least \(t\), and a hole in \(C\) has degree \(t\)), this contradicts aperiodicity.

Assume \(h>1\). Then \(C\) has a genuinely partial \(H\)-coset. In particular no whole model coset can be missing since \(E\le h\).

## 2. A price rule and a period estimate

We first record the local tools. In a group of order \(h\), fix a label set \(Z\) of size \(m\), and consider pairs \(U_i,V_i\) of size sums \(h-d_i\le h\). Write
\[
 R_i(y)=r_{U_i,V_i}(-y),\quad
 T_i=\sum_{y\in Z}R_i(y),\quad \sigma_i=m-d_i .
\]
Origins in any local application are chosen compatibly so these are exactly the counts to be used.

**Price rule.** For an integer \(\lambda\ge0\) suppose \(\sigma_i\ge2\lambda,\ T_i\le\lambda(\sigma_i-\lambda)\). Choose \(0\le p_i\le\lambda\) with
\[
 T_i\ge p_i(\sigma_i-p_i) \tag{4}
\]
as follows.

* If the smaller input has size \(\le\lambda\), take that size for \(p_i\). Each point in it has at least \(\sigma_i-p_i\) partners through \(Z\) by pigeonholing. In these **small** blocks, \(R_i\le p_i\) everywhere.
* Otherwise, if equality holds in both hypotheses, take \(p_i=\lambda\) and mark this as a **boundary block**.
* In every other case use the positive-defect model for \((U_i,V_i,Z)\). If the count inequality is strict, use threshold \(\lambda\), necessarily positive. If the count inequality is an equality but \(\sigma_i>2\lambda\), use threshold \(\lambda+1/2\): the defect is \((\sigma_i-2\lambda)/2-1/4>0\). Sizes suffice since both inputs exceed \(\lambda\) and \(m\ge\sigma_i\). Denote the model period by \(K_i\), its order by \(k_i\), its parameter by \(M_i\), its third set by \(W_i\), and its outlier and hole counts by \(L_i,E_i\), split by subscripts \(AB,C\) between the input pair and \(Z\). Put \(p_i=M_i+L_i\). It is integral and no greater than \(\lambda\), and (4) is the model count bound. In these **model blocks**,
\[
 \sigma_i=2p_i+k_i-E_i-L_i,\qquad k_i>E_i+L_i.
 \tag{5}
\]

**Period estimate.** Suppose no boundary blocks occur and, for integers \(\tau,n,B_*\ge0\), we have
\[
 P_*:=\sum_i p_i<\tau,\qquad
 m-\sum_i d_i=2\tau+B_* .
 \tag{6}
\]
Assume \(Z\) is nonempty proper and
\[
 \sum_iR_i(y)\ge nh+\tau\quad(y\notin Z),\qquad
 \sum_iR_i(y)<nh+\tau+B_*\quad(y\in Z).
 \tag{7}
\]
Then \(Z\) has a period subgroup of order at least \(B_*+2\).

Here is the rounding argument from [Proper, §6][Proper], included to handle the changed hypotheses. Write \(R_i^0\) for the model input counts in model blocks. At a missing label \(y\) we have
\[
 \sum_{\rm model}R_i^0(y)>nh+\sum_{\rm model}M_i,
\]
since \(R_i\le R_i^0+L_{i,AB}\) in those blocks and every small block costs at most its price. Thus there is a model block and \(W=\bigcap_{\rm model} W_i\subseteq Z\). Put \(o=|Z\setminus W|\le\sum_{\rm model}L_{i,C}\). In the following sums of model quantities use just model blocks. By the model size identity,
\[
 |W_i|=k_i+2M_i+d_i-E_{i,AB}+L_{i,AB}\ge k_i+2M_i ,
\]
the last inequality by divisibility and \(E_i<k_i\). Thus \(E_{i,AB}\le d_i+L_{i,AB}\). Writing \(b_i=k_i-|W_i\setminus W|\), we get
\[
 b_i=m-o-2M_i-d_i+E_{i,AB}-L_{i,AB},\qquad
 b_i+\sum M_j-\sum E_{j,AB}\ge m-\sum_{\rm all}d_j-P_*.
 \tag{8}
\]
For the second bound use the estimate on \(o\), the bounds on \(E_{j,AB}\) for \(j\ne i\), and \(M_i\le\sum M_j\). Hence \(b_i\ge2(\tau-P_*)+B_*\). The [grid bound, Proper §2][Proper] gives the common subgroup \(K=\bigcap K_i\) of order \(k\ge\min b_i\). Both sides of the strict inequality for the model counts are multiples of \(k\). Throughout the \(K\)-coset of a missing label the actual sum is thus at least
\[
 nh+\sum M_i+k-\sum E_{i,AB}
 \ \ge\ nh+2\tau+B_*-P_*>nh+\tau+B_*.
\]
By (7) the entire coset is missing. This proves the estimate.

## 3. A smaller-group consequence

Suppose the ambient group of the blocks has order \(h<|G|\). Then no nonempty proper **aperiodic** \(Z\) satisfies
\[
 m=2\lambda+\sum d_i,\qquad \sum T_i\le\lambda^2,\qquad
 \sum R_i<\lambda\ \text{on }Z,\quad \sum R_i>\lambda\ \text{off }Z
 \tag{9}
\]
for a positive integer \(\lambda\).

First we may assume \(Z\) generates the ambient group by differences. Indeed translate \(Z\) into \(\Gamma=\langle Z-Z\rangle\), compensating in the inputs. Pair the cosets of each \(U_i,V_i\) over \(\Gamma\) with their opposite cosets, using all coset labels, including empty slices. For a pair of sizes \(u,v\) with \(u+v>g=|\Gamma|\), complement both in the local group, subtracting the constant \(u+v-g\) from its representation function. If the total subtracted constant is \(c\), the new sum of deficits \(d_i\) increases by \(2c\), since each signed size excess has changed to minus its absolute value. The new threshold is \(\lambda-c>0\) by the strict cut on \(Z\); the total count on \(Z\) is now at most \(\lambda^2-cm\le(\lambda-c)^2\). The restricted strict cuts hold throughout \(\Gamma\); \(Z\) remains proper there by aperiodicity and \(m\ge2\).

Use the price rule with the resulting common threshold, still denoted by \(\lambda\). Then \(\sum p_i\le\lambda\), since (4) implies \(T_i\ge p_i\lambda\). If the inequality is strict there are no boundary blocks, and the period estimate with \(\tau=\lambda,\ n=B_*=0\) contradicts aperiodicity. At equality a single block has price \(\lambda\), all others have price and count zero, and the single block has \(\sigma_i=2\lambda\), by equality in \(p_i(\sigma_i-p_i)\ge p_i\lambda\) for positive prices. Thus the other blocks have \(d_j=0\). Two sets of size sum the ambient order with zero representations on \(-Z\) are complementary after reflection about each such label. They are invariant under \(Z-Z\), hence full and empty in some order. The single remaining block therefore satisfies the strict third-coordinate rule, has count \(\lambda^2\) and excess \(2\lambda\). This contradicts the assumed smaller-group conclusion. This proves (9) is impossible.

## 4. Orbit accounting in the weak model

Choose any genuinely partial \(H\)-coset \(S\) of \(C\); put \(Z=C\cap S,\ m=|Z|,\ f=h-m\), using local coordinates in \(H\). A difference coset is an \(H\)-coset of \(P_0\setminus Q_0\). Select those difference cosets whose partner under \(D\mapsto -S-D\) is also a difference coset. Write \(\mathcal D\) for their union, and decompose them into involution orbits \(o\). Write
\[
 a=|\mathcal D\setminus P|,\quad w=|\mathcal D\cap Q|,\quad
 B_*=(E-f-a)+(L-w),\qquad m=2q+a+w+B_*.
\]
Use \(a_o,w_o\) for the counts in an orbit and \(z_o\) for its ordered outlier–hole pairs with negative sum in \(Z\).

We use the orbit slack inequality of [Proper, §3, (1)][Proper]:
\[
 T'\ge t^2-q^2+\sum_o(w_o a_o-z_o). \tag{10}
\]
Its proof uses only (2), the model identities and the bounds on actual edits: every individual hole or outlier count in a difference coset is at most \(h\). For precision, a pair with negative sum outside \(C_0\) saves the allowance for a non-neighbor at outlier addition; a sum in \(C_0\setminus C\) saves a double-counted deletion in that allowance. For a negative sum in \(C\setminus S\) within the same orbit the two points occupy the same coset in a two-coset orbit. Both that coset and its partner contribute to the difference between the two model input degrees there. The difference is at least \(2h\), so a spare \(h\) per such outlier or per such hole covers the pairs, by divisibility of model degrees. These last savings use only excess outlier degrees or shortfalls of first-coordinate hole degrees, not third-coordinate hole degrees or duplicate initial deletions.

Make one block for every selected \(D\), pairing \(A\cap D\) with \(B\cap(-S-D)\) in compatible local coordinates. If the two sizes sum to \(h+e_i\), subtract \((e_i)_+\) from the counts by complementing both sets when \(e_i>0\), as in §3. This gives \(U_i,V_i,\ d_i=|e_i|\) as in §2. In each orbit put
\[
 d_o^+=\sum_{i\in o}(e_i)_+,\quad
 \gamma_o=w_o-d_o^+,\quad D_o=\sum_{i\in o}d_i=a_o+w_o-2\gamma_o .
\]
Indeed the signed size excesses sum to \(w_o-a_o\), and \(\gamma_o\le\min(a_o,w_o)\). Write \(T_o=\sum_{i\in o}T_i\). The original counts through this orbit and \(Z\) total \(T_o+md_o^+\), whereas the transformed ones total \(mw_o-z_o\). The difference counts exclusive-color triples, so is nonnegative and sums over the orbits to at most \(T-T'\). With (10) this gives
\[
 J_o:=T_o-m\gamma_o+w_oa_o\ge0,\qquad \sum_o J_o\le q^2 . \tag{11}
\]
Define
\[
 \lambda_o=q+\gamma_o,\quad B_o=m-2q-a_o-w_o\ge B_*,\quad
 \tau=q+\sum_o\gamma_o,\qquad m-\sum_i d_i=2\tau+B_* .
\]
We have \(\lambda_o\ge0\) since \(\gamma_o<-q\) contradicts \(0\le T_o\le q^2+m\gamma_o-w_oa_o\), using \(m\ge2q,\ m>0\). For \(i\in o\),
\[
 \sigma_i\ge m-D_o=2\lambda_o+B_o,\qquad
 T_o\le\lambda_o^2-(a_o-\gamma_o)(w_o-\gamma_o)+\gamma_o B_o
     \le\lambda_o(\lambda_o+B_o). \tag{12}
\]
Thus the price rule applies at \(\lambda_o\).

The transformed model count on negatives of \(S\) is \(M-nh\) for some integer \(n\ge0\); none occurs in the selected blocks. The original count outside them satisfies
\[
 M-nh+(L-w)-B_*\le R_{\rm rest}\le M-nh+(L-w). \tag{13}
\]
Indeed \(Q_0\) is full in both original inputs. Matched to another such coset it contributes the model count. Matched to an unselected difference coset, both orientations together contribute the sum of its two actual color sizes, namely the model contribution \(h\) minus its holes plus its outliers. Outside \(P_0\) both colors are empty. This proves (13), since \(B_*\) covers all unselected holes and outliers. As the remaining count is \(\sum_i R_i+\sum_o d_o^+\), strictness for the original third coordinate gives (7).

## 5. The price dichotomy

Put \(P_o=\sum_{i\in o}p_i\). By (4) and (12),
\[
 P_o(\lambda_o+B_o)\le T_o\le\lambda_o(\lambda_o+B_o),
\]
so \(P_o\le\lambda_o\), also immediate when \(\lambda_o=0\). Put \(x_o=P_o-\gamma_o\le q\). Using \(\sum_{i\in o}p_i^2\le P_o^2\) in (4) gives
\[
 J_o\ge x_o(2q+B_o-x_o)+(a_o-\gamma_o)(w_o-\gamma_o). \tag{14}
\]
Thus \(J_o\ge qx_o\) for positive \(x_o\), strictly if \(x_o<q\). By (11), \(P_*=\sum_oP_o\le\tau\): if \(q=0\) use \(x_o\le0\) directly, otherwise sum the positive \(x_o\).

If \(P_*<\tau\), there is no boundary block. Indeed such a block would have \(\sigma_i=2\lambda_o\), forcing \(B_o=0\), so all other orbits have \(a_{o'}=w_{o'}=0\) and \(\gamma_{o'}\le0\). But \(P_*\ge p_i=\lambda_o\ge\tau\). Thus §2's period estimate yields a period subgroup of \(Z\) of order at least \(B_*+2\).

It remains to consider saturation \(P_*=\tau\). For \(q>0\) exactly one orbit has \(x_o=q\), with \(B_o=0\), consuming all of (11); otherwise the strict inequality in (14) for \(0<x_o<q\) or a negative \(x_o\) would prevent saturation. In the other orbits \(a_{o'}=w_{o'}=0,\ x_{o'}=0\), hence \(P_{o'}=\gamma_{o'}=0\). For \(q=0\) every \(x_o=0\) and \(J_o=0\). In either case (11) is an equality in total, and (14) is an equality in each orbit. In particular equality held in (4) for every block. Thus
\[
 \sum_i p_i=\tau,\qquad T_i=p_i(\sigma_i-p_i).
 \tag{15}
\]

Equality in (11) implies equality in (10). This forces \(n=0\): otherwise an unused saving of \(nh\) per third-coordinate hole in \(S\) was available in the initial deletion count. Every unselected first-coordinate hole lies in a difference coset not partnered to \(Q_0\), since otherwise it and a third-coordinate hole in \(S\) delete the same model triple, another unused saving. Every unselected outlier is partnered to \(Q_0\): otherwise its partner is outside \(P_0\), so a third-coordinate hole in \(S\) cannot cost the outlier a neighbor, an unused saving at addition. None of these savings is charged in (10), which uses only the selected orbits as specified there. Hence the upper bound in (13) is exact and
\[
 \sum_iR_i<\tau\ \text{on }Z,\qquad \sum_iR_i>\tau\ \text{off }Z .
 \tag{16}
\]
In particular \(\tau>0\).

## 6. Saturation still forces a large period, with one exception

Define
\[
 B_i=\sigma_i-2p_i=B_*+\sum_{j\ne i}(2p_j+d_j).
\]
If some \(B_i=0\), then \(B_*=0,\ p_i=\tau\), and every other price and every other \(d_j\) is zero. In particular \(S\) contains all third-coordinate holes, so \(Z\) is aperiodic in \(H\) by aperiodicity of \(C\). Equations (15)–(16) give (9) with \(\lambda=\tau\), impossible since \(H<G\) by properness of the model sets.

Suppose all \(B_i>0\). There are no boundary blocks. For every model block we have
\[
 R_i\le p_i\ \text{on }W_i,\qquad R_i\ge p_i+B_i\ \text{off }W_i
\]
by the model degree gap and (5). In fact \(p_i+B_i>\tau\): this follows from \(B_i\ge2(\tau-p_i)\) if \(p_i<\tau\), and from \(B_i>0\) otherwise. By (16) and the small-block upper bounds there is a model block and
\[
 Z=\bigcap_{\rm model} W_i,\qquad
 b_i=k_i-|W_i\setminus Z|=B_i+L_i+E_{i,AB}\ge B_i .
\]
The [grid bound][Proper] gives a period subgroup of \(Z\) of order \(k\ge\min b_i\ge B_*\), and in particular \(f\ge k\) since there is a missing label.

## 7. Counting incomplete slices

Let \(E_C=|C_0\setminus C|\). In both the strict-price and saturation branches, each incomplete slice has \(f\ge B_*\ge E_C-f\). Thus there are at most two.

If there are two, each has \(f=E_C/2=B_*\) and must be in the saturation branch of §6, with \(k=\min b_i=B_*\). For a block attaining this minimum, \(B_i=B_*\), hence \(p_i=\tau>0\) and all other prices and all other \(d_j\) vanish. Also \(m=2\tau+d_i+f>f\), so \(Z\) generates \(H\) by differences. Every other selected block has size sum \(h\) and zero count through \(Z\) by (15), hence is full and empty in some order as in §3; the distinguished block has two proper nonempty slices since its price is positive. All \(P\)-holes and all \(Q\)-outliers are selected, since \(B_*=E_C-f\). Both kinds occur: \(q=0\), since positive \(q\) in saturation forced \(B_o=0\) in §5, and therefore
\[
 0<\tau=\sum\gamma_o\le\min(a,w).
\]

The supports of the two kinds of errors determine the label \(S\). Indeed a coset where both original colors are full or empty individually cannot carry either kind of error, as it would require a whole coset of errors and \(E+L\le h\) with third-coordinate holes present. If the distinguished block is a self-pair, both kinds of errors are in its single coset. Otherwise, in the distinguished pair \(D,D'\) the reverse block has one full and one empty slice. Hence all \(P\)-holes are in one of \(D,D'\) and all \(Q\)-outliers in the other. In either case the sum of the label of any such hole and the label of any such outlier is \(-S\). This cannot hold for two distinct incomplete slices.

Finally suppose \(S\) is the only incomplete slice. Then \(Z\) is aperiodic in \(H\), precluding the strict-price branch. Also \(B_*=0\). To see this, note that on any original input coset the opposite degree function varies only by interaction with its partner under \(D\mapsto -S-D\); the other \(C\)-cosets are full or empty. Thus if the partner's opposite input is full or empty, so is the input slice in question, by the exact response. More generally, every period in \(H\) of the opposite slice is a period of this slice. For unselected difference cosets the partner lies in \(Q_0\) or outside \(P_0\), so both input slices are individually full or empty and cannot carry errors. This proves \(B_*=0\).

We must have \(k=1\) in §6 and some \(b_i=B_i=1\). This forces \(p_i=\tau\), exactly one other block \(j\) with \(d_j=1\), and all other prices zero. If \(j\) is small, its price zero and size sum \(h-1\) give one empty and one partial slice, impossible by the preceding partner observation. Otherwise it is a model block, with \(M_j=L_j=0\) and \(k_j\ge B_j\ge2\tau\ge2\). Its model size identity gives
\[
 |W_j|=k_j+1-E_{j,AB}.
\]
Since this is a multiple of \(k_j\) and \(E_{j,AB}<k_j\), necessarily \(E_{j,AB}=1\). One input slice is \(K_j\)-periodic and the other lacks one point of a \(K_j\)-periodic set, a contradiction to transfer of periods between partners. Local complementation preserves both periodicity and being a partial slice, so the observation applies to these normalized blocks as well. This proves the claim. \(\square\)

[Pair]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/theorem.md
[Proper]: https://github.com/blakestone-x/math/blob/5711ee61626fb2d21e7cd56475da82e34e6433d1/Kneser-Pollard/all-thresholds-3381/proper-transform.md
