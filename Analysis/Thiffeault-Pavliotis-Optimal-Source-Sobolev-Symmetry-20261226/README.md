# Optimal source mixing: exact spectral duality and symmetry counterexample

**Status: two independent internal mathematical and exact-arithmetic audits passed.** The 2008 open question of Thiffeault and Pavliotis, repeated in a 2012 review, splits into a true universal midpoint minimum and a false same-flow spectral reflection symmetry. An exact reversed-flow duality and log-convexity theorem explains the correct symmetry. A sparse Fourier counterexample is certified by integer elimination and an analytic infinite-dimensional tail bound.

This is a steady prescribed incompressible velocity / scalar PDE result, not a device or experimental engineering result. Mathematical priority and external review remain unconfirmed.

- [Mathematical proof](paper.md)
- [Exact checker](checker.js)
- [Cold audit A](audit-a.md)
- [Cold audit B](audit-b.md)

Reproduce from this directory using Node.js: `node -e 'console.log(require("vm").runInNewContext(require("fs").readFileSync("checker.js","utf8")))'`.

Frozen audited manuscript SHA-256 `672de2014d78b3f3f7717c1f55c2d48d81c8c8fb3bcae770c893e73e1bf67b04`; exact checker SHA-256 `6ec982318fc619d1dfa39716726b55cc184fc9e96d7fd8dfa28e550269d12de7`. Editorial edits are status, reproduction path and the audited Appendix A sign note.
