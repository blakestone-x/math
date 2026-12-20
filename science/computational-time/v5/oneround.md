# Exactly when the first round can be removed

**Candidate finite theorem.** In the laboratory model of quantum.md, one number decides whether the full path is compulsory. The bound from testing every link against an ideal Bell pair is tight for saving the first round. The proof turns a teleportation outcome, normally treated as a correction to be undone, into a controlled source of the noise the receiver is supposed to experience.

## 1. Formula

Take $n\ge2$ laboratories with a common $d$-dimensional wire on each of the $m=n-1$ successive links. Independently, link $i$ applies the channel $(1-p_i)\operatorname{id}+p_i\mathcal D$, where $0\le p_i\le1$ and $\mathcal D$ prepares $I/d$. Put
$$
       a=d^{-2},\qquad H_i=1-(1-a)p_i,\qquad A=\prod_{i=1}^m H_i .
$$
Write $E_{n-1}$ for the minimum worst-case joint private-record trace distance with at most $n-1$ sequential batches and exactly one invocation of each laboratory. The labs may have arbitrary shared states. External ancillas, storage and computation between batches are free. Then
$$
                  \boxed{ E_{n-1}=(A-a)_+ . }                    \tag{1}
$$
This holds for ordinary randomized schedules and the larger coherent class specified in quantum.md. In particular $n$ rounds are compulsory at tolerance $\epsilon$ precisely when $A> a+\epsilon$. Equality permits a saving. The theorem decides only whether *at least one* batch can be removed.

For equal noise $p$, the smallest noise permitting any exact saving is
$$
      p_{\rm first}(n,d)=\frac{1-d^{-2/(n-1)}}{1-d^{-2}}.
$$
For 100 qubit labs this is about 0.01854 per link. As $n\to\infty$ the threshold is asymptotic to $2\log d/[(1-d^{-2})n]$. At noise $p=c/n$ the optimal error for removing a batch tends to $(e^{-(1-a)c}-a)_+$. Thus an arbitrarily small per-link noise can change a finite decision when accumulated over enough labs. This is an identity for the specified query cost.

## 2. Lower bound

Have each lab keep the entire incoming system and emit half a fresh maximally entangled state, retaining the other half. Test every pair against the identity-channel Bell vector. The ideal chance of passing all tests is $A$. With at most $n-1$ batches some consecutive link must have its receiver invoked before or together with its sender. For the identity Bell projector the constant $\lambda$ of Section 4 of quantum.md is $1/d^2$. The sector-norm bound (3) there applies to the test even though the ideal state is noisy. It bounds the simulated chance of passing every test by $a$, including when schedules recombine coherently. The measurement gap gives the bound in (1).

## 3. Exact attainment with one simultaneous pair

Let $W_{uv}|s\rangle=\exp(2\pi i vs/d)|s+u\bmod d\rangle$, for $0\le u,v<d$. Averaging conjugation over this basis gives $\mathcal D$ by phase cancellation and cyclic averaging. Thus the ideal process has a classical distribution $P$ over strings of Weyl labels. Each link has identity probability $H_i$ and every other label has equal probability $p_i/d^2$. A whole string specifies deterministic unitary channels, even in the presence of entangled labs.

Assume first $a\le A<1$. Define $Q$ by setting the mass of the all-identity string to $a$ and preserving $P$ conditional on the string having a nonidentity, with total mass $1-a$. Its total variation distance from $P$ is exactly $A-a$. We implement $Q$ with $n-1$ batches.

1. Choose an index $j$ with probability
$$
            \frac{(1-H_j)\prod_{i<j}H_i}{1-A}.
$$
This is the conditional distribution of the first nonidentity index. Execute the prefix normally using identity wires.
2. Call laboratories $j$ and $j+1$ together. Supply the latter with half of a new maximally entangled pair and retain the other half. Once the sender returns, Bell-measure its output with the retained half. There is no postselection. Hold all returned systems until they are needed.
3. Interpret the Bell label as the resulting unitary on link $j$, with the usual fixed choice of transpose and phase convention. On the identity label use identity wires for the entire suffix. On every other label use the original independent noise on the suffix. Call the remaining laboratories sequentially.

For completeness, with $|\Phi\rangle=d^{-1/2}\sum_s |ss\rangle$ and $|\Phi_W\rangle=(W^\dagger\otimes I)|\Phi\rangle$, the contraction is
$$
 (\langle\Phi_W|_{AB}\otimes I_C)
       (|\psi\rangle_A\otimes|\Phi\rangle_{BC})=d^{-1} W|\psi\rangle_C.
$$
It holds after tensoring with arbitrary references. The receiver's isometry on $C$ can precede this contraction because the Bell measurement acts on $A,B$. Equivalently the circuit tensor for each outcome is exactly $1/d$ times the sequential tensor with that unitary on the selected link. Purification covers general lab operations. Each outcome therefore has probability $a$, independent of the labs. The conditional state includes the correct joint private records, even though the receiver has already been called.

An identity outcome generates the all-identity string. Otherwise the first nonidentity label is uniform among the $d^2-1$ possibilities, its index has the distribution chosen in step 1, and the suffix has its conditional ideal distribution. This is precisely $Q$. For any labs, convexity bounds the trace distance by the total variation between the two mixing laws. The lower bound proves equality in the worst case. If $A=1$, choose any $j$ and always use an identity suffix. The same error $1-a$ is attained.

If $A<a$, by continuity choose $p'_i=t p_i$ with $0<t<1$ so that $\prod_i (1-(1-a)p'_i)=a$. The preceding construction simulates those milder channels exactly. Apply an additional depolarization of strength $(p_i-p'_i)/(1-p'_i)$ immediately before each receiver is invoked. This composes to the desired channel. Each extra map is part of a local wrapper of the receiver, so the construction for arbitrary interventions still applies. This proves (1).

## 4. Beyond a line

Additional independent channels from site $i$ to $k\ge i+2$ do not change (1), provided they can be implemented between calls and no extra wires run between consecutive labs. Ignore those extra systems for the lower test. For the upper construction every additional sender strictly precedes its receiver even in the schedule containing the one concurrent pair. Those systems can be retained until the intended lab is called. The same contraction therefore works. A link bypassing several labs can carry perfect quantum information without affecting this particular threshold.

It is generally unjustified to apply the construction independently at many overlapping cuts. The suffix rule uses the Bell outcome and makes later inputs wait for it. The uniform bound in weaknoise.md uses a different construction. Whether joint scheduling can attain the single-window lower bound for many simultaneous savings is a separate optimization problem.

The elementary teleportation identity is standard, originating in C. Bennett et al., [Teleporting an unknown quantum state via dual classical and Einstein-Podolsky-Rosen channels](https://doi.org/10.1103/PhysRevLett.70.1895). The proposed result here is its use to attain a worst-case sequential query bound. The accompanying oneround_check.py checks label probabilities by rational enumeration and the contraction numerically. Neither check certifies a universal statement about lab strategies.
