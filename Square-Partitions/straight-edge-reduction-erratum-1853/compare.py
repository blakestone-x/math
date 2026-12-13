"""Validate the straight reduction, then replay 19 finite lower-bound rows.

Run with python3 -IB compare.py from an intact repository tree, or supply
four packet directories as arguments in the order 1820,1829,1831,1833.
Input scripts and reference outputs are pinned by SHA-256. No files are
changed: each certificate is passed to an isolated Python process via stdin.
"""
from fractions import Fraction as F
from hashlib import sha256
from itertools import product
from pathlib import Path
import re
import subprocess
import sys

if not __debug__:
    raise RuntimeError("Run with assertions enabled")

# Minimize on a line by quadratic interpolation. The first two checks
# integrate the polynomial and its squared derivative, respectively.
tests=0
for d in [F(1,6),F(1,3),F(2,3),F(1),F(7,5)]:
    for U,V,m in product(map(F,range(-3,4)),repeat=3):
        # w=U+a*z+b*z*z, w(d)=V, integral w=m.
        b=(F(3)*(V+U)*d-6*m)/d**3
        a=(V-U)/d-b*d
        assert U+a*d+b*d*d==V
        assert U*d+a*d**2/2+b*d**3/3==m
        energy=a*a*d+2*a*b*d**2+4*b*b*d**3/3
        diff=m-d*(U+V)/2
        weak=(U-V)**2/d+4*diff**2/d**3
        assert energy==weak+8*diff**2/d**3
        assert (energy==weak)==(diff==0)
        tests+=1
print("Direct polynomial integrals:",tests)

packets=[
 ("decorated-planar-flower-pressure-examples-1820",79,
  "fb26f5df573b9afec14702a30969e2f80a38d61debcf81b87a73aab5bcb70173",
  "04424c3682132eac54c8b8667ed29196e6894875d1b69911a72563049fee940b"),
 ("twin-flower-twenty-five-equilibria-1829",96,
  "2c2d4a81569521c00fa135c19277ed53cb95b650e42b2c1ce5dacd8ad605ebf5",
  "2faae9421d6807ef85c997503cf38c394146f6332ce99b9967f86cb848bfc1dc"),
 ("flower-chain-product-pressure-multiplicity-1831",62,
  "e62ab76c24701bde23acbcf2c81f17809314babb1cc3d6b3292f1c231ddf86fe",
  "ab514f7150e916a9b2313242af592f14b679f3a353ed4fe843e4ba8719ee4602"),
 ("flower-chain-terminal-pressure-multiplicity-1833",97,
  "db85bee07e49e9eb23ac6f81c5020bd351af5fe47d01679cd02af2dc27d88388",
  "446b374d627aa1d08c0270faddc71734e6da0f28ec32300e7c51ff605e015542")]
if len(sys.argv)==1:
    paths=[Path(__file__).resolve().parents[1]/x[0] for x in packets]
elif len(sys.argv)==5:
    paths=list(map(Path,sys.argv[1:]))
else:
    raise SystemExit(__doc__)
old=b"prod(H,4/length**3,loss,loss)"
new=b"prod(H,12/length**3,loss,loss)"
rows=pivots=0
for path,(name,line,source_hash,reference_hash) in zip(paths,packets):
    code=(path/"check.py").read_bytes()
    ref=(path/"replay.txt").read_bytes()
    if sha256(code).hexdigest()!=source_hash or sha256(ref).hexdigest()!=reference_hash:
        raise ValueError("Unexpected source or reference digest: "+name)
    assert code.count(old)==1 and code.splitlines()[line-1].strip()==old
    for script in (code,code.replace(old,new)):
        result=subprocess.run([sys.executable,"-IB","-"],input=script,
                              stdout=subprocess.PIPE,check=True)
        assert result.stdout==ref
    data=re.findall(rb"positive (\d+), null (\d+)",ref)
    assert len(data)==len(ref.splitlines())
    count=sum(int(x) for x,y in data)
    rows+=len(data);pivots+=count
    print(name[-4:],"both coefficients match;",len(data),"rows,",count,
          "positive pivots; nullities",tuple(int(y) for x,y in data))
assert (rows,pivots)==(19,670)
print("Each run:",rows,"rows,",pivots,"positive pivots; identical reference outputs")
