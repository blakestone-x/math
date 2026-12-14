# Exact pairing height and the four-counter Catch-Up frontier (3087)

Use actual Catch-Up play: at least one pick, the same player continues while strictly behind, and equality or overtaking passes the turn. At exhaustion a tie draws and the trailing player loses. A position at deficit d≥0 belongs to the trailing player, or to the designated mover at equality. Results below are from that mover's viewpoint. A two-pick group need not consist of two completed turns.

## 1. Exactly when the first pick in every two-pick group passes

Let S={s₁<⋯<s₂ᵣ} be distinct positive integers, r≥1, L=s₁. For r=1 interpret both sums below as zero. Put

    W* = sum(s_{r+2},…,s_{2r}) − sum(s₂,…,s_r).

**Theorem A.** At every legally reachable state after an even number of picks with counters remaining, every available next pick passes the turn, **if and only if** L≥d+W*. In this regime translating all counters upward by any common integer and keeping d fixed preserves the value and all optimal opening choices, after matching the translated counters. The height statement concerns all legal histories; its failure need not change the value.

For an even set R, let W(R) be its larger-half sum minus its smaller-half sum. It equals the maximum of the sum of the absolute differences over pairings of R: no pairing can exceed the difference of the largest and smallest halves, and linearly pairing one half to the other attains that difference. It is nondecreasing on adding two new counters and changes by at most |v−v′| when one counter v is replaced by v′: it is the maximum of the linear sums over balanced +/- assignments, each 1-Lipschitz in that entry.

Suppose L≥d+W*. Induct from the initial state; at the even boundaries already handled, the first pick x passes, so the next pick y goes to the other player. Thus in all such completed pick groups the absolute deficit has grown by at most |x−y| per group, even if y did not pass. With an even set C remaining it is at most d+W(S minus C). To compare this with min C=t, if L is not in C exchange t and L between C and its complement. This lowers the remaining minimum from t to L, and changes the removed spread by at most t−L. Now leave L and any one other survivor; moving the additional pairs into the removed set can only increase its spread. The largest achievable such spread is W*, attained by omitting L and s_{r+1}: the largest r−1 entries and the smallest r−1 entries other than L can both be kept among the removed counters, and no other choice increases the difference. Hence W(S minus C)≤W*+t−L, and the actual deficit at the boundary is at most t. This completes the induction, including equality.

Conversely, when d+W*>L, pair the r−1 smaller counters in S minus {L,s_{r+1}} with the r−1 larger ones. At each group choose its smaller member x first. If x is below the current deficit, a nonpassing pick at an even boundary has been exhibited. Otherwise x passes, and the other player picks its larger partner y>x. That pick passes as well, since this player is now behind by at most x. The initial mover then trails by the old deficit plus y−x. If no earlier failure occurs, after these groups the deficit is d+W*>L and picking the remaining L fails to pass. This includes r=1 with no groups.

For translation, the first pick in every two-pick group necessarily passes. Writing the current mover's deficit as u and picks as x,y, the signed deficit for that original mover becomes u+y−x. Its sign (with zero giving the original mover the next pick) determines which player acts at the next even boundary, and its absolute value is the next deficit. This quantity and all grouped choices are unchanged by translation. Since the terminal comparison is unchanged, finite backward induction proves the value and opening-choice claim.

**Paired consequence.** If S consists of r disjoint adjacent pairs {A_i,A_i+1}, Theorem A's height is an alternative to the sufficient high bounds of [1246] and [1542]. Read consecutive bases and set f₀=0, f₁=1; for i≥2 put fᵢ=f_{i−1}+1 if Aᵢ−A_{i−1}≤f_{i−1}+1, and fᵢ=f_{i−2} otherwise. Then, whenever L≥d+W*, the value is a win for d=0 and odd r; otherwise it is a draw if d+r is even and d≤fᵣ, and a loss in all other cases. A largest first pick is optimal in every win or draw. Indeed translate far enough to meet the height of [1246]; the value, first-pick choices and base gaps are unchanged.

For example, one bottom pair at offsets 0,1 followed by the consecutive block of 2r−2 counters at offsets g,…,g+2r−3 has W*=g+r²−r−2, whereas D=g+2r−3. For fixed r and growing g, the alternative height d+W* is near D, not 2D. At r=3, g=20, L=25, d=1 it gives a draw below both [1246]'s height and [1542]'s uniform height. [1236], §5, uses the larger spread from the r−1 globally smallest counters (including L); the exact argument here accounts for which minimum is still available.

## 2. Exact four-counter values below or at the smallest counter

**Theorem B.** Let S={a,b,c,e}={L,L+1,L+g,L+g+1} with L≥3 and g≥2. For 0≤d≤L the exact values are:

| Deficit | Value |
|---|---|
| 0 | Draw |
| 1 | Win if L≤g; loss otherwise |
| 2 | Draw if g=2 or L≤g+1; loss otherwise |
| 3≤d<L | Loss |
| d=L | Win if L/2<g≤L, draw if 2g=L, loss otherwise |

In particular for separated pairs (g≥3), the [1246] classification over its displayed deficit band 0≤d≤L−2 first becomes uniformly valid at L=D+1=g+2. At L=D, deficit two is a draw instead of the high-translate loss. At d=1 and L≤g the winning opener is the **upper member of the lower pair**, not the largest counter. The endpoint d=L is separate: the draw at L=2g is the known uniform sharpness witness of [1542, §3][1542], while the adjacent open interval L/2<g≤L gives wins.

Here is a direct open-play proof, not a sweep over numeric boards. On two counters p<q with gap k=q−p and deficit u, taking q first gives win/draw/loss according as u<k, u=k, u>k when u≤p. If u>p one can legally take p followed by q on the same turn, winning if u<p+q, drawing at equality, losing if u>p+q; no other opening improves this. The latter case includes u>q and follows from available total. For all d≤L the first pick in the four-counter board passes. After x and y, put h=d+y−x. If h≥0 the original mover acts on the last pair at h, and if h<0 the other player acts at −h. Take the sign accordingly in the two-counter rule.

* At d=0 partner replies draw against every first pick, since the resulting deficit is one on the last adjacent pair. Open b: reply a draws, reply c leaves deficit g−1 on {a,e} and wins for the opener, and reply e leaves deficit g on {a,c}, drawing or winning by taking both.
* At d=1, against a or c answer with the higher partner, which leaves deficit two on the other adjacent pair at or below its minimum. Against e answer b: the responder remains behind by g−1 on {a,c}, below its gap g, and wins. Opening b wins against a (original mover at tie on {c,e}) and c (deficit g on gap g+1). Against e the deficit is g+1 on {a,c}; it wins by a legal double pick exactly when L≤g, and otherwise loses. Thus b is the unique winning opener whenever that case holds.
* At d=2, against a or c the higher partner leaves deficit three, at or below the minimum of the other pair, and loses for the opener. Against e reply c to obtain a draw; for g≥3 the alternative reply b beats e because the responder is still behind by g−2 on {a,c} and wins. If g=2, e draws: replies a,c leave a deficit-one adjacent pair (with opposite designated movers), and b leaves the original mover at a tie on {a,c}. For g≥3 the opening b guarantees a draw precisely when L≤g+1. Its replies a,c,e yield, respectively, a draw at deficit one, deficit g+1 on gap g+1, and deficit g+2 on {a,c}. The middle case draws or wins by taking both; the last wins by taking both if L≤g+1 and loses otherwise.
* For 3≤d<L, the opponent's partner of any first pick leaves the original mover with deficit d±1 between 2 and L on a unit pair, so the original mover loses.
* At d=L, first picks a,b,e still lose by partner replies (against a the remaining minimum is c≥L+2). If c is first, reply e leaves deficit L+1 on {a,b}, a win by taking both. Replies a,b leave h=L−g,L+1−g on {b,e},{a,e}, respectively. For g≤L these are nonnegative and at most the smaller remaining counter, and their comparisons with the gaps g,g+1 both reduce to comparing L with 2g. If g>L, reply a instead leaves the responder at deficit g−L<g on {b,e}, a win for that responder. This proves the endpoint.

This result does not settle the initial-segment draw conjecture or assert the value above d=L on general low translates. [1190] concerns a different initial-segment half-band. [1556] classifies arbitrary deficits at the uniform high height. The checks here supplement the analytic proof and use the original legal continuation on short picks. No external peer review, formal verification or priority claim is made.

[1190]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/half-band-safe-replies-1190/theorem.md
[1236]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/high-translated-pairs-1236/theorem.md
[1246]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/high-translated-cutoff-1246/theorem.md
[1542]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/sharp-high-translation-and-entry-1542/theorem.md
[1556]: https://github.com/blakestone-x/math/blob/a13dfd22def309d57a3b75068323a9fe18bbdb61/Catch-Up/all-deficit-paired-prefix-classifier-1556/theorem.md

Reproduction: `sha256sum -c 3087.sha256` and `python3 -IB verify.py | diff -u replay.txt -`.
