# Verification record

A clean named-module build and independent importer replay on 2026-12-30 confirmed 43 new declarations and 86 matching source/import axiom reports (22 upper and 21 lower). No warnings, admissions, custom axioms or native oracle. The previously checked dependency is not counted again. Only standard `propext`, `Classical.choice`, and `Quot.sound` occur.

| File | SHA-256 |
|---|---|
| `GriesmerAttain.lean` | 2243433864fbbe46cda33e258f24b311bdc9f4d1d7b3cb89e3e1fcc6664e8eee |
| `GriesmerLower.lean` | 9d56ecbca8564502e4967e12314e1cc0255ef1a2aa002620db14111de22f773a |
| `CheckAttain.lean` | 4f085efd39b3c77349ba5bdf2d12fca220e2e5ea089fa2420726fd7c361da191 |
| `CheckLower.lean` | 809e883f846646adcd8df06fb2eb319bd4f82df3c6d262cd0fc8ccefdeaa38f0 |
| `build.sh` | 5fe9569d10b4b8cd063be0fa3e3924798a5d68c5dd78b281b1eacefe51c89e84 |

The lower bound proves the actual puncturing rank drop using a one-dimensional kernel, the binary weight-flip relation, and minimum-weight induction. The upper bound constructs the actual code by nonnegative column multiplicities, deletion counts and linear injectivity. The finite-code theorem, not the lattice-to-code reduction or lattice asymptotics, is the scope of this formalization.
