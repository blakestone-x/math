# Verification

Two independent analytical reviews passed all theorems: generic critical root multiplicity and irreducibility, derivative-parameter coincidence in the separable case, active/inactive separation in the inseparable case, root-of-unity rotations, norm powers via the maximal separable subfield, local ramification with negative exponents and generic openness. Source Tan–Tho Eq. (3), Theorem 2, Lemma 7 and odd-characteristic dense arguments credited; older Anderson et al. and Voorhaar prior boundaries checked. Generic *field* factorization is not asserted at arbitrary specializations. No external peer review is claimed.

## Exact supplementary checker

Run `python3 checker.py` with SymPy. The actual execution returned exit 0:
```
PASS 2 1 9 2
PASS 2 1 13 2
PASS 3 1 7 6
PASS 3 1 10 3
PASS 5 1 11 5
```
These are five symbolic generic resultant numerator equalities reduced modulo the listed characteristics, together with the predicted power identity. They include geometric multiplicity 8 or 4 and distinct generic-field norm powers. The checker is corroboration, not the proof or an independent enumeration of general supports. No additional numerical runs claimed.
