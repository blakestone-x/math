"""Verify the interface of the two exact linked markdown theorems."""
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import re
import sys

PINS=(
    "a6711355928ad991c81eee50effa0304d9e5afe56072b6fbf0a44c231f173a61",
    "711382eacac8614351ba247077926e241cf40cd891371b25187b5b8ef3fdfde8",
)
limits=["0",".47",".50",".52",".54",".55",".56",".565",".57",".575","1"]
cends=[(F(a),F(b),")" if i<9 else "]") for i,(a,b) in enumerate(zip(limits,limits[1:]))]
base=[".0378",".0320",".0275",".0250",".0230",".0220",".0211",".0207"]
pattern=re.compile(r"^\s*\|\s*\$\[([\d.]+),([\d.]+)([\)\]])\$\s*\|\s*([^|]+?)\s*\|\s*([\d.]+)\s*\|\s*$",re.M)
def read_rows(path, digest):
    data=Path(path).read_bytes()
    assert sha256(data).hexdigest()==digest
    head=data.decode("utf-8").split("\n## 1.",1)[0]
    assert "500,000" in head.replace("{,}",",")
    return [(F(a),F(b),c,tau.strip(),F(h)) for a,b,c,tau,h in pattern.findall(head)]

def fmt():
    both=[]
    tau0=["$<.15$",r"$\ge.15$","$<.10$",r"$\ge.10$"]
    tau1=[r"$\le.15$","$>.15$",r"$\le.10$","$>.10$"]
    for forms in (tau0,tau1):
        out=[(*cends[i],"any",F(t)) for i,t in enumerate(base)]
        out.extend((*cends[8+j//2],forms[j],F(x)) for j,x in enumerate([".0185",".0203",".0179",".0199"]))
        both.append(out)
    return both

if not __debug__:
    raise RuntimeError("Assertions must be enabled")
assert len(sys.argv)==3
seed,terminal=[read_rows(path,digest) for path,digest in zip(sys.argv[1:],PINS)]
assert [seed,terminal]==fmt()
assert seed[9][-1]>terminal[8][-1] and seed[11][-1]>terminal[10][-1]
for n in (500_000,500_001,1_000_000,1_000_001):
    assert F(n*(n-1)//2-1,n+1)+1<=F(n,2)
    assert F(n,75)>2
print("12 exact threshold rows verified, including stronger seed bounds at both twin-fraction ties.")
print("Numeric failure hypotheses tested at four orders; the paper gives the all-order argument.")
