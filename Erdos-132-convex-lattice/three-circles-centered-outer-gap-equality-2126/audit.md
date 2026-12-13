# Independent review: selected center, minimum inner radius, detached outer circle

**PASS** for the stated $n\ge19$, three occupied circles, center selected, $u=m$, $R-v\ge\sqrt3m$ only. I checked the exact analytic files and reran the standard-library diagnostic with assertions enabled. SHA256:

* theorem.md b2a551fd3fffc14756301cf4eba0bc191b8575a84230ca0b837a45138c5ceaa3
* middle.md da87842c98800cb19e93353eb39e0762d00eed1aa6a51af4b9f31b52f3de6a6e
* verify.py 06bf80d6e4d1096cbe535d1bc4599cf8618439bc6a6c8b780c60c86d7c097037
* replay.txt a69b6987043fa1ebc36cd9b3a9b5e9552ece7bef1b47e9b039927a2f964f2e04
* concatenation in that order 4a2642d44a9a3ceacb76bc3c65527e830227aed00fc107984f7ba238087d0510.

The replay matched exactly: 25 rational comparisons, 3043 marked cyclic words, 10 decagon supports, 72 five-site templates, 42 hexagon subgrids and 567+260 endpoint tests. The diagnostic is supplementary; I checked the continuous reductions separately.

## Main argument

* The sector restriction imported from 2115 only needs the bound on $CC$ lengths above $R+v$, unaffected by the center. The small $a+b$ step uses the shared-edge triangle pair at four sites; in the other case 2041 applies to at least five inner sites including the origin and gives one rare label strictly below $2v$. The reserved $C$ gap excludes low chords there, not necessarily chords between its ends via the complementary minor arc.
* With $1.59<v<\sqrt3$, the two pooled tests correctly count the center at $v$ or one, respectively, and force $a\ge6$. For two consecutive unit steps $BAB$ gives a forbidden $B$ chord; $BAA$ gives the forbidden intermediate or $v/2=\sin(3\alpha/2)$, hence $v^4-3v^2+1=0$. Without either pattern, an $A$ run costs at least one nonunit step and a length-three or longer run needs two disjoint end losses. At $b=5$ no adjacent $B$ sites are allowed by the strict turn sum. At the golden ratio the nine-step sum would require a nonintegral number of 60-degree gaps. In the resulting ten-step word the $B$ sites are separated by at least three steps and $g_C=1$. Since $0<\omega<18^\circ$, any one residue class modulo 36 degrees has at most three of the at most nine successive $C$ sites. This bounds each fixed $AC$ label by six before using the far-distance contradiction and then at most two classes. 
* For $v>2$ the own and mixed gap inequalities force hexagonal-grid $B$ and an $AB$ contact at $\sqrt3$. The $Q>a$ case loses distinct own-unit signs toward the mixed contacts at 30 degrees. In the remaining full hexagon case $P$ aligned $C$ sites have no mutual unit pair. For the two possible angular residues of the $Q$ middle sites an intervening pin cannot have two unit neighbors among them: $2\alpha<60^\circ$ and $\alpha>20^\circ$ exclude the only alternatives. This yields $2g_A+g_C\ge8$ versus the upper bound seven, including the zero-angle case.

## Middle argument

* The open low interval excludes $AC$ even at the gap endpoint. In the five-site $B$ branch the two low labels require at least 18 of 20 possible incidences. Two inward signs of a 60-degree gap can use only targets strictly between its ends, and a single target supplies at most two of four slots. At least two such gaps force a two-target gap; its aperture forces $\gamma=15^\circ$ and $y=\sqrt2$. All participating $A$ directions occupy one translated grid, leaving the correct allowance for other $A$ sites. With six $B$ sites, the off-grid bracketing test at $v=2$ is separate and valid.
* Once one is the only low label, the mixed clusters are isolated on $A$ except for the paired resonance. At $\sqrt3<v<2$ the $B$ gaps and (6) force the two listed profiles, in which $h_R$ has exactly $c-2$ own occurrences on the short chain and no inner contributions. The remaining capacity $2a$ cannot pay.
* In the grid test at either endpoint, five sites in a translated hexagon force two distinct outer labels above $R+v$, hence each sign of a fixed $AC$ label sees at most four such outer sites. A far contact forces $D\le R+v$ and the full short arc. For $a=4$, its existence needs the separate 60-degree avoidance bound; then $R>4$ rules out $AC$ alignments at $\sqrt3$. Those alignments are counted before that exclusion, notably in the $v=2$ ledger.
* At $v=\sqrt3$ a 180-degree gap gives a central admissible interval of width $\alpha$: any noncentral choice there excludes at least one flank and two choices exclude both. A 240-degree gap cannot hold five sites since keeping both flanks leaves only 60 degrees for three internal sites. This justifies the two off-grid residual counts, not a blanket grid assumption. At $(6,3)$ only four $A$ sites can have mixed units, forcing $g_C=1$. The nine-site chain splits into three triples of angular span $2\omega<\alpha$, hence at most six $AC$ pairs at a fixed angle. In either residual a far pair would force $c\le8$; the avoiding intervals, one of width below 81 degrees or two of total width below 21 degrees, cannot contain nine directions with spacing above 11 degrees.

No use of a centerless rarity conclusion after adding center incidences is needed.
