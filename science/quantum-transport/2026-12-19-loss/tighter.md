### Which comparison fails?

The adverse example loses the power comparison at the original heat cap $Q_*$. At its own lower heat input it still outperforms every direct elastic one-mode engine, with zero external costs as in the example. In fact every such direct engine with $Q\le1.474$ satisfies $P<0.31593$, while the adverse example has $P>0.3161$.

For a short certificate set $L(v)=\log(1+e^{-v})$, $D(v)=\int_v^\infty L(t)dt$ and $f(v)=(1+e^v)^{-1}$. At $0\le v\le1$ the unconstrained direct maximum $vL(v)$ is increasing because $L(v)>f(v)$. Thus $P\le L(1)<0.31327$. For $v\ge1$ take $c=1/60$. Pointwise maximization of $P-cQ$ gives unit transmission on $0<x<58v$ and zero elsewhere. Its integrand there equals $[(1-2c)v-cx]\,(f_H-f_C)$. Extending the integral to $x=\infty$ and adding an upper bound for the removed negative tail gives
$$
 P-cQ\le g(v)+4c e^{-30v},
 \qquad g(v)=(1-2c)vL(v)-3cD(v).
$$
Indeed on the tail, $0\le f_H-f_C\le e^{-v-x/2}$ and $\int_{58v}^\infty c(x-58v)e^{-v-x/2}dx=4c e^{-30v}$. The derivative $g'(v)=(1+c)L(v)-(1-2c)vf(v)$ has one zero on $[1,\infty)$, since $(L/f)'=e^v L-1<0$ and the endpoint signs at 1 and 2 are opposite. The [rational check](tighter.py) encloses this maximum by bisection with the matched-heat Fermi integrals, and verifies
$$
 \max_{v\ge1}g(v)+4c\,10^{-13}+1.474c<0.31593.
$$
These are two different heat budgets for the direct comparison. The original guarantee concerns only the fixed cap $Q_*$.

Including allowed electrical costs reverses even the smaller-cap comparison for the same adverse equilibrium. Set $\ell=0.001$, $C=0.0001$ and $L=0$ for the external costs. Then $P_{\rm net}<0.999\cdot0.3163-0.0001=0.3158837$. The ideal direct step at bias $1.203$ gives $P>0.31589$ with $Q<1.473$, verified by the same checker. This last comparison keeps the original convention that only the four-port pays the auxiliary costs.
