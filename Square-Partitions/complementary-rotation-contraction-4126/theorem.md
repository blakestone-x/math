# Complementary support contraction for odd-order fence successors

**Theorem.** Let a strictly convex \(C^2\) arclength oval admit a global proper fixed-fence-length successor of globally exact odd least period \(q\), reduced winding \(0<p<q/2\), commuting with a physical rotation of order \(k\). Put
\[
D=2\pi/k,\qquad a=\lfloor kp/q\rfloor,\qquad r=kp\bmod q.
\]
If \(a\ge1\), \((a+1)D\le\pi\), and
\[
  \frac{(q-r)D}{2}\cot\!\left(\frac{(a+1/2)D}{2}\right)<1,
\]
then the wall is a circle. In particular a nonround maximal-winding odd-order successor can commute with a rotation of finite order only \(1\) or \(2\). Order two is not decided here.

**Proof.** Use the support function \(h\) about the center of the rotation. It is \(C^1\) and \(D\)-periodic. Batch [4112](../corrected-exact-five-fence-rigidity-4112/theorem.md) gives disk for \(r=0\). Otherwise its canonical order comparison places the normal turns in \(aD<u_i<(a+1)D\). Write \(v_i=u_i-aD\). Their sum satisfies \(\sum_i v_i=rD\), so \(\sum_i(D-v_i)=(q-r)D\). Its exact chord identity is
\[
 h'(\theta_i)+h'(\theta_{i+1})
 = \cot(u_i/2)\,[h(\theta_{i+1})-h(\theta_i)] .
\]
Because the support function is periodic, the absolute value of the bracket is at most \(\min(v_i,D-v_i)\|h'\|_\infty\). In the odd alternating sum of the identities all derivatives except twice the one at the starting point cancel. Taking all possible starting points gives
\[
 2\|h'\|_\infty\le \|h'\|_\infty
   \sup_{\theta_0}\sum_i \min(v_i,D-v_i)\cot((aD+v_i)/2).
\]

For \(0<v\le D/2\), the logarithmic derivative of
\(\frac{v}{D-v}\cot((aD+v)/2)\)
is \(D/[v(D-v)]-1/\sin(aD+v)\). Since \(D\le\pi/2\) and \(aD+v\) lies in \([D,\pi-D/2]\), \(\sin(aD+v)\ge\sin(D/2)\ge D/\pi\). Also \(D/[v(D-v)]\ge4/D\). The logarithmic derivative is strictly positive. For \(D/2\le v<D\), the ratio \(\min(v,D-v)/(D-v)\) is one, and cotangent decreases. Thus
\[
\min(v,D-v)\cot((aD+v)/2)
 \le (D-v)\cot((a+1/2)D/2).
\]
Summing proves the contraction in the theorem. Constant support function is precisely a disk.

For maximal winding \(p=(q-1)/2\) and \(k=4\), \(a=1\), \(D=\pi/2\), \(r=q-2\); the contraction factor is \(\pi(\sqrt2-1)/2<1\). Combine with [4122](../odd-successor-persistent-ties-4122/theorem.md), which already excludes all finite orders \(k=3\) or \(k\ge5\) for a nonround such wall. This does not assert existence or nonexistence of arbitrary odd-order successors, or characterize optimal fences for all area shares.

**Verification and context.** The support identity and normal-angle comparison are inherited from 4112, including when curvature vanishes. This complementary estimate uses the shorter arc on the support period, not the older forward-only estimate. The identity, sign, bound and specialization were independently reconstructed internally. The classical half-share problem of [Esposito et al.](https://arxiv.org/abs/1011.6248) is distinct and already solved; [Bogosel–Oudet](https://arxiv.org/abs/2102.02891) is related area-profile context. No external peer review or novelty guarantee.

**Sequel.** [The half-turn case and all physical rotations at maximal winding](../maximal-winding-no-rotational-symmetry-4130/theorem.md) are now decided by a chord-closure bound. The complementary contraction above remains applicable at other winding ratios.
