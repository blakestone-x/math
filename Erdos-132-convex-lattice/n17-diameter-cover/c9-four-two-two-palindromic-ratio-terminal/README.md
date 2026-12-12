# N17 exclusion of all six palindromic C9 (4,2,2,1) words

**Proposition.** An order-17 Erdős–Pach #132 counterexample cannot contain a diameter nine-cycle with four distinct deficits of multiplicities $(4,2,2,1)$ whose internal word, cut at its singleton, is palindromic. This is the complementary scope of the [nonpalindromic N17 proof](../c9-four-two-two-nonpalindromic-ratio-terminal/README.md). Together they exclude the complete multiplicity type in N17. This is not an exclusion of nine-point cores without the ambient distance-ratio condition.

The proof takes only the N17 conclusions that the full ambient distance palette has exactly eight distinct lengths and that consecutive lengths have ratio at most two, from the [N17 distance-ratio argument](../n17-strict-distance-ratios.md). Normalize the diameter to one. The computational engine is the same exact angle-box verifier as the nonpalindromic proof; the only changes are which internal words are generated and the terminal counts.

## Ranked words and complete ambient palettes

After cutting at the singleton $D$, the eight internal turn letters have multiset $A^4B^2C^2$. In the palindromic case the six named words up to reversal and exchange of $B,C$ are
$$
\mathrm{AABCCBAA},\quad \mathrm{ABACCABA},\quad \mathrm{ABCAACBA},\quad
\mathrm{BAACCAAB},\quad \mathrm{BACAACAB},\quad \mathrm{BCAAAACB}.
$$
Append $D$, assign all 24 possible orders to the four distinct angle labels, and take the least dihedral rotation of each ranked nine-word. This produces exactly 144 ranked words; the name exchange has lost no physical ranking, since all bijections are examined.

Write $S(a)=2-2\cos a$ for the squared chord corresponding to a virtual angle $a$. The four distinct actual turn deficits $0<a_0<\cdots<a_3<\pi/3$ give the convex side lengths. The two higher maximal levels are $U$, at the convex offset-two maximum, and $V$, at the convex offset-three maximum. The inequalities $a_3<U<V<\pi/3$ follow from the chord gates below. There is exactly one additional ambient nonunit level $X$. Include all seven possible gaps relative to $(a_0,a_1,a_2,a_3,U,V)$; no case requires $X$ to be realized by a core chord. This is necessary in particular for the gap above $V$, where $X$ is necessarily reached outside the nine-cycle. Thus there are 1,008 complete ordered palette charts.

The ambient ratio ≤2 implies that each squared length is at least a quarter of the next one, including the final ratio to unit diameter. At zero-based index $j\in\{0,\ldots,6\}$ a length is at least $2^{j-7}$, and the virtual angle is at least the length, since $2\sin(a/2)\le a$. Dividing by $\pi<22/7$ yields the initial normalized rational angle lower bounds used by the checker. Without the ambient ratio a much smaller angle could persist, so this conclusion is N17-specific.

## Chord gates and reflection-independent propagation

The squared three- and four-step chords in diameter-star order are respectively
$$
\begin{aligned}
F(a,b)&=3-2\cos a-2\cos b+2\cos(a+b),\\
G(a,b,c)&=4-2(\cos a+\cos b+\cos c)
 +2(\cos(a+b)+\cos(b+c)-\cos(a+b+c)).
\end{aligned}
$$
They are convex offset-three and offset-two lengths. The function $F$ strictly decreases in both arguments on the open deficit cube, and $F<1$. The function $G$ strictly increases in its outer arguments and strictly decreases in its middle argument. For the middle derivative this is the strict mixed finite difference of $\sin$ on $(0,\pi)$; for an outer derivative use
$$
G_a/2=\sin a-\sin(a+b)+\sin(a+b+c).
$$
As a function of $c\in[0,\pi/3]$ the last sine is concave, so the endpoint bounds suffice. At $c=0$ the expression is $\sin a>0$; at $c=\pi/3$ it is $\sin a+\cos(a+b+\pi/6)>0$ because $b<\pi/3$. The other outer derivative is symmetric. Since $G(a,b,0)=S(a)$, we have $G>S(a),S(c)$.

For each triple starting at index $i$, one of $F_{i+4},F_{i+6}$ exceeds its $G_i$, with indices cyclic in star order. In convex coordinates based at star index $i$ and with the star step being four, the corresponding quadrilateral has order $6,7,0,1$. The crossing chords with endpoints $(6,0)$ and $(7,1)$ are the two $F$ wings. Their sum is strictly greater than the sum of opposite sides $(7,0)$ and $(6,1)$, which are $G_i$ in length and a unit diameter, respectively. This follows by strict triangle inequalities at the interior intersection. Since $G_i<1$ (it is a non-diameter chord, or use the displayed strict inequality and the two wings $<1$), at least one wing exceeds $G_i$. Thus the maximum $G$ exceeds the maximum $S$, and the maximum $F$ exceeds the maximum $G$, giving precisely the two forced higher levels $U,V$.

Within a chart the verifier maintains possible palette indices for every unordered adjacent pair and every adjacent triple up to reversing the outer slots. It propagates exact weighted angle sum, possible label ranges via monotone chord bounds, coordinatewise strict order, required occurrence of $U,V$, consecutive palette ratios and the wing inequalities. It checks the unit-vector closure from every rotation using interval prefix sums and their complementary sums. All these gates are necessary, and none relies on nonpalindromicity. Repeated angle slots are bounded independently at monotone corners, which is conservative.

The angle grid is $15\cdot2^{24}$ ticks per $\pi$. Trigonometry uses outward integer intervals at scale $2^{52}$, with a Machin bracket for $\pi$ and Taylor remainder less than one output tick. Floating inverse suggestions are only used after an exact outward exclusion test. A box split preserves both closed children. Any undischarged chart at budget 90 or depth 16 would fail the assertion; none does.

## Exact replay

Run the standalone standard-library Python checker with no arguments. It rejects all 1,008 charts in 2,410 boxes. The seven insertion-gap counts are $[196,200,256,374,716,468,200]$; maximum is 31 boxes per chart and depth 10. The companion receipt includes both enumeration digests. The earlier finite-phase proofs apply to the cores without the N17 ratios, but the present full exclusion does not claim that stronger scope.
