# Independent check of the 41 nonmatching projected words

PASS on the reduction of 41 words to seven, not a count of geometric realizations. This is an internal review.

Checked SHA-256:
```
37c431eda073d9b84c427942fc76a3571ed563852494ada01cc1979fa13f8c76  theorem.md
3a3e60b73d6a8cb1be425e99566689af2dfbabd8e8f4ba62ed4d2ce430af1945  masks.py
dc26a09db180eb4dd3dc4bad34d33fc658e14a340c15d694ed7a585691b21303  turns.cpp
9a3f42e41f542fc0093261b27722b986648a276e41a449413423043df7436108  replay.txt
8c51eaa41ea5157cd380fbbd271f3e6e168c139055ba249b8b22986226f24d5b  input replay (1848)
```

I regenerated the witness list from ordered disjoint triples of diameter edges, independently of the author's six-subset search. Run `python3 -B independent.py path/to/1848/replay.txt replay.txt` with assertions enabled. Each least reading matches, eliminating 24,4,2,2,2 words, leaving 3,9,10,11,12,17,22. I also compiled the original turns.cpp at GCC C++20 -O2 with undefined-behavior sanitizer and no recovery. The complete masks and turns replay matched byte-for-byte.

The three directional caps hold: a four-edge matching with at most one extra has at most one exceptional gap, three star components give at least three intercomponent gaps, and the nine-endpoint matching-plus-leaf has four. The script checks the cosine estimates rationally. K left of BF makes the JF sign negative in v. Expanding K=F−cv, R=dv gives the listed four cross squares, and X−F=b(−1/2,u) gives the XK term. In modes 1–2 the additional contact is actually supplied by a pair in V with an endpoint outside the six. In both 3–4 the ray EA follows EG₀ clockwise; the code tests the optional AO slot only when low is certain. The completion needs eight other further sites, not an assumed fourth double. With all seven ranks known each exact radius pair and sign gives at most one site; with six known the third anchor, bisectors, and one possible all-missing circumcenter cover every case. Cell merges use a strict squared separation test. No transfer to pure words or to the strict gap is made.
