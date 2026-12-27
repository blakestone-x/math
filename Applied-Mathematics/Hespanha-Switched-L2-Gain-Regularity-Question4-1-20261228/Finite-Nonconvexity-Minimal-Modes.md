# Finite-valued nonconvex dwell-time gain, even uniformly stable and each mode minimal

Independently internally audited mathematical theorem. Companion to `Hespanha-Chitour-Mason-Sigalotti-Switched-L2Gain-Question4-1-Exact-TwoDimensional-ThreeHurwitzMode-DwellStep-Discontinuity-LocalLipschitzStable-Review-20261228.md`. Source J. P. Hespanha, Problem4.1, *L2-induced gains of switched linear systems*, Blondel–Megretski open-problems book (2004), printed p133 Question3 expressly asks whether dwell-time gain g convex, smooth or continuous, https://dcn.nat.fau.eu/wp-content/uploads/UnsolvedProblems_-BlondelMegretski_2004.pdf physical pp147–149. All mode matrices Hurwitz, piecewise constant signal consecutive switch times at least τ apart, zero initial state, g:[0,∞)→[0,∞]. Chitour–Mason–Sigalotti IEEE TAC62 (2017), DOI10.1109/TAC.2016.2593678, arXiv1509.03818 §V leaves gain regularity open beyond right-continuity; their prior Example31 concerns hidden-state stability, not convexity claim. Classical L² convolution, controllability/observability and block estimates credited. Targeted current exact source/author+dwell-time nonconvex gain/convexity question and specialty indexes, repo exact source query no matching counterexample; priority provisional. This negative answer is **finite-valued throughout**, not the separate extended-real discontinuity at infinity boundary, and can even satisfy each-mode minimal realization, hence remains within stronger prior class. No physical hardware or deployment claim.

## 1. Explicit base three modes

State (a,b)∈R², scalar input u, scalar output y, fix K>0, L≥1. No direct feedthrough. Three modes:
 I (loading):  a'=−a+u, b'=−L b, y=0.
 S (silent transfer): a'=−a, b'=−b+K a, y=0.
 O (output): a'=−L a, b'=−b, y=b.
Every mode Hurwitz, all coefficients nonnegative offdiagonal; all switching homogeneous dynamics uniformly exponentially stable, without any dwell requirement. Indeed for any t≥s, |a(t)|≤e^{−(t−s)}|a(s)| and |b(t)|≤ e^{−(t−s)}(|b(s)|+K(t−s)|a(s)|), by scalar variation formulas and damping≥1. Thus ||Φ||≤C e^{−(t−s)/2}. For zero initial controlled solution |a|≤e^{-·}1_{·≥0}*|u|, |b|≤K e^{-·}*|a|, ||y||₂≤K||u||₂ for arbitrary switching. So gain g_L finite at all τ including zero.

Define β(τ)=max_{t≥τ} K t e^{-t}, explicitly K/e for τ≤1, Kτ e^{-τ} for τ>1. For every fixed τ0>0 and L≥1, ε=e^(−Lτ0)<1,

$$\frac{\beta(\tau)}2\le g_L(\tau)\le\frac{\beta(\tau)+2K\varepsilon}{2(1-\varepsilon)^2},\qquad \tau\ge\tau_0.\tag{1}$$

Thus uniformly τ≥τ0 the finite gains converge as L→∞ to β(τ)/2 (constant then decreases, hence nonconvex). We give explicit finite rational instance after proof.

## 2. Lower bound exact supremum

Start in I for T≥τ, with unit-norm input chosen proportional to e^{−(T−s)} on [0,T], then u=0 forever. Then b(T)=0 and a(T)=sqrt((1−e^{−2T})/2) by exact controllability integral. Switch to S for t≥τ, whose flow sends b to K t e^{−t} a(T). Then O forever, measured b decays at rate1 independently of a, with output L² norm b_enter/√2. Choose t maximizing β(τ) (positive τ0), T→∞. All switches separated by at least τ and first mode duration unconstrained or constrained both valid. Sup gain≥β(τ)/2. 

## 3. Uniform upper bound with arbitrary sequences of blocks

For any σ and L² input, ignore input outside I since B=0 there. Starting zero state, before first I no state/no output, so ignore initial silent/output stretch. Decompose the remaining signal into successive blocks as follows: an **input block** starts at I and contains only I/S until the first O; an **output block** starts at that O and contains only O/S until next I; repeat. Each completed input/output block pair has ≥1 I and ≥1 O interval. Consecutive identical modes are merged. If final input block never reaches O it gives no subsequent output and can be ignored; if final output block lasts forever, use same estimates there. Infinite count handled by finite prefixes/passage to nonnegative sums. For a final truncated observation horizon, if first O is incomplete then no later S in observed block, so estimates still hold. These definitions permit arbitrarily many intermediate I/S or O/S switches, not just one per stage.

Write a_j=|a|, b_j=|b| at start of input block j and u_j=||u||_{L²(I times of block j)}. First pair starts zero, a_1=b_1=0. Define A_j=a_j+u_j/√2. Throughout input block a solves a'=-a+1_I u. Hence |a|≤A_j by Cauchy–Schwarz with e^{-t} kernel L² norm1/√2. Also b damping at least 1, source ≤K |a| only in S, so |b|≤b_j+K A_j throughout.

Consider the last I interval before reaching first O. It has complete length ≥τ≥τ0, except possibly the very first interval of the entire signal (if source only bounds spacing between consecutive actual switches). In that exception b at start is exactly0 and remains0 in I, so same bound holds. At the end of last I,
 |b|≤ε(b_j+K A_j).
After last I and before first O there is either no S, or exactly one complete S interval of length t≥τ (all equal adjacent modes merged). In S, b(end)=e^{−t}b(start)+K t e^{−t}a(start), so at entry to output block,
 |a_e|≤A_j,  |b_e|≤ε b_j+(β(τ)+Kε)A_j.                (2)
If no S, second term β unneeded but upper bound still correct.

In output block a obeys damping ≥1, with no input. The first O interval of that block, before any subsequent S or next I, is complete of length≥τ≥τ0 (unless it lasts forever, or truncated horizon observes no further S/next I, which only simplifies). Thus all a remaining after first O is bounded by εA_j times e^{-time since end of first O}. No transfer forcing of b occurs in first O. Throughout output block b damping exactly1 (both O and S); homogeneous b contribution from entry to measured output norm ≤|b_e|/√2, since y equals b in O only. Forced b from later S has L² norm ≤K ε A_j/√2 by stable convolution L1 norm1 acting on tail a with L² bound ε A_j/√2. Hence output block norm y_j satisfies
 y_j≤[ε b_j+(β(τ)+2Kε)A_j]/√2.                        (3)
Similarly at start of next input block, if any, a_{j+1}≤ε A_j, and |b_next|≤|b_e|+K ε A_j≤ε b_j+(β+2Kε)A_j. These bounds use no assumption on number of intervening O/S switches beyond first O completing. For final infinite O interval the forced term zero. 

Let U=(Σ u_j²)^1/2≤||u||₂. From recurrence for a (nonnegative) with a_1=0, discrete convolution bound with kernel ε^k gives
 ||(a_j)||_{ℓ²}≤ε U/[√2(1−ε)], 
 ||(A_j)||_{ℓ²}≤U/[√2(1−ε)].
From b recurrence b_1=0,
 ||(b_j)||_{ℓ²}≤(β+2Kε)||A||_{ℓ²}/(1−ε).
These inequalities apply to every finite number of completed pairs, with recurrence extending by zero inputs for bound or merely truncating sums; no circular assumption of finite ℓ² norms. Then (3), add squared output norms on disjoint blocks and use triangle inequality in ℓ²:
 ||y||₂≤(ε||b||+(β+2Kε)||A||)/√2
       ≤(β+2Kε) U/[2(1−ε)^2].
Together with lower bound proves (1).

## 4. Exact finite nonconvexity with rational coefficients

Set K=1,L=40,τ0=1/4, ε=e^{−10}<2^{-10}=1/1024. Choose x=1/4, t=3/4, z=4, so t=(13/15)x+(2/15)z. β(x)=β(t)=e^{-1}, β(z)=4e^{-4}. By (1),
 g_L(t)−(13/15)g_L(x)−(2/15)g_L(z)
 ≥ e^{-1}/2 −[(13/15)e^{-1}+(8/15)e^{-4}+2ε]/[2(1−ε)^2].
Elementary exact inequalities 2<e<3 imply
 (2/15)(e^{-1}−4e^{-4})=(2/(15e))(1−4/e³)>1/45.
Subtracting normalization loss and 2ε costs at most4ε<1/256 (since e^{-1}<1, ε² term positive). The numerator of difference thus >1/45−1/256>1/64 (equivalent to 256>225). Divide by 2(1−ε)^2<2 yields strict convexity violation margin >1/128. No numerical approximations, all modes rational. Entire g finite and uniform exponential stability already established; so this is a direct negative answer to convexity even restricting finite-gain domain. 

## 5. Strengthen to each mode controllable and observable

Base modes individually unobservable or uncontrollable. To show this is not the source of nonconvexity, keep all A unchanged with K=1,L=40, and change scalar input/output B,C rationally, with δ=10^{-4}=1/10000:
 I: B=(1,δ)^T, C=(δ,δ).
 S: B=(δ,0)^T, C=(0,δ).
 O: B=(δ,δ)^T, C=(δ,1).
Both I/O diagonal A have two distinct eigenvalues with each B,C component nonzero, so controllable and observable 2×2 checks by determinant. S A=[[-1,0],[1,-1]], [B,AB] determinant δ²≠0, [C;CA] determinant −δ²≠0. Thus **all modes minimal** in ordinary linear-system realization sense; no state disappears. Uniform stability unchanged by modifying B,C. New mode gains all finite (uniform in τ) from uniform causal state solver.

Prove uniform perturbation bound explicitly. For any σ, baseline causal state solver G_σ maps an arbitrary vector forcing f=(f1,f2) to zero-initial x solving x'=A_σ x+f. Since both diagonal dampings≥1, ||a||₂≤||f1||₂, ||b||₂≤||f2||₂+||a||₂. Consequently ||x||₂≤sqrt(||f1||₂²+(||f2||₂+||f1||₂)²)≤2||f||₂, by triangle in R² or matrix norm bound. This is uniform all signals irrespective τ. Baseline multiplicative input/output operators B_σ,C_σ each norm≤1; modified B',C' differ each by at most√2 δ. For every σ,
 ||C' G_σ B'−C G_σ B|| ≤||C'−C||·||G||·||B'||+||C||·||G||·||B'−B||
 ≤4sqrt(2)δ+4δ² ≤8δ.
Thus induced gain difference ≤8δ for each τ by supremum over same signals and inputs. Convexity difference at three points can decrease by at most 16δ=16/10000<1/128. Strict violation survives. Therefore explicit finite rational 2-state 3-mode scalar input/output switched system with **uniform exponential stability even under arbitrarily fast switching, each mode controllable and observable, and finite gain at all dwell times** has nonconvex function g(τ). 

Conclusion: Problem4.1 Question3 convexity fails even in a particularly regular finite-dimensional model; companion separately disproves extended-real continuity at critical threshold when some silent modes invisible and proves local Lipschitz on uniformly stable positive-dwell regions. Nothing here asserts finite-to-finite discontinuity or nonsmoothness for the each-mode minimal uniformly stable instance (nonconvex alone). No priority guarantee or public edits.