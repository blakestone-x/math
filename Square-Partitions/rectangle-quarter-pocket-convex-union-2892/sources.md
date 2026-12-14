# 2892 sources and audit scope

Main convex-body input: Manuel Ritoré and Efstratios Vernadakis, *Isoperimetric inequalities in Euclidean convex bodies*, Trans. Amer. Math. Soc. **367** (2015), 4983–5014, [DOI](https://doi.org/10.1090/S0002-9947-2015-06197-2). See the authors' [Corollary 4.2](https://www.ugr.es/~ritore/preprints/convex_bodies-9.pdf#page=15): the power (I_C^{(n+1)/n}) is concave for any convex body in dimension (n+1), including nonsmooth boundary. Here (n=1). Relative perimeter is in the interior of the closed convex body.

Only in the separate mass-ratio proposition: Luca Esposito, Vincenzo Ferone, Bernd Kawohl, Carlo Nitsch and Cristina Trombetti, *The longest shortest fence and sharp Poincaré–Sobolev inequalities*, Arch. Ration. Mech. Anal. **206** (2012), 821–851, [DOI](https://doi.org/10.1007/s00205-012-0545-0), [Theorem 1.1](https://cvgmt.sns.it/media/doc/paper/556/EFKNT.pdf#page=3). Its convex-domain area-bisection bound is strict except for disks. This is never applied to a nonconvex union or as a sharp profile bound at unequal volume.

The internal sources are used only for the final specialization to actual ten-square minimizers, not for either abstract convex-domain proof:

* [2673 theorem.md](https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md), SHA-256 `4d1d5399a172e3d90f95472090b616cadfd83237cd9f2745b065191e73c3dcaa`: regular finite rectangle interfaces and stationary pressure.
* [2681 theorem.md](https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md), SHA-256 `31f2432ba6e2109e1476e9969d4ca3f1af0c734f8d6ecaa9273942669c5e8301`: actual geometric Jordan chambers in global rectangle minimizers.
* [2700 theorem.md](https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md), SHA-256 `65929e826a2da88a7079627574a3784382966d9eec9d5f1f969eaa515127339c`: actual corner component, its special exterior chamber and unique side intervals.

The proofs are analytic and have no empirical or numerical premise. Check exact authorized packet bytes with `sha256sum -c 2892.sha256`. No priority claim or external peer-review claim is made.
