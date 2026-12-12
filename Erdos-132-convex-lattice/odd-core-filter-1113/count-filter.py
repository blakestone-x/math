"""Count exact pre-grouping filter hits in named, already certified scopes."""
import sys
from pathlib import Path
from cycle_filter import odd_cores,perimeter,reject

p=Path(sys.argv[1]).resolve()
m=int(sys.argv[2])
sys.path.insert(0,str(p))
from generate import n,solve,fullmasks
from contact import cap
assert (n,m) in ((14,5),(15,6))
N=R=old=0
for i,U in enumerate(solve(m)):
    vertices=len(set(sum(U,())))
    if vertices>(6 if n==14 else 7):continue
    V=next(odd_cores(U),None)
    if V is None:continue
    bound=min(cap(U)[0],2*(19-n))
    masks=fullmasks(U,20-bound)
    old_i=sum(perimeter(V)<=set(D) and len(U)==len(V) for D in masks)
    new_i=sum(bool(reject(n,U,D)) for D in masks)
    N+=len(masks); R+=new_i; old+=old_i
    print(f'U{i}: {len(masks)} necessary masks, {old_i} old triggers, {new_i} new triggers')
print(f'TOTAL {N} necessary masks, {old} old triggers, {R} new triggers')
