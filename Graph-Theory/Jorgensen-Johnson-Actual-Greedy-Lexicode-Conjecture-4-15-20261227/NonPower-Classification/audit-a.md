# Independent mathematical cold audit: greedy lexicode intersecting iff dyadic k

2026-12-27. Exact reviewed 8174 B the frozen manuscript plus exact 905 B checker checker.js. Mathematical/source PASS. Same program as parent already independently audited actual greedy power-of-two claim. No new unrestricted clique-partition claim or settled priority.

## Independent proof

Write m=|S| and E,O reduced even and odd label sets. Welter XOR formula gives bit0= (|O|+binom(m,2)) mod2 because every pair correction odd. For same-parity difference 2a, mask N(2a)=1+2N(a), high bits N(a); opposite parity N=1 contributes high0. Singleton high bits are reduced labels. Thus W(S)=bit0+2(W(E) xor W(O)) exactly (modulo applies to whole low-bit sum). E,O may share reduced labels but scores computed separately, no collision issue.

Terminal prefix property holds at game level: coins on [0,s−1] have no move to empty smaller label, and other coins cannot enter this filled prefix. Translate remaining labels by −s; options/game graph exactly corresponding Welter game, hence same SG. A consecutive even-length block starting at even a has same pair differences as terminal block, and singleton XOR equal because adjacent even/odd pair XOR1. Thus its W=0.

For odd k≥3, m=k−1 even, both consecutive blocks [0,k−2] and [k+1,2k−1] start even, disjoint correct sizes, both zero. For base even k=2l with odd l≥3, A=[0,k−4] union {k−1,k}, size k−1, prefix length k−3 then translated {2,3}; score zero since 2 xor3 xor N(1)=0. B={k−2} union [k+2,2k−1], size k−1, disjoint and exactly two omitted. Reduced R=[l+1,2l−1], E={l−1}∪R, O=R. Low bit parity (l−1)+(2l−1)(l−1)=2l(l−1)=0; high score cancellation leaves singleton l−1 xor masks N(2)...N(l), telescoping to (l−1) xor l xor1=0 for odd l. Thus zero actual Welter values. k=2 excluded appropriately.

For doubling k=2l with l even nonpower, lift two old disjoint sets X,Y of size l−1 to odd labels 2x+1,2y+1; fill remaining l labels of each new set using disjoint even blocks with reduced starts 0,l, lengths l. Reduced even blocks both zero (even lengths/starts), reduced odd sets zero by induction. Low bit parity again 2l(l−1), so both new sets zero. All nonpower k even has unique k=2^s a, a odd≥3, start at k0=2a and repeat s−1; covers all. Parent power case already passed. Hence iff intersecting actual greedy lexicode.

For disjoint A,B selected, two omitted labels available, add one to A: resulting middle k-set sits both in its star and B complement top; therefore full greedy star/top family cannot be a disjoint partition. Does not exclude another subfamily or different clique cover attaining Catalan optimum, no nonpower size claim. Source k=6 already known optimum.

## Reproduction

Replayed exact frozen 905 B script in V8; all 247 nonpowers in 2..256 passed, direct 5,441,174 pair-mask terms count exactly matched. Separately direct actual sorted-tuple greedy enumeration with (m−1)-face conflict sets (no Sprague-Grundy formula) verified both explicit witnesses accepted for k=3,5,6,7,9,10, total 215,738 subsets. This diagnostic is independent from score recurrence and original checker. All-integer theorem relies on parity proof, not finite tests.

## Source and prior

Direct arXiv:2502.15019v1 p10 Conj4.15 only powers k>1 actual greedy size/intersection, broader all-even Catalan Q4.16 separate open direction. Parent already direct checked Irie arXiv1604.07214v3 Eq1.1 Welter/Sato SG and actual greedy relation (Conway–Sloane 1986). Prior Chan Oct24 2026 SSRN7674638 explicitly different code, earlier all-power Catalan partition credited. Converse structural iff goes beyond exact source power cases but is not new resolution of Q4.16. Conventional current parent searches found no matching converse; specialty registry completeness not established. No overclaims. PASS.
