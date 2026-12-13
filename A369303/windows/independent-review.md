# Independent review of the A369303 clean-start bounds

13 December 2026 · Internal review of [the manuscript](proof.pdf), both theorems and the residue counterexample

**Pass.** I found no blocking error. For each sufficiently large decimal scale the proposed markers give eight trials, each costing fewer than $10^{30}$ outputs at the substitute scale $10^{33}$. For the seven stated boundaries any genuine clean start in the preceding block requires more than $10^{24}$ individual choices to cross. Neither result evaluates the leading-8 bit. The lower bound concerns stepwise evaluation from a clean record and does not cover an algorithm that can skip whole segments.

I reproduced all three published text transcripts and rebuilt the ten-page PDF from source, obtaining identical extracted text. I also recomputed the main inequalities by different algorithms. The earlier density, stabilization and recurrence results remain dependencies. I checked their uses at the boundaries.

## Rank inequalities and independent arithmetic

The largest answer to each request certifies every smaller eligible candidate above the start by minimality. On any restricted interval of values the old and new thresholds therefore give at most 20 contributing pieces. A shift by two loses at most two selector positions. At a maximizer of $M_v-\beta v$, every answer above the next clipped threshold lies in the last $\lceil D_{i+1}/\beta\rceil$ steps, shortened at the initial time if necessary. The digit bound applies to the complementary answers in those same steps because they are cut off by a single value threshold. If $J$ of the high answers end outside the top group, the upper count loses exactly those $J$ positions. Moving terms gives the charge $J/\rho$ in (2). The aligned-block error has room for the ceiling.

I used ten states recording the actual last digit. On appending digit $x$, sum all incoming counts except from forbidden predecessors when $x=d$. Subtracting the appropriate two vectors for nested forbidden sets reproduced the maximum fractions $125102/526781$ and $21672735744559960/145580595285369619$. I counted the outside digits for the weight directly from the ten coordinates. Extending words on the left preserves previous matches and the final digit, so each aligned-block improvement in (3) is nonnegative.

For an independent check of (4), I minimized forward over nondecreasing weights, allowing every suffix length from 0 to 33 at each rank. For $s<i$, a state of weight $c_s$ adds $e_s+c_s(D_s-D_{s+1})$ to the smallest previous cost with weight at most $c_s$. At the last rank add $e_i+c_iD_i$ and the selector error, then divide by $c_i-1/\beta$ when positive and round down. This is the telescoped numerator of (4). It permits different choices than the published backward search. The worst distances over ranks and allowed placements of $dd$ were as follows.

| Missing types | Slope | Independent upper bound |
|---:|---:|---:|
| 9 | 1 | 1,606,089,572,773,012,779,490,447,688 |
| 8 | .97 | 5,474,748,831,732,128,738,081,826 |
| 7 | .94 | 1,755,609,193,312,153,608,848,147 |
| 6 | .94 | 6,638,539,613,426,740,595 |
| 5 | .99 | 80,109,480,949,435,641 |
| 4 | .99 | 17,002,557,724,630,106 |
| 3 | .99 | 3,235,623,552,475,503 |
| 2 | .99 | 496,788,025,290,047 |
| 1 | .93 | 316,228,365,350,226 |
| 9 | 1.20 | 46,065,711,948,275,288,303,325 |

At slope 1 all distances preceding the last are below $1.3\cdot10^{24}$. The 25-digit avoidance count is 1,065,908,363,120,263,688,743,882. With the manuscript's rounded caps the resulting bound is 183,977,154,825,482,717,576,508,884 holes, below $2\cdot10^{26}$.

## Markers, crossings and carry

I reconstructed the actual decimal endpoints at scale $10^{33}$. Each of the 64 inclusions has the required missing types, including the join with the preceding nine. The least slack in (5), including the full stated error, is 79,595,999,999,891. In converting distance to elapsed steps the initial hole count must first be the actual count. After substituting the time identity the bound increases with that count, so replacing it by the cap is valid. The extra 99 positions account for the gap from the previous maximum. Once the level-zero prefix is reached, only the single missing type from level one can advance the record while holes remain. It differs from $d$, so the bound $\ell/9+402$ applies. It forces consecutive final records as claimed.

Before each crossing, inaccessible old holes may be ignored. At the crossing they must be restored. The inherited inequality with omissions allows $8(H+100)$ of them, and the zero-selector count exceeds twice that quantity plus one. The first choice of $B$ requires the singleton $q$, which exhausts every earlier hole containing $q$. I get a largest conservative trial bound $B-Z+N$ of 938,848,786,858,281,800,000,000,000,001, strictly below $10^{30}$. On the right of each boundary the 31-digit suffix leaves at least two zeros at the substitute scale. On the left the 30-digit suffix leaves at least three nines. Inserting further equal digits preserves all allowed requests and both selector digits. The order comparison includes every smaller unused contender.

## Lower bound and storage

For the bare-value obstruction I evaluated the score sum minus the minimum prefix score, using ascending decimal branches. Splitting the first two suffix digits at 85 reproduced all 14 maxima. The smallest difference was 22,861,357,507,017,207,517,610 at $d=7$. A bare value in the interval needs a singleton. After the first such choice every smaller eligible value has already appeared. Until the purported clean record all subsequent choices therefore lie inside the interval. Including the endpoint gives the subtraction $S(u-1)$, and the two-step lag fits within the bound 30. The slope-$6/5$ estimate gives advancement at most $1.2\cdot10^{24}+5\cdot10^{22}$ through $10^{24}$ choices. Even a further jump of 100 cannot cover the excluded distance.

The 90 cutoffs encode occupancy on the live intervals. Interval endpoints, the last outputs and counters are separate. Deleting a right interval preserves occupancy on the others, and every newly added interval begins above the previous cutoffs. I tested 1,000 extra bounded digit searches against explicit enumeration. Literal runs with artificial widths 87, 251 and 375 at scales $10^{33}$ and $10^{72}$ agreed after translating offsets, including all retained holes. They used 2,085, 5,354 and 7,054 choices per scale. The cutoff implementation also matched literal searches at $10^{33}$ for these widths.

The page-10 example gives opposite outcomes in 47 and 45 steps. Its suffix swap preserves both matching sets and the stated histogram, while changing the selector two steps after the first choice of $u$. The traces use offsets at most 1881. The example extends by repeated digits, but its seeds depend on the scale. It does not determine which outcome occurs for any fixed seed list at late crossings.

I did not execute the full eight trials. These are internal proof and implementation checks. Formal verification and external review remain pending.
