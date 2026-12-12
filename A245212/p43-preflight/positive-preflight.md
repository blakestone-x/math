# A245212 at exact v2=36, smallest odd prime 43: all positive-mixed arithmetic envelopes

This proof is **candidate-free**, for three distinct odd prime bases and positive-mixed support pairs \(n=2^{36}43^b q^c r^d\) with \(43<q<r\) prime. It gives exact disjoint bounding columns/envelopes, not an exclusion or any terminal residue calculation. The fixed and three negative-near support classes are separate.

## Minimal thin caps and divisibility hypotheses

Let \(A=37,\ t=2^{37}, G=36t+1,J=t-1\). The exact positive-mixed condition for the 41 pairs is \(G\cdot43 q>At\cdot42(q-1)\); the first doubled H-only \(E\) with \(G h_{43}(E)h_q(E)>At\) gives the existing ordinary boundary \(E\le64\). Compute minimal-sum caps \(b_0,c_0\) satisfying this H-only criterion, breaking ties by the least imbalance and then smaller \(b_0\). Because \((E,E)\) already works, search \(1\le b,c\le2E-1\). For a fixed \(b\), the passing \(c\)'s form a terminal interval by monotonicity of \(h_q\). Its least value is nonincreasing as \(b\) increases; an exact descending staircase checks each least possibility, never skips a smaller cap pair, and needs no quadratic cap scan. All solutions have exactly one thin owner: \(b<b_0\), or \(b\ge b_0,\ c<c_0\), since both caps would make even H-only above target.

In a frozen prefix write \(H=G H(u^e)\), \(S=J\sigma(u^e)\), \(W=AtU(u^e)\), \(w=v-1\) for the remaining lower prime, \(\gamma=HL_v\). All exact mixed gaps are nonzero. In the 36 ordinary pairs and q233/239/241, all \(e+1<r_{\min}\), where \(r_{\min}\) is the smallest prime greater than q. The q251 cap permits 7 and q257 cap permits 1,033 prefixes with \(e+1\ge r_{\min}\). This is an opportunity count, not a claim that a specific candidate divides W. No last prime is recovered or factored in this preflight.

For true prime \(r\mid W\), one must have \(r\mid e+1\) since \(r>A,u,v\). Then \(H/S>e\ge r-1>v-1\). In the standard two-tail cleared expansion, \(I X Y+L X+N Y+E=0\), \(X=v^f,Y=r^d,C=f+1,D=d+1,z=r-1\),
\[
 L=v[H(wC-1)-Swz],\quad N=r[H(zD-1)-Swz],\quad E=H+Swz .
\]
They are all positive, so \(I<0\) at a solution; neither mutual divisibility bracket vanishes because \(H/S>z\) and each local H/σ ratio exceeds one. This is the same established p59/q97 exceptional branch proof, with its hypotheses fresh at p43. If \(r\nmid W\), use the uniform last-two theorem directly. Both proof branches therefore admit the same prospective exponent bounds.

## Exact negative-gap corner fallback and upper tails

For negative gap, the sufficient low-sigma condition \(Sv\le2\gamma\) proves \(W<\gamma L_r\) using \(h_v=L_v(1-s_v/v), h_r<L_r, s_r<L_r/2\). It does not hold on 29 p43 prefixes and is not assumed. Instead the separately affine expression
\[
  F(x,y)=H(L_v-x/w)(L_r-y/(r-1))+Sxy
\]
with \(0\le x=s_v(f)\le s_v(1),0\le y=s_r(d)\le s_r(1)\) has two one-infinite vertices no larger than \(\gamma L_r\) at (0,0). If the all-one vertex is below W at \(r_{\min}\), it is strictly below W for every larger r, since \(h_r(1)\) and \(s_r(1)\) decrease with r. Its weight \(xy/[s_v(1)s_r(1)]\) is positive at finite exponents. Thus \(\gamma L_r\le W\) would make the whole expression strictly below W, contradiction. The 29 exact margins at the fallback corners are all positive; the smallest displayed cleared margin is 221863304536459757 at (u,e,v,r_min)=(43,1,149,151). The others, all \(u=43,e\in\{1,2\}\), are pinned in each pair manifest. This proves \(r\le1+\lfloor\gamma/(W-\gamma)\rfloor\), with no late-gap branch. The largest computed negative bound is 73,240,482 on q257; no such prime interval is enumerated.

For positive gap all prefixes pass \(H>S(v-1)\), the hypothesis of the established signed positive-tail lemma. The raw upper f is \(F=\lfloor\gamma/[w(\gamma-W)]\rfloor-1\) and the mutual ray estimate is \(d\le f+1+\lceil\log_v(2(H+S)(f+1))\rceil\). Apply the signed positive-tail bound using \(C_+=F+1,D_+=F+2+\lceil\log_v(2(H+S)(F+1))\rceil\), \(E_+=D_+H+Sw\), \(N_+=(D_+-1)Hvw C_+ +Svw\), \(R_+=2(N_++1)+1\), \(Z_*=8(Hv^2C_++SwvR_+)\). Then the necessary \(v^f\le\max(2E_+,8E_+R_+^2,8E_+Z_*)\) is checked logarithmically. No raw large cap is exponentiated. For negative gap use the bounded-r logarithmic min-exponent test and the uniform mutual-ray inequalities. The coarse “envelope” mode only counts widths from those ceilings and coarse whole-box bit lengths, e.g. for positive gap \(r\le N\) since the unscaled g is a positive integer, and \(N\le2v^f[Hd(f+1)+S]\). No detailed or terminal column sweep is implied by its coarse count.

## Detailed affine and bit clipping, including the eight q257 blocks

For a bounded f set \(P=HH(v^f),Q=S\sigma(v^f),W'=WU(v^f),\eta=W'-P\). Put \(g(D)=D\eta-Q,N(D)=(D-1)P+Q\). At an actual solution the local equation gives \(N/r\le g<N/(r-1)\), but the checker never evaluates \(\lceil N/g\rceil\). Necessary affine halfspaces use \(g>0,N>(r_{\min}-1)g\), and \(N\le Rg\) where R exists, after the relaxed 2-adic C D product bound. Endpoints of these integer D windows determine binary logarithm bounds \(2^L\le r<2^U\) by exact cross multiplication because \(N/g\) has derivative of constant sign. Divisibility \(r^d\mid Z=(r-1)Q-P\), with \(Z\ne0\), forces \(d L<\max(\ell(P),U+\ell(Q))\), allowing repeated endpoint clipping. If \(Z=0\) at a solution the equation forces \(W'=rQ\); \(r\) divides some shifted fixed exponent, so its local strict H/σ ratio forces \(P/Q>r-1\), contradiction. This is valid even under the exceptional prefix-divisibility branch. This preflight never creates terminal Z, a last candidate, or a corresponding trial power.

Detailed column work advances the scaled v-powers rather than repeating large-by-large multiplication. At X=v^f carry \(a=HX,b=SX,c=WX\), multiplying all by v in the next consecutive column and resetting by exact bounded power after a jump. Then
\[
 P=\{v(f+1)a-(va-H)/w\}/w,\quad Q=(vb-S)/w,\quad W'=(f+1)c .
\]
These are algebraically the same local-factor equations as direct construction, and all materialized exponents (including the one extra multiplying-by-base step) remain guarded. Old direct-power versus recurrence runs matched exact ordinary owner digests.

The two standard detailed modes are:
- 36 ordinary pairs, 758 prefixes, 22,558 columns / 637,372 slots.
- Four smaller positive-near pairs, 795 prefixes, 87,974 columns / 8,885,322 slots.

| Near pair | E | (b₀,c₀) | Prefixes | Detailed columns | Detailed slots |
|---:|---:|:---|---:|---:|---:|
| 233 | 128 | (76,34) | 108 | 5849 | 255,744 |
| 239 | 128 | (99,48) | 145 | 9716 | 530,697 |
| 241 | 128 | (112,52) | 162 | 12010 | 717,124 |
| 251 | 256 | (263,119) | 380 | 60399 | 7,381,757 |

For q257 the safe *coarse* model has 994,478 original pre-clip column opportunities and 923,354,851 conservative slots. It is superseded for cost by the full detailed result below. A first monolithic arithmetic-only attempt stopped at the predeclared 44s guard and contributes no forecast; the actual exact arithmetic proof splits the 1,555 original thin prefixes into the eight following disjoint consecutive ordinal ranges without loosening a resource cap. Every block rederives cap (1094,463), then its assigned original prefix ordinals before any column arithmetic.

| Block | Original prefix interval | Detailed columns | Detailed prospective slots | Time ms | Peak RSS KiB |
|---:|:---|---:|---:|---:|---:|
| 1 | [0,200) | 39,614 | 4,161,675 | 750 | 50,184 |
| 2 | [200,400) | 119,772 | 26,691,805 | 3,411 | 66,360 |
| 3 | [400,600) | 209,058 | 72,596,412 | 5,926 | 84,780 |
| 4 | [600,800) | 319,551 | 153,811,562 | 18,013 | 81,968 |
| 5 | [800,1000) | 230,181 | 137,282,235 | 21,663 | 116,332 |
| 6 | [1000,1200) | 49,063 | 24,751,532 | 5,855 | 83,476 |
| 7 | [1200,1400) | 10,740 | 5,609,643 | 1,069 | 54,556 |
| 8 | [1400,1555) | 16,461 | 8,135,145 | 1,781 | 62,444 |
| **Total** | **[0,1555)** | **994,440** | **433,040,009** | | |

Largest detailed q257 f/d 2,337/1,039, r/coefficient/trial-power bits 45/23,049/25,467, and actual arithmetic exponent 2,338. Peak observed memory 116,332 KiB. None of the 433,040,009 slots was tested. These exact finite-window data are not a claim that a search over that many slots is already practical or authorized.

## Replay and hashes

    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js envelope
    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js ordinary
    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js near-small
    timeout -k 1 45 node --max-old-space-size=64 positive-preflight.js detail257b1

Repeat the last exact **arithmetic-only** command for b2…b8; “detail” denotes detailed affine clipping, not terminal testing. Every selected positive pair can be inspected separately; q257 single-pair “257” is its coarse mode, while its eight detail modes give the proved disjoint cover. The internal cap is 44s/150 MiB RSS with strict actual exponentiation <20,000. Final source SHA af592aadbf85b1e6cfaf33420635ea2afc783920c22fd6a99f8f3ba664a546e6. Canonical complete manifest SHAs (with telemetry omitted, one final LF):
- envelope: 65e20b7a3efb8a98a696110b8015473b438c47827876e65d21fe431422ca5eb2.
- ordinary: dc773deaa63961aefd277b1f90c3e3f2697be366ea591e004fe308cb88dd0780.
- near-small: f39a40b0d7968f44ee53f8b02f4bad229f0d1eaa367648837084d27c5473b03c.
- detail257b1: ee02e289778ad1261b40cf5999c8f674022b66de33a623a5325952a00e94e066.
- detail257b2: 46b74c57683eba647c7d0442b53f7a5aead9506039ad0735cc8af3e31a0b25e9.
- detail257b3: 1f9147f2d467a3b4c206eefe16c08c49970ffcff56398c943136121f6953d462.
- detail257b4: 4bb811d19e18062d208226657212e96ddb77ae62c9f43967fd6ab2fc5de3fa98.
- detail257b5: 6bae77696006ea018b267883046094ac69cd87157c27633cd0c2e4245c347588.
- detail257b6: 3fadd219ec318b52b4dc2db39476466315fd32fe707f9d539c6df30e64f5cf52.
- detail257b7: 3293c2731d53be00f662ee646e6c9d589c727ff96e2d280cd368cd0b12c5a15b.
- detail257b8: 8c67ed45345a017318d8549fd992f8eca9760b98266bb4e8da2b83ecf48fc48b.
The “envelope” manifest is saved in exact-byte fragments .part1 then .part2; concat with no separator. The compact positive-pins manifest also carries the row and column digests and exact ranges/counters of all eight q257 arithmetic blocks.
