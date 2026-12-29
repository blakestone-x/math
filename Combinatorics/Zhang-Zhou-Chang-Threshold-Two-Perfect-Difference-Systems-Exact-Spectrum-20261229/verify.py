import json,itertools
from pathlib import Path
D=json.loads(Path(__file__).with_name("certificates.json").read_text())
assert set(map(int,D))==set(range(5,17))
for m in range(5,17):
    B=D[str(m)]
    assert len(B)==m
    assert all(len(b)==4 and b[0]==0 and all(isinstance(x,int) for x in b) and sorted(set(b))==b for b in B)
    ds=sorted(b[j]-b[i] for b in B for i,j in itertools.combinations(range(4),2))
    assert ds==list(range(2,6*m+2))
    print(m, "PASS", len(ds))
