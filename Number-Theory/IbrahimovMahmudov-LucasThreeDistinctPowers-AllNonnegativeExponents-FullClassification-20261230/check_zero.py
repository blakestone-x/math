#!/usr/bin/env python3
# Reuse precisely the certified interval reductions in check.py.
from pathlib import Path
from runpy import run_path
data=run_path(str(Path(__file__).with_name("check.py")))
bounds=data["bounds"]
L=data["L"]
MAX_M=data["MAX_M"]
bmax=max(amax+ell for m,ell,amax in bounds)
rmax=3+(MAX_M+1)*bmax
while len(L)<=rmax:L.append(L[-1]+L[-2])
lookup={L[r]:r for r in range(2,rmax+1)}
checks=0
solutions=[]
for m,ell,amax in bounds:
    x=L[m]
    for a in range(1,amax+1):
        b=a+ell
        y=1+x**a+x**b
        checks+=1
        if y in lookup:solutions.append((lookup[y],m,0,a,b))
print("zero-exponent bmax",bmax,"rmax",rmax,"checks",checks,"solutions",solutions)
assert solutions==[]
