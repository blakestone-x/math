# Exact upper certificates, all horizontal dimensions

Run `python3 check.py 100 1000` in this directory. Only the standard library and two integer input tables are needed. Each row gives an interval length in units of 10^(-10) and a constant g in units of 10^(-6). Start at z=0 and reflect the resulting half-slab about the midpoint. Write I=∫g and J=∫g². The aim is to prove ∫g²w² ≤ E_k(w) for every clamped w at a prescribed list of real k. The tail k ≥ max g is immediate. For k between successive tests a,b (including the first untested tail point), interpolate the two inequalities using the weights that balance the coefficients of k^(-2) and k² in E. In detail put x=(k/a)², y=(k/b)². The two energy ratios for curvature and mass are (x,1/x) and (y,1/y). The segment meets the diagonal at (x+y)/(1+xy), bounded by (b/a+a/b)/2 by AM–GM. Thus all k≥1 satisfy ∫g²w² ≤ C E_k(w) with C=(1.01+1/1.01)/2. Substituting h=g/I into the dual gives the exact upper bound (J+C B²/2)/I².

## A local inequality with a rigorous remainder

On a cell of length d put t=(z-z_left)/d, s=(kd)² and v=s(s-(gd)²), using physical units. The local contribution to k²(E_k−∫g²w²) is d^(-3) times

    ∫₀¹ (w''² + 2s w'² + v w²) dt.

Primes inside this expression are t derivatives. Write w=P+r with P the cubic Hermite interpolant and r clamped on the cell. For fixed t,

    r(t) = ∫₀¹ (t-u)_+ r''(u) du.

Subtract the orthogonal projection of (t-u)_+ on span{1,u} since r'' is orthogonal to that space. The squared norm remaining is t³(1−t)³/3 (invert the 2 by 2 Gram matrix with entries 1,1/2,1/3). Integrating Cauchy–Schwarz gives 420∫r² ≤ ∫r''². Two integrations by parts annihilate ∫P''r''. The only cross term left is 2∫(vP−2sP'')r. Complete the square in r, putting R=420+min(v,0)>0. The loss is at most ∫(vP−2sP'')²/R ≤ ∫(2v²P²+8s²P''²)/R. The resulting lower form is

    d^(-3) ∫ [(1−8s²/R) P''² + 2s P'² + (v−2v²/R)P²] dt.

This covers every H² function. No smoothness across nodes beyond continuity of w and its first derivative enters.

## Exact matrix test

Use nodal value and physical derivative at each end. The polynomial lists in check.py are the four cubic basis functions in ascending coefficient order, with the two slope columns multiplied afterwards by d. Their three Gram matrices times 420 are integral since 1 through 7 divide 420. In the code H=(10^6·10^10)² and S,V,R encode s,v,R with multipliers H,H²,H² respectively. The triple X,Y,W equals the three local coefficients in order of increasing derivative, times the code's R H². The remaining factors implement d^(-3), derivative scaling and a common positive factor 10^40.

Entrywise floor and subtraction of 4 from every diagonal lower the local 4 by 4 symmetric form by diagonal dominance. The first node is fixed to zero. At every subsequent node add the preceding right-end form to the next left block and check its two positive pivots. Minimize over that shared pair by Schur complement. The updated entries a,b,c are the new right-end form with entrywise upward rounding by less than one and diagonal decrement 2, again a lower bound by diagonal dominance. Thus the running block gives a lower bound on the entire partial sum for fixed terminal value and slope.

If s>4, stop only when k≥g on this and all later cells, whose original forms are then nonnegative, and require the preceding block positive definite. Otherwise at the midpoint the reflected lower bound has reversed slope. Adding both halves cancels the off-diagonal and leaves only positivity of a,c to check. This argument allows asymmetric test profiles.

The proof is informal with a deterministic integer checker. No numerical spectral or quadrature estimates enter the upper certificate. The floating-point discovery scripts opt.py and make.py are optional. They use sampled Green kernels, iterative maximization and interpolation to select the trial data. The primal.py script separately produces integer-frequency primal seeds for independent checking. Its printed estimates are exploratory.

The upper bounds rounded upward by exact comparison are 11.061708 and 271.871430 respectively. To regenerate the discovery inputs, in a separate working copy run the following for B equal to 100 and 1000 with NumPy and SciPy installed.

    export OPENBLAS_NUM_THREADS=1
    python3 opt.py "$B"
    python3 make.py "$B" 600 .9996
    python3 primal.py "$B"
    python3 check.py "$B"

Floating-point results may vary by platform. The supplied text tables are authoritative.
