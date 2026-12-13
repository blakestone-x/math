# Independent audit of the detached outer circle at gap $\sqrt3$

**Final verdict: PASS.** Non-author review of both the main and the special-profile proof. The normalized conclusion for $n\ge19$ requires $R-v\ge\sqrt3$, and $u>1$ without the center. With the center it applies for $u\ge2$ or the stated staggered profile, not arbitrary $1\le u<2$.

SHA-256 in the supplied order:

* theorem.md: e85fa4016be546c4a55a07014b384ec023d80db43843ca18b7ea41550c3d0ee4
* profile.md: c3ee33b13a1d184e7a906365d045fbb104f2ba255d8cac1c620d2fef9f8bdb0d
* verify.py: 29fa760d1e2654257e3391fcaeb3ec17c6797af227c09f3fd15d8632fdadae02
* replay.txt: 3ecbb60ddb1ff1755a01f8c27e947f901636415b3b92e1892e0aa57c50692746
* Concatenation: 6c3073ad54af59a571a41150e505546e80fdf4d062b4a627c00262f4def6aeae

## Main argument

The strict cutoff $[1,\sqrt3)$ is essential and correct: even at equality in the radial separation, no outer mixed pair enters that interval. No center contamination enters below two in the main proof once the special profile is deferred. The same-sign and opposite-sign injections use actual unit occurrences, distinguishing common rays. At the nontrivial strict equality $V=U+1$ the reflected length is $\sqrt2$, and for $u<2$ the excluded intermediate-angle interval has width $\alpha$ with the upper endpoint removed. For $u\ge2$ the plus-sign square is $2+2U/u^2<3$. At the outer equality, a double at the inner pin requires $\theta_u(y)=4\gamma$. Its middle-circle target at $3\gamma$ on the same sign has no mixed contact on that sign (inner difference $2\gamma<\eta$), and no own contact ($\gamma<\theta_v(y)-\gamma<3\gamma$). The image fixes the source. This handles the six-degree possibility without charging anything to the outermost circle.

In the inner equality the low pooled triple at a $B$ pin forces $\sigma=\alpha+\gamma$: the chord between the $A$ targets lies strictly below $z$, by the derivative comparison and $d<Y$. The own angle is then $\sigma+\gamma$, forcing $z^2-z=1$, but not $z=d$ by the strict cosine bound in the text. The reverse slot at its mixed unit target has exactly one incidence. The resulting exclusion is strict between $1$ and $\sqrt3$, and does not exclude $\sqrt3$ itself. Mixed doubles inject into inner unit gaps by their unique midpoints. Thus $p>g_B+g_C$ forces an actual inner two-step, not just a formal radius formula.

For either ordering of $h,Y$, their own angles on $B$ lie within $(2\gamma,6\gamma)$ with one endpoint at $4\gamma$, and $\alpha+\gamma<\sigma_h<4\gamma$ gives $|\sigma_h-3\gamma|<\alpha$. The same-sign chord separation decreases on larger circles, so the pooled bounds do transfer. In particular the active bound subtracts $Q/2$, because a mixed unit sign cannot carry an own contact in the pool and cannot carry mixed $h$ (the inner separation gives a chord below $3/2$ and unequal to one). There are at most two $AC$ incidences per $C$ pin, including the possible zero angle. The pool cannot hold a third realized label. Since $h_C>h$, if $Y<h_C$ every pooled $CC$ edge uses a nonunit gap. If $Y>h_C$ a unit-unit step would itself create the prohibited third length, and a longer step containing a nonunit gap is too long. Thus $g_C$ pays both strict cases.

At equality $Y=h_C$ the increasing gap gives $\gamma>22^\circ$. The high-chord test excludes a full outer unit cycle. Either $B$ is full, forcing every middle site to be a midpoint, or $b\le7$ and an own unit on $A$ forces $p>1+g_B+g_C\ge3$, impossible. With no such unit, any two middle targets at a common $C$ pin would be closer than $\sqrt3$ although distinct $A$ sites are at least $\sqrt3$ apart. This replaces, rather than assumes, the strict-case nonunit-gap bound.

## Staggered profile

The low signed proof needs no information at the potentially center-contaminated $u$. In (P3) only actual own and mixed unit edges are counted; the proper subset of middle pins with no mixed unit neighbor pays $P\ge1$ when nonempty. The angular costs $>53^\circ$ per exceptional inner gap and $>78^\circ+21^\circ(j-1)$ for one holding $j$ middle noncontacts give the stated (P4): $g=2$ forces $t=0$, while $g=1,t>0$ gives $b\ge8+\ell$ and respective caps $4,2,1,0$.

I verified all six empty-sign intervals at the outer two-step. In particular $\theta_B-\sigma>15^\circ$ needs the strict comparison after $60^\circ$, and $\theta_A>2\alpha$ follows from $R>v$. The three charged slot sets are disjoint. A spanning outer path of this two-step label together with a unit pair must advance by at least $360^\circ-\lambda$: the path differences are even multiples of $\lambda$ congruent to $\pm\lambda$ modulo a turn, not equal as real angles. A cycle or that path produces two distinct high chords. This proves the $c-2$ bound before assuming the outer matching.

After (P5), unequal exceptional gaps at $b=10,g=2$ give nine cross-run differences distinct even after taking minor angles, plus the within-run step, contradicting the budget at $n=19$. Only the mixed-contact part of $A$ is subsequently put on the shifted grid; no residual noncontact is assumed to be there. I checked the $2v$ and $R+u$ separating cuts. The hexagon forces a label above $R+u$ for every outer pin. Its maximum $2a+c$ occurrences imply it must be the diameter if this were the only rare length. Fourteen labels at $n=28$ leave room for just one diameter pair, inconsistent with at least $c>1$ such incidences.

## Reproduction

Cold isolated Python replay matched the frozen text byte for byte. The exact auxiliary checks cover 32,768 six-degree masks with 20,480 signed transfers, 114 pre-matching ledger rows, post-matching counts 16,45,67 and grid counts 16,830,3,060,255. The continuous proofs above, not those finite diagnostics, supply the reduction to the indicated cases.
