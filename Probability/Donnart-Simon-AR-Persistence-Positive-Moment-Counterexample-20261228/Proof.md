# Every nonunit positive AR feedback admits a smooth symmetric non-moment persistence law

Independently internally audited strengthened theorem. Same research program as the earlier four-prefix example; no duplicate named problem or external priority guarantee.

## Source, prior and scope

Titouan Donnart and Thomas Simon, *Persistence probabilities of autoregressive chains with continuous innovations*, arXiv:2604.05670v1 (7 April 2026), https://arxiv.org/pdf/2604.05670 . Equations (1),(2) define Z_0=0, Z_n=θZ_{n−1}+X_n and p_n(θ)=P(Z_1≥0,...,Z_n≥0), p_0=1. After Proposition 8 (which proves an exact moment/spectral series for symmetric bi-exponential innovations and cites the earlier uniform-innovation series), the authors explicitly ask on printed p24, Eq.26, whether the same Stieltjes moment representation holds for general continuous innovations for θ≠1. It would yield p_n(θ)=E T^n for a random variable T∈[0,1]. The primary source specifically discusses θ∈(0,1) and reciprocal 1/θ; no log-concavity condition imposed on the exploratory question. Our negative answer covers **every positive θ other than one**, with a law that can even fail at both reciprocal parameters simultaneously. We do not address negative coefficients, which are treated in a separate question in the source. The θ=1 symmetric continuous case is instead known by the Sparre Andersen/Baxter–Spitzer factorization (source p24); it has the arcsine Hausdorff moment law, not a counterexample.

Source-specific positive-feedback exact searches and the prior author's source review did not identify an earlier proof of this full positive phase; exact current repo query 2604.05670 was empty at program start. WRS-P009297 (Dec14 2026), *Negative autoregressive feedback: divisible persistence tails and nonmonotone finite-time survival*, https://worldresearchstate.com/research/papers/WRS-P009297/v/1/ is an important nearby prior record; the full text did not resolve in the available search (title/abstract scope negative), so priority cannot be certified. Source uniform (Alsmeyer–Bostan–Raschel–Simon Adv.Appl.Math.150 (2023), arXiv:2112.03016) and bi-exponential positive laws are credited and unchallenged. This proof relies only on sign margins and Cauchy–Schwarz, not on any unproved spectral or prior result.

## Universal reciprocal-pair theorem

For every β∈(0,1) there is a symmetric, bounded, nondegenerate, infinitely differentiable compactly supported density on R whose persistence sequence is not the moment sequence of any nonnegative random variable, both for θ=β and θ=1/β. In particular there is a smooth continuous counterexample to the source Eq.26 at every θ>0, θ≠1. A different innovation law is allowed as β varies.

Choose any
\[
 \beta<a<\min(\beta+\beta^2,1).
\]
This is possible, since β<1 and β²>0. Choose δ>0 strictly smaller than every member of the following finite positive list:
\[
 a,\quad (1-a)/2,\quad
 (a-\beta)/(1+\beta),\quad
 (\beta+\beta^2-a)/(1+\beta+\beta^2).
\]
Let C be uniform on the four latent centers −1,−a,a,1. Independently of C choose U with any symmetric smooth probability density supported in [−δ,δ] (e.g. a standard compact smooth bump), and set X=C+U. Use independent copies for all times in the AR recursion. The law is symmetric, smooth, compactly supported and atomless, all four support intervals pairwise disjoint and disjoint from 0. Sign of X equals sign of C. We analyze only time prefixes of length at most three, all signs strictly bounded by our inequalities; no asymptotic approximation.

For θ=β, if X_1<0 the path fails immediately. If X_1>0 and X_2<0, then
\[
 Z_2=\beta X_1+X_2\le \beta(1+\delta)-(a-\delta)<0.
\]
If both X_1,X_2 positive, Z_1,Z_2 positive. Thus p_1=1/2 and p_2=1/4. Every path with positive first three signs survives, of probability 1/8. Additionally the disjoint latent word (C_1,C_2,C_3)=(1,1,−a) of probability 1/64 survives: first two steps positive, and
\[
 Z_3=\beta^2 X_1+\beta X_2+X_3
 \ge \beta^2(1-\delta)+\beta(1-\delta)-(a+\delta)>0.
\]
Consequently p_3≥1/8+1/64. If p_n=ET^n with p_0=1, even allowing arbitrary T with finite second and third moments, Var(T)=p_2-p_1²=0 forces T=1/2 a.s. Hence p_3=1/8, impossible.

For θ=1/β, again a negative first sign fails immediately. But every positive first sign guarantees a positive second step, regardless of X_2, since
\[
 \beta Z_2=X_1+\beta X_2\ge (a-\delta)-\beta(1+\delta)>0 .
\]
Thus p_1=p_2=1/2. The disjointly specified latent word (C_1,C_2,C_3)=(a,−1,−1), of probability 1/64, survives the first two steps but fails the third:
\[
 \beta^2 Z_3=X_1+\beta X_2+\beta^2 X_3
 \le a+\delta-(\beta+\beta^2)(1-\delta)<0.
\]
Therefore p_3≤1/2−1/64. If a nonnegative T had these moments, Cauchy–Schwarz of T^{1/2} and T^{3/2} would require (ET²)²≤ET·ET³, i.e. p_3≥1/2. Contradiction. In the more restricted Hausdorff case T∈[0,1], one could instead use E[T(1−T)]=0 to force T supported on {0,1}, again p_3=1/2.

The source Eq.26 representation implies equality of the moment coefficients by the absolutely converging geometric series near z=0. Hence it is impossible at both parameters. The construction is uniform in jitter, with strict inequalities also stable under sufficiently small perturbation of the two parameters or support endpoints (each chosen β separately). No single law claimed to refute every β at once. For any θ>0 other than one, take β=min(θ,1/θ). The excluded θ=1 symmetric atomless class does have the known arcsine moment property; at θ=0 the Bernoulli survival sequence of iid signs equals 2^-n, a point mass at 1/2, so this positive phase boundary is sharp in parameter range for existence of a symmetric continuous counterexample.

## Earlier explicit four-prefix companion and independent replay

The earlier candidate Donnart-Simon-Persistence-Eq26-Exact-PositiveFeedback-Symmetric-Atomless-HausdorffMoment-Counterexample-Review-20261228.md (7154 bytes) uses θ=1/5 and centers ±5,±21 with jitter ±1/100. It exhibits a specifically shifted Hankel violation p_2p_4−p_3²<0, not just variance. An independent exhaustive all-word enumeration, reading base-four digits directly rather than maintaining a survivor-state list, gives for n=1,2,3,4 respectively survivor counts 2,4,9,20, and minimum absolute integer tested prefix margin conditional on preceding survival 5,4,1,10. The scale is 5^{n−1}, so the smallest unscaled margin 1/25 exceeds every jitter accumulation ≤1/80. Thus p_n=1,1/2,1/4,9/64,5/64 and p_2p_4−p_3²=−1/4096 exactly. A minimal independent replay is:

    const C=[-21n,-5n,5n,21n];
    for(let n=1;n<=4;n++){
      let survivors=0,minMargin=null;
      for(let i=0;i<4**n;i++){
        let y=0n,ok=true;
        for(let j=0;j<n;j++){
          y+=5n**BigInt(j)*C[(i>>(2*j))&3];
          if(j===n-1){
            let a=y<0n?-y:y;
            if(minMargin===null||a<minMargin)minMargin=a;
          }
          if(y<=0n){ok=false;break;}
        }
        if(ok)survivors++;
      }
      // survivors: 2,4,9,20; minMargin: 5,4,1,10
    }

Its own proof is correct and distinct explicit quantitative witness in this same program. The new theorem needs no enumeration. This audit of the earlier result is independent, and the universal reciprocal-pair argument requires separate cold review before release. No additional named result count for the companion or priority assertion.
