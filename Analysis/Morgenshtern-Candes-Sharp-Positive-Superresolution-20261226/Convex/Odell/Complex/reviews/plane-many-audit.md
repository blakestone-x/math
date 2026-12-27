# Review of the finite-limit hierarchy in complex dimension two

I checked the 802-line version of `faces-analytic-plane-many.tex` (SHA-256 prefix b5681b5841e4) against the one-limit transfer construction, compact extension graph, flat probes and finite mixture recovery lemma.

**Verdict.** I found no substantive gap. In particular the lower argument replenishes heavy atoms at every entry, the overwrite estimate applies to the prescribed functions that actually change, and the fixed-ratio argument still works through parent interpolation.

## Lower test, lines 24–140

The scaled half-difference of lifts divided by \(\sin a_v\) has second moment at most \(2\delta/\sin^2 a_v\) under the child variation and at most \(1+2\delta/\sin^2 a_v\) under the limit variation. In an internal sibling sequence the first bound tends to zero by (apinner) or by exact contact. One may fix the \(k\)-point set \(F_0\) of heavy atoms by subsequence. Each inherited point retains at least \(b_A\) mass by upper semicontinuity. The scaled half-difference tends to zero there by the child mass lower bound. It also tends to zero on every isolated atom of positive limiting mass. Exhausting these atoms and applying Cauchy–Schwarz leaves at least \(y^2=R_A^2/4\) mass on \(F\setminus F_0\), hence another atom of mass at least \(b_A\), or an immediate contradiction if \(F_0=F\). The bottom step uses only a lower bound on the total mass over \(F\) and the pigeonhole principle. Terminal blocks force \(M\ge m\).

Once \(M=m\), the entry variations of large or terminal blocks put mass at least \(b_D\) at **every** limit point. For the outer probe the upper bound \(\sqrt{2\alpha}(r_u/2)/B_A\) on the scaled half-difference therefore holds separately at every limit point. Integrating against the limit variation costs only the sum of its masses there, at most \(p_u\). There is no further factor of \(m\). The isolated-atom bound applies as \(b_D\to0\). A good word has one bottom witnessing its low mass and all but finitely many ordinary successors attached there have nonlarge blocks. This gives good children with the proper existential quantifiers even though the occurrences of a word have different geometric parameters.

## Fixed levels, lines 142–328

The entry summand gives the common vertical width at all internal points of its block. At an ordinary bottom its own extra summand has coefficient at most \(2^{-n(v)}a_v^2\), giving the little-oh in (apinner). At a new entry the outer probe sees only that entry up to height \(r_u/2\), so (apcoefficient) gives the correct threshold. The second cutoff is chosen before the width used in its amplitude.

At a full ordinary parent off the initial block, the right side of the numerical transfer test is \(c_*\alpha R_D^2 K_{d(A)}^2/(4m)\) in the ordinary or forbidden case. This dominates \(\theta^{1-m}K_{d(D)}R_D^2\) by (apconstants). An allowed terminal successor uses \(Q_u\ge\underline Q_u\). The initial block is reduced in the positive \(m\)-limit model and all blocks can exclude the preceding index in the \(m+1\)-limit model. Thus the initial threshold two causes no exception beyond the listed ones. At a reduced bottom the weight may be decreased before choosing its width. With \(K_h=K_*2^{mh}\) one has \(\sigma_v K_h\ge 2^{-8-m}K_*\) on the fixed levels and \(K_h^2/K_{h+1}\ge K_*2^{-m}\). Both restrictions are compatible.

The fixed predictor is unchanged at each pure phase recursion evaluated on the entry predictor. At \(b=d_v\) all scalar phase factors from the real centers are one. For the deficit against the common predictor one has exactly
\[
 \Delta(p^0,\Psi)=(\Delta(w,\Psi)-(1-q)\sigma g_b)/q.
\]
The entry bound follows from its upper modulus deficit and squared phase estimate. This proves (apthrough) and (aplocal) with the stated cumulative weights. The displacement \(3R_A\) at the entry suffices at every nested fixed level since \(Q_v\ge Q_{\min}\).

## Assignment and (apoverwrite), lines 329–527

Sibling disjointness and nesting give a single active path. Within the deepest active block, if \(W_v\) is absent at a level there can be no later \(W\) or reduced-bottom replacement below that level. Thus the inverse of the mixture needs a disk test only when \(T_j=R_v\). For a child, \(8g_{\rm child}/(\theta Q_v)\le g_v/Q_v\) by (apsibling) with the parent. A reduced replacement satisfies the same comparison with every fixed ancestor by its separately required smallness. For \(|Z|,|T|\le1\) and \(|\Psi|=1\),
\(\Delta(Z,T)\le2\Delta(Z,\Psi)+2\Delta(T,\Psi)\).
Thus \(\Delta(R_v,T_{j+1})\le6g_v/Q_v\), enough for the division by \(1-\theta\). The case \(m=2,l=1\) requires no inverse step.

The scope convention immediately after (apoverwrite) matters. At a new entry every strict ancestor gap has a positive lower bound on the new \(V_z\). All earlier real predictors are within \(O(\sqrt{g_z})\) of \(\Phi_0\) there with constants fixed before the choice of \(\gamma_z\). On \(W_z\) the new \(R_z\) can also be made as close as desired by shrinking \(\beta_z\). Its descendants in the same block each inherit this absolute tolerance and impose it on their own \(R\) by their inner-window choices. The inverse mixture has bounded coefficients preserving a common constant, so the comparison transfers to each assigned index. If the preceding bottom index retains \(\phi(R_u)\) on the protected outer region it is unchanged at \(u\). For ancestors strictly above \(u\) their gaps are bounded below even on \(V_u\). Thus the error \(O_u(a_z|s|+a_z^2+\sqrt{g_z})\) is absorbed by choosing \(a_z\) first and then \(\gamma_z\).

A reduced-bottom replacement changes the last prescribed value of its block. Earlier fixed \(T_j\) are held unchanged by the inverse mixture and are explicitly exempt from (apoverwrite). The stronger comparison for those unchanged prescribed values would not follow just by shrinking the bottom window. The wording after the display correctly distinguishes them from earlier predictors. The comparisons toward prior blocks use the absolute tolerances already reserved at entry.

For (apchange) a bottom point has only finitely many unprotected child entries, all separated from its zero-gap set. Other changed values require \(|s|\le2\kappa_{\rm entry}\). A reduced-bottom replacement has the corresponding property relative to its parent. At any earlier fixed level a change by a deeper block passes through an ordinary bottom with \(|s|\le2r_{\rm bottom}\), whose widths tend to zero off finite sets. Thus \(s\to0\) in all cases. Combining \(O(|s|\sqrt{g_v})\) at the old center with the new matrix phase comparison \(O(\sqrt{g_z})\le g_v\) gives the necessary little-oh. The predictor angle from the block entry is valid since the earlier predictors in the old pure expansion satisfy the stronger comparisons. Infinite descents use arbitrarily late entries.

## Fixed-ratio gaps and (aptarget), lines 529–633

The factor \(1/\sigma_v\) in the cutoff gives \(e_v\le\sigma_vg_v/2048\) on the active second branch. This pays for \(q_v e_vR_v/(1-q_v)\) on the unchanged inner region. The phase-normalized case uses the earlier subtraction argument. Changed values on \(W_v\) give \(\Delta(w_v,H_v^*)\le3g_v/Q_-\) by (apthrough). On a small-step outer region the default or protected phase passes the proper bound separately and their convex combination preserves the disk estimate.

For a fixed step after the entry write \(e_u=e_u(d_v)>0\). With the parent's off formula active, substitution of \(T_{j-1}=(1-\theta)L^{[\pi_{j-1}]}+\theta T_j\) gives the exact numerator
\[
 (1-e_u)(1-\theta)L^{[\pi_{j-1}]}+\theta(e_v-e_u)T_j+z,
      \qquad |z|\le e_u/2 .
\]
This works for all assignments including unrelated phases from another block. Since \(e_v\le e_u/100\), division leaves gap at least \(e_u/4\).

For an active pure parent, \(x\in W_u\) but \(x\notin W_v\). Any deeper block must pass through a \(W_{v'}\) of a sibling of \(v\), as must a reduced-bottom replacement below this level. Its unchanged value has deficit at most \(8g_{v'}/Q_{v'}\) against \(\Psi\), including when a protected sibling bottom keeps its phase. Here \(Q_{v'}=\theta Q_-\), so (apsibling) bounds this by \(8\cdot2^{-12}\theta g_v/Q_-\). Changed values have the stronger estimate at that sibling from (apoverwrite) and (apchange). When no such sibling is active the local target is \(\Psi\). This exhausts the cases for (aptarget). The squared deficit before division is at least
\[
 1-|Z|^2-2\theta(\Delta(Z,T_j)+e_v)
   \ge (3/4-2\theta(6+1/2048))g_v/Q_- .
\]
This gives more than the claimed \(g_v/(8Q_-)\) in norm gap after division. Both parent formulas are compared to the same \(T_j\), so mixtures at the parent cause no loss.

## Recovery and choice order, lines 634–802

For each fixed patch there is a positive lower multiple of \(g_v\) as gap on the active second branch, and the phase error is \(o(\sqrt{g_v})\). Fixed-patch finite lists apply. The inner prescribed value is always within \(O_v(\sqrt{g_v})\) of the predictor, so outgoing closeness \(2^{-n(v)}\) follows by the final patch restriction. The small-step first outputs approach their parent targets. For a fixed ratio the difference quotient approaches \(L^{[\pi_{j-1}]}\) exactly by the inverse-mixture identity. There are only finitely many prescribed combinations despite unboundedly many blocks. The finite-mixture recovery uses the stated number of limit points, with absolutely summable costs at infinite descent.

At each point the previous path gives finitely many choices. The factor-100 spacing supplies the separation even for future siblings. At internal points lacking their own vertical summand the entry summand provides the lower bounds. At a new entry the second term has scales fixed before \(R_D\) and coefficient proportional to \(R_D^2\), permitting any required derivative budget. At an ordinary bottom the order \(C_v,\underline Q_v,r_v,\epsilon_v\) is essential and present. The terminal changes have zero jets on every prescribed vertical segment and the real vectors. The terminal probe reads the parent bit strictly, giving injectivity and the compact reduction.

**Optional clarification.** The qualification after (apoverwrite) could be moved directly before the display to make clear the reduced-bottom comparison applies only to the changed last value, and that earlier unchanged \(T_j\) are exempt. The existing explanation already gives the correct meaning.
