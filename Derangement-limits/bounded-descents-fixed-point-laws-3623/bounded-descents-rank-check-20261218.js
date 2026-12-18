"use strict";

// Finite sanity check for the word-to-fixed-point identity.
// Run: node bounded-descents-rank-check-20261218.js
//
// Interpret a word as run labels in value order (zero-based).
// Reconstruct the permutation by reading each label increasingly,
// in increasing label order. Then compare actual fixed points to
// the identity: preceding non-i labels = total labels below i.
// Noncanonical words are deliberately included, since the identity
// holds for any such assignment (including empty position runs).

let positions = 0;
for (let alphabet = 1; alphabet <= 4; alphabet++) {
  for (let size = 0; size <= 8; size++) {
    for (let encoding = 0; encoding < alphabet ** size; encoding++) {
      let code = encoding;
      const word = [];
      for (let value = 0; value < size; value++) {
        word.push(code % alphabet);
        code = Math.floor(code / alphabet);
      }

      const permutation = [];
      for (let label = 0; label < alphabet; label++) {
        for (let value = 0; value < size; value++) {
          if (word[value] === label) permutation.push(value);
        }
      }

      for (let value = 0; value < size; value++) {
        const label = word[value];
        const prefix = word.slice(0, value).filter((x) => x !== label).length;
        const lower = word.filter((x) => x < label).length;
        if ((prefix === lower) !== (permutation[value] === value)) {
          throw new Error(JSON.stringify({ alphabet, size, encoding, value }));
        }
        positions++;
      }
    }
  }
}
if (positions !== 747358) throw new Error("Unexpected coverage: " + positions);
console.log("PASS: 747358 positions checked.");
