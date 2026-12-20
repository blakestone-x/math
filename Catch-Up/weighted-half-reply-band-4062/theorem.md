# Weighted terminal covers extend the unshifted Catch-Up nonloss band

**Theorem.** On the ordinary board [1,N], if player one opens with 1 and player two replies r, player one can avoid a loss whenever 31r≥15N+1631 (and 2≤r≤N). Equivalently x=r−1, b=N−x satisfy x≥15b/16+100. Thus every fixed reply fraction above 15/31≈.483871 works for sufficiently large N, versus the previous sufficient 31/63≈.492063. This is genuine original multi-pick play, not a result on a translated board or the first-pair draw. No complete conjecture claim.

**Proven ingredients.** Use [batch 1194](https://github.com/blakestone-x/math/blob/75c42d1bac4696b94c8ddb752fcb96aa1ca80819/Catch-Up/below-half-reply-band-1194/theorem.md) §§1–3 and the explicit earlier-prefix counting in §§4–5, verifying the changed hypotheses below. Public prior-art gate: [maintained Catch-Up routes](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/research-routes.md) and [original problem](https://we-solve.github.io/problems/the-catch-up-optimal-draw-conjecture-for-consecutive-integers/) still list the original as open. Published protected-reserve [4030](https://github.com/blakestone-x/math/blob/369ce260ec3669eee25f69e4dd3ccd179b6c092b/Catch-Up/protected-reserve-upper-ray-4030/theorem.md) gives a different method with a worse threshold for opening 1 (also applies to a separate first-pair state, not claimed here). No assertion of priority.

We may restrict to x<b, since x≥b and x≥15b/16+100 imply x≥31b/32+441/32 (either b≥441 and x≥b suffices, or x≥15b/16+100 suffices), so 1194 applies. Consequently b>1600. In the 1194 losing-state ascent write t=x+s at the terminal state, q for the number of ascents, d_i for prefix upper bounds including the terminal gap, and k for the terminal mirrored gap. The combinatorial ascent and live-witness count give
\[
d_i\le\min(11i/5+8,b-i)\le H=11b/16+5/2<x,\quad k\le\min(H,b-s),\quad s\le b.
\]
The induction for this inequality in §2 of 1194 only requires H<x to remove its truncation and does not use the older x/b threshold elsewhere. For q≥1, q+1≤s, because r=x+1 is absent. Every missing label in [2,x−1] was used in an earlier ascent prefix or the terminal prefix, and every label in (H,x) survives. Any surviving block below x of sum t with at least one member >k defeats the two purported losses on the common residual at deficits t±k, ordering that larger member last; the arguments of §3 require only c≤H<x≤t, and so remain valid. Prefixes have costs at most d_i. The total cost of deleted labels below x is at most
\[
\frac{17b^2}{88}+\frac{113b}{44}+\frac{11}{10}, \tag{M}
\]
by the pre-substitution bound in §5: first l=floor(5b/22) prefixes cost at most (11l²+69l)/10, later ascents cost at most (q−l)(b−q) when q≥l, q≤b/2, terminal costs at most b. None of this uses the older threshold.

**Pairs when t≤2x−3.** For s<b/4 use the closest distinct pair about t/2, with smaller member floor((t−1)/2)≥(t−2)/2, both below x. If q=0 then d_0≤3. Otherwise all prefixes and k have bound 11(s−1)/5+8=11s/5+29/5, less than (t−2)/2 because x>17s/5+68/5. So the pair survives and defends.

Otherwise s≥b/4 and q≥1 (s=0 for q=0). Put K=min(H,b−s) and
\[
J=\min\{\lfloor(t-1)/2\rfloor,\lfloor t-K-1\rfloor\}.
\]
For s+1≤j≤J the pairs (j,t−j) are below x, disjoint, and have larger member >k. If J=floor(t−K−1), then J≥9s/5+95. Indeed for s≤5b/16 use J≥t−H−2≥s+b/4+95.5; for s≥5b/16 use J≥t−(b−s)−2≥2s−b/16+98. Hitting all pairs costs at least P=[J(J+1)−s(s+1)]/2>(11s²+69s)/10 by substitution. This exceeds the costs of the first s prefixes, hence all prefixes, contradiction.

If J=floor((t−1)/2) and not the other bound, let I=max(0,ceil(5(s−7)/11)). A prefix hitting a pair costs at least s+1, hence is indexed at least I. Any h eligible prefixes have total at most h(b−I−h) by §4 (equation (2)) of 1194, which depends only on the distinct witness/result labels and h≤s−I. If s≤7b/16 this quadratic is increasing up to h=s−I since 2s≤b. Its upper bound is (6s+35)(b−s)/11. Write u=15b/16 and t≥u+s+100. Then 8P≥t(t−2)−4s(s+1), which exceeds 8(6s+35)(b−s)/11: quadratic part (u+s)²−4s²−48s(b−s)/11 decreases on [b/4,7b/16] and at the upper endpoint is 9b²/176>0; remaining part 198u+194s+9800−280(b−s)/11>0. If s≥7b/16, then 2s>H because b>1600, so each prefix can hit at most one pair. Hitting all with h=J−s≥(x−s−2)/2 distinct prefixes yields h(2s+h+1)/2≤h(b−I−h), as the smaller members start at s+1. But
\[
2s+3h+1+2I\ge 3x/2+s/2-2+10(s-7)/11>2b
\]
at x≥15b/16+100 and s≥7b/16 (the b coefficient is 89/44>2), contradiction. The cap J≥s+1 follows from t≤2x−3, so x−s≥3 and J−s≥1; in the other case it follows from J≥9s/5+95.

**Triples when t≥2x−2.** Set L=max(2,t−2x+3), p the least surviving member of [L,x−1], with p=x if none. Here s≥x−2, k≤b−s<t/3, and L≤b/16 using b>1600, x≥15b/16+100 and t≤x+b. If p≤s/2 then p<x because x>b/2. We have 2 floor(H)+3≤x+s/2≤t−p≤2x−3 (using x≥15b/16+100 and p≥L). Thus two distinct members of [floor(H)+1,x−1] sum to t−p: every sum between the sum of the two smallest and the sum of the two largest distinct entries of an integer interval occurs. Those members survive and exceed p; together with p they give a triple with maximum ≥t/3>k.

Suppose p>s/2, put m=ceil(t/3)−1; L≤m since t≥2x−2 and L≤b/16. All labels in [L,p−1] are deleted. If p≥t/3 this already includes the entire [L,m]. Otherwise p≤m, and the pairs (v,t−p−v) indexed by integers p<v<(t−p)/2 are disjoint, have both labels >p and <x (because 2p>s), and with p would defend if any survived. Thus their distinct deleted hits cost at least the weight of [p+1,p+K_0], where K_0=ceil((t−p)/2)−p−1: each hit is at least its pair's lower member v. Since p+K_0≥ceil(t/3)−1=m, the deleted weight is at least the sum of [L,m] minus at most p≤b. This corrects the unweighted count by keeping the lower cutoff in the mass estimate. In both cases the lower bound is
\[
\frac{t^2}{18}-\frac{L^2}{2}-\frac t6-b.
\]
Indeed m(m+1)≥t²/9−t/3. Now t≥15b/8+198, L≤b/16, and t≤2b. The quadratic coefficient after substitution is 99/512>17/88 (difference 1/5632), and the linear coefficient is (15/8)(198/9)−4/3>113/44, while 198²/18>11/10. This contradicts (M) with strict margins. Thus a defending triple exists.

All cases exclude the terminal mirrored loss required by the ascent. The older 1194 coefficient and the older upper-ray bounds are sufficient, not proved sharp. An independent internal audit checked the preserved hypotheses of 1194, the exact rational coefficients, and the surviving-label argument. Run `node check.js` for 2,772,356 exact-safe-integer arithmetic checks across the five proof branches; the executable is not a game-outcome search or a formal verification. The proof itself does not require the finite replay. Leading coefficient 99/512−17/88 can be independently checked as 1/5632.