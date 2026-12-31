# Exact semidefinite distance to the spectrum of a maximal abelian graph cover

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Source and proof checks](VERIFICATION.md)

A polynomial-size real semidefinite program computes the exact squared distance from any real energy to the entire spectrum of a maximal abelian weighted graph cover. The local Gram matrices give an explicitly convex formulation, with no enumeration of magnetic phases or truncation of the infinite cover.

Its dual provides rational, exactly checkable certificates for closed intervals strictly within spectral gaps. For rational graph data, arbitrary additive approximation of the squared distance is polynomial in input bit size and log(1/tolerance).

The method is a computational consequence of the new spectral-containment theorem of [Berkolaiko–Borgnia–Faust](https://arxiv.org/abs/2612.49153). Their theorem and the earlier Bordenave–Garza-Vargas dimension-two reduction are credited.

Two exact certificates are supplied, covering parallel edges and a loop. Replay with:

```sh
python check_certificate.py certificates.json
```

Exact zero-distance membership without a promise is not claimed.
