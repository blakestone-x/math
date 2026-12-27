# Sharp microcanonical radial-refresh angular constant: exact scalar route obstructions

This note records failed proposed scalar lower bounds for the exact C_d variational constant in Mischler-Mouhot-Kac-Microcanonical-HardSphere-Fisher-Information-AllDensities-ArbitraryRadialRefresh-Exact-NecessarySufficient-Sphere-Threshold-PriorAware-Review-20261228.md. It neither changes that theorem nor settles C_d. No priority claim.

For a positive unit-mean random variable q, set u=E[q/(1+q)], D=2−4u, H=2D/(2+D)=(1−2u)/(1−u). In angular setting J=E[(q+1)|∇log q|²].

## 1. Direct transformed Poincare barrier

Let F(q)=2sqrt(1+q)+log((sqrt(1+q)−1)/(sqrt(1+q)+1)), so F'(q)=sqrt(1+q)/q and J=E|∇F(q)|². If Var(F(q))≥4H uniformly over positive scalar q with mean1, sharp sphere Poincare would give C_d=4(d−1), matching linear upper. This scalar inequality is false.

Exact two-point law: q=8 with probability 1/176, q=24/25 with probability175/176, mean1. Compute u=31/63, H=1/32, and F(8)−F(24/25)=16/5+log3. Thus

 Var F=175/176² (16/5+log3)²
       <175/176²(22/5)²=3388/30976<1/8=4H.

Here log3<6/5 follows e^(6/5)>3 by first four nonnegative Taylor terms. All comparisons rational. Taking q as these two constants on a spherical cap of measure1/176 and complement and approximating the indicator smoothly, maintaining positivity and normalizing mean, transfers the scalar inequality failure to smooth spherical densities by bounded continuity of F and H; not a counterexample to J/H lower bound, since the angular gradient can diverge.

## 2. Log-Sobolev plus log-Poincare barrier

Sharp sphere log-Sobolev gives 4E|∇sqrt q|²≥2(d−1)Ent(q), and Poincare gives E|∇log q|²≥(d−1)Var(log q). Thus another tempting sufficient scalar inequality is 2Ent(q)+Var(log q)≥4H. It also fails.

Take q=2 with probability p>0 small, and b=(1−2p)/(1−p) with probability1−p, so E q=1. As p↓0, b=1−p+O(p²), D=p/3+O(p²) and H=p/3+O(p²). Ent=p(2log2−1)+O(p²), log variance=p(log2)²+O(p²). Hence ratio of the desired left to p tends 4log2−2+(log2)², strictly below4/3. Indeed log2<7/10 from Taylor lower e^.7>1+.7+.245+.343/6>2, so left limit < 4(.7)−2+.49=1.29<4/3. For sufficiently small p the scalar inequality fails strictly. Similar smooth cap approximants preserve this failure but not gradient comparison.

## 3. Status

A stronger antipodal even-sector variance penalty is conceivable but exploratory sparse high/low paired tests also suggest failure of a dimension-independent scalar inequality with doubled rather than exact finite-d even spectral weight. No such numerical exploration is claimed as mathematical counterexample. A sharp spherical inequality may still prove C_d=4(d−1); neither exact counterexample above disproves it. Preserve established rigorous 2(d−1)≤C_d≤4(d−1), with variational threshold exact. No public edits.