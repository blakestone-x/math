# Cyclic prime-degree normalizations need not be Cohen–Macaulay

**Source-open question answered:** Maithani–Singh–Sridhar, [arXiv:2511.19800v3, Question 2.5](https://arxiv.org/html/2511.19800v3), asks whether a cyclic degree-(p) normalization of an equal-characteristic regular local ring must be Cohen–Macaulay. Their known result covers (p=2); this paper establishes counterexamples for every odd prime. The counterexamples use only a three-variable polynomial local ring over an arbitrary field of characteristic (p).

## Main results

* For (P=x^p-xy^{p-1}) and (	heta^p-	heta=z^p/(Py^p)), the extension is cyclic of degree (p), but the normalization is not free and is not Cohen–Macaulay, for all odd primes (p). The proof is a height-one-lattice determinant obstruction, not a finite search.
* In characteristic three, the normalization has four explicit generators and a single relation over the rank-three base module, with minimal free resolution (0→C→C^4→S→0). It is local and has depth two instead of three.
* The example also contradicts the unrestricted-dimensional flatness assertion of Proposition 0.2.23(1) in the [April 19, 2024 online draft of Enriques Surfaces I](https://sites.lsa.umich.edu/idolga/wp-content/uploads/sites/1334/2024/08/EnriquesOne.pdf). We exhibit the noninvertible last filtration quotient. This claim is restricted to that draft; the cited surface result is not contradicted.
* Conversely, Artin–Schreier equations with suitably reduced poles admit an exact free integral basis. All-dimensional strict normal-crossing branch support, and more general unions satisfying root closure (including weakly normal unions), admit global pole reduction without increasing any pole order. The positive cases are sufficient, not necessary.

## Artifacts

- [Paper PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Verification record](VERIFICATION.md)
- [Exact symbolic diagnostics](check.py), runnable with Python and SymPy, and [recorded output](check.log). The checks are diagnostics, not proofs.

The main theorem is an internally independently audited answer for every odd prime. External review and priority are provisional; prior squarefree, characteristic-two, mixed-characteristic, and local ramification results are credited explicitly. No claim all singular branch divisors cause failure.

