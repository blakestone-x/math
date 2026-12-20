# The two heat readings actually cross

In each equal-heat design the two stable states exist locally as smooth functions of the hot chemical potential $m$, keeping the entire circuit and all other lead parameters fixed. The equality is transverse. In the order of roots printed by the two checkers, write $D=(Q_1-Q_2)/s$ with $s=10^{-12}$. The derivatives at the certified setting are
$$
 \begin{aligned}
 1.225649 &< D'(m) < 1.225650 &&\text{(seven poles)},\\
 1.341063 &< D'(m) < 1.341064 &&\text{(six poles)} .
 \end{aligned}
$$
Just below the crossing, the first state thus draws less hot heat. Just above, it draws more. The strict power signs persist on a neighborhood.

Indeed let $z$ collect all eight state variables, and write the joint Jacobian in the preceding certificates as
$$
                 \begin{pmatrix} A & b\\ c^\top & d\end{pmatrix}.
$$
Here $A$ is the fixed-lead derivative of the eight balance equations in $z$. Both diagonal blocks are nonsingular by the spectral tests. The implicit function theorem gives $z'=-A^{-1}b$ and $D'=d+c^\top z'$. The [seven-pole](equal.py) and [six-pole](equal6.py) checkers solve this linear system over the entire root enclosure, with the interval results in [the first](equal.txt) and [second](equal6.txt) logs.

The nonsingular joint Jacobian also gives a precise robustness statement. For small smooth changes of the scattering parameters or other lead settings, one nearby value of $m$ restores exact equality between the same two branches. Nonsingularity and strict attraction persist. This statement is local. Holding a rounded $m$ fixed after perturbation need not preserve equal heat.

In either device energy conservation gives the heat released to the cold lead as $Q_H-P$. At the common $Q_H$ the consuming state therefore releases more heat to the cold lead than the generating state by exactly the power difference. Measuring just $Q_H$, even with exact knowledge of both lead settings and the entire spectrum, cannot determine the sign. A signed particle current distinguishes these two alternatives. These conclusions compare steady states and impose no common heat constraint during the transient.
