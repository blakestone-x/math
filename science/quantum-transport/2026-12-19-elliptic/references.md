# Sources, conventions and scope

The mathematical input on extremizers comes from the project's [fixed-order analysis](https://github.com/blakestone-x/math/tree/f6674c74c604c015dbf8bb5d5ffdcd552f8fff89/science/quantum-transport/2026-12-19-cubic). The [switch transfer and original pole-cost argument](https://github.com/blakestone-x/math/tree/73cd71bcece4486b5049bcc36aa204ed0c40eb88/science/quantum-transport/2026-12-19-resonances) specify the physical class and the order of limits. Its ideal switch has two one-mode leads and two separately balanced one-mode reservoirs. General four-port routing has a different ceiling. The weighted rational approximation here uses a second moment and a mass constraint. Uniform approximation results for a discontinuity do not immediately give this extremum.

For standard identities we use the NIST *Digital Library of Mathematical Functions*. Its modulus is $k=\sqrt m$, and a complementary integral uses $1-m$ in our parameter notation.

* [19.4.1 and 19.4.2](https://dlmf.nist.gov/19.4) give derivatives of complete elliptic integrals. The chain rule converts from modulus to parameter.
* [19.7.1](https://dlmf.nist.gov/19.7#E1) is the Legendre relation. The primes there denote complementary values.
* [19.12.1 and 19.12.3](https://dlmf.nist.gov/19.12) give the logarithmic expansion near the singular endpoint.
* [22.2.1 and 22.2.2](https://dlmf.nist.gov/22.2) give the nome and theta constants. The nome there is $q_0=e^{-\pi\sqrt{n/2}}$. The final odd-divisor series uses $q=q_0^2$.

The final series uses Jacobi's classical four-square theorem, in the convention of ordered, signed representations including zero coordinates. Its divisor identity is stated at the point of use. These citations identify standard tools. No claim of priority or independent peer review is made.
