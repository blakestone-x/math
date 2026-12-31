# Verification record

**Status: two independent nonauthor analytical PASS reviews**, December 31, 2026.

- Independent reviewer A: independently reconstructed the boundary equation, positivity and coercivity by Green's identities, Hsu mark compensator, local-time stopped martingale and exact terminal value correction. Verified positivity of long-mark intensity, finite first label, actual lifetime discount, and continuity at deterministic capacity and joint parameter/start changes. Full PASS.
- Independent reviewer B: independently derived a killed boundary-trace resolvent, then audited the author's separate coercive Green-form and terminal-correction proof. Verified entrance law and normal derivative factors, boundary regularity, exact representation, source/previous one-dimensional transforms, and critical-ratio continuity. Full PASS.

No numerical or finite-sample premise is used. Key exact identities are ⟨g,−Λ_q f⟩=(1/2)∫∇H_qg·∇H_qf+q∫H_qg H_qf and ⟨g,Tρ,q f⟩=e^(−qρ)⟨H_qg,(A+q)e^(−ρA)H_qf⟩, whence coercivity for every q>0. In the local-time filtration the martingale correction at the first long label replaces the completed excursion discount with the actual lifetime discount, giving the compensator e^(−qρ)aρ−Tρ,q f. Adding the base Dirichlet-to-Neumann term yields zero drift precisely by the displayed equation.

Direct primary source Randles–Wade 2611.27594v1 §3.3 line781 explicitly leaves the general-domain critical law unspecified; Thm2.12 and Remark2.13 give the interval law, credited. Hsu 1986 Eq2.2, Thm5.1 and entrance law are prior, as is the untruncated boundary generator. Classical Parisian one-dimensional lifetime transforms are credited. A nonauthor independently located and inspected Hou–Yang, PLoS ONE21(12)e0364469, Dec11 2026, Eq29, Dirichlet-to-Neumann mechanism for two Heston regions and finite-horizon payoff; distinct from this all-boundary reflected Brownian lifetime transform. Dassios–Zhang 2020 Thm1–2 also gives exact one-point drifted transforms and simulation, explicitly prior. Targeted recent/older searches found no matching full smooth-domain coercive equation; not exhaustive priority certification.

Scope: finite positive q, finite positive capacity ρ, smooth bounded connected Euclidean domains, normal reflection, arbitrary boundary start. Critical moving ratio as stated, not general shape-independent law, no nonsmooth/oblique/unbounded domain claim. No finite-capacity positive-MGF abscissa claim in this packet. Two asymptotic conjectures are covered in the published core (commit 71b764c6dfb84f9c90b074d2a7866e6bbb272049).

