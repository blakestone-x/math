# Point defects and singular mass from the curvature of the ground curve

Consider the Dirichlet problem on $(0,R)$ with real signed measure potential $\nu$, locally finite in $(0,R_*)$, satisfying
$$
                  \int_{(0,B)} x\,d|\nu|(x)<\infty
                    \qquad (B<R_*).
$$
Use the form $\int|u'|^2+\int |u|^2d\nu$ on $H_0^1(0,R)$. The following extends the smooth interval theorem in [the ball analysis](balls.md). It concerns a different singular class from the inverse-square result in [the Dirichlet analysis](inverse.md).

**Proposed theorem.** The first eigenvalue curve $\lambda(R)$ determines $\nu$. Moreover write $t=\log R$, $E(t)=R^2\lambda(R)$, $A_1=2E-E'$. Then $A_1>0$, $E$ is continuously differentiable, $E''$ has locally bounded variation and
$$
          (dE'')_{\rm sing}
               = 2 A_1(t)\,(\log)_*(x\,d\nu_{\rm sing}(x)).          \tag{1}
$$
Subscript sing means the part singular to Lebesgue measure, including singular continuous components. The pushforward is under $x\mapsto\log x$. In particular the exact strength of a point defect at $a$ is
$$
            \nu\{a\}=\frac{E''(\log a+)-E''(\log a-)}
                                  {2a(2E-E')(\log a)}.              \tag{2}
$$
Ordinary smooth background material does not have to be known. Formula (2) requires one-sided traces in logarithmic length.

## Reduction to a positive area

Work up to any finite interior radius $B$. Add a constant $C$ to the operator making the form coercive uniformly at all these lengths. Indeed the small initial part of the absolute measure form is at most $\int_{(0,\epsilon)}x\,d|\nu|$ times the derivative energy. The remainder uses finite mass and $\sup|u|^2\le2\|u\|_2\|u'\|_2$. Young's inequality gives the claim. The same shift works for two measures being compared.

Put $\mu=\nu+C\,dx$ and solve
$$
      w(x)=x+\int_{(0,x)}(x-y)w(y)\,d\mu(y).
$$
In the norm $\sup|w(x)/x|$ the integral operator is contractive on a sufficiently short initial interval. The solution has $w(x)/x\to1$ and $w'(x+)=1+\int_{(0,x]}w\,d\mu\to1$ as $x\downarrow0$. Continue on compact intervals by subdividing into steps with length times total absolute mass less than one, accounting for any initial atom in the derivative. This gives a continuous solution with derivative of locally bounded variation and $w''=w\mu$ as distributions. A first positive zero would contradict coercivity by testing the equation against $w$ up to that zero, so $w>0$ throughout.

The substitution $u=wp$ turns the shifted form into $\int w^2|p'|^2$ with mass $\int w^2|p|^2$. This follows by integration by parts with $w''=w\mu$ on interior supports. On compact subintervals both $w$ and $1/w$ are Lipschitz. At zero, $w^2$ is comparable to $x^2$ so the cutoff argument of the ball analysis applies. Approximating in either form and using coercivity thus identifies the closed domains. This gives exactly the horn problem with area $w^2$ and
$$
              r(t)=e^t w'(e^t+)/w(e^t)-1/2 .
$$
It is bounded on each such left half-line and tends to $1/2$ in the past, so the growth condition in the [horn theorem](horn.md) holds. That theorem fixes the area up to scale, hence fixes $\mu=w''/w$ and proves uniqueness.

## Direct recovery of the singular part

Use the shifted energy $\widehat E=E+C e^{2t}$. The coefficient $A_1$ is unchanged. Let $q=2-\widehat E'/\widehat E$. Equations (5)–(7) of the horn proof give
$$
  r=q(S-1/2)-q'/(2q),\qquad
  \widehat E''=\widehat E\big[(2-q)^2-q'\big].
$$
Here $S$ is locally continuously differentiable by the tail equation and uniform exponential bounds. As $r$ has locally bounded variation, the first identity shows $q'$ has locally bounded variation, and the second gives the same for $\widehat E''$. In distributional derivatives only $dr$ can contribute a singular part. The product rule with absolutely continuous multipliers gives
$$
        (dE'')_{\rm sing}=2\widehat E q\,(dr)_{\rm sing}.
$$
Differentiating the ratio defining $r$ and using $w''=w\mu$ gives exactly (1). One can equivalently reconstruct the entire measure in log coordinates from
$$
           (\log)_*(x\,d\nu)=dr+(r^2-1/4-Ce^{2t})\,dt .
$$
The unknown shift can be chosen using only the data by ensuring positivity of the lowest shifted energy through $B$ with a margin. Positivity on the largest interval combined with the relative form bound above gives coercivity by taking a small convex combination of the derivative lower estimate and the positive spectral lower bound. Extension by zero deals with shorter lengths.

## A check independent of the inverse evolution

For one point mass $m$ at $a$, the scaled wave number $z=R\sqrt{\lambda(R)}$ equals $\pi$ for $R\le a$. Just to the right it solves
$$
  \sin z+\frac{mR}{z}\sin(za/R)\sin(z(1-a/R))=0 .
$$
This follows by matching continuous sine solutions with derivative jump $m u(a)$. The branch through $\pi$ is simple there, and is the first mode by continuity. With $\eta=\log(R/a)>0$ small, the equation gives
$z=\pi+\pi m a\eta^2+O(\eta^3)$, so the jump in $E''$ is $4\pi^2 m a$, agreeing with (2). The [diagnostic](defect_check.py) also uses earlier defects and estimates both traces from nearby samples. This is an exact-data observation formula. Numerical differentiation can amplify even small measurement errors.
