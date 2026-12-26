# Full weak class of Tobasco source: direct CLMS chain-rule addendum

**Post-audit status (December 26, 2026):** Two independent mathematical/source cold checks PASSED: [weak-geometry-audit.md](weak-geometry-audit.md), [formal-audit.md](formal-audit.md). Frozen pre-status SHA-256 485ab468ffa22ae717af99636e2e413a37275d27fbf2a2151cd30adb95d0d7f3. Historical candidate wording describes the pre-audit state. Prior literature explicitly credited; research priority remains provisional. No external peer review or full Lean proof claim. See [priority review](priority-screen.md). Working paths replaced by descriptive references.

This sharpens §2 of frozen manuscript frozen manuscript Tobasco-Internally-Heated-Disc-Energy-Constrained-Cooling-Sharp-Peclet-Inverse-Law-Concave-Truncation-VariableAmplitude-Branching-Review-20261226.md (13742B). No separate named result.

Direct source arXiv:2110.13291v2 Proposition 2.1 and Remarks 2.1–2.2, PDF p6, require merely weak divergence-free u with finite long-time L² velocity energy, and define weak temperature by T∈L²_loc H¹_0, T_t∈L²_loc H^-1, PDE in H^-1. Source uses Coifman–Lions–Meyer–Semmes Jacobian estimate Eq2.2:
\[
|\langle u\cdot\nabla v,w\rangle|\le C\|u\|₂\|\nabla v\|₂\|\nabla w\|₂,
\quad v,w\in H¹_0(D).
\]
We now remove the stronger spatial W¹,² assumption on u used for the smoothing justification in frozen main text. The result applies in the source's actual weak-solution class; existence for arbitrary rough u outside that solution definition is not asserted here.

Fix an admissible weak solution and smooth φ compactly supported in D. For a smooth concave cutoff ζ=ζ_a with bounded first and second derivatives and ζ'=1 below a, extend it to negative arguments by identity (smooth at zero since ζ is identity near zero). For each time with u∈L²,T∈H¹_0, w=φζ'(T)∈H¹_0. The exact advective identity is
\[
\langle u\cdot\nabla T,\phi\zeta'(T)\rangle=-\int_D\zeta(T) u\cdot\nabla\phi.
\]
To prove it approximate T by smooth compactly supported T_n→T in H¹_0. Then φζ'(T_n)→φζ'(T) in H¹ by the chain rule and dominated convergence along an a.e convergent subsequence: the derivative difference splits into ζ''(T_n)(∇T_n−∇T) and (ζ''(T_n)−ζ''(T))∇T. The former tends zero by bounded derivative, latter by DCT. CLMS Eq2.2 passes the bilinear pairing, and Lipschitz continuity ζ gives L² convergence on the right. For smooth T_n the identity is integration by parts against the smooth compactly supported φζ(T_n), which needs only distributional divergence zero. No derivative of u is used.

The time chain identity in distributions is
\[
\frac d{dt}\int_D\phi\zeta(T)=\langle T_t,\phi\zeta'(T)\rangle.
\]
Indeed the source's Gelfand-triple regularity T∈L² H¹_0,T_t∈L² H^-1 gives T continuous into L² on compact time subintervals. Smooth T in time on interior intervals. Time-mollified T^ε converges strongly in L²_t H¹_0, derivative strongly in L²_t H^-1 on compact intervals. The same bounded-derivative chain argument proves φζ'(T^ε)→φζ'(T) in L²_t H¹, by splitting the gradient difference as above and using a.e spacetime subsequence. The time-smoothed T^ε is differentiable in H¹ on each interior interval, so ordinary differentiation of integral φζ gives the chain rule. Pairing convergence in dual L² spaces proves the distributional identity; since scalar φζ(T) integral is continuous in time, the integrated chain formula holds at all endpoints in the interval. The source's initial L² trace permits starting at zero or taking a fixed positive start and discarding transients.

Combine this with weak PDE and spatial chain rule:
\[
\frac d{dt}\int\phi\zeta(T)
-\int\zeta(T)u\cdot\nabla\phi
-\int\zeta(T)\Delta\phi
=\int\phi\zeta'(T)-\int\phi\zeta''(T)|\nabla T|².
\]
Here all terms are time-integrable on compact intervals: transport bounded by u L² and Lipschitz or bounded ζ(T); other terms obvious, and T_t pairing from source spaces. For nonnegative T the same finite-time clipping inequality in frozen §2 follows with no velocity smoothness.

Positivity for zero initial and unit source: test negative-part via standard smooth convex approximations of 1/2(T_-)², or the Gelfand triple negative-part chain rule. Advective identity ⟨u·∇T,T_-⟩=0 follows from CLMS and smooth H¹ approximation; for smooth T it is divergence applied to the primitive (using smooth bounded truncations and H¹ approximation if needed). Direct negative part H¹ continuity is standard; smooth approximation of T then its negative truncation gives the same identity. Source Remark 2.2 already proves skew energy cancellation. Thus T≥0 by energy inequality. Testing T gives exact energy identity and the uniform L² bound as frozen. Difference from arbitrary L² initial decays similarly. This validates the complete lower bound for every velocity and weak solution in source Proposition2.1/Remark2.1, and steady smooth upper reaches the same class. No need to impose u∈L² H¹ or an external stronger renormalized-solution assumption.