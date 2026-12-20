# The largest compulsory depth hidden from any fixed number of wire tests

**Proposed sharp theorem.** On a path of $n$ laboratories with single-qubit wires, consider all hidden classical distributions of Pauli errors for which every $k$ distinct wire labels are independent and uniform. For every $1\le k\le n-1$ the largest exact sequential call cost is
$$
                              n-k .                              \tag{1}
$$
The alphabet stays fixed at four symbols, even for very long paths. This strengthens Stone VII, which asks about $k=2$ up to a logarithmic loss. The witness here need not be stationary. For a particularly simple stationary example and a stronger error bound at $k=2$, see memory.md.

## 1. Operational definitions and upper bound

Use the private-record model of [the finite game paper](../v5/duality.md). A known classical law draws one hidden string of Pauli labels, independently of the laboratories. Each laboratory is invoked once, may use shared entanglement and can keep private output. The error $E_r$ is worst-case trace distance on the joint final private systems when at most $r$ sequential batches are used. All computation and quantum memory outside the laboratories are free. The coherent model in that paper is included. The proof uses the following equivalent game.

A wire is a cut if the sender is called in the same batch as the receiver or later. Reveal the label of each wire once both ends have been called. A forward wire receives an arbitrary label chosen by the policy. A cut receives an independent uniform label. In each batch commit to sites and forward labels before revealing cut outcomes. The minimum total variation distance between the target and an attainable label law equals $E_r$. This follows by testing with dense coding in one direction and implementing a policy by Bell measurements in the other. See the self-contained reduction accompanying this note.

There are $m=n-1$ labels. Calling the first $k+1$ laboratories together provides the first $k$ labels as uniform draws. Sample the rest conditionally and call one remaining laboratory per batch. This proves the universal upper bound. All statements about testing restricted sets of wires assume that unselected wires are removed or independently replaced. The construction offers no indistinguishability guarantee for experiments that keep those wires live.

## 2. A support obstruction

Call a complete string valid if it lies in the target support $V$. Fix an event $F\subseteq V$. Suppose that for every $H\ge k+1$, every prefix of length $H$ of a string in $F$, and every single omission within that prefix, at most three of the four possible fillings can extend to any element of $V$. For $r<n-k$ every policy with terminal law $Q$ then satisfies
$$
                      Q(F)\le3Q(V^c),\qquad E_r\ge P(F)/4 .          \tag{2}
$$
To see this, order the cuts in each batch arbitrarily after assigning all forward labels. Test the first cut at which at most three values can still extend the history to $V$. The decision to test is taken before drawing the label. Given that a test is reached, the conditional probability of immediate invalidity is at least $1/4$.

Every history ending in $F$ reaches such a test. To prove this pathwise, let $H$ be the largest wire index that is a cut. The final stretch of $n-H$ laboratories has strictly increasing call times, so $H\ge n-r\ge k+1$. Partition the preceding $H$ vertices into increasing stretches each ending with a cut. Each internal forward label of a stretch is assigned by the time its closing cut is revealed. Consequently just before the chronologically last cut is drawn, all of the first $H$ labels except that cut have been assigned. The hypothesis forces a test by then. This argument does not condition the fresh draw on being the last cut. If the test is reached with probability $w$, then $Q(F)\le3w/4$ and $Q(V^c)\ge w/4$. Since total variation is at least both $Q(V^c)$ and $P(F)-Q(F)$, (2) follows.

## 3. A witness for every length

Identify the four Pauli labels by a fixed bijection with the integers modulo four. The addition here only specifies a classical probability law. Reserve $k+1$ initial coordinates. For $m=k$ the upper bound is one and the result is immediate. If $m=k+1$ impose zero sum on the initial coordinates and otherwise use the uniform law. It has the required marginals and the one-batch optimum error is $3/4$ by comparison with the independent uniform law.

Let $b=m-k-1\ge1$. Take an independent uniform tail of $b$ symbols and let $F$ be the event that every tail symbol belongs to $A=\{0,1,2\}$. Draw the first $k$ labels independently and uniformly, independent of this tail. Set the remaining initial label so that
$$
           S=\sum_{i=1}^{k+1} z_i\pmod4
                     =\begin{cases}0& F,\\1& F^c.\end{cases}
$$
Conditional on the whole tail, any $k$ of the initial labels are independent uniform. Thus any selection of $k$ labels in the entire string is independent uniform. On a prefix from $F$, omitting an initial label leaves at most two choices since $S$ can only be zero or one. Omitting a tail label leaves at most three choices since $S=0$ has already been fixed. Equation (2) gives $E_{n-k-1}\ge(3/4)^b/4>0$. This proves (1) with no auxiliary existence theorem.

## 4. A bound independent of path length

Here is a stronger construction. Write $B=\min(b,12k)$. We can attain (1) with
$$
              E_{n-k-1}\ge\tfrac14(3/4)^B,                      \tag{3}
$$
and for this construction **equality holds in (3) when $b\ge2$**. Thus the obstruction need not disappear with the length for fixed $k$. This bound may nevertheless be small for large $k$.

If $B<b$, choose the tail as follows. Its labels are $(X_i,Y_i)$, using any bijection from the two-bit alphabet to the four symbols. All $X_i$ and the first $B$ bits $Y_i$ are independent fair bits. For $i>B$ put $Y_i=\sum_{j=1}^B a_j X_{i-j}$ modulo two. The tap existence argument in Section 4 of memory.md gives coefficients making any $k$ tail labels independent uniform. For clarity, in any proposed linear dependence involving some parity outputs, take their largest index $h$. On $X_{h-1},\ldots,X_{h-B}$ the contributions of these outputs form an invertible triangular function of the $B$ random coefficients for a fixed pattern of selected offsets. Only the previous $B-1$ offsets can affect them. The number of patterns is at most $M=\sum_{i\le k}\binom Bi$. Cancellation by at most $k$ direct first bits has probability at most $M2^{-B}$ per pattern. Since $M^22^{-B}\le((12\mathrm e)^2/2^{12})^k<1$, some coefficient vector works for every position. The initially independent second bits cannot enter a dependence. If $B=b$, use the original independent tail.

Define $F$ now using just the first $B$ tail symbols, and again set the initial sum $S$ by $F$. The same marginal argument applies. An omitted tail symbol after position $B$ has its second bit prescribed by its predecessors. The other omissions work as in Section 3. Thus (2) proves (3).

**Matching schedule for $b\ge2$.** Call the first $k+1$ labs in one batch. The next wire is forward, so set it to give the sum zero with probability $(3/4)^B$ and one otherwise. This can be chosen before the first new cut. The remaining $b+1$ labs must process their $b$ tail links in $b$ batches.

For sum zero draw the first tail label by a cut, and take the next $B-1$ labels independent uniform on $A$. Use the prescribed conditional continuation after those $B$. This costs total variation $1/4$ conditionally. For sum one, sample the first $B$ labels uniformly conditional on at least one being 3. This can be done exactly with a single cut on one of the first two tail links. First sample labels 3 through $B$ from their correct conditional marginal. If this already supplies a 3, the first two labels are unconstrained and one may simply use a cut on the first link. Otherwise the first two labels must be uniform on the seven ordered pairs containing a 3. Use the following mixture.

- With probability $4/7$ make the first link the cut. When its label is in $A$ set the second to 3. Otherwise sample the second uniformly.
- With probability $3/7$ set the first label to 3 and make the second link the cut.

Each of the seven pairs has probability $1/7$. A cut here means calling its adjacent labs together, with the other calls sequential. In either case all remaining links are forward, allowing the correct continuation. Counting the initial batch gives $1+b=n-k-1$. Only the sum-zero branch incurs error, yielding equality.

## 5. Interpretation

The depth gap is global and operational. The proof does not lower-bound physical runtime or show that real apparatus has these correlations. It shows how a marginal noise specification can underdetermine the resource cost of reproducing all private records. At $k=2$ the much simpler stationary example in memory.md gives the same extremal exact cost with error at least $1/2$ for any smaller budget. It also gives a short live test that detects the dependence. The rare-event construction here is useful because the exact extremum holds at **every** feasible $k$ with the same four-symbol alphabet.
