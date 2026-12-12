#!/usr/bin/env python3
"""Extract one authorized p73 terminal input from its seven frozen preflight blocks."""
import hashlib
import json
from pathlib import Path
import sys

BLOCK_SHA = ["84d72ce3ba5d3f2cb8fb8b81008aa7805fd13d7ab10567fb17e0a6f181ec690e","e3a3cc6fe3810818e1a14e1feb9489436b90b18efbc82167118d2beefe54c5d9","73ead65bb678a5b7a2946c4e2939709190b4d3509fd8e0b554289bd1534e24f3","3c0bd96962cb554b8ebc82adec6deda560a089f5dd17f4eb8d5585182223956a","bfdc0aa270dc20c989dc7f66b519487781a391f798b0c9ebbeabd4399f31fc3d","d856e624976e91104965754eb13b05595e93409d44c58b86263b56a3e5483775","eb44ed38fb6e1d6c25910979b1983a818f38c6269e5358a987211106d8534f5d"]
SELECTORS = [[0,80,80,26199,18295,"4536f0beca3d1a22821de592348f22ae0902398ec9a5669d2912695ec97b8f97"],[80,109,29,53851,6875,"930a84c0e71cf2d1412e5e0113e957eee06f28b0e23bc8f2fbc080603890aba8"],[109,122,13,51207,3095,"b4a946e2796d85f17ef3a527fea717ea47893d93c700744797cc93119bfe1b77"],[122,137,15,53892,3556,"eca521cb0dff981af8b98558b174f75da89aece4dcb29169eb30f1b158727e0d"],[137,217,80,36580,18405,"b0873d4dc4b0c6db1bc399ae889bd0c56d4b3c45f1c24639c36bc4874f40575c"],[217,246,29,54380,6791,"91a34a94168b849380e919e1814ea4ada2cfe5dbdeafc9fad8329111b7163b6c"],[246,312,65,54333,14929,"9f6b4b356c8881b731fc8e6a8e81d1dd27f05d6ea38e0961612693c84ebab750"],[312,359,47,51879,10823,"b4bb74edbbc2ce67f2b010b56e0f7c41bda4a381e6f3568edc5ccbc3887b87cb"],[359,419,60,54230,13848,"8ebc26b524eeca177542044c25f2b7a4667cdd4c3312894b35d5939133f05b1b"],[419,479,60,53813,13890,"3ed2057e3563baf4648c28cd2fd832a3d2a8f1d7a3a164905f9cd68887124c4b"],[479,509,30,51339,7030,"8e9f9daa306f5277c8adf14fe2b07fc5334dabf71d98b5585ad20db1ffa789ae"]]

def require(test, message):
    if not test:
        raise SystemExit(message)

def hash_bytes(value):
    return hashlib.sha256(value).hexdigest()

def main():
    require(len(sys.argv) == 3 and sys.argv[1] in [str(k) for k in range(1, 12)],
            'usage: build_p73_bounds.py 1..11 DIRECTORY_OF_BLOCK73_1_TO_7_FILES')
    selector = int(sys.argv[1])
    base = Path(sys.argv[2])
    lo, hi, count, slots, size, expected_sha = SELECTORS[selector - 1]
    rows = []
    for i in range(lo // 80 + 1, (hi - 1) // 80 + 2):
        data = (base / f'block73-{i}.ndjson').read_bytes()
        require(hash_bytes(data) == BLOCK_SHA[i-1], 'frozen preflight block mismatch')
        block = json.loads(data)
        require(block['selector'] == '73' and block['block'] == i, 'preflight block label mismatch')
        for ordinal, row in enumerate(block['rows'], block['item']['lo']):
            if ordinal == 260:
                require(row['V'] == [73, 83, 631], 'omitted pilot scope mismatch')
                continue
            if lo <= ordinal < hi:
                rows.append(row)
    require(len(rows) == count and sum(r['slots'] for r in rows) == slots, 'selector bounds mismatch')
    out = ''.join(json.dumps(r, separators=(',', ':')) + '\n' for r in rows).encode()
    require(len(out) == size and hash_bytes(out) == expected_sha, 'selector digest mismatch')
    sys.stdout.buffer.write(out)

if __name__ == '__main__':
    main()
