# Four- and five-entry Franel anchors: two principal-log laws and a collapsed branch

Fix a prime \(p\ge7\) and an even exponent branch \(e\) modulo \(p-1\). For \(a=4\) or 5, let \(F_N(r)\) be the ordinary Franel sum interpolated on this branch (each unit \(b\) is sent to \(\omega(b)^e\langle b\rangle^r\)), and put
\[
 L_q=\frac{1-ap^q r}{p^q}F_{ap^q-1},\qquad
 A_q=\frac{L_q-L_{q-1}}{p^{3q}}\quad(q\ge1),\qquad r_0=1/a,\quad x=ar .
\]
All reductions of analytic functions below are coefficientwise in \(R=\mathbb Z_p\langle r\rangle\). The row functions \(L_q\), their normalized increments \(A_q\), and the limiting shape \(V\) are distinct.

Write \(S_a=\sum_j W_j\), \(M_a=\sum_j(j-(a-1)/2)^2W_j\), \(K_a=M_a-(a^2-1)S_a/24\), where the anchor weights are \(W_j=\omega((-1)^j\binom{a-1}{j})^e\langle(-1)^j\binom{a-1}{j}\rangle^r\). Our inputs are the [normalized-limit theorem](https://github.com/blakestone-x/math/blob/c55716570a7e043bd81d3849de4f5f22af315013/Franel-prime-power-rows/normalized-defect-limit.md), the [center factorization](https://github.com/blakestone-x/math/blob/f8ad9ec92b2f90ce850933c7cd9e481ba6568d14/Franel-prime-power-rows/franel-center-wieferich.md), the [truncated transfers](https://github.com/blakestone-x/math/blob/e3793d5ee15ec15a09f83181665f79e1b7c5d6c7/Franel-prime-power-rows/bernoulli-neighbor-roots.md), and the [separate bottom correction](https://github.com/blakestone-x/math/blob/9c50f01e53ceb90cb55554ff2760b1f26c3353aa/Franel-prime-power-rows/bottom-franel-correction.md). They give
\[
\begin{split}
 a^4\mathcal V&=x\left[\frac{3-x}2K_a+
       \frac{S_a}{48}(x-1)(6x^2+2x-a^2-3)\right],\\
 V&\equiv\mathcal V\pmod{p^3},\qquad
 A_q\equiv a^4\eta\mathcal V\pmod{p^2}\ (q\ge1),\qquad
 A_q\equiv a^4\eta\mathcal V\pmod{p^3}\ (q\ge2).
\end{split}\tag{1}
\]
Here \(\eta=\lim_i H_2(p^i)/p^i\), \(H_b(N)=\sum_{1\le j<N,\,p\nmid j} j^{-b}\). In particular \(\eta\equiv H_2(p)/p\pmod p\). The normalized-limit theorem also gives \(A_q\equiv a^4\eta V\pmod{p^h}\) for \(q\ge2h\). Define \(\eta_4=H_4(p)/p\bmod p\).

## 1. Exact anchor-center cancellation

Set \(T_b(r)=\omega(b)^e\langle b\rangle^r\). The two literal anchors give
\[
\begin{array}{c|c|c|c}
 a&W&S_a&K_a\\\hline
4&(1,T_3,T_3,1)&2+2T_3&(13-3T_3)/4\\
5&(1,T_4,T_6,T_4,1)&2+2T_4+T_6&6-T_6 .
\end{array}\tag{2}
\]
For example the centered squares are \((9,1,1,9)/4\) at 4 and \((4,1,0,1,4)\) at 5. Call a branch balanced if \(\overline{K_a}=0\). At 4 this means \(3^{e+1}=13\bmod p\), so it excludes \(p=13\) and gives \(\bar S_4=32/3\ne0\). At 5 it means \(6^{e-1}=1\bmod p\); some even branch is balanced exactly when \(\operatorname{ord}_p(6)\) is odd. All balanced branches at 4 are identical on the full rows by Lucas, since the only nontrivial macroblock unit up to sign is 3. At 5 the analytic branch is fixed by its two residues \(4^e,6^e\).

There are exact identities at \(r_0\) on the balanced branches:
\[
\begin{array}{ll}
 a=4:&K_4(1/4)=\dfrac{13}{4}
       \bigl(1-\exp_p[-\tfrac14\log_p\langle B\rangle]\bigr),
       \qquad B=13^4/3^5,\\[2mm]
 a=5:&K_5(1/5)=6\bigl(1-\exp_p[-\tfrac45\log_p\langle6\rangle]\bigr).
\end{array}\tag{3}
\]
Indeed at 4, \(\omega(3)^e=\omega(13/3)\), and \(\langle3\rangle^{1/4}/\langle13/3\rangle=\exp_p(-\log_p\langle B\rangle/4)\). At 5, \(\omega(6)^e=\omega(6)\). Thus with \(b=B\) or 6, the exact order of \(K_a(r_0)\) is \(w=v_p(b^{p-1}-1)\), which is finite since neither positive rational base is 1. If \(Q=(b^{p-1}-1)/p^w\bmod p\), the normalized digit \(k=K_a(r_0)/p^w\bmod p\) is \(-13Q/16\) at 4 and \(-24Q/5\) at 5. This uses the principal logarithm and exponential isometries and \(1/(p-1)\equiv-1\bmod p\). At unbalanced branches the anchor-center value is a unit. These orders are exact for **the anchor**, without needing \(\eta\ne0\). From (1), the exact order of **the shape** is obtained when \(w\le2\), but no exact higher order is asserted here.

## 2. Leading defect roots without simultaneous collapse

On balanced branches with \(\bar S_a\ne0\), (1) factors the leading shape, up to a unit, as
\[
\begin{array}{ll}
 a=4:&x(x-1)(3x^2+x-19),\\
 a=5:&x(x-1)(x-2)(3x+7).
\end{array}\tag{4}
\]
At 4 the quadratic discriminant is 229. Overlaps with the two displayed linear factors can only occur at 19 or 11; the discriminant vanishes only at 229. At 11 and 229 the required \(13/3\) is a nonsquare (Euler powers \(-1\)), so there is no balanced even branch. Thus for \(p\ne19\) the first line gives two simple residues, with two additional simple residues precisely when 229 is a quadratic residue. At 5 the only possible collisions for \(p\ge7\) are at 7 and 13; at both primes 6 has even order (Euler power \(-1\)), so balance excludes both. There are four simple residues at every such branch.

At a harmonic unit, each simple residue of (4) lifts uniquely for **every** \(A_q\) by (1). The zero residue lifts to 0 exactly: at \(r=0\) all \(p^q\) entries for a fixed macroblock have the same Teichmüller power by Lucas and even \(e\), so \(L_q(0)=S_a(0)\) independently of \(q\). If \(s=v_p(\eta)<\infty\), the same simple-residue conclusions hold for \(A_q/p^s\) at \(q\ge2(s+1)\). The two-root or four-root counts follow because there are no other residue zeros.

**The double residue at \(p=19,a=4\).** The balanced even branch is \(e=16\) and \(\eta\equiv10\). There are simple residues \(r=5,11\) and a double zero residue. Exactly, \(\mathcal V'(0)\equiv13p\pmod{p^2}\), \([r^2]\mathcal V\equiv10\pmod p\), obtained from (1) with the literal weights (2). Hence for every \(q\ge1\)
\[
 \overline{A_q(pz)/p^2}=4^4\bar\eta\,(13z+10z^2).
\]
Although agreement in (1) is only modulo \(p^2\) at the bottom, both constant terms at \(r=0\) are exactly zero. Their coefficientwise difference gains one more \(p\) on substitution \(r=pz\), which justifies the displayed extra precision even at \(q=1\). The two inner simple roots reduce to \(z=0,12\). Thus the double leading residue actually splits into two distinct simple \(\mathbb Z_{19}\)-zeros of every \(A_q\), one exactly 0 and one \(r\equiv12p\pmod{p^2}\). This is distinct from the two outer roots and from any root of the actual row.

## 3. The balanced collapsed five-entry branch

At 5, on a balanced branch the leading shape is identically zero if and only if \(4^e=-4\bmod p\). This follows from \(\bar S_5=2(4+4^e)\) and (1). The existence of an even branch meeting **both** criteria is equivalent to
\[
 \operatorname{ord}_p(6)\text{ odd},\qquad v_2(\operatorname{ord}_p(2))=2. \tag{5}
\]
In fact \(e-1\) has to be an odd multiple of \(\operatorname{ord}_p(6)\), and \(4^{e-1}=-1\) means \(e-1\) is an odd multiple of \(\operatorname{ord}_p(4)/2\). These odd multiples exist jointly exactly when both moduli are odd and \(\operatorname{ord}_p(4)\) is even. This is equivalent to (5). All eligible collapsed branches have identical analytic functions, because their two anchor Teichmüller powers agree.

The full anchor identities now are
\[
 S_5(r)=2-8\langle4\rangle^{r-1}+6\langle6\rangle^{r-1},\qquad
 K_5(r)=6(1-\langle6\rangle^{r-1}).
\]
Let \(\ell_b=\log_p\langle b\rangle/p\bmod p\), \(\gamma=6\ell_6-8\ell_4\), and \(\kappa=-6\ell_6\). Then \(\overline{S_5/p}=\gamma(r-1)\), \(\overline{K_5/p}=\kappa(r-1)\). The condition \(\gamma\ne0\) is exactly \(v_p((27/32)^{p-1}-1)=1\): the defining log combination is \(6\log\langle6\rangle-8\log\langle4\rangle=2\log\langle27/32\rangle\). This gives a fixed-base test for the first divided row stratum, independent of the representative exponent.

**Actual row roots.** If \(\gamma\ne0\), then every \(L_q/p\), including \(q=0\), has precisely the two simple roots in the residue classes \(1\) and \(1/5\), because its reduction is \((1-5r)\gamma(r-1)\). In fact \(r=1\) is the same **exact rational root at every level**: for an entry \(\binom{5p^q-1}{k}\), Lucas gives anchor factor \(\binom4j\) with \(j=\lfloor k/p^q\rfloor\), times sign \((-1)^{\sum k_i}\) from the tail digits. At \(r=1\), the Teichmüller correction to the integer entry is the \((e-1)\)-st power. Its anchor values are \((1,-1,1,-1,1)\) by the collapsed residue conditions, and the tail contribution is the same tail sign since \(e-1\) is odd. Their product is \((-1)^k\) (the radix is odd), so \(F_{5p^q-1}(1)=\sum_k(-1)^k\binom{5p^q-1}k=0\). This exact vanishing does not require \(\gamma\ne0\). When \(\gamma\ne0\), the valuation of the actual row is
\[
             v_p(L_q(r))=1+v_p(r-1)+v_p(r-\rho_q),
\]
where \(\rho_q\) is its row-center root. Factor each simple root in the restricted power-series ring, leaving a unit, which gives this valuation. In particular \(\rho_0=1/5\).

**Defects.** In the same collapsed branch,
\[
 5^4\overline{V/p}=
 x(r-1)\left[\frac{3-x}{2}\kappa+
      \frac{\gamma}{24}(x-1)(x-2)(3x+7)\right]. \tag{6}
\]
For \(\eta\) a unit, (6) computes the leading residue of \(A_q/p\), up to its harmonic factor, at every \(q\ge1\); simple residues are actual roots. In particular when \(w\ge2\) and \(\gamma\ne0\) the bracket has only the indicated three linear factors. Then these increments have exactly five simple zeros, with \(x\) in the classes \(0,1,2,5,-7/3\). The only extra possible overlap from including \(5\) is at 11, which is excluded by balance since 6 has even order there. The defect zeros at \(r=0,1\) are exact, by the level-independent values of the rows. This normalized-defect assertion does not imply there are five actual row roots.

**Bottom third digit on the collapsed branch.** For \(p\ge11\), the bottom correction reduces here to the explicit identity
\[
           A_1-5^4\eta\mathcal V\equiv
              p^2\eta_4\,30r(5-5r)\pmod{p^3}. \tag{7}
\]
Indeed the anchor residues \((1,-4,6,-4,1)\) form the fourth finite difference. They annihilate the entire degree-at-most-two omitted-packet correction and extract \(4!\) times the degree-four coefficient \(r(5-ar)/(4a^3)\) of the retained/endpoint correction. Multiplying by \(a^4\) gives (7). At \(r_0=1/5\) the extra coefficient is \(24\eta_4\). No numerical evaluation of a full fine row is needed for this bottom digit.

## 4. Actual row-center drift and named applications

In a balanced noncollapsed branch let \(\delta=0\) and \(\sigma=\bar S_a\). In a collapsed branch with \(\gamma\ne0\), let \(\delta=1\) and \(\sigma=\gamma(1/5-1)\). In both cases \(\overline{(L_q/p^\delta)'(\rho_q)}=-a\sigma\ne0\); the unique row-center root exists at every level and is \(r_0\) at level zero. Cubic transfer gives \(\rho_q\equiv r_0\bmod p^3\) in both cases: with \(\delta=1\) one also uses \(A_j\in pR\) for every \(j\ge1\). For \(w\le2\) and finite \(s=v_p(\eta)\), step and limiting orders and digits are
\[
\begin{split}
 v_p(\rho_{q+1}-\rho_q)=v_p(\rho_\infty-\rho_q)&=3q+3+s+w-\delta,\\
 \frac{\rho_{q+1}-\rho_q}{p^{3q+3+s+w-\delta}}
 &\equiv\frac{\rho_\infty-\rho_q}{p^{3q+3+s+w-\delta}}
 \equiv\frac{\overline{\eta/p^s}\,k}{a\sigma}\pmod p
 \quad(q+1\ge2(s+w+1)).
\end{split}\tag{8}
\]
Indeed evaluate the finer corrected row at the coarser root and divide the increment by \(p^\delta\). By (1), (3), and the precision of the center disc, the first nonzero defect digit is \(\overline{\eta/p^s}k\); the negative of the simple derivative denominator gives (8). The next-step orders strictly increase on this range, hence give the limiting digits. At a harmonic unit, (8) holds for \(w=1\) at all \(q\ge0\), and for \(w=2\) at \(q\ge1\), by the higher precision in (1). At \(w=2\) in the collapsed branch, (7) instead gives the bottom numerator \(\bar\eta k+24\eta_4\) at order \(5-\delta=4\), provided it is nonzero. If it vanishes, this calculation gives only a lower bound at the bottom. This law makes no claim when \(\eta=0\) or for shape digits beyond (1).

The following are separately verified named applications, not a prime search or classification of all Wieferich primes.

* At \((p,a,e)=(7,4,2),(19,4,16),(19,5,10)\) the harmonic unit tests and Fermat orders \(w=1\) give exact order \(3q+4\) at every \(q\ge0\), with digits respectively 2, 12, and 14.
* At \(p=149,a=5,e=38\) (equivalently \(e=112\)), the collapsed branch has \(\bar\eta=91, \gamma=138, \kappa=57, k=14, \sigma=128\). The cubic bracket of (6) has no residue roots and is nonzero at \(x=0,5\) (its values there are 17 and 120); the finite checker evaluates it at every residue. Thus \(A_q/p\) has exactly two simple roots, 0 and 1, for every \(q\ge1\). The actual row-center drift has order \(3q+3\), digit 117 for every \(q\ge0\), and the actual row has the distinct fixed root 1.
* At the named [base-6 Wieferich prime](https://www.cs.uleth.ca/~akbary/Akbary-Siavashi-I.pdf#page=6) \(p=3152573\), take \(a=5,e=788144\). It lies in the collapsed branch; exact certificates give \(w=2,Q_6=100680,\gamma=2685422,\sigma=1634750,k=2669309\), and \((\bar\eta,\eta_4)=(1668947,104179)\). Here base 6 satisfies the Wieferich condition but base 4 does not: \((4^{p-1}-1)/p\equiv1123821\). Thus every \(A_q/p\) has the five simple roots described after (6). The actual row has exactly two simple roots and its center-root step and limiting displacement have order **\(3q+4\) for every \(q\ge0\)**. The bottom digit is 1764345 by (7); the higher digit is 2766882 by (8). The higher orders are at least 7, so the bottom limit digit is unchanged. The independent arithmetic needed is modular powering, trial primality, and the explicit finite sums for \(\bar\eta\) and \(\eta_4\) modulo \(p^2\), not a fine-row enumeration.

Run `python3 -B verify_franel_four_five_anchor.py` for exact short anchors and principal log digits, small literal ordinary rows and bottom corrections, first-level double-residue splitting, and the bounded named-prime harmonic replay. The infinite statements are consequences of the coefficientwise transfer theorems and proof above, not extrapolations from these checks.
