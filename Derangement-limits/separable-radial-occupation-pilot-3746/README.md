# Radial monotonicity and a compressed separable occupation pilot

[Proof and numerical certificate](theorem.md). Radial monotonicity permits a single whole-convolution evaluation at either endpoint of each block, rather than separate worst-case row coefficients. A certified pilot encloses the local occupation value at 32768 with 488 radial blocks in place of 1,048,575 signed states. The resulting interval for U is (0.0059, 0.264): it is deliberately reported as broad and does not calibrate the exterior error or certify C_sep.

Run `node check.js` for the exact outward replay.
