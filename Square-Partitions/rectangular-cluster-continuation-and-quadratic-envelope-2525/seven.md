# Verifying the continuation criterion at the equal-area seven-wheel

This application uses the established inputs [2406](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-bounds-and-connected-topology-2406/theorem.md), [2418](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-minimizer-topology-2418/theorem.md) and [2425](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/theorem.md) at revision `a7744a99d2204683b931ba74971276840d320b65`, with the SHA-256 pins below. It does not enter the proof of the [general criterion](theorem.md).

**Corollary.** For unit-area rectangles $(0,e^r)\times(0,e^{-r})$ and seven positive prescribed areas summing to one, near $r=0$, $m_i=1/7$, every minimizing partition is one of the analytic continuations of the labeled square minimizers. The uniform quadratic envelope (1) and the derivative formula (2) of the general criterion hold. There are two basic orientations before labeling, with the two double-tip sides opposite. This assertion alone does not decide which branches win at unequal masses or when the sides differ.

## 1. Prior information and the two systems

The three inputs together identify every base minimizer up to changes on null sets, square symmetries and relabeling. The wheel is a six-edge central cycle with six arms, one to each cycle vertex. There are six triple junctions, six open-wall tips and no other components. All lengths are positive; the signed curvatures are pressure differences. The reference orientation has two tips each on bottom and top and one each on right and left. Reflection in either horizontal or vertical midline fixes the unlabelled drawing by 2425. Quarter-turn rotation gives the other orientation, distinguished by the double-tip sides. These exhaust the square isometry orbit without labels.

We verify nonsingularity of the **full** shooting matrix of the criterion, which has size $48=2\cdot6+6+6+2\cdot12$. It is not simply the matrix checked in 2425. Use its [coverage notation](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/coverage.md), with center pressure zero. Index the six outer chambers $i=0,\ldots,5$ in positive boundary order, starting with the bottom cap. Orient the arms $T_i\to V_i$ and the cycle edges $V_i\to V_{i+1}$, indices modulo six. Let $x=(d,l)$ be their lengths, $w=(t,f)$ the total turns, and $K=(k,q)$ the signed curvatures, in arms-first order. Thus
$$
 q_i=-p_i,\qquad k_i=q_i-q_{i-1},\qquad
 t_i=d_i k_i,\quad f_i=l_i q_i.
$$
Write $z=(x,w,K)$. On these 36 variables the residual $\mathcal F$ of 2425 uses six outer areas, six side-coordinate matches and 24 turning and pressure equations. At the reference root it has invertible derivative, by the verified $\|I-C D\mathcal F\|_\infty<1/4$ of [2425, §2](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/theorem.md).

## 2. Passing the kernel from the full system to the reduced one

Take a vector $Y$ in the kernel of the full shooting Jacobian and follow the line $X(u)=X(0)+uY$ at **fixed** rectangle and masses. Every full-system residual is $O(u^2)$. The notation $\simeq$ below means equality up to $O(u^2)$, preserved under addition, multiplication of bounded quantities and smooth substitutions on a neighborhood of the reference. We do not assume a family of exact solutions with velocity $Y$.

Use the positive wall tangent and inward normal as the local frame at $T_i$. The initial arm angle is $\simeq\pi/2$ in this frame by the tip equation. Hence the vertex height above that wall is $\simeq h_i=d_i\sin(t_i)/t_i$, continuously defined at zero. At $V_i$ the outgoing cycle angle is $\simeq\pi/6+t_i$ by the triple equations. At $V_{i+1}$ its terminal angle in the **next** wall frame is $\simeq-\pi/6+t_{i+1}$. The frame change is zero for caps $i=0,3$ and $\pi/2$ for the other four intervals. The angle lifts at the reference therefore give
$$
 f_i+t_i-t_{i+1}\simeq\delta_i,\qquad
 \delta_i=\begin{cases}-\pi/3&i=0,3,\\ \pi/6&\text{otherwise}.\end{cases}
$$
There is no ambiguity by full turns in this local linearization. The other 18 pressure and turn relations hold identically by definition of $z(u)$.

Integrating the cycle tangent and using the endpoint equations now gives $V_{i+1}-V_i\simeq (X_i,Y_i)$ in frame $i$, where
$$
 (X_i,Y_i)=l_i\int_0^1 T\!\left(\pi/6+s\delta_i+(1-s)t_i+s t_{i+1}\right)\,ds
$$
and $T(\theta)=(\cos\theta,\sin\theta)$. Put $M_i=h_i+Y_i$ and $N_i=h_{i+1}+X_i$. At every corner interval the coordinates relative to that corner in frame $i$ are
$$
 V_i\simeq(-N_i,h_i),\qquad V_{i+1}\simeq(-h_{i+1},M_i).
$$
For a cap the two heights match with the stated error and the projected feet are separated by $X_i$ to that error. Summing along each side yields exactly the six reduced relations to the required order:
$$
 M_0\simeq h_1,\quad M_3\simeq h_4,\quad
 M_5+X_0+N_1\simeq1,\quad M_1+N_2\simeq1,\quad
 M_2+X_3+N_4\simeq1,\quad M_4+N_5\simeq1.
$$

For areas one may join each integrated arc's actual endpoint to the assigned one by a segment of length $O(u^2)$. Its Green integral is $O(u^2)$, and changing the chord endpoint in (3) costs $O(u^2)$ as well. Thus in the area computation one can replace the arms by the perpendiculars through their endpoints and add the signed corrections $a_{i+1}-a_i$ where
$$
 A(t)=\frac{t-\sin t\cos t}{2t^2},\qquad a_i=d_i^2A(t_i),\qquad A(0)=0.
$$
This is the arm integral in [2425, coverage §3](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/coverage.md): initial angles, terminal points and chord displacements used there differ here only by $O(u^2)$. Replacing the reversed cycle arc by its chord subtracts $g_i=l_i^2 A(f_i/2)/2$. The remaining chord polygon has area $\simeq(h_i+h_{i+1})X_i/2$ in a cap and $\simeq M_iN_i-X_iY_i/2$ in a corner by the coordinates just obtained. Hence the six area residuals of 2425 are also $O(u^2)$.

It follows that $\mathcal F(z(u))=O(u^2)$, so $z'(0)=0$ by the reduced nonsingularity. This already fixes all length and normalized pressure derivatives, and the initial-angle derivatives by the wall and triple equations. Every vertex belongs to at least one corner pair. The corner coordinates therefore fix all vertex derivatives at zero, and reversing the arm displacements fixes the tip derivatives too. Thus $Y=0$, proving full nonsingularity. Transport the argument by rectangle symmetries at the square and relabeling to all base minimizers. The corollary now follows from the general theorem, including its independent topology and localization steps.

## 3. Numerical dependencies

|Packet|SHA-256 of its theorem.md|SHA-256 of its numbered manifest|
|---|---|---|
|2406|`13fd352dab48ed328cd78e50fbc573ef52bfa155eae2f4d582eb980bc4e936db`|`ff6c41c60c734fc090d3d0dec4e355c6dcc22fe4041d18c68b4d755f8b567757`|
|2418|`afde0215cbb576df26439e48f6f09f6c40c1ba32f2ac9875a841ea601943a4f4`|`96bb2af0ac92f305532b5fb06c6af34b70c9c8dee64759a017740b8115733eb9`|
|2425|`ef07e56d66d98b4dddbeee3c9096c287977f4557335eb9277c8eb0c800003c67`|`2dca46329f02805ebcbfca7f0771062f2081838ed5f5cc2f857ad2dbbdaad2c1`|

The reduction of the Jacobian kernel is analytic and requires no new numerical solver. The inputs have their own verification procedures; in particular the derivative bound is a proved statement of 2425, not an inference from uniqueness of a root.
