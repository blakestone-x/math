# Two quaternary zero-permanent recurrences

Let a_w(n) count (n+1)-by-w arrays over {0,1,2,3} whose every contiguous 2-by-2 subblock has permanent zero. The empirical recurrence of A206249 (w=3, order d=4) and A206252 (w=6, d=15) holds at every n>=d+1. With a_w(0)=4^w, it also holds at n=d. Coefficients in dictionary C of check.py are part of the exact theorem statement, in increasing lag order. No minimal-order assertion.

Primary sources: https://oeis.org/A206249 and https://oeis.org/A206252 , definitions and empirical recurrences by R. H. Hardin, February 5, 2012; the first entry also has Colin Barker's empirical generating function (June 14, 2018). https://oeis.org/A206255 confirms the two-parameter family. Retrieved December 11, 2026. Main-branch searches of blakestone-x/math and lefttosolve2/open-math-agents yielded no results for either target; targeted web proof searches found no previous proof. This bounded provenance check is not exhaustive. Credit belongs to the named authors for the formulas; this packet supplies their proof.

For nonnegative entries, ad+bc=0 iff ad=bc=0. Encode row support by a binary mask t of width w. Adjacent masks s,t are compatible iff s&(t<<1)=s&(t>>1)=0. Every nonzero cell has exactly three independent color choices. Thus put W(t)=3^popcount(t), M[t,s]=W(t) for compatible masks and zero otherwise. If v_0(t)=W(t), then v_n=M^n v_0 counts arrays by their last support and a_w(n)=sum_t v_n(t). This is an induction on the number of rows, not a numerical guess.

The checker explicitly enumerates these matrices (8 and 64 states, respectively 25 and 441 compatible ordered pairs). For each w it verifies in exact integers every coordinate of

    v_d - sum(C[w][j-1]*v_(d-j),j=1..d) = 0.

All 72 coordinates vanish. Multiplication by M^(n-d) and summing proves the recurrence for every n>=d. This finite integer identity is the proof certificate; it is stronger than testing a finite string of scalar terms and needs no Cayley-Hamilton assumption or minimal polynomial computation.

For F_3(x)=sum_(n>=1) a_3(n)x^n, the recurrence and initial coefficients give

    F_3(x)=x(361+1170x-52695x^2+129600x^3)/[(1-19x+45x^2)(1-45x^2)].

The checker verifies the denominator expansion and numerator convolution, proving Barker's empirical generating function too.

Replay: Python 3.10+ standard library only. Run `python3 check.py`; output must match replay.txt. No network/dependencies or input data files are needed. Supplementary checks compare seven canonical terms per entry, independent literal quaternary-row transitions for widths1..4 and heights1..4, and direct full-grid enumeration for2x2,2x3,3x2,3x3. These are transcription and model checks; the vector identity plus propagation is the infinite proof.

No claims are made about adjacent entries whose primary formulas were inaccessible, nor about arbitrary noncontiguous minors or negative alphabets.
