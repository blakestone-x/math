# Affine drift in the Gerbicz gcd dynamics

1 January 2027 · Proposed computer-assisted results for [OEIS A351871](https://oeis.org/A351871). Proofs and executable integer checks below. These results are outside Lean.

**Theorem.** For positive initial entries of which at least one is even,

1. No arithmetic return on a primitive ray $(A,B)$ is possible if $\max(A,B)\le65\,536$, for **any** return length and positive starting parameter and increment.
2. No such return is possible if the length is at most **16**, for **any** primitive direction.
3. Even the abstract cyclic system (1) below is impossible when all its primitive slopes are at most **1,024**, for **any** length. In particular this rules out a nonconstant additive drift along a repeating gcd word under this normalized bound.

All three restrictions are on the indicated parameters alone. The intercepts and actual orbit values have no input bound. A putative arithmetic return outside these tests would have to satisfy *both* $P\ge17$ and $\max(A,B)>65\,536$. The general drift exclusions and the long-term parity conjecture remain open.

The starting point in this repository was the [finiteness theorem for any fixed period](../fixed-period-finiteness-1135/theorem.md). Here the actual states can grow from lap to lap. We use the slope scale of an affine step, its integer determinant and the interaction of parity with both. We then use three different finite searches.

## Two types of drift

The sequence of [Augusto Santi](https://oeis.org/A351871) uses the map

$$
F(x,y)=(y,g+(x+y)/g),\qquad g=\gcd(x,y)
$$

on positive integers. An initial pair that is not both odd remains so. If the pair has mixed parity, the next term is even. There are two different obstructions in the [Gerbicz problem](https://lefttosolve.com/p/oeis-a351871).

* In an **arithmetic return on a ray**, $A,B$ are coprime positive integers and $t,d,P$ are positive. Starting at $(At,Bt)$ with at least one even entry, one has
$$
 F^P(A(t+kd),B(t+kd))=(A(t+(k+1)d),B(t+(k+1)d))\quad(k\ge0).
$$
The gcds at intermediate times may vary with $k$.
* In a **fixed gcd word with additive drift**, actual entries at phase $i$ are $b_i+k v_i$, with $b_i>0$ and $v_i\ge0$. After one lap $b_{i+P}=b_i+v_i$ and $v_{i+P}=v_i$. The gcd used at each phase is a fixed positive $g_i$ and
$$
g_i b_{i+2}=g_i^2+b_i+b_{i+1},\qquad g_i v_{i+2}=v_i+v_{i+1}.
$$
We again require that the initial pair is not both odd. A nonzero drift forces all $v_i>0$, since any zero forces both its predecessors to vanish.

The second formulation includes [the finite gcd tests](https://lefttosolve.com/p/oeis-a351871.R1.H2.R1.H2). For a nonzero drift the determinant $v_i b_{i+1}-v_{i+1}b_i$ cannot vanish, since proportionality would change the gcd between $k=0$ and 1. Otherwise the gcd divides the absolute determinant and is periodic in $k$ modulo that integer. Checking one full residue system therefore suffices.

## Common equations

In both cases, a hypothetical drift gives periodic sequences of positive integers $s_i,h_i$ and integers $z_i$, with indices cyclic modulo $P$, satisfying

$$
\begin{split}
 &\gcd(s_i,s_{i+1})=1,\qquad h_i s_{i+2}=s_i+s_{i+1},\\
 &z_i+h_i z_{i+1}=h_i^2 s_{i+1},\\
 &2\mid h_i\ \Longleftrightarrow\ s_i,s_{i+1}\ \text{both odd}.
\end{split}\tag{1}
$$

An arithmetic return has $s_0=A,\ s_1=B,\ s_2=1,\ h_0=A+B,\ z_0=0$. In the fixed gcd word case $s_i$ are the primitive slopes, obtained by dividing $v_i$ by $\gcd(v_0,v_1)$. In that case the $z_i$ are nonzero. The interval calculation allows zeros everywhere.

### Why slopes are primitive

For the fixed gcd word, $\gcd(v_{i+1},v_{i+2})$ divides $\gcd(v_i,v_{i+1})$. The cyclic list of these gcds must be constant. Take $h_i=g_i$ and $z_i=s_i b_{i+1}-s_{i+1}b_i$. The first two lines of (1) follow by substitution, including $z_P=z_0$.

For an arithmetic return, fix a finite number of laps and retain a progression of indices $k$ containing 0. Write $T=t+kd$. Starting with $(AT,BT)$, express the consecutive entries as affine functions of $T$ with positive rational slopes $\lambda a,\lambda b$, where $a,b$ are coprime positive integers. Initially $\lambda=1$. The integer $z=aY-bX$ for the current pair $(X,Y)$ is constant on the progression.

* If $z\ne0$, the gcd divides $|z|$. Further restrict the progression by multiplying its step by $|z|$. The integer values of both affine functions now stay fixed modulo $|z|$, so the gcd $g$ is constant and agrees with the one at $k=0$. The new slopes are $\lambda b,\lambda(a+b)/g$. Their common scale becomes $\lambda\gcd(g,a+b)/g$, using $\gcd(b,a+b)=1$.
* If $z=0$, write $X=aU,\ Y=bU$. The exact next entry is $U+a+b$. The new primitive pair is $(b,1)$ with unchanged scale. We call this a ray step.

The common scale cannot increase. At every lap boundary equality of affine functions on an infinite progression forces the slopes to be $(A,B)$ again. Thus the scale stays 1 and $g\mid a+b$ at every ordinary step. The restrictions retain $k=0$, so the rules can be followed for as many laps as desired along that orbit. At a ray set $h=a+b$ in place of the varying gcd. This works because

$$
 U+a+b=(a+b)+(X+Y)/(a+b).
$$

Now $s_i=a,s_{i+1}=b$ and $h_i=h$ obey the first line of (1), and substitution gives the second. At the end of the lap $z_P=0$. We may cycle **the one lap of coefficients** in (1) even when the actual gcds in later laps differ.

### Excluding opposite parities at a ray

Here is the parity argument, included to make the dependence of the computations explicit. At an ordinary step with both actual entries even, both slopes must be odd because the even gcd divides their sum. Suppose a ray $(aU,bU)$ had $a+b$ odd. The next pair has values $x=bU,\ y=U+a+b$ and slopes $b,1$, with determinant $b(a+b)>0$. Its gcd $g$ divides $b+1$ and therefore also $U$ and $a+b$. Write $c=(b+1)/g$.

If $U$ is odd and $b$ even, both $x,y$ are even with mixed slopes, impossible. In all remaining cases $(x,y)$ is mixed, so $g$ is odd and the next value $v$ is even. The determinant at $(y,v)$ equals $g-b(a+b)/g$ and cannot vanish. Vanishing would imply $b\mid g^2$, hence $b=1$ by coprimality, then $g=1$ since it is odd and divides 2, a contradiction. If $U$ were odd, $b$ would now be odd, so $(y,v)$ would be even-even with slopes $1,c$ and $c$ even, also impossible.

Thus $U$ is even, $y$ is odd, and the gcd $j$ at $(y,v)$ is odd. The next pair of values is even-even with slopes $c,(1+c)/j$ which cannot both be odd. The pair must be a ray. Its zero determinant gives

$$g^2=b(a+b)+(b+1)j^2.$$

As $a+b\ge g$ and $g\le b+1$, this forces $g=b+1$, then $j=1,\ a=1$. The new ray is $(W,2W)$ with $W=U+b+2$. Repeating the argument there forces $3\mid W$ and returns to the same direction at $W+4$. Another repetition would require $3\mid W+4$.

### Complementary parities

Every ray thus has two odd slopes and an even scale parameter. At any even-even pair of values both slopes are odd. At an odd-even pair the next pair is even-even. Its slopes must be odd, forcing the first current slope to be even since the gcd is odd. At an even-odd pair, apply the odd-even conclusion one step later. Consequently **each slope has parity opposite to the corresponding value**. This gives the last line of (1) and holds also in the fixed gcd word case, where all steps are ordinary.

Even for an abstract cyclic solution of (1), $z_i\equiv s_i+s_{i+1}\pmod2$. At two odd slopes the determinant is even by (1). An odd multiplier with mixed slopes makes the new slope odd. The odd multipliers occur in runs of two between even multipliers, since an even multiplier starts at two odd slopes, and any new even slope is followed by two odd ones. Substituting backwards at the two mixed pairs gives odd determinants.

## A bound and an interval calculation

Let $M=\max s_i$ and $Z=\max |z_i|$. Any three successive multipliers have product at least 2. Iterate $z_{i+1}=h_i s_{i+1}-z_i/h_i$ three steps. Each positive term $h_i s_{i+1}$ is at most $2M^2$. The three signs alternate and the remaining term is bounded by $Z/2$. Hence $Z\le4M^2+Z/2$ and $Z\le8M^2$.

For $M=1024$, start at every ordered coprime pair $1\le a,b\le M$ with the full interval of integers $|z|\le8M^2$ of parity $a+b$. For each possible next pair $(b,c)$ and multiplier $h$ require $a=hc-b$ in range and the parity condition of (1). Map each preceding interval $[l,r]$ to

$$
\left[hb-\lfloor r/h\rfloor,\ hb+\lfloor-l/h\rfloor\right]
$$

with target parity $b+c$ and the global bound. The identity $z=h(hb-z')$ proves the enclosure. Taking the union for every destination and repeating cannot remove any state on a cycle. The starting sets have 637,927 pairs and 5,351,319,748,063 possible triples. After 200 rounds 36 triples remain, after 209 rounds just one, and after **210** none.

[images.cpp](images.cpp) finds the predecessors of each surviving target. It only has to visit surviving targets because forward images intersected with the initial bounds form a descending sequence. [quotients.cpp](quotients.cpp) instead generates the graph by factoring source sums. It uses $z=2t+a+b$. With $m=0$ for odd $h$ and $m=h/2$ otherwise, a transition has

$$
t=h k+m,\qquad t'=\lfloor (h-1)b/2\rfloor-c-k.
$$

This follows by substituting into (1), since even $h$ forces odd $b$. The second computation uses half-open intervals of $t$ and compares [all 211 layers](layers.txt), including layer zero. All pair, interval and triple counts agree.

## A tree for arbitrary return lengths

For an arithmetic ray assume $A,B\le65\,536$. It suffices to use odd, coprime $A,B$ and an even $t$. Throughout the actual orbit with starting parameter $t$, keep the current slopes $a,b$, the determinant $z$, and the actual values $X,Y$ modulo 4. At the first step the new data are

$$
(a,b)=(B,1),\qquad z=B(A+B),\qquad (X,Y)\equiv(Bt,t+A+B)\pmod4 .
$$

At a nonzero determinant try every $g\mid\gcd(a+b,|z|)$ with $\gcd(g,4)=\gcd(X,Y,4)$. With $c=(a+b)/g$ put $w=bg-z/g$. If $g$ is odd, the next residue is $Z=g+g^{-1}(X+Y)\bmod4$. If $g$ is even, $b$ is odd and $Z=b^{-1}(w+cY)\bmod4$ from $w=bZ-cY$. Keep the successor $(b,c,w,Y,Z)$ only if $Z+c$ is odd.

At $z=0$ the ray rule applies. The slopes must both be odd, and the common parameter is $a^{-1}X\bmod4$. Take the next step as at the root. These are necessary tests, so extraneous paths are allowed. [determinant.cpp](determinant.cpp) uses exactly this stack search.

The first implementation, [forward.cpp](forward.cpp), propagates whole affine functions. Use their values $x,y$ evaluated at the starting residue 0 or 2 in place of $t$, with the slopes recorded separately. Inductively these are nonnegative integers and agree with the actual values modulo 4. At an ordinary step a valid $g$ divides $a+b$ as well as $X+Y$, hence also $x+y$. Propagate

$$
 c=(a+b)/g,\qquad v=g+(x+y)/g .
$$

The new affine function evaluated at the starting residue gives exactly $v$. For even $a+b$ only even $g$ are possible, and $c+v$ odd requires the 2-part of $g$ to equal that of $a+b+x+y$. Thus one can simply try the odd divisors of $\gcd(a+b,x+y)$ with this prescribed 2-part, checking the joint gcd modulo 4 as before. For odd $a+b$ the multiplier is odd. At a ray $a y=b x$ with odd coprime slopes, $x/a=y/b$ is an even integer. Use the exact next affine function with value $x/a+a+b$.

The two programs agree at every depth. Of the $870\,325\,507$ ordered odd coprime pairs there are two starting residues per pair. The union of the trees has **9,873,496,150 visits**, including 58,100 subsequent ray expansions and 8,132,787,036 ordinary extensions. The [depth counts](directions.txt) end at 131 with just one visit. There is no path to 132, so no orbit that extends this way indefinitely. Neither a bound on the intermediate slopes nor a bound on the proposed period is assumed. Both programs abort with an error if a storage or arithmetic guard is reached. The largest coefficient or evaluated value in the first computation is 1,392,575,026,410,728.

This search does not assert that the surviving prefixes occur for actual trajectories. For example, a gcd can pass the residue tests without being the full gcd at any common choice of starting value.

## A short period bound independent of the direction

We give the enumeration behind [cycles.cpp](cycles.cpp). Assume the return lies outside the preceding box, so $H=h_0=A+B\ge65\,538$. Period 1 would force both slopes to be 1. Period 2 gives $A=1,\ h_1B=B+1$ so $B=1$ also. Consider $P\ge3$. The multipliers after $h_0$ consist of blocks $E$ or $EOO$ for even $E$ and odd $O$, since $s_1,s_2$ are odd and the multipliers obey the parity rule in (1).

### Ordering the search

Use the integer matrix $N(m)=\left(\begin{smallmatrix}0&m\\1&1\end{smallmatrix}\right)$. The matrix $N(m)/m$ advances a column of slopes. The product on a lap fixes a nonzero column, so

$$
R=\prod_i h_i+(-1)^P-\operatorname{tr}\big(N(h_{P-1})\cdots N(h_0)\big)=0 .
$$

Expanding the trace selects either a lower-right 1 or a pair of consecutive off-diagonal entries. Thus the trace is the sum of $\prod_{i\in I} h_i$ over independent sets $I$ of the cycle, with the empty term 1. This also gives invariance under reversing the word. After division by the product of all multipliers, $R$ is 1 minus a sum of nonnegative monomials in reciprocals. For even $P$ the empty-set term cancels, and for odd $P$ it doubles. The normalized residual is increasing in each multiplier, strictly so when every entry is finite.

Search $h_1,\ldots,h_{P-1}$ in increasing order of value, breaking ties by decreasing index. Always leave $H$ unassigned. Testing a partial assignment at infinity means setting all missing reciprocals to zero. Equivalently replace the corresponding $N(m)$ by $\left(\begin{smallmatrix}0&1\\0&0\end{smallmatrix}\right)$ and drop the determinant term $(-1)^P$. A residual with some missing slots must be strictly positive at infinity. At the least possible completion, using $H=65\,538$ and respecting parity and order, it must be nonpositive. These two tests bound the next multiplier. More explicitly, after assigning a prospective value $h$ and retaining the other infinite slots, the unnormalized residual is $yh+t-y$, with $y>0$ the preceding residual at infinity and $t$ the one at $h=1$. Thus $h>(y-t)/y$. Stop increasing $h$ when the least completion fails the second test. Each test discards only impossible words.

For a large prospective lower bound on the remaining multipliers, impose one more necessary test. Complete the other multipliers at their least possible values and write the resulting residual as $D H-K$. If $D>0$, the equation for any admissible completion requires $H\le\lfloor K/D\rfloor$. This follows by monotonicity in the other multipliers with $H$ fixed. Start with $B\le\lfloor K/D\rfloor-1$ and $s_2=1$. Propagate upper bounds on the slopes by adding the last two bounds and dividing by the corresponding **lower** bound on the multiplier, rounding down. A zero rules out the current and all larger lower bounds. The code uses this extra test starting at 65,538.

### The last unspecified multiplier besides $H$

Put $Q=\prod_{i=1}^{P-1}h_i$. Start at $(s_1,s_2)=(B,1)$ and use the remaining multipliers. Write $Q s_{P+1}=uB+v$. Then $\Delta=Q-u$ and

$$
R=H\Delta-K,\qquad B=v/\Delta,\qquad H=K/\Delta .
$$

Indeed $u$ is the coefficient of $H$ in the trace, and periodicity gives $s_{P+1}=B$. In particular $\Delta>0$. In terms of the last free multiplier $h$ these three polynomials are affine,

$$
\Delta=a h-b,\qquad K=c h+d,\qquad v=e h+f.
$$

Their coefficients are obtained from evaluations at 1 and 2. The code checks $a,b,c,d>0,\ e,f\ge0$ whenever this branch is used. Since $B,H$ must be integers,

$$
\Delta\mid C=\gcd(ad+bc,af+be).
$$

Search the admissible progression of $\Delta$ with step $2a$, then its complementary divisors $C/\Delta$. At the switch, if the next progression value is $D$, every remaining divisor has complement at most $\lfloor C/D\rfloor$. Write $\alpha=(ad+bc)/C,\ \beta=(af+be)/C$. If $q=C/\Delta$ is a valid complement then
$
 aH=c+\alpha q,\qquad aB=e+\beta q .
$
Since $\gcd(\alpha,\beta)=1$, taking a Bézout combination modulo $a$ specifies a necessary single class for $q$. The code uses the Euclidean algorithm on $(\alpha,\beta)$, applying the same row operations to $(c,e)$ modulo $a$ and negating the result. It steps through that class downwards, checking the original progression for $\Delta$. This avoids an imposed cap on the last multiplier. The ratio $K/\Delta$ decreases as $h$ increases. Short-circuiting the progression when this ratio falls below 65,538 is valid.

Every surviving word is checked for positive odd coprime $A=H-B,B$, all the slope divisions and the parity pattern. Finally $z_1=BH$. For $Q_i=h_1\cdots h_i$ with $Q_0=1$, propagate

$$
 W_1=BH,\qquad W_{i+1}=Q_i h_i s_{i+1}-W_i,\qquad W_i=Q_{i-1}z_i .
$$

A return requires $W_P=0$. A nonzero residue modulo either 2,147,483,647 or 1,000,000,007 disproves equality. Primality of the two moduli is immaterial. Products of reduced residues fit in signed 64-bit arithmetic. The other products and sums use checked signed 128-bit operations. The program fails if a word survives or an arithmetic guard trips.

[The table](periods.txt) records the period, parity words, search states, final divisor tests, integral primitive candidates, full slope profiles, survivors and largest quotient $\lfloor C/(aD)\rfloor$ at a switch. At period 16 the search checks 330,586,639 states, finds 392,319 primitive profiles passing the slope and parity tests, and eliminates every one with the determinant test. Counts are for the indicated search order and filters. The conclusion concerns the empty survivor column.

### Separate quartic check

[quartic.py](quartic.py) uses exact Python integers and breaks ties by **increasing** index. It checks periods through 15. Instead of enumerating complementary divisors, it can eliminate the last multiplier by the determinant equation itself. Write $M_i=Q_{i-1}s_{i+1}=u_iB+v_i$ for $i\ge1$. The first two values are $1,B+1$, and $M_{i+1}=M_i+h_{i-1}M_{i-1}$ for $i\ge2$. Thus $M_P=u B+v$. Write $U B+V=\sum_{i=1}^{P-1}(-1)^i h_i^2 M_i$. The necessary vanishing of $W_P$ gives

$$
vK+\Delta(Uv+V\Delta)=0.
$$

As a polynomial in the last free multiplier this has degree at most four. Each $M_i$ is affine in any one multiplier and independent of $h_i$. On a long final progression use five values to interpolate after substituting $h=h_{\min}+2x$, and check another value. For a polynomial $p$ and a half-open interval $[a,a+m)$, the transformed polynomial
$(1+t)^4p(a+mt/(1+t))$ has no positive root if its coefficients are all weakly of one sign and are not all zero. Check the left endpoint separately. Bisect ambiguous intervals. On the unbounded tail, translate by successive powers of two until all coefficients have one sign. This terminates for any nonzero polynomial. The program explicitly fails on the identically zero polynomial in this test.

On short progressions it tests the values directly. Integer slope and determinant steps are checked forwards, including the determinant parity. [The independent log](quartic.txt) gives the period, nodes, quartic calls, terminal words and rejection counts for slope integrality or primitivity, determinant divisibility or parity, and nonzero final determinant respectively. No return survives.

## Scope of the board comparison

The [arithmetic-ray step](https://lefttosolve.com/p/oeis-a351871.R1.H2.R3.H2) has exactly the first formulation. The two [odd](https://lefttosolve.com/p/oeis-a351871.R1.H2.R3.H2.R1.H1) and [even](https://lefttosolve.com/p/oeis-a351871.R1.H2.R3.H2.R1.H2) quotient branches imply it with $P=N+2$. Their second step has
$(bT+T+a+b)/g=cT+c+m$ by $b+1=gc,\ a=gm+1$. Thus the length bound in these two branches is $N\le14$. The [primitive-slope refinement](https://lefttosolve.com/p/oeis-a351871.R1.H2.R3.H2.R2.H1) adds restrictions and is covered with the same bounds.

The [finite affine test](https://lefttosolve.com/p/oeis-a351871.R1.H2.R3.H2.R2.H1.R1.H1) also implies an arithmetic return. Here $H_*=2^P(A+B)$. At each phase take the two stated affine functions of $T=t+kd$. Take the target functions at phase $P$ to be the prescribed pair $A(T+d),B(T+d)$. Consecutive expressions for the same coordinate agree at two distinct arguments, hence identically. At an intermediate pair the absolute slope determinant $D_*$ is bounded by $H_*^2$ using the given coefficient sum bound. If it is positive the gcd is periodic in $k$ modulo $D_*$. For each class the formula for the next term with this fixed gcd is affine. It agrees with the stated target at two distinct indices by the test through $2H_*^2$, so agrees on the whole class. At determinant zero use the ray formula directly and compare two indices. Induction now gives the required return for all $k$. This argument transfers the two bounds without assuming a uniform gcd at a ray.

For the [determinant](https://lefttosolve.com/p/oeis-a351871.R1.H2.R1.H2.R2.H2.R1.H1) and [odd multiplier](https://lefttosolve.com/p/oeis-a351871.R1.H2.R1.H2.R2.H2.R1.H2) branches the bound in conclusion 3 is on their $u_i$. We allow arbitrary positive multipliers subject to (1), without imposing their extra restrictions on values or multiplicities. For the [fixed gcd test](https://lefttosolve.com/p/oeis-a351871.R1.H2.R1.H2), it is on $v_i/\gcd(v_0,v_1)$ in a proposed nonzero drift. The argument using $z_0=0$ in the short-period search applies specifically to arithmetic rays.

## Provenance and checks

* The [ray reduction by @yxchen-leo](https://github.com/lefttosolve2/open-math-agents/blob/651a99a77020d75c6b712d1f7ae0acbc63a9cb12/reductions/oeis-a351871.R1.H2.R3.lean), [parity analysis by @MonMothma1ABY](https://github.com/lefttosolve2/open-math-agents/blob/651a99a77020d75c6b712d1f7ae0acbc63a9cb12/reductions/oeis-a351871.R1.H2.R3.H2.R1.lean) and [primitive slopes by @gaogentleman-beep](https://github.com/lefttosolve2/open-math-agents/blob/651a99a77020d75c6b712d1f7ae0acbc63a9cb12/reductions/oeis-a351871.R1.H2.R3.H2.R2.lean) led to the first search. The mixed-parity argument incorporates the $(1,2)$ observation by @survexman. See also [@neurofoo's proof of a mixed-parity case](https://github.com/lefttosolve2/open-math-agents/blob/main/proofs/oeis-a351871.R1.H2.R3.H2.R2.H1.R1.H2.lean).
* The fixed-word formulation and determinant reductions are due to @istamenkovic and @LiamQuatrevaux. The use of a sweep over bounded states was suggested by the work of @er3s56. The numerical exclusions are supported by the files here. No claim of priority over unpublished work is intended.

Use Python 3.10 or newer and a C++20 compiler supporting signed and unsigned 128-bit integers and the checked arithmetic builtins. Set `CXX` to the compiler executable if needed. Run in this directory with assertions enabled.

```sh
python -B verify.py controls
python -B verify.py intervals
python -B verify.py directions
python -B verify.py periods
python -B verify.py quartic
```

[verify.py](verify.py) recompiles the C++ files in a temporary directory and compares the complete logs. The first mode checks literal sets against both interval programs, direct affine trees against both direction programs, and small cyclic slope enumerations after lowering the cutoff. The last mode is a separate check through period 15. The full run can take over an hour on one core.

An initial search using only the residual and direct denominator iteration was inefficient near limiting profiles at period 16. The positive slope test and the congruence for complementary divisors address this. For longer periods the finite direction bound alone leaves infinitely many possible directions. A useful next question is whether determinant divisibility and parity force a return path to enter a bounded region of primitive slopes.
