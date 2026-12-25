# BUILT-01: the question was already answered, in the source it cites

**The entry.** "Smallest total gate count in a circuit for the AES S-box", `kind: record`
`reach: compute` `checker: P`, cost "seconds on a laptop". Known: 113 gates, the
Boyar–Peralta circuit. Partial credit: "any circuit of at most 112 gates, one fewer than
the smallest known, each a two-input AND, XOR or XNOR, that matches the FIPS 197 table on
all 256 inputs under a stated bit order."

**What running the checker found.** Source [4] of the entry is NIST's own circuit
repository, `usnistgov/Circuits`. Under its heading "AES S-box based on {AND,XOR,XNOR}"
that repository contains, as of 25 December 2026, **sixteen circuits of at most 112
gates** that compute the FIPS 197 forward S-box. The smallest has **103 gates** — 32 AND,
61 XOR, 10 XNOR — in the file
`data/slp/aes/aes-sbox/aes-sbox-a32-ad7-g103-gd32-xx71-10.circ.txt`, whose own header is
dated 2026-10-28 and reads "AES Sbox Forward, compatible with NIST-FIPS 197".

So the entry's Known is wrong by ten gates, and its partial rung was cleared sixteen
times over, in its own cited source, seven weeks before the entry was admitted.

**How this was verified here, twice over and independently.** The S-box was built from
the FIPS 197 definition rather than copied: inverse in GF(2^8) modulo 0x11B by exhaustive
search, then the affine map with constant 0x63; the result is bijective and gives
S(0x00)=0x63, S(0x01)=0x7c, S(0x53)=0xed, S(0xff)=0x16. The straight-line programs were
parsed with a reader that refuses any gate that is not a two-input AND, XOR or XNOR, and
evaluated bit-sliced over all 256 inputs at once, under both candidate bit orders.

Controls, so the result is not an artifact of a permissive checker:

- **Negative control.** Flipping one XOR to XNOR in the 103-gate circuit makes it fail
  255 of 256 inputs under MSB-first order and 253 under LSB-first.
- **Bit order.** The 103-gate circuit matches on all 256 inputs under MSB-first and on
  none at all under LSB-first, so the entry's "under a stated bit order" needs no
  judgement: exactly one convention works.
- **The reference.** The 113-gate circuit the entry names verifies, at 113 gates.
- **The whole family.** Of 155 AES S-box files in the repository, 131 verify against the
  forward S-box. The 24 that do not are the `aes-sbox-inv-*` files, and the one checked
  verifies against the **inverse** S-box instead — so the failures are the checker
  working, not the checker breaking.

| gates | AND | XOR | XNOR | file |
|---|---|---|---|---|
| 103 | 32 | 61 | 10 | aes-sbox-a32-ad7-g103-gd32-xx71-10 |
| 104 | 32 | 67 | 5 | aes-sbox-a32-ad5-g104-gd30-xx72-5 |
| 105 | 32 | 68 | 5 | aes-sbox-a32-ad5-g105-gd26-xx73-5 |
| 105 | 33 | 66 | 6 | aes-sbox-a33-ad4-g105-gd25-xx72-6 |
| 106 | 33 | 68 | 5 | aes-sbox-a33-ad4-g106-gd22-xx73-5 |
| 107 | 32 | 71 | 4 | aes-sbox-a32-ad5-g107-gd22-xx75-4 |
| 107 | 33 | 69 | 5 | aes-sbox-a33-ad4-g107-gd20-xx74-5 |
| 108 | 32 | 73 | 3 | aes-sbox-a32-ad5-g108-gd20-xx76-3 |
| 108 | 33 | 70 | 5 | aes-sbox-a33-ad4-g108-gd20-xx75-5 |
| 109 | 32 | 73 | 4 | aes-sbox-a32-ad5-g109-gd20-xx77-4 |
| 110 | six further circuits | | | |
| 113 | 32 | 77 | 4 | aes-sbox-fwd-g113-a32-d27-ad6 (the entry's record) |

**Which admission condition failed.** Not Form, not Precise, not Wanted — and the checker
itself is excellent: it decides in about a second, with no judgement call, and it rejects
a one-gate mutation. **Open** failed. Its three looks were three *searches*: the writer
searched, the referee wrote the query most likely to find an answer, the auditor ran it.
Nobody opened the repository the entry cites and looked at the files in it.

That is the cheapest possible check, and it is the one the standard did not require. An
entry whose checker runs on a public artifact should have had its checker run against
that artifact before admission — which is exactly what the sixth condition now says.
