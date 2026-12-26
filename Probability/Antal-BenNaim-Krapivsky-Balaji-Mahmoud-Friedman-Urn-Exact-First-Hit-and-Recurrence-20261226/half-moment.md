# All-order subcritical Friedman crossover completion

**Review status:** Internally audited mathematics; original frozen source SHA256 `36955d562a64c7d6d5604c42139fa17a36ad557fbc91407042ef87a6d35eb9e0`. No external peer review or settled priority.
26 December 2026. Companion to exact 8985B all-initial-imbalance manuscript `Friedman-Opposite-Reinforcement-Urn-All-Initial-Imbalance-Scales-Crossover-First-Passage-Laws-and-Moment-Asymptotics-Companion-20261226.md`, independently cold mathematical PASS by probability worker, who additionally independently supplied the borderline argument below. This is one program, not a separate novelty claim. Same source/priority caveats as predecessor.

Assume d=o(√s), d≥1 and parity d=s mod 2; T elapsed tie time. The predecessor gives exact rare moment constants for 1/2<q<3/2. For 0<q<1/2, the typical-scale convergence extends to each qth moment: if d→∞ then E(T/d²)^q→ E L^q=2^(−q)Γ(1/2−q)/√π, where L is the unit-start Brownian hitting time; if d is fixed, E T^q→ E H_d^q, with H_d the analogous symmetric simple walk hitting time. Indeed predecessor's all-time variance V≥ct and survival formula give P(T>t)≤min(1,Cd/(1+t)^1/2); after rescaling by d² the tail is dominated by min(1,C u^−1/2), likewise for fixed d without scaling. Tail-integral dominated convergence applies.

At q=1/2,
 E √T ∼ (d/√(2π)) log(s/d²),
including fixed d. Proof: fix K≥2 and ε∈(0,1), and use the central interval Kd²≤t≤εs. At integer t in this interval, the predecessor's exact variance gives uniformly 4V/t=1+O(ε+1/s+d²/s²), uniformly in e. The standardized mean at target floor((s+t)/2) is uniformly O(d/√t+1/√t)≤C/√K; the uniform Fourier LLT error tends to zero as K→∞ (since t≥Kd²≥K). Thus
 P(T>t)=(1+O(ε)+η_K+o_s(1)) d √(2/π) /√t,
where η_K→0 denotes a two-sided relative error; prefactor (s−1)/(s+t−1)=1+O(ε). Floor changes contribute relative O(1/K). The exact identity E√T=(1/2)∫_0^∞ t^−1/2 P(T>floor t)dt gives on this interval a contribution asymptotic within the same relative error to d/√(2π) log(εs/(Kd²)). Earlier t<Kd² contribute O(√K d) via survival ≤1. Later t>εs contribute O_ε(d) using C ds/[(s+t)√(1+t)] from exact formula, since integral over t>εs bounded by Cd∫_ε^∞ du/[u(1+u)]. With s/d²→∞, divide by d log(s/d²), first take s→∞, then K→∞ and ε↓0. This proves the exact coefficient. For q≥3/2 all moments infinite at every fixed initial state by parent tail theorem.

Consequently all positive moment orders in the three initial-imbalance regimes are now determined, including the distinct rare/typical transition. No external verification or first claim; no additional publication count.
