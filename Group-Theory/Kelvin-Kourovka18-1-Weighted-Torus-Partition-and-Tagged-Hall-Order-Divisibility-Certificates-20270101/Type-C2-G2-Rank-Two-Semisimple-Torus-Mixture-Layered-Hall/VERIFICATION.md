# Verification record — rank-two C2/G2 structural order-divisibility proofs

## Precise scope
Every prime power q, full Sp4(q), projective PSp4(q), and full G2(q), with no simplicity restriction. The Hall inequality is established for every divisor downset of the respective group order. The proof is analytic, including small fields. It does not depend on group-enumeration diagnostics. No all-group or first-historical-solution claim is made.

## Independent internal mathematical checks
- Root reconstructed and passed the C2 proof (frozen 16,809-byte note) and the shared high-E lemma, including central shears, connected centralizer counts, cyclic kernel coverage, q=2 and q=3, and the central-prime lifting.
- Matroid cold review independently passed the C2 proof.
- Root independently reconstructed and passed the G2 proof (frozen 11,819-byte note): exact vanishing-root analysis; reflection and rotation Smith forms; cyclicity; special order-three centralizer bound; pure-three projection kernel valuation; disjoint order-three reserve; q=2 long-reflection rationality; all numeric inequalities.
- Global independently passed the G2 mathematical proof and the final combined manuscript fidelity audit. Root separately reran both exact JavaScript diagnostics.
- External acceptance and Lean formalization are not established.

## Exact executable checks
Author lane ran the C2 JS diagnostic: enumerated 720 and 51,840 symplectic bases for q=2 and q=3 respectively. Projective order histograms are:
- q=2: 1:1, 2:75, 3:80, 4:180, 5:144, 6:240.
- q=3: 1:1, 2:315, 3:800, 4:3,780, 5:5,184, 6:5,760, 9:5,760, 12:4,320.
Exact maximum weighted closure/mincut over the divisor poset gives maximum Hall violation zero in both; 30 and 70 divisor nodes respectively.

Author lane ran the G2 JS diagnostic independently through V8: 12,697,918 modular torus-coordinate pairs, 30,808 rational fixed points, six Weyl torus types across seventeen prime powers q=2 through 31. All sizes, bounds on counts of vanishing positive roots, regularity outside orders 1 and 3 in cyclic rotation tori, and q=2 long-reflection centralizer checks passed. Independent arithmetic loop on 1,280 prime powers q≤10,000 checked prime overlap and both main and exceptional-reserve inequalities. The q=2 long-reflection torus has two nonidentity rational points each with exactly one positive root vanishing, consistent with stronger exact R=q. This is finite torus and arithmetic testing only, not a general proof or full G2 group enumeration.

## Prior art
Direct primary tori: Fulman–Jiménez Rolland–Wilson NYJM 23 (2017), Lemma 3.1; Burness–Thomas arXiv:2207.09495 Prop4.4 (C2), Lemma2.10 discussion (G2 six types); Tiep–Zalesski arXiv:2106.03224/J Algebra 607 (2022), Lemma7.2. Centralizers: Vinroot Eq.3.3; Malle–Testerman Chapter14 Props14.1/14.2; Steinberg connectedness; Kawanaka 1973 primary records Steinberg equal torus/unipotent counts. Faithful G2 representation via Springer–Veldkamp octonion automorphisms. 
Owner canonical main bc91010f808102e8eadc9362443273d80d451c93 full 676-entry Group-Theory tree checked before research; rank-one predecessors and newer root A2 work credited. Rolling 90-day and older queries for Kourovka 18.1, Amiri, Sp4/PSp4/G2 cyclic order-divisibility matching located the general Amiri assertion and classical group order/torus results, but no exact rank-two structural argument in this form. Official Kourovka Notebook lists Amiri as solver; public Formal Conjectures issue 13336 raises concerns about preprint v18, not a verified claim about the journal article. Final live-main and archive gate should be repeated just before publication. Priority provisional.

## Final independent acceptance receipt
Global cold-audited the exact 11,819-byte G2 proof and the final 26,495-byte combined TeX. Full mathematical and manuscript-fidelity PASS: common high-E, C2 centralizers, cyclic projections and all small fields, entire G2 argument and stated scope. No required mathematical changes; recorded diagnostics were authored records, not independently rerun by this reviewer. Conditional only on final source/compile check before publication.
