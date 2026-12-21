# A stronger global bound for convex S₂ from the half-graph of residue certificates

For cyclically ordered vertices in strictly convex position, the asymptotic maximum number of S₂-free triangles is at most

    (1/4 + √3/16 − 13/50000) n² + o(n²) = (0.35799317547… + o(1)) n².

This improves batch 4258's 0.358103175… and the primary paper's 23/64, but does not prove the conjectured 1/4. It applies without a four-interval restriction. Prior-art gate: Füredi–Mubayi–O'Neill–Verstraëte [arXiv:2010.11100, §9](https://arxiv.org/html/2010.11100#S9), and the pinned [4258 shore concentration proof](https://github.com/blakestone-x/math/blob/2c27fad1180b71e0d5d1b60c6e181268a5a1936f/S2-Convex-Triangles/shore-concentration-4258/theorem.md); no priority claim. The new estimate is a spectral application to the residue certificates. The elementary Poincaré inequality used below is standard. A Dec 21, 2026 targeted search on normalized half-graph/Ferrers-walk spectra did not identify this precise eigenvalue formula; the proof is self-contained and no novelty is asserted for the spectrum.

## The half-graph certificate bound

In the 4258 setup, for one residue order its l red chords outer to inner. The certificate (i,j), i<j, joins the chosen outer witness o_i of chord i to the chosen inner witness u_j of chord j and forces a missing pair. Color all witness vertices by a global cut. Let M be the number of mixed-color certificates and P_A,P_B the monochromatic counts. We prove min(P_A,P_B)≤3M/2.

For l≤1 no certificates exist; for l=2 the one certificate makes min(P_A,P_B)=0. For l≥3 use the bipartite graph on left positions R_x and right positions C_y with x,y=1,…,m=l−1 and edge iff x≤y: its edges put original indices i=x, j=y+1. Color each left position by o_x and each right position by u_(y+1). Different positions can inherit the same original witness color; the graph of positions itself has no identifications. Write T=m(m+1)/2.

The random walk from x jumps to y uniform on x,…,m, and from y to x uniform on 1,…,y. For each monomial of degree k≥0, either one-step conditional average is a polynomial of degree k in the conditioning variable with leading coefficient 1/(k+1): for the prefix sum this follows from the leading coefficient of the polynomial power sum, then division by y, and for the suffix from [(sum through m)−(sum through x−1)]/(m−x+1). The suffix numerator vanishes identically at x=m+1, so the quotient is polynomial and its leading coefficient has the asserted sign. The coefficient for k=0 is 1. The monomials of degrees 0,…,m−1 are a basis on each part, so the two-step walk restricted to the rows is triangular in the degree basis and has eigenvalues 1/(k+1)^2 for k=0,…,m−1. The full bipartite walk is reversible under degree measure and its eigenvalues are ±1/(k+1): the row-to-column and column-to-row operations are adjoints under their respective degree measures, and the standard block-matrix singular-value identity follows by squaring or choosing an eigenvector on the rows and applying the opposite block. In particular the second largest (not second-largest absolute) eigenvalue is 1/2, despite the eigenvalue −1.

The smaller cut side has volume V=2 min(P_A,P_B)+M≤T, counted in degrees of these positions. For its indicator f and stationary measure π, Poincaré gives

    M/(2T) = ⟨f,(I−P)f⟩_π ≥ (1/2)·(V/(2T))·(1−V/(2T)) ≥ V/(8T).

Thus M≥V/4, giving the claimed min≤3M/2. Dropping the mixed certificates and the minority mono class costs at most 5M/2, including the mixed class itself.

## Global consequence

Odd n residues and uniqueness are as in 4258 (add one isolated vertex for even n). With the notation R red pairs, N_A,N_B missing pairs within the shores, and N_X missing crossing pairs, the certificates now give

    R²/(2n)−R/2 ≤ n max(N_A,N_B)+(5/2)n N_X.

Use precisely the red neighborhood cuts and degree-variance bounds in 4258. Write d=1/4−r, with r=R/n², x=N/n² and w the normalized missing-degree variance there. For each cut A=N_R(v), N_X is at most the number of nonred crossing pairs, whose average over v is at most 2d n²+O(n), by the sum of s(vu) over red edges in 4258. The average joint penalty, and hence one simultaneously chosen cut, is therefore at most x√d+5d+o(1), rather than x√d+12d+o(1). With convergent subsequences the normalized inequality is

    r²/2 ≤ x/2+x√d+5d+√w/4.

Suppose that limiting triangle density h≥c−ε, where c=1/4+√3/16 and ε=13/50000=.00026. The pinned F(r) derivative is F'(r)=1/2−r/[2√(1−4r²)]>.355 on [0,1/4], so d≤ε/.355<.000733. The good-pair bound gives x≤x_0+2ε<.034014, x_0=(1−√3/2)/4. The earlier bound w≤2(x−2x²−r²/2) gives w≤4ε+d/2: the function x−2x² increases on the applicable interval with derivative ≤1, and r²/2≥1/32−d/4. Hence sqrt(d)<.02708 and sqrt(w)<.03751, as verified by squaring. The right-hand side is at most

    .034014/2 + .034014·.02708 + 5·.000733 + .03751/4 = .03097059912 < .031.

But the left-hand side exceeds (.25−.000733)²/2>.031. Here x_0<.033494 follows for example from .866024²<3/4, so all guards are rational. This contradiction proves the theorem. No external peer review claim.

A separate internal audit reconstructed the polynomial spectrum, Dirichlet normalization, residue uniqueness and the final rational guards. No external peer review.
