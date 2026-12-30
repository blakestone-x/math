# Verification and provenance

Two independent internal reviewers reconstructed the entire localization and exact finite geometric reduction, including the 9.9k threshold needed for all near-extremal sequences, rank-three modular pair selection, local CRT viability criterion, rational line projection, uniform counting error and four sharp families. Both independently replayed the actual certificate and obtained byte-identical output.

The rational certificate checks 2628 nonzero-minor matrices, 9979 distinct cofactor/torsion pairs before viability, and 5743 viable profiles. Every multi-line profile has slope at least 1/10. Its maximum number of retained height-one intervals is 190, giving the explicit correction. There are 45 sharp multi-line profiles, which sort to the four exact forms in the theorem. All assertions pass. No floating arithmetic or truncation of the volume parameter is used.

Prior screening (December 30, 2026): direct primary [OWR 2017](https://publications.mfo.de/bitstream/handle/mfo/3608/OWR_2017_44.pdf?isAllowed=y&sequence=1), pp. 2690–2692, leaves the noncollinear question explicit; the 2005 normal form, Dedekind-sum theorem statement and incomplete argument are credited, as are Girstmair's actual equations (6), (7), (9), (10). Targeted historical searches for the noncollinear coefficient 10 and four-family classification found no matching theorem. Blanco–Santos small-volume classifications and the parent theorem are distinct. Recent direct WRS source-ID check was zero, and the own repository's parent result addresses the general class rather than this coefficient. No absolute priority guarantee.

SHA-256:
- manuscript.tex b180a116dfcc360789c6c5bdf2c8284f341429cb6ac31edae49b49fea8c2dd5a
- manuscript.pdf 65d58f598daaa0721bfe154a43b3218fe1120b8af7025bc504a67cd2034c425c
- noncol_certificate.py 432d165654f72e5ae0fc67ec0472d8408cf5386ee5084e266255c39b88015b71
- noncol_certificate.log d42c850bfb910c6c93a4bead8c1c4bd3ec1ae5184659f44b8d1990fd0dde99ac

