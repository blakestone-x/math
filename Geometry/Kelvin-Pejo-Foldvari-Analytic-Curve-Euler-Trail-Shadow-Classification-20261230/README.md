# Euler trails characterize analytic curve images and constrain their shadows

**Result.** A nonconstant real-analytic image of a compact interval or a circle is a finite connected graph admitting an Euler trail. Conversely, every such graph with M edges admits a polynomial interval realization in R³ of coordinate degree at most M+2, and an individual hyperplane-shadow realization by a polynomially parametrized embedded circle in R⁴.

In particular, cycle-free analytic curve images are arcs. Applying Dobbins–Kim–Montejano–Roldán-Pensado's path-shadow theorem gives a sharp bound: an analytic embedded circle in any dimension has at most two contractible coordinate shadows; all cycle-free projection directions span at most a two-dimensional linear space. An ordinary coordinate-plane circle attains the bound.

This answers the analytic k = 1 subclass of [Dobbins et al., Question 1, Section 5.1](https://arxiv.org/html/1706.02355), not the unrestricted question for arbitrary embeddings or higher spheres. It contrasts with [Pejó–Földvári, arXiv:2612.46944v1](https://arxiv.org/abs/2612.46944), whose lattice and general cycle constructions classify acyclic shadow leaf triples.

**What is established here.** The graph classification uses elementary analytic half-germ matching and a split graph; the converse uses interpolation and a finite-dimensional submersion argument and gives a controlled parametrization degree. A polynomial height lift gives a genuine analytic embedding. The older normalization structure for semialgebraic curves is credited to Fernando–Gamboa (2012) and Fernando (2025), the local analytic branch factorization to classical theory and Kurdyka (2017), and the neighboring implicit algebraic nodal realization to Santos. We do not claim first semialgebraic normalization or a new unrestricted shadow theorem. See the manuscript's prior-work paragraph.

**Files.** `manuscript.tex` contains the proof and references; `VERIFICATION.md` describes independent analytical checks. No computational experiment is required.

**Companion:** [Exact Euler-trail cover number for analytic curve unions](Exact-Euler-Trail-Cover-Number/README.md): minimum components max(1,o/2), simultaneous polynomial realizations and disjoint embedded analytic circles.
