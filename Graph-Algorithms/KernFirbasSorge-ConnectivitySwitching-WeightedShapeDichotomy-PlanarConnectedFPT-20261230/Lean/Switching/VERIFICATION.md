# Reproduction record

30 December 2026: a fresh root replay built all nine source modules and separately imported each corresponding checker. 163 named declarations, 326 matching source/import axiom reports. Only standard Lean axioms (propext, Classical.choice, Quot.sound) or fewer; no sorry, admit, extra axioms, or native_decide. See replay-complete.log and build.sh. The theorem covers the source's positive mathematical reduction; it does not certify the complexity bound.
