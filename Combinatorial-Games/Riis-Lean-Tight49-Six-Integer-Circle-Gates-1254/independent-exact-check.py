from pathlib import Path
import re
from fractions import Fraction as F
from itertools import product
DD = 2**60
def atanh_log(x, k):
    lo = 2*sum((x**(2*j+1)/F(2*j+1) for j in range(k)), F(0))
    hi = lo + 2*x**(2*k+1)/((2*k+1)*(1-x*x))
    return lo,hi
be0,be1=atanh_log(F(1,31),50)
lt0,lt1=atanh_log(F(1,3),90)
def floor(x): return x.numerator//x.denominator
af=floor(DD*4*lt0/be1)
assert af==floor(DD*4*lt1/be0)==49529755329949340511

def rep(z,o):
    x=F(15**z,16**(z+o))
    k=32
    lo=sum((x**j/j for j in range(1,k+1)),F(0))
    hi=lo+x**(k+1)/((k+1)*(1-x))
    a,b=floor(DD*lo/be1),floor(DD*hi/be0)
    assert a==b
    return a
vals={}
for T in (11,18,19):
    tagged=[]
    for p in Path("unpack").glob(f"RiisTight49Catalog{T}G*.lean"):
        s=p.read_text()
        tagged.extend(tuple(map(int,t)) for t in re.findall(r'⟨(\d+),(\d+),(\d+)⟩',s))
    expected={(z,o) for z in range(1,11*T+1) for o in range(1,T//4+1) if 16**(z+o)<=2**T*15**z}
    assert len(tagged)==len(expected)
    assert {(z,o) for z,o,a in tagged}==expected
    assert all(rep(z,o)==a for z,o,a in tagged)
    v=[0]+sorted(a for z,o,a in tagged)
    assert len(set(v))==len(v)
    match=re.search(r'def values:List Int:=\[([^\]]+)\]', Path(f'unpack/RiisTight49Catalog{T}.lean').read_text())
    assert v==list(map(int,match.group(1).split(',')))
    vals[T]=v
    print("T",T,"exact signed catalog",len(tagged),flush=True)
for B,M,T,E1 in [(85,23,19,13),(50,14,18,12)]:
    for A,C,E in [([0],[0],5),(vals[11],[0],E1),(vals[11],vals[T],22)]:
        g=DD//2**E+M+2
        assert (g-M-2)*2**E>=DD
        d=min(min(r,DD-r) for a,b,m in product(A,C,range(-M,M+1)) if m or a!=b for r in [(m*af+a-b)%DD])
        assert d>=g
        print("B",B,"E",E,"minimum",d,"threshold",g,"PASS",flush=True)
print("Independent exact rational interval and direct circular enumeration PASS")
