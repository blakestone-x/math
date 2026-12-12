# Six upper replies in the Catch-Up game

## Result

Write `I_N={1,...,N}`. Suppose the first player opens with 1 and the second takes the single counter `b=N-t >= 2`. The resulting position `Q_N(N-t)` has remaining set `I_N minus {1,N-t}`, deficit `N-t-1`, and the first player to act.

**Theorem.** For every integer `0 <= t <= 5`, the first player can avoid losing from this position except for precisely the following pairs `(N,t)`, at which the position loses:
```
(2,0), (5,2), (6,1), (6,4), (10,5).
```
In particular, for every N of even triangular total, all six replies that exist are safe. The sixth-largest reply is safe unconditionally for N at least 11, and the third-largest is safe unconditionally for N at least 6. Neither statement assumes a draw for any smaller game.

This is a partial result on the [Catch-Up game conjecture](https://lefttosolve.com/p/CatchUp.value_of_even_mul_succ_self_div_two), not a proof that optimal play from the initial interval is a draw. Avoiding loss does not assert a draw at the resulting position. Interior replies and the full first-pair argument are not resolved.

## Rules and antecedents

Use the [Formal Conjectures rules](https://github.com/google-deepmind/formal-conjectures/blob/main/FormalConjectures/Paper/CatchUpConjecture.lean) for the game introduced by Isaksen, Ismail, Brams and Nealen. Each pick removes a counter and adds its positive value to the acting player's score. The first player takes one on the opening turn. Subsequently a player takes at least one and continues while strictly behind, switching players upon equality or an overtake. An impossible catch loses; equivalently one may allow picks until exhaustion in that case. The empty position draws at deficit zero and loses at positive deficit.

Cowgill's [lower-ray guide](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/results/lower-ray-endpoints.md) records unconditional results for offsets 0, 1, 3 and 4, including the fifth-largest reply at N at least 23. Its third-largest transfer assumes a specified smaller opening draws. The [exact-block interface](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumResiduals.lean) and [underlying exchange](https://github.com/bocowgill-collaborations/catch-up-research/blob/main/CatchUp/ExactSumLossObstruction.lean) are prior work, not claimed here. The key additions relative to that guide are the sixth endpoint, an unconditional third endpoint, and an exact finite exception list for the combined band. No priority or Lean-formalization claim is made.

## Exact-block exchange

Let `(S,d)` describe the current player's deficit `d>0` and set of available positive counters S. If a nonempty block A in S totals d, set `R=S minus A`. The following suffices for nonloss:
```
For every w in R with w > max A, (R minus {w}, w) is nonlosing.
```
Indeed, if the starting position loses, taking the block exactly hands the other player a winning tied position on R. Therefore that player has a winning single opening w: the position after it loses for the mover. Write `x=max A`. If w were smaller than x, the original player could instead take all of A except x, then w, then x. Every pick before x leaves a strictly positive deficit and x catches with overshoot w. This hands the opponent exactly the alleged losing position, a contradiction. Equality of x and w is impossible by disjointness. This proves the criterion, including the vacuous leaf case.

## A finite proof valid for infinitely many supports

The following parameters separate small and large counters. In the last column, the size counts every node of a certificate tree, including its root.
```
offset t   H    K    N >= H+K+1   nodes
       0   1    1          3         1
       1   3    3          7         2
       2   7    5         13         6
       3   9    6         16        16
       4  11   10         22        36
       5  13   12         26       127
```
In fact each row works on any support containing the required large counters `N-i` for all `0<=i<=H` except t, and the small counters `2,...,K`, with **arbitrary** additional positive counters strictly below `N-H`. The starting deficit is `N-(t+1)`. No middle-interval density is required. The small and large ranges do not overlap.

At a node let the deficit be `N-a`, the remaining large offsets B, and the remaining designated small counters L. The root is
```
a=t+1, B={0,...,H} minus {t}, L={2,...,K}.
```
The node supplies b in B and a set C in L for which `b=a+sum(C)`. Take the block consisting of `N-b` and C. Its sum is `N-a`, its maximum is `N-b`, and the only possible larger witnesses are exactly `N-c` for remaining `c<b`. Each child is therefore
```
(c, B minus {b,c}, L minus C).
```
All children are required. A node without children is already certified by the exchange. Induction on the displayed trees proves the claims for every N in each row. In particular, extra counters below the large range never create an untested witness.

For example, for the third-largest reply the root uses offset 3 alone. Its witness of offset 0 leads to blocks (large offset; small counters) `(4;4), (6;5), (7;2)` with successive witness offsets 1,5, then none. The other initial witness, of offset 1, leads to `(4;3), (5;5)` with witness offset 0, then none.

[certificates.json](certificates.json) stores rows `[t,H,K,nodes]`, each node a triple `[a,b,C]` in preorder, children in increasing c. [check.py](check.py) verifies every block and generates all child obligations itself, checking that there are neither missing nor extra nodes. These are symbolic integer checks, not extrapolation from sampled games. For the additional concrete case `N=25,t=5`, it searches the same exchange rule directly on the actual remaining counters, enumerating exact blocks in decreasing-counter order and accepting a block only if every larger residual witness is recursively certified. The search terminates since children have smaller support.

## Finite bridge and exact exceptions

Only the smaller N below these cutoffs remain, with the sixth-reply concrete case above removed. [finite.cpp](finite.cpp) checks these by exact minimax. For a state with deficit g, let `G(S,g,s)` mean the mover guarantees a win if the Boolean s is true, and at least a draw otherwise. At empty S it is true precisely when g is zero and s is false. For each legal x, use the following disjunct, with `T=S minus {x}`:
```
x < g:    G(T,g-x,s)
x >= g:   not G(T,x-g,not s).
```
The disjunction gives G because the second case changes viewpoint, including when equality ends the turn. If the total is insufficient the recurrence exhausts S with positive deficit, again giving loss. Induction on set size proves this evaluator. Bits represent counter values starting at 2; the two thresholds are separately memoized. Every deficit is at most N and all sizes fit the stated ranges. The first player's nonloss is the non-strict query. The finite output lists precisely the five failures displayed above, all with odd triangular total.

Replay with Python 3.9+ and a C++17 compiler from this directory, with assertions enabled:
```
python3 check.py
g++ -std=c++17 -O3 finite.cpp -o finite
./finite
```
Compare [symbolic.txt](symbolic.txt) and [finite.txt](finite.txt). The two code paths cover the symbolic trees plus concrete bridge, and the remaining finite positions, respectively.
