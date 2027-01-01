# Cyclic quantum SWITCH of arbitrary depolarizing channels: exact entanglement-breaking boundary, optimal herald, and minimum number of entanglement-breaking slots

Blake Stone — 1 January 2027

## Abstract

For a coherent superposition of the cyclic orders of $N$ independent $d$-level depolarizing channels, we determine the exact boundary for positive two-way assisted quantum capacity, with no assumption of equal noise strengths. The solution reduces the interference matrices to a single cyclic Gaussian precision matrix. It gives the best depolarizing parameter obtainable by measuring the order control, the largest probability of attaining that parameter over the allowed control preparations and measurements, and an exact answer to the minimum-slot question posed by Chiribella–Wilson–Chau for entanglement-breaking inputs. In the ordinary partial-depolarization convention, where the mixing parameter is nonnegative, partial depolarization cannot lower the required number of cyclic slots below $d+2$. Over the entire completely positive signed depolarizing interval, the sharp number is $d+1$ for $d\ge3$ and two for qubits. The qubit two-channel identity herald is a known Pauli-switch phenomenon; we give its exact uniqueness within the heterogeneous cyclic depolarizing family. The theorem concerns two-way assisted positivity and control-only heralds, not the value of the general unassisted quantum capacity or arbitrary superpositions of noncyclic permutations.

## 1. Source question and setting

Chiribella, Wilson and Chau [1], *Quantum and classical data transmission through completely depolarising channels in a superposition of cyclic orders*, PRL 127, 190502 (2021), derive the $N$-cyclic completely depolarizing switch. Their Appendix F obtains positive two-way assisted transmission precisely for $N\ge d+2$; Appendix H, Eqs. (H1)–(H3), treats two identical partially depolarizing channels, with parameter $0\le\lambda\le1$. On p. 4 of the arXiv manuscript they ask whether partially depolarizing channels can reduce the number of channels for quantum data transmission starting from channels with zero capacity. We address the all-heterogeneous cyclic family, and explicitly specify the capacity and zero-input-capacity convention: the two-way assisted quantum capacity $Q_{\leftrightarrow}$ of each input channel is zero exactly in its entanglement-breaking interval. Channels that merely have zero *unassisted* capacity but already have positive two-way assisted capacity are not the zero-capacity comparison class used in our minimum-slot theorem. We do not infer a general unassisted capacity formula.

Let $\mathcal D(X)=\operatorname{tr}(X)I/d$, and $\mathcal D_t=t\operatorname{id}+(1-t)\mathcal D$. The channel is completely positive precisely for
$$
 -1/(d^2-1)\le t\le1.
\tag{1}
$$
The normalized Choi state is isotropic, namely $t\Phi+(1-t)I/d^2$ where $\Phi=|\Phi_d\rangle\langle\Phi_d|$, $|\Phi_d\rangle=d^{-1/2}\sum_i|ii\rangle$. It is separable exactly when $t\le1/(d+1)$, as also follows from the elementary isotropic decomposition in Section 3. The negative part of (1) is a physical channel parameter, not a negative probability of a classical replacement operation. The standard Weyl Kraus distribution assigns probability $[1+(d^2-1)t]/d^2$ to the identity and $(1-t)/d^2$ to each of the $d^2-1$ other Weyls. All are nonnegative on (1).

Label the slots and order basis by $\mathbb Z/N\mathbb Z$. Order $i$ starts at slot $i$ and visits all slots once in increasing cyclic order. Take $N\ge2$. Each slot has independent Kraus indices, reused in each order branch as in the standard quantum SWITCH. The control is initialized in a fixed state independent of the message, and the receiver has both output target and order control. The sender cannot encode into the control or establish access to a pre-shared quantum control link. This includes arbitrary pure or mixed order states, all subsets of cyclic orders, and any receiver measurement of the control. We do not consider extra intermediate channels, adaptive changes of the slots, or a general superposition of (N!) orders. Write $t_i$ for the slot parameters,
$$
 p=\prod_{i=0}^{N-1}t_i,\qquad
 S=\sum_{i=0}^{N-1}\frac{1-t_i}{1+t_i},\qquad
 R=\frac{S}{1-p}.
\tag{2}
$$
If all slots are the identity, the output is the identity target and an irrelevant fixed control. Otherwise identities $t_i=1$ can be deleted: neighboring cuts separated by an identity slot give identical orders, hence duplicated control labels. More explicitly, aggregating the amplitude norm of each class of duplicated labels is an isometric re-encoding of the effective control; the receiver may undo this isometry. For a mixed control this holds on each pure component, so retaining duplicates creates no more possibilities for positivity or for single-control-outcome optimal heralding. After deletion one slot may remain; its effective channel is the original depolarizing channel with a fixed control. Formulas below remain valid with $N=1$, or with $t_i=1$ deleted; the sum and product in (2) are unchanged. Unless noted assume every $t_i<1$.

## 2. Exact interference and cyclic precision

For cut labels (i,j), let $a_{ij}$ be the product of the slot parameters on the forward arc beginning at $i$ and ending immediately before $j$, and $b_{ij}$ the complementary product. For $i=j$ take the first arc empty, so $a_{ii}=1,b_{ii}=p$. For all (i,j),
$$
 a_{ij}b_{ij}=p,\qquad A_{ij}=a_{ij}+b_{ij},\quad A_{ii}=1+p.
\tag{3}
$$
In particular $A$ is a real symmetric matrix even when some slot parameters are negative, and these definitions do not divide by any parameter.

For a pure order state $c=(c_i)\in\mathbb C^N,\|c\|_2=1$, put $C_c=\operatorname{diag}(c_i)$. The switched channel is
$$
 \mathcal S_c(X)=(C_c E C_c^*)\otimes X+
 (C_c G C_c^*)\otimes\mathcal D(X),
\tag{4}
$$
with real symmetric coefficient matrices
$$
 E=\frac{1+(d^2+1)p}{d^2}\mathbf1\mathbf1^T-\frac{A}{d^2},\qquad
 G=A-2p\mathbf1\mathbf1^T.
\tag{5}
$$
This expression does not assert that $E\succeq0$; the physical Choi block conditions are derived in Section 3.

To verify (4), consider a pair of distinct cyclic orders. Their only difference is interchanging the two complementary consecutive blocks. Group the Kraus operators within each block into the product Kraus operators of that block, with the internal order fixed. Because the two blocks involve disjoint slots with independent Kraus indices, the cross term is the two-order switch cross term for the composite channels $\mathcal D_a,\mathcal D_b$. The switch cross term is linear in each of the two completely positive maps, as it contracts the two copies of each slot's Choi tensor with the other tensors, one occurrence in the ket and one in the bra. Equivalently, invariance under the isometric change of a Kraus representation and expansion of direct-sum Kraus representations prove the same bilinearity on the cone; it extends by linearity on the real span. Thus the identity $\mathcal D_a=a\operatorname{id}+(1-a)\mathcal D$ may be used algebraically even for signed $a$, without interpreting its coefficients as probabilistic weights.

When both blocks are identities the cross map is $X\mapsto X$; when exactly one is completely depolarizing it is $\mathcal D$. When both are completely depolarizing, use Kraus matrices $K_{rs}=|r\rangle\langle s|/\sqrt d$. Then
$$
 \sum_{r,s,u,v}K_{rs}K_{uv}XK_{rs}^*K_{uv}^*=X/d^2,
$$
because the left product forces (s=u) and the right product forces (r=v). This is the order-swapped, not the ordinary serial Kraus contraction. Therefore the cross map is
$$
 \left[ab+\frac{(1-a)(1-b)}{d^2}\right]\operatorname{id}
 +[a(1-b)+b(1-a)]\mathcal D.
\tag{6}
$$
The diagonal ordinary serial map is $\mathcal D_p$, which also equals (6) for $a=1,b=p$. Substitution gives (4)–(5). This cross-term formula includes all heterogeneous, signed, and zero slot parameters. For a mixed order state $\omega$, replace $C_c E C_c^*$ and $C_c G C_c^*$ by the entrywise products $\omega\circ E,\omega\circ G$, respectively.

The key exact identity is
$$
 A\succ0,\qquad A^{-1}=(1-p)^{-1}Q,\qquad
 x^TQx=\sum_{i=0}^{N-1}\frac{(x_{i+1}-t_i x_i)^2}{1-t_i^2}.
\tag{7}
$$
Indeed, let (Bx) have components $x_{i+1}-t_ix_i$. Since $|t_i|<1$, its kernel is zero by following the cycle and using $p\ne1$; thus $B$ is invertible. Directly,
$$
 B A B^T=(1-p)\operatorname{diag}(1-t_i^2).
\tag{8}
$$
For the diagonal entry, $A_{i,i+1}=t_i+b$ where $t_i b=p$; the expression is $(1+p)(1+t_i^2)-2t_i(t_i+b)=(1-p)(1-t_i^2)$. On distinct edges (i,j), write $P$ and $T$ for the products over the open arcs excluding both edge labels. Then $A_{ij}=t_iP+t_jT, A_{i+1,j}=P+t_it_jT, A_{i,j+1}=t_it_jP+T, A_{i+1,j+1}=t_jP+t_iT$. Inserting these four terms in the off-diagonal entry of $B A B^T$ cancels them identically. Empty arcs are allowed, so this proof includes adjacent edges and the two-edge cycle $N=2$, where the two contributions to the precision's off-diagonal entry must both be counted. This proves (8) and hence (7). For a single remaining slot $A=1+t_0$, and the same identity follows from $Q=(1-t_0)^2/(1-t_0^2)$.

In particular
$$
 \mathbf1^T A^{-1}\mathbf1=R,\qquad
 (A^{-1}\mathbf1)_i=\frac1{1-p}\left(\frac1{1+t_{i-1}}-\frac{t_i}{1+t_i}\right)>0.
\tag{9}
$$
The second assertion follows because $1-t_{i-1}t_i>0$. For $N=1$ it agrees with $A^{-1}=(1+t_0)^{-1}$. Identity (7) is the precision form of a cyclic Gaussian autoregression. Its appearance is algebraic: no Gaussian assumption is made on the physical noise.

## 3. Exact capacity-positivity boundary

The normalized Choi state of (4), with the order factor first, is
$$
 J_c=(C_c E C_c^*)\otimes\Phi+(C_c G C_c^*)\otimes I/d^2
       =B_c\otimes\Phi+H_c\otimes\frac{I-\Phi}{d^2-1},
\tag{10}
$$
where
$$
 B_c=C_c(E+G/d^2)C_c^*,\qquad H_c=(1-d^{-2})C_cGC_c^*.
\tag{11}
$$
Both $B_c,H_c$ are positive by complete positivity (or by testing the two orthogonal Choi sectors). In particular, for full support controls $G\succeq0$. The relevant bipartition is the input reference versus both output systems at the receiver. Since the partial transpose of $\Phi$ on the reference is the swap (F/d), the symmetric and antisymmetric output-target/reference sectors of $J_c^\Gamma$ have flag matrices $C_c(G+dE)C_c^*/d^2$ and $C_c(G-dE)C_c^*/d^2$. The symmetric one is always positive: equivalently (10) gives $B_c/d+(d-1)H_c/[d(d^2-1)]\succeq0$. Thus the partial transpose is positive precisely when
$$
 C_c(G-dE)C_c^*\succeq0
 \quad\Longleftrightarrow\quad H_c\succeq(d-1)B_c.
\tag{12}
$$
This condition is exactly separability, not just necessary. To see sufficiency, the isotropic boundary state $[\Phi+(d-1)(I-\Phi)/(d^2-1)]/d$ is separable: it is the unitary $U\otimes\bar U$ twirl of a product vector having overlap squared (1/d) with $\Phi$. Similarly $(I-\Phi)/(d^2-1)$ is separable, by twirling a product vector with zero overlap. Decompose (10) into the first such separable matrix multiplied by $dB_c$, plus the second multiplied by $H_c-(d-1)B_c\succeq0$. Each flag coefficient is an operator on the receiver side, so this decomposition proves separability even when $B_c,H_c$ do not commute. A trace-preserving completely positive map is entanglement breaking exactly when its normalized Choi state is separable; the measure-prepare representation follows directly by taking partial traces of such a separable Choi decomposition. The same reasoning applies to mixed controls.

If (12) fails, choose an order vector $v$ such that $v^* C_c(dE-G)C_c^*v>0$, normalize it, and measure its one-dimensional projector on the order output. Its probability is the input-independent trace of the selected block, positive by the strict inequality and complete positivity. The conditional channel is $\mathcal D_\lambda$, with $d\lambda/(1-\lambda)>1$ interpreted equivalently as $\lambda>1/(d+1)$. Its Choi state has isotropic fidelity strictly greater than (1/d); such states are two-way distillable, or one can first project onto two matching local dimensions, producing a two-qubit entangled isotropic state, and use the two-qubit recurrence and hashing protocol. Thus $Q_{\leftrightarrow}(\mathcal S_c)>0$: sending halves of maximally entangled states independently produces a positive limiting fraction of flagged copies, from which ebits can be distilled at strictly positive rate and teleportation completes the transmission. Conversely an entanglement-breaking channel cannot create shared entanglement under any two-way classical protocol from separable inputs, even adaptively with many uses. Consequently for this family,
$$
 \text{PPT Choi}\ \Longleftrightarrow\ \text{entanglement breaking}\
 \Longleftrightarrow\ Q_{\leftrightarrow}=0.
\tag{13}
$$
This is an exact conclusion for the switched isotropic structure, not a general equivalence between PPT and separability.

By (5),
$$
 dE-G=\frac{d+1}{d}\big[c_0\mathbf1\mathbf1^T-A\big],
 \qquad c_0=\frac{1+(d+1)^2p}{d+1}.
\tag{14}
$$
Hence a full-support pure control, including the equal coherent superposition, gives positive two-way quantum capacity iff $c_0R>1$. This holds regardless of the sign of $c_0$: if $c_0\le0$, the operator is negative; when $c_0>0$, conjugating by $A^{-1/2}$ proves the rank-one test. If the test fails even the full matrix $dE-G\preceq0$, any pure or mixed control yields entanglement breaking, either by congruence or convexity. We have proved:

**Theorem 1.** A cyclic quantum SWITCH of the independent depolarizing slots (1) has positive two-way assisted quantum capacity for some message-independent order control exactly when
$$
 \boxed{\big[1+(d+1)^2p\big]S>(d+1)(1-p).}
\tag{15}
$$
Every pure control with nonzero amplitude on each distinct cyclic order succeeds when (15) holds; no control can succeed otherwise. For a fixed pure control with smaller support the exact test is positivity of the largest eigenvalue of the corresponding principal submatrix of $c_0\mathbf1\mathbf1^T-A$. An equivalent test uses $\mathbf1^T A_I^{-1}\mathbf1$ on that support $I$. The sign and capacity test for a general mixed control is exactly (12) with entrywise products replacing congruences. At equality in (15), every admissible switched channel is entanglement breaking.

Despite the matrix-valued interference and possible noncommutation of its flag matrices, the existence criterion (15) depends only on the unordered multiset of slot strengths. No analogous reduction is asserted here for noncyclic order sets.

## 4. Exact optimal depolarizing herald and its probability

For a nonzero probability rank-one order effect $vv^*\preceq I$, let $w=C_c^*v$. The selected map has coefficients $e=w^*Ew, g=w^*Gw$, probability $e+g>0$, and depolarizing parameter $\lambda=e/(e+g)$. Define $u=|\mathbf1^*w|^2/(w^*Aw)$. From (5),
$$
 \lambda(u)=\frac{[1+(d^2+1)p]u-1}
 {[1-(d^2-1)p]u+d^2-1}.
\tag{16}
$$
Here $0\le u\le R$, with equality at $R$ exactly when $w\propto A^{-1}\mathbf1$, by positive definite Cauchy–Schwarz. The denominator is positive for nonzero outcomes; the derivative of (16) has the sign of $d^2[1+(d^2-1)p]$, positive whenever there are at least two remaining nonidentity slots. Indeed (1) and $|t_i|<1$ give $p>-1/(d^2-1)$ in that case. For one slot the output parameter is fixed independently of any control, and the conclusions below reduce to $\lambda=t_0$ and probability 1. Thus:

**Theorem 2.** The best depolarizing parameter from an order-control-only herald in the cyclic SWITCH, optimizing the control preparation as well as the order effect, is
$$
 \boxed{\lambda_*=
 \frac{[1+(d^2+1)p]R-1}
 {[1-(d^2-1)p]R+d^2-1}.}
\tag{17}
$$
For the largest nonzero probability of obtaining exactly this parameter, the answer is
$$
 \boxed{P_*=
 \frac{1-(d^2-1)p+(d^2-1)/R}{d^2}.}
\tag{18}
$$
These optima are over initial controls independent of the data and output order-control POVMs, with no target processing. Depolarizing parameter is the same as ordering the isotropic fidelity $F_e=[1+(d^2-1)\lambda]/d^2$ or the unprocessed pure-state transmission fidelity $[1+(d-1)\lambda]/d$.

**Proof of attainment and probability converse.** Let $m=A^{-1}\mathbf1/R$, which is strictly positive and sums to 1 by (9). Take $c_i=v_i=\sqrt{m_i}$. Then $w=m$, $w^*Aw=1/R$, and $mathbf1^*w=1$. Inserting in $E+G$ gives (18); (17) follows at equality in the Rayleigh quotient. The corresponding success probability is positive: $E+G$ for a normalized initial control represents a positive trace, and the algebraic formula is positive because $G\succeq0$ implies $1/R\ge2p$ when $p>0$, and (18) is then at least $[1+(d^2-1)p]/d^2>0$. If $p\le0$ its numerator is visibly positive.

For any normalized pure control and any rank-one effect $vv^*\preceq I$, $\sum_i|w_i|\le\|c\|_2\|v\|_2\le1$. If the best value (17) is reached, then $w=zm$, $|z|\le1$ by strict monotonicity in (16) and equality in Cauchy–Schwarz. Its outcome probability is $|z|^2 P_*\le P_*$. For a general POVM success effect $M\preceq I$, express it as a sum of rank-one positive effects. The induced conditional parameter is the probability-weighted average of their parameters. Hence every nonzero constituent at the maximum must itself attain the maximum. With full support $m$, this requires the initial pure control to have full support and the corresponding vectors $v$ all proportional, so $M$ can be taken to be one rank-one effect; zero-probability terms may simply be discarded. This proves the same bound. Finally any mixed control state is a convex combination of pure states, and conditioning weights their probabilities similarly. Each contributing pure component must be optimal, with probability at most $P_*$. A slot equal to identity only duplicates order labels as discussed above, which neither increases the attainable parameters nor their optimal probability. This completes the proof.

The criterion $\lambda_*>1/(d+1)$ recovers (15), and $\lambda_*\le1$ by complete positivity. At $t_i=0$ for every slot, $p=0,R=N$, so (17)–(18) reduce to the uniform-control formulas $\lambda_*=(N-1)/(N+d^2-1)$, $P_*=(N+d^2-1)/(Nd^2)$ of [1]. Their finite-$N$ threshold is thus recovered with a converse over arbitrary message-independent controls.

If all $t_i=t$, (A,E,G) are circulant. Fourier measurement of the equal coherent control separates the constant Fourier sector (17) from its remaining sectors. In every nonconstant sector $E=-A/d^2, G=A$, hence the conditional parameter is $-1/(d^2-1)$. This includes Appendix H when $N=2$ and $0\le t<1$, and the completely depolarizing control decomposition of [1]. For unequal parameters the matrices need not commute, and no simultaneous orthogonal flag decomposition is assumed in the proof.

## 5. Sharp minimum number of entanglement-breaking inputs

There are two different parameter conventions: $i$ ordinary partially or completely depolarizing slots $0\le t_i\le1/(d+1)$, and (ii) all completely positive entanglement-breaking depolarizing slots, $-1/(d^2-1)\le t_i\le1/(d+1)$. The input capacity $Q_{\leftrightarrow}$ is zero on both intervals.

**Theorem 3.** In convention $i$ the least number of cyclic slots for which the switched channel can have positive two-way assisted quantum capacity is exactly $d+2$, for every $d\ge2$. In convention (ii) it is exactly
$$
 N_{\min}^{\mathrm{signed}}=
 \begin{cases}2 & d=2,\\d+1&d\ge3.\end{cases}
\tag{19}
$$
In particular there is no reduction of the minimum number in [1]'s conventional partial-noise parameter range, even with heterogeneous parameters and arbitrary fixed control states. The signed complete-positive extension changes the sharp answer.

We first justify why testing endpoints suffices. The map (4) is multilinear in individual slot channels, even before measuring the control. Fixing the control, a convex decomposition of each slot yields a convex mixture of the corresponding output channels. Entanglement-breaking channels form a convex set, by their measure-and-prepare representations. Thus if all endpoint choices yield entanglement breaking for every control, so does every intermediate choice. Conversely an endpoint choice itself is an allowed channel. The conclusion also shows that the highest possible heralded $\lambda_*$ for a prescribed (N,d) and slot parameter interval is reached at an endpoint choice: for a fixed control and effect an intermediate normalized herald is a probability-weighted mixture of the endpoint heralds; optimize using (17), with a zero-probability endpoint omitted. Since (17) is symmetric in the slot parameters, the full endpoint optimization has only $N+1$ cases, one for each count of the lower endpoint. No search over (N!) arrangements is needed.

### Nonnegative mixing

Put $m=d+1\ge3$. The interval is ([0,1/m]). If some endpoint slot is zero, then $p=0,S\le N$, and (15) fails for $N\le m$. If all are (1/m), then $p=m^{-N}$ and $S=N(m-1)/(m+1)$. For $N=2$, the desired non-strict reverse of (15) reduces to $4m\le(m+1)^2$. For $3\le N\le m$, it is enough that
$$
 (m-1)(1+m^{2-N})\le (m+1)(1-m^{-N}),
$$
equivalently $(m-1)m^{2-N}+(m+1)m^{-N}\le2$. The left side is at most $(m-1)/m+(m+1)/m^3<2$. These prove failure at all endpoints, and hence throughout the interval. Taking all $t_i=0$, $N=m+1$, gives $S=N>m$, so (15) is strict. This proves $i$.

### Signed completely positive mixing

Let $a=1/(d+1)$, $b=1/(d^2-1)$, so endpoints are (-b,a). For qubits one slot, being entanglement breaking, cannot succeed. Two slots ((-1/3,-1/3)) give $p=1/9,S=4,R=9/2$; (17)–(18) yield a perfect identity herald, $\lambda_*=1,P_*=1/3$. This instance is the previously known equal-Pauli switch with zero identity-error weight in [2] Eq. (5), as explicitly discussed there; its role here is the sharp endpoint of the all-dimensional classification.

For $d\ge3$, suppose $2\le N\le d$. At endpoint choices,
$$
 S\le\frac{Nd^2}{d^2-2}\le\frac{d^3}{d^2-2}<m.
\tag{20}
$$
The last inequality is $d^3<(d+1)(d^2-2)$, equivalently $d^2-2d-2>0$ for $d\ge3$. If $p<0$, the multiplier $1+m^2p\le1$ and the right side of (15) is greater than $m$, so (15) fails, also when the multiplier is negative. Consider $p>0$.

For $N=2$, both endpoints positive is covered by the nonnegative case. Both negative give $p=b^2\le1/64$, $1+m^2p=1+1/(d-1)^2\le5/4$, and $S=2d^2/(d^2-2)\le18/7$. Thus the left side of (15) is at most (45/14), the right at least $4\cdot63/64$, and failure follows. For $N=3$, all positive is again covered. Exactly two negative gives $p=b^2a\le1/256$, $1+m^2p=1+m b^2\le17/16$ (the maximum is at (d=3)), and $S=2d^2/(d^2-2)+d/(d+2)\le25/7$. The left side at most (425/112) is less than the right side at least $4\cdot255/256$. The all-negative case has $p<0$, already covered.

For $4\le N\le d$, necessarily $d\ge4$. Because $b\le a$, $p\le m^{-N}\le m^{-4}$. Also $d^3/(d^2-2)=d+2d/(d^2-2)\le d+4/7$. Hence
$$
 (1+m^2p)S\le (1+m^{-2})(d+4/7)
 \le d+4/7+1/m <m(1-m^{-4}).
$$
The last inequality follows from $m\ge5$, since $4/7+1/m+m^{-3}<1$. This completes the lower bound for signed inputs.

For $N=m=d+1$ take every slot equal to (-b). Then $S=md^2/(d^2-2)$, and (15) becomes
$$
 2+[d^2m^2+d^2-2](-b)^m>0.
\tag{21}
$$
For even $m$ it is immediate. For odd $m$, $d\ge4,m\ge5$, and $(d^2m^2+d^2-2)b^m\le2d^2m^2/(d^2-1)^5<2$. For the last strict comparison, $(d^2-1)^5\ge d^{10}/32, m\le5d/4$, giving $2d^2m^2/(d^2-1)^5\le100/d^6<2$. Thus (15) holds and the minimum is (19). This proves the theorem.

## 6. Perfect-control-herald classification

A noteworthy consequence concerns exact identity transmission, not merely positive capacity. Exclude the trivial all-identity slots and delete any identity slots. A remaining single nonidentity slot cannot herald the identity. With at least two nonidentity slots, (17) equals 1 exactly when
$$
 2pR=1.
\tag{22}
$$
This follows by subtracting numerator from denominator, equivalently $w^*Gw=0$ at the best direction. In particular $p>0$.

Suppose there is at least one strict interior parameter $t_i\in(-1/(d^2-1),1)$. Express all such slots as convex combinations of the two physical endpoints $-1/(d^2-1)$ and 1, with strictly positive weights. Among the induced endpoint patterns one can choose an odd number of negative slots, by varying one interior slot and fixing all other choices. For this pattern $p'<0$, and its $G'=A'-2p'\mathbf1\mathbf1^T$ has $w^*G'w>0$ whenever $\mathbf1^*w\ne0$. Here $A'\succeq0$ even in the presence of identities, by continuity of (7) as parameters tend to 1, or duplicate-order deletion. All other endpoint $G$ matrices are positive semidefinite by (11), so the corresponding mixture $G$ has strictly positive quadratic form on every $w$ with nonzero sum. The best herald direction in (17) has nonzero sum. This contradicts (22). Therefore all remaining slots must be at $-b=-1/(d^2-1)$. If their number $n$ is odd, $p<0$ and (22) fails. If $n\ge2$ is even, (22) reduces to
$$
 (d^2-1)^n-1=\frac{2nd^2}{d^2-2}.
\tag{23}
$$
At $d=2,n=2$ both sides are 8. For $d=2,n\ge4$, $3^n-1>4n$ (true at 4 and strictly increasing difference thereafter). For $d\ge3,n\ge2$, $(d^2-1)^n-1\ge8^n-1> (18/7)n\ge2nd^2/(d^2-2)$. Thus, apart from all identity slots, the only exact identity herald is two qubit universal-NOT depolarizing slots, plus arbitrary identity slots, with optimized probability (1/3). The existence of this two-qubit Pauli herald is prior [2]; it is not a new first perfect-switch example. The uniqueness conclusion concerns exactly the depolarizing cyclic model and order-control-only heralding. We do not claim uniqueness among arbitrary channels, arbitrary target local filters, quantum error-correction codes over many uses, or other switch architectures.

## 7. Reproducible diagnostic and scope

A standalone diagnostic `CyclicDepolarizingSwitchDiagnostic.py` verifies seven cyclic precision identities exactly over rational numbers, then directly enumerates Weyl-word flags for heterogeneous signed systems with data dimensions 2, 3 and 4. It checks every flag matrix against (5), with maximum numerical discrepancy $1.942890293094024\times10^{-16}$. It separately exhausts the exact rational endpoint-count cases for both entanglement-breaking intervals and dimensions 2 through 14, obtaining the claimed minima. These checks are not used in the proof; the Weyl comparison is floating point, the precision and threshold checks are exact.

The answer is a dichotomy for existence of positive two-way assisted quantum capacity, with explicit single-use control-only herald fidelity and success probability. It does not compute the value of that assisted capacity in its positive regime, nor the unassisted quantum capacity. It assumes the standard quantum SWITCH of independent slots and a fixed data-independent order state. A separate question about independent channels chosen from a larger entanglement-breaking class, or noncyclic permutations, is not settled by this calculation. In particular the signed endpoint is not an ordinary positive-probability mixture of the identity and replacement channels; it is a bona fide completely positive depolarizing channel via its Weyl distribution.

## References and priority

[1] G. Chiribella, M. Wilson, H. F. Chau, *Quantum and classical data transmission through completely depolarising channels in a superposition of cyclic orders*, Phys. Rev. Lett. 127, 190502 (2021), DOI 10.1103/PhysRevLett.127.190502; https://arxiv.org/pdf/2005.00618. Direct manuscript p. 4 asks about reduction of the required slot number with partial depolarization; Appendix F establishes the completely depolarizing $d+2$ threshold; Appendix H Eqs. H1–H3 treats $N=2$, identical conventional nonnegative parameters. We recover these prior formulas and extend the exact two-way positivity and best control herald to heterogeneous cyclic slots.

[2] G. Chiribella, M. Banik, S. S. Bhattacharya et al., *Indefinite causal order enables perfect quantum communication with zero capacity channels*, New J. Phys. 23, 033039 (2021), DOI 10.1088/1367-2630/abe7a0; https://arxiv.org/pdf/1810.10457. Direct Eq. (5) gives identical qubit Pauli switch formulas and explicitly the identity herald when the identity-error probability vanishes. This covers the two-qubit universal-NOT example in Section 5; our classification and exact heterogeneous signed thresholds are distinct.

[3] M. Wilson and G. Chiribella, *A diagrammatic approach to information transmission in generalised switches*, https://arxiv.org/abs/2003.08224. Generalized completely depolarizing switch cross-term framework and cyclic interference.

[4] S. Sazim, M. Sedlák, K. Singh and A. K. Pati, *Classical communication with indefinite causal orders for N completely depolarizing channels*, Phys. Rev. A 103, 062610 (2021), https://arxiv.org/pdf/2004.14339. Different classical-capacity question for completely depolarizing slots.

[5] Z. Wu, J. Fullwood, Z. Ma, S. Zhou, Q. Zhao and G. Chiribella, *General communication enhancement via the quantum switch*, Phys. Rev. A 111, 012605 (2025), https://arxiv.org/abs/2407.02726. Communication enhancement question and equal-Pauli classical-capacity results, not the heterogeneous depolarizing two-way threshold.

[6] Z. He, *Quantum SWITCH interference without private or quantum capacity gain on an open set*, WRS-P007133, https://worldresearchstate.com/research/papers/WRS-P007133/v/1/paper.pdf. Direct paper explicitly credits [1] Appendix H for the two-copy partial-depolarizing central region and generalizes zero quantum/private capacity to a full-channel-space neighborhood. This does not give the present heterogeneous cyclic all-strength boundary. Z. He, *A sharp classical-capacity ceiling for depolarizing quantum switches*, WRS-P005978, https://worldresearchstate.com/research/papers/WRS-P005978/v/1/paper.pdf. Direct paper gives the sharp ordinary classical-capacity ceiling for arbitrary finite order sets of completely depolarizing channels; its goal and model differ from our signed partial two-way classification. Also Z. He, *Exact query-order and output boundaries for promised qubit quantum switches*, WRS-P004318, https://worldresearchstate.com/research/papers/WRS-P004318/v/1/paper.pdf, a distinct query-order task.

[7] M. Horodecki, P. Horodecki, R. Horodecki, *Mixed-state entanglement and distillation: is there a “bound” entanglement in nature?*, Phys. Rev. Lett. 80, 5239 (1998), and standard two-qubit entanglement distillation. For the use here projection of an isotropic state with fidelity $>1/d$ to two matching local dimensions yields a two-qubit isotropic state of fidelity $>1/2$.

Direct prior checks: the full text of [1] including Appendix H, [2] Eq. (5), [4], and closest raw register papers [6] were examined. Raw WRS 14,045 and AIRR 5,212 records, broadly searched for quantum SWITCH, indefinite causal order, cyclic depolarization and source authors, gave the credited closest antecedents and adjacent qutrit Weyl-Pauli PPT work, not this all-strength cyclic precision formula. The own-repository recursive Quantum-Information, Mathematical-Physics, Math-Physics and Information-Theory trees (untruncated) showed no exact matching theorem. Current targeted source searches returned [1–5], adjacent quantum-switch phase-estimation papers, and recent experimental completely depolarizing cyclic demonstrations, not the exact heterogeneous cyclic threshold or optimal order-control preparation law. The claims above are scoped to the source model and distinctions explicitly stated. Independent full cold proof reconstructions of the exact 31,539-byte proof checked the signed cross-term identities, cyclic precision, operator-valued isotropic separability, rank-one and general-effect herald optimization, all endpoint counts and perfect-herald uniqueness without identifying a mathematical blocker.
