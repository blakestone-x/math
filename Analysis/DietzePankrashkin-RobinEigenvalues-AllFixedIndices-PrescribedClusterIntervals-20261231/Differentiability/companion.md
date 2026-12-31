# Everywhere differentiable Lipschitz Robin cluster intervals, smooth away from a single point in the plane

**Companion to** [Exact prescribed cluster intervals for all fixed attractive Robin eigenvalues](../paper.pdf), frozen source `proof.md` (SHA256 d4ae2b325ef3c9463e1be61b4b8c72c241ee4aa996b465c7acc231c01ab27cdf). It modifies only the baseline-family construction and the horizontal placement; all form comparisons, upper/lower bounds, min-max and dimensional rotation in the base proof remain as stated.

**Theorem.** For any 1≤B≤A<∞, there is a bounded simply connected planar Lipschitz domain with everywhere differentiable boundary and C∞ boundary except possibly at one point such that the normalized attractive Robin eigenvalues λ_j(−b)/b² have exact cluster interval [−A,−B] for every fixed j, including common subsequences converging to each prescribed constant for all fixed j. If A>1, our constructed boundary cannot be C¹ by Daners–Kennedy arXiv:0912.0318 Theorem 1.1; in the A=B=1 case a smooth disk suffices. The d-dimensional rotational construction gives an everywhere differentiable bounded connected Lipschitz boundary for all d≥3 (the exceptional locus can then be a sphere). Dietze–Pankrashkin arXiv:2412.04061, Theorem 1 and §3.2, already construct a bounded nonconvergent example smooth except one point. We claim no priority for that regularity class alone; our additional assertion is everywhere differentiability and full simultaneous prescribed cluster intervals, including B>1.

## 1. Smooth baseline family when B>1

For each m≥1 choose ε_m>0 decreasing to zero. Use the directly credited rounded-wedge block from Dietze–Pankrashkin Lemma4 and Cor7 at angle θ_B=arcsin(B^{-1/2}), with smooth graph H_m on (−M_m,M_m), zero near the sides, slope ≤sqrt(B−1), and one test w_m in the mixed Dirichlet-side form domain supported in a bounded vertical interval (cut vertically after choosing it if necessary). Its Rayleigh quotient at attractive parameter −1 is ≤−B+2ε_m. Let P_m=∫|∇w_m|²/∫|w_m|² and T_m=∫_{top}|w_m|²/∫|w_m|². The normalized quotient at attractive parameter −s is (P_m−sT_m)/s² and is continuous at s=1. Choose a fixed number r_m>1 so close to 1 that this quotient is ≤−B+3ε_m for every 1≤s≤r_m. Each scaled copy of the strip has uniform lower bound −B b² at every attractive parameter −b from vertical slicing, independent of the chosen trial.

Choose radii R_m→∞ strictly increasing, with R_m≥m, so rapidly (and independently of R_{m+1}) that

  2 m M_m R_m^{-1} r_m/(r_m−1) ≤ 2^{-4m-20},

and that the max absolute height of the scaled graph and depth of the entire scaled test support at scale R_m^{-1} are at most 2^{-4m-20}. This is possible since M_m,r_m and w_m were chosen first and are finite. The choices for different m are compatible by taking R_m larger also than R_{m-1}+1.

For m fixed, form the finite geometric grid

  b_{m,k}=R_m r_m^k,  k=0,1,…,K_m,
  K_m=floor(log(R_{m+1}/R_m)/log r_m).

For each k put m disjoint horizontal copies of the block H_m, scaled by c_{m,k}=1/b_{m,k}, into the graph. All these copies together constitute baseline group m. Its total horizontal width is at most

  2m M_m sum_{k=0}^{K_m} 1/(R_m r_m^k)
  ≤ 2m M_m R_m^{-1} r_m/(r_m−1) ≤ 2^{-4m-20}.

Each graph height and scaled test depth in this group also obeys the same bound by monotonic decrease of c_{m,k}. This bound does not depend on R_{m+1}, permitting the preceding induction.

For any b∈[R_m,R_{m+1}) there is integer k=floor(log(b/R_m)/log r_m), with 0≤k≤K_m, satisfying 1≤bc_{m,k}<r_m. The m copies at that k give disjoint trials in the bounded domain, of normalized quotient at most −B+3ε_m. Therefore for each fixed j and all sufficiently large b (the corresponding band index m tends to infinity), min-max yields limsup_{b→∞} λ_j(−b)/b²≤−B. It holds over the *entire* tail of parameters, not only a subsequence. At all b every baseline strip individually has ground form at least −B b² by its slope bound, so baseline strips cannot worsen the lower peak estimate of the base proof.

For B=1 no baseline family is needed; disjoint flat normal-exponential trials already provide the upper bound. If A=B>1 the oscillatory family of the base proof can be retained (constant t_n=A) or omitted, because the baseline gives global upper and lower limits equal to −B.

## 2. Place both families so the accumulation point is differentiable

Use the oscillatory groups n of base §2 with a stronger width/height/test-depth budget 2^{-4n-20}. Such constraints can simply be included in the finite upper bounds on c_n already imposed in that proof. The same budget was installed for baseline groups m above. Place oscillatory group n entirely inside a horizontal box [2^{-2n}, 2^{-2n}+2^{-4n-19}] and baseline group n in [2^{-(2n+1)}, 2^{-(2n+1)}+2^{-4n-19}]. These boxes are pairwise disjoint. In each finite group, pack each given strip side by side; because each graph vanishes in a neighborhood of its vertical sides, all gluing points and the endpoints of each occupied horizontal box remain smooth. Set the total graph to zero on all remaining horizontal points, in particular on the negative half-line and at 0. All true gradients of its pieces have magnitude ≤sqrt(A−1), proving the global Lipschitz property by gluing across the countably many disjoint intervals (or via the absolute-continuity definition and summing lengths).

Away from 0 only finitely many groups intersect any compact sufficiently small neighborhood, so the graph is C∞ there. For x in either box at level n, |H_total(x)|≤2^{-4n-20} and x≥2^{-(2n+1)}. Thus |H_total(x)/x|≤2^{-2n-19}→0 as x→0. On gaps the quotient is zero. The graph is everywhere differentiable, with derivative at zero exactly zero. Its derivative need not be continuous there; indeed A>1 contradicts the C¹ first-order limit, even when A=B.

The base construction's smooth bounded cap can be chosen around this much smaller graph region, with all scaled trial supports well inside its common neighborhood with the unbounded graph domain; all copies are separated by vertical artificial lines, with Dirichlet conditions for trials and Neumann bracketing for lower bounds, and flat remaining intervals use the same elementary −b² inequality. Relative to the base proof's peak b_n, every baseline strip has lower bound −B b_n² (no matter its own scale), while all rounded oscillatory strip bounds and trial supports remain as before. The IMS argument therefore still proves the same global and peak lower estimates, and the uniform baseline trials replace the triangular-corner argument for the global upper estimate. Thus every fixed index has the same exact scalar cluster interval and all diagonal joint subsequences from the base proof. Smoothness and differentiability of this planar boundary follow from its local graph at zero and smooth cap elsewhere.

In higher dimension, use the base proof's rotation with r bounded away from zero. Smooth polar charts preserve differentiability of the local graph; non-C∞ points lie on the rotated copy of the sole planar accumulation point, a sphere. The weighted-form comparison with bounded shifts and the fixed-j min-max trace estimate are unchanged. The universal necessary classification from base §6 likewise remains unchanged. No statement about C¹ regularity, higher-dimensional one-point singular sets, curvature integrability, or j growing with b is made.
