# Independent review of the A369303 trial bound and recurrences

**13 December 2026 · Internal mathematical review · No blocking error found**

Both Python transcripts reproduced exactly from the eight-file package. A two-pass PDF build gave identical extracted text, including page breaks. I also checked the earlier cleared-record argument and the meaning of the sparse and dense cases against the preceding density manuscript. The proposed smaller decision algorithm has **not** been executed at full size. None of these checks determines the leading-8 bit.

## Ten thresholds and the bias bound

For fixed block digit $d$, any exceptional request except possibly the first follows a distinct output at most $R$. There are at most $A+1$ such requests. A threshold at an answer implies that all smaller matches have already appeared, so $V_t\subseteq U_t$ and only exceptional answers can be outside the union. On $(R,\max L_r(t)]$ the greatest of the twenty old and new thresholds is already the right endpoint. The cuts therefore give at most twenty pieces. On each, the old active set is contained in the new one. The piece requires avoiding the old set and hitting the new set. Discarding both ends of every piece costs at most $40\cdot10^{18}$.

I used an independent digit calculation with ten states indexed by actual final digits. For each forbidden set, extending a word to every digit other than $d$ is always legal. At $d$ I subtracted the total in forbidden predecessor states. Starting at each possible prefix end, I iterated 18 steps. I tested all nested masks $K\subseteq S\subseteq\{1,\dots,9\}$, both compulsory and optional new hits, all nine digits $d$, and all ten preceding digits. The **3,542,940 cases** gave maximum conditional share
$$
21672735744559960/145580595285369619 < 3/20.
$$
The singleton cases are covered because every value in the current block begins with $d$. An old singleton leaves the piece empty. A new singleton makes the hit compulsory. The other nine final digits have equal counts. Maximizing the share of a given subset yields the two stated $\rho_I$ values.

The union difference can include up to $A+1$ answers taken before the time interval but outside its old union. In addition to this allowance there are at most $A+1$ new answers outside the new union, $A$ old outputs and two positions lost to selector lag. This gives exactly the slack in (2) after using $\rho_I\le1$.

## Maximum surplus and constants

At a time maximizing $M_t-R-t$ all earlier maxima satisfy $M_v\le M_t-(t-v)$. Thus a value strictly above $M_t-D$ was taken in the last $\min(D,t)$ steps. If $M_t>L_1^*$ the maximum itself used one exceptional request. Every complete group of 100 intervening values supplies a distinct earlier exceptional answer, giving $D_1^*\le100(A+1)$. For the later ranks the complete groups can start anywhere because a run of $10^j$ consecutive integers traverses every padded suffix. Padding creates no spurious pair of nonzero digits. All matches in the threshold gap have been taken, and their eligible selectors are among the top $i$ or the exceptional requests. Combining the two estimates gives (3) with the stated $4A+5$ term. At the singleton rank all earlier values above $R$ through its threshold are exhausted. The total hole bound therefore includes the initial $A$.

I independently counted the suffix hits with the ten-state calculation, then used integer division with numerator $180(p10^j)(D_i^*+10^j)+180\cdot10^j(40\cdot10^{18}+4A+5)$ and denominator $180\cdot10^j(p-\rho_I)$ for the rank bounds. All chosen lengths and both rank tables agreed. The last distances, before restoring $A$, were $4151314906269948218946763387466$ and $4202547918220641068066769563310021950397$.

## Boundary transitions and time

During a marker traversal every value matches all ten types. The uniform hole bound applies also just after the first marker record if reaching it skips earlier values. At most $h$ fills can split the $W$ records. Since $W>11(h+1)$, a run of twelve records occurs. An ending zero among its first ten forces a singleton within the run. All remaining records through the marker end are consecutive and eligible holes are exhausted.

The transfer after crossing uses the larger hole bound. In the first $N$ steps the selector-zero count exceeds $2A+1$, which covers all positions whose present or previous output is old. The first successful singleton $q$ above the boundary has to take $B=qT$, since its decimal word matches no other request. Thus the stopping test in the program agrees with the manuscript. The marker on the right is needed only in the true large-scale induction. In the trials the paired earlier offsets, the lower window and the upper candidate interval preserve all requests, leading digits and last digits under replacement of the scale. The before-crossing count is at most $B-1-Z$, since frozen earlier holes lack the preceding digit. Adding $N$ keeps each of the eight trials below $10^{49}$ steps.

For a separate small check I used restarted literal searches until output $B$ itself. All 27 artificial cases of widths 10, 100 and 200 matched the published counts and times. Running these same short widths at scales $10^8$ and $10^{52}$ produced identical sets of boundary offsets at every transition. These short widths provide no certification of the eventual choice.

A clean record $z$ with $h_d$ earlier holes has index $z-h_d$, explaining the sign in $x=n+h_d$ and the common remaining $x-z$ steps. In a boundary comparison the starting index leaves at most $6G+h_d<7G$ steps. The candidates in the next $700G$ values suffice, with older holes paired at their own earlier boundaries. For the upper edge $10T$ one uses the next decade's transition at digit 1.

## Carry lengths and annihilators

The tests of $v\le2Q$ and $v>2Q$ include the extra initial value $Y-1$. Exactly one extreme pair is missing in each case. I directly checked **899,991** adjacent pairs of six-digit prefixes over all nine leading digits. The final digit and internal requested pairs on both sides agreed with reconstructing from $A$, the changed digit and the carry length truncated at two. When the common prefix already realizes every type, the local output is $x$, so the deviation is zero in either density case. This eliminates the empty subset in the inclusion-exclusion expansion.

I independently multiplied the seventeen quadratics and $X-1$. All 36 coefficients of the degree-35 polynomial agreed. The polynomial is square-free and does not vanish at 10. For $t\ge2$ each common-prefix length from 1 to $\ell-3$ occurs once. Differencing the partial sum removes the need for any further root at 1 and also kills the boundary constants. The counts themselves therefore have the stated degree-36 annihilator. The largest roots are $(9+\sqrt{117})/2$ and $(10+\sqrt{96})/2$. The disjoint triples with endpoint suffix 10 or 11 force the positive leading coefficient when the corresponding digit is dense. No minimality claim or determination of the bit follows. The two artificial clearances at 8 change seeds with the scale and do not contradict the fixed-seed assertions.
