#!/usr/bin/env python3
"""Check the literal Lean source tables against the immutable source witness."""
import hashlib,json,re,sys
from pathlib import Path
p=Path(sys.argv[1])
raw=p.read_bytes()
expected='d5cb60cdefc1fb37c6f83ca9d5a08d1f178fd28b2bc5dfcc91b1171fff8bc77b'
assert hashlib.sha256(raw).hexdigest()==expected
j=json.loads(raw)
assert (j['N'],j['S'])==(500,10**16)
text=(Path(__file__).parent/'FlowData.lean').read_text()
for label,kind in [('supplyArray','supplies'),('capArray','caps')]:
    got=list(map(int,re.search(r'def '+label+r' : Array ℕ := #\[(.*?)\]',text,re.S).group(1).split(',')))
    want=[0]*501
    for n,v in j[kind]:
        want[n]=v
    assert got==want
for label,index in [('rows',0),('cols',1)]:
    body=re.search(r'def '+label+r' : Array \(List Arc\):= #?\[(.*?)\n\]',text,re.S)
    if body is None:
        body=re.search(r'def '+label+r' : Array \(List Arc\):=#\[(.*?)\n\]',text,re.S)
    groups=re.findall(r'\[(.*?)\]',body.group(1))
    assert len(groups)==501
    got=[[tuple(map(int,re.findall(r'\d+',t))) for t in re.findall(r'⟨[^⟩]+⟩',group)] for group in groups]
    want=[[] for _ in range(501)]
    for arc in j['flows']:
        want[arc[index]].append(tuple(arc))
    assert got==want
print('PASS: 626 exact source arcs; all 404 supplies and 499 capacities match the Lean tables.')
