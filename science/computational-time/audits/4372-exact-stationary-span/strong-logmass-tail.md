# Strong stationary logarithmic additive-mass tail

Use the same parity-lattice critical twins and established uniform short-block front bounds from 4318 mass.md (https://github.com/blakestone-x/math/blob/eadb2527074a6931af2a5c827cf21a704ebcd4d2/science/computational-time/audits/4318-stationary-weighted-depth/mass.md). The result strengthens its O_P(log L) bound to a polynomial-failure tail beyond a suitably large C log L. No tight O(1) upper logarithmic moment of Wrel/L² follows alone.

Let integer L=log₂ N (not necessarily integral), Y_t=log₂ Wrel(t), Wrel(t)=sum 2^{X_i(t)-F_t}, so 0≤Y_t≤L deterministically. Fix t0=floor(L²/(B ln L)) with B from 4318, and consider arbitrary initial selected cloud, F_old arbitrary. The uniform block estimates in 4318 yield:
(i) P(F_{t0}-F_0<−C ln L | initial cloud)≤O(L^-12) (enlarge C for fixed B), from the amplified single top ancestor and rank embedding.
(ii) for all actual Y_0≥A ln L, P(F_{t0}-F_0<Y_0/4−2|initial cloud)≤ 2^{-cY_0}+exp(−c 2^{Y_0/4} L^{-D}/(1+7t0)) with fixed positive c,D; this is its selected high mass argument choosing λ=Y_0 exactly; harmless integer rounding constants absorbed. By taking A large, bound ≤O(L^-10) uniformly over high Y_0 up to L.
(iii) P(log₂(Wabs(t0)/Wabs(0))>C_1 ln L| initial cloud)≤L^-10 for suitably large C_1, since selected raw mass is nonnegative supermartingale.

On the simultaneous good event at each block, exact equality Y_{next}=Y_old+log₂(Wabs(next)/Wabs(old))−(F_next−F_old) gives, with C_2 fixed,
 Y_next ≤ 3Y_old/4+C_2 ln L if Y_old≥A ln L;
 Y_next ≤ (A+C_2) ln L if Y_old<A ln L.
Hence in both cases Y_next≤3Y_old/4+C_3 ln L with C_3=A+C_2. Uniform conditional probability of failure ≤C L^-10, irrespective of starting state. Iterate k=ceil(C_4 ln L) blocks, choosing C_4 large to ensure (3/4)^k L≤1. A union bound on each block's conditional failure probability, using tower property at actual deterministic block starts, gives with probability at least 1−CkL^-10
 Y_{k t0} ≤ (3/4)^k L + C_3 ln L ∑_{j=0}^{k−1}(3/4)^j ≤ 1+4 C_3 ln L.
By stationarity Y_{kt0} has same law as Y_0. Therefore a constant C_5 satisfies
 P(log₂ Wrel>C_5 ln L) = O((ln L)L^-10).
In particular E[Y_0 1_{Y_0>C_5 ln L}]≤L *P = O((ln L)L^-9). This uses the actual uniform finite-block front bounds, not an iteration of qualitative stationary convergence errors.

Together with tightness of Q=Wrel/L² and any new polynomial failure bound for a typical cloud property, exceptional-start contributions of log_+Q where that property fails vanish: split at Y≤C_5 ln L, where log_+Q≤C_5 ln L, versus the stated negligible tail beyond. A full uniform integrability argument for log_+Q still needs an integrable conditional terminal-front lower tail on the remaining (typical) starts.


Independent audit verified the 4318 uniform high-mass and single-top lower-front estimates and the finite-block stationary iteration; no quantitative typicality assumption was used.
