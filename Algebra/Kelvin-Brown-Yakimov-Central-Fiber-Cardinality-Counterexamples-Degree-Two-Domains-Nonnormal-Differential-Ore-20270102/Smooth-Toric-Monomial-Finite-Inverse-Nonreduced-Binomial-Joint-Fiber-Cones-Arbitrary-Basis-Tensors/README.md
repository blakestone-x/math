# Finite inverse realization of nonreduced binomial joint fiber cones and monomial PI tensor tables

An exact inverse algorithm for prescribed full multigraded special fiber algebras over **normal affine toric centers with monomial corner ideals**, including arbitrary nilpotence in that class.

1. For fixed literal monomial labels, finite same-multidegree divisor witnesses and saturated equality lattices construct a finite list of normal affine toric candidates. Compute their complete multi-Rees special fiber kernels and compare the given relation ideal. The candidate lattice rank is at most the number of actual generators; facet inequalities give exact ordinary monomial realization over a smooth polynomial center of computable variable dimension.
2. Scalar binomial and scalar monomial tensor labels are handled by finite Smith-normal-form character extensions; fixed-field root tests may be required.
3. For arbitrary polynomial presentations and arbitrary bilinear input tensors, independent invertible basis changes can be tested by finite algebraic feasibility over effective algebraically closed fields. This recognizes whether a realization in the monomial toric class exists.

The necessity proof prevents unintended strict divisibility by using an ambient positive weight on basis exponents and a degree-zero strict comparison cone. Optional three-layer PI tensors with shared sources are imposed as actual raw products before strict triangle scaling of a prime split order.

- [Complete proof (PDF)](paper.pdf)
- [LaTeX](paper.tex)
- [Verification](VERIFICATION.md)
- [Exact monomial/lattice diagnostic](diagnostic.js)
- [Exact scalar character diagnostic](check_scalar.js)
- [Exact facet order-reflection diagnostic](check_facets.js)
- [SHA-256 manifest](SHA256SUMS)

Run diagnostics with Node.js. They are finite consistency checks, not proofs or a scalable solver.

**Scope:** arbitrary field for literal monomial labels; scalar fixed-label root tests conditional on effective field arithmetic; arbitrary input basis-recognition effective over algebraically closed fields. All realizing centers here are normal affine toric at monomial origins (equivalently variable-dimensional smooth polynomial centers), with monomial corner generators. This is not a general normal-center, nonmonomial or arbitrary fixed-center classification.
