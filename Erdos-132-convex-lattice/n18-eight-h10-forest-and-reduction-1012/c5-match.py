import json,sys
from pathlib import Path
R=json.loads(Path('retries.json').read_text())
x=R['retry-10-10.json']['labels']
assert len(x)==23 and not R['retry-10-11.json']['labels'] and not R['retry-10-12.json']['labels']
A,B=[json.loads(Path(p).read_text()) for p in sys.argv[1:]]
S={r['source_index']:r['word'] for r in A}
T={r['source_word_index']:r['word'] for r in B}
assert len(S)==15 and len(T)==8 and not (S.keys() & T.keys())
C=S|T
assert sorted(C)==list(range(23)) and [C[i] for i in range(23)]==x
print('PASS: all 23 C5 words match the 15 symmetric and 8 chiral saturation input words.')
