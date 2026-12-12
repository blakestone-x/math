"""Authenticate exact input reduction and the exhaustive disjoint terminal receipt key."""
from collections import defaultdict
from hashlib import sha256
from math import comb
from pathlib import Path
import re
import sys

assert __debug__
scope=Path('theta145-exhaustive-seeds.txt')
assert sha256(scope.read_bytes()).hexdigest()=='c323e0b883e58da153bc0382f7c00bd57cc70d9108fbab8ce00030c942af1cff'
expected=''.join(' '.join(l.split()[:2])+' : '+l.split(' : ')[1]+'\n'
                 for l in scope.read_text().splitlines() if l.startswith('seed '))
assert Path("seeds22.txt").read_text()==expected
local=Path("o20-replay.txt").read_text()
assert sha256(local.encode()).hexdigest()=='4655c33f45e6651d3508fa07c011b7db17f8e45e9458a734e5ba9619893cdcf8'
assert Path("seeds20.txt").read_text()=="seed 0 : "+local.split(" : ")[-1]

ledger=Path(sys.argv[1] if len(sys.argv)>1 else "terminal.tsv")
scope=[(o,i,p) for o,count in ((20,1),(22,4)) for i in range(count) for p in range(8)]
totals=defaultdict(lambda:[0]*5)
lines=ledger.read_text().splitlines()
assert len(lines)==len(scope)==40
for line,(o,i,p) in zip(lines,scope,strict=True):
    *data,digest=line.split("\t")
    co,ci,cp,total,cubes,volume,words,fb=map(int,data)
    assert (co,ci,cp)==(o,i,p) and re.fullmatch("[0-9a-f]{64}",digest)
    assert total==comb(3*o//2-3,21-o//2-p.bit_count())
    assert 0<cubes<=total<=volume and 0<=fb<=cubes
    row=totals[o,i]
    for u,v in enumerate((total,cubes,volume,words,fb)):row[u]+=v
print("order seed unique-marks cubes literal-memberships generator-word-visits exact-fallbacks")
for (o,i),row in sorted(totals.items()):
    assert row[0]==comb(3*o//2,21-o//2)
    print(o,i,*row)
print('ALL',*(sum(col) for col in zip(*totals.values(),strict=True)))
print('ledger-sha256',sha256(ledger.read_bytes()).hexdigest())
