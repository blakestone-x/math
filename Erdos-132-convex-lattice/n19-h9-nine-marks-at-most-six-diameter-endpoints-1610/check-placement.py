"""Independently verify the 26-row join and every supplied coordinate placement."""
from pathlib import Path
from itertools import combinations
from ast import literal_eval
import subprocess,sys
base=Path(__file__).resolve().parent
old=Path(sys.argv[1]) if len(sys.argv)>1 else base.parent
ori=old/'n19-h9-seven-active-rotation-obstruction-1607'
book={}
for line in subprocess.check_output([sys.executable,'-I','-B',str(ori/'scan.py'),'--ledger'],text=True).splitlines()[:-1]:
    kind,g,m,ws=line.split(maxsplit=3)
    book[g,m]=(kind,literal_eval(ws))
for n in ('reciprocal-five-and-six-diameters','bare-reciprocal','half-reciprocal'):
    for line in (old/f'n19-h9-seven-active-{n}-1607'/'receipt.txt').read_text().splitlines():
        z=line.split()
        if z[0].isdigit() and len(z)==3:
            assert book.pop(tuple(z[1:]))[0]!='four'
left={v for v,(kind,w) in book.items() if not w and kind=='four'}
def edges(w):
    return {frozenset(map(int,w[k:k+2])) for k in range(0,len(w),2)}
expected=['0205141636','0205142536','0214162536']
counts=[0,0,0]
for line in (base/'receipt.txt').read_text().splitlines()[1:27]:
    g,m,mode,pair,step,active,inactive=line.split()
    assert (g,m) in left
    left.remove((g,m))
    G,M=edges(g),edges(m)
    mode,step=int(mode),int(step)
    counts[mode]+=1
    a=list(map(int,active));T=list(map(int,inactive))
    assert len(a)==7 and set(a)==set().union(*G) and set(a+T)==set(range(9))
    assert step in (-1,1) and sum(((a[(i+1)%7]-a[i])*step)%9 for i in range(7))==9
    def ren(R):
        return {frozenset(a.index(j) for j in e) for e in R if set(e)<=set(a)}
    assert ren(G)==edges('03041526') and ren(M)==edges(expected[mode])
    assert frozenset(T) not in M
    for i,X in zip(map(int,pair),T):
        j=(i+1)%7
        assert {u for u in a if frozenset((u,X)) in M}=={a[i],a[j]}
        assert i!=3
        k=(i+4 if i<3 else i-4);q=(k+1)%7
        assert 0<((X-a[k])*step)%9<((a[q]-a[k])*step)%9
        assert frozenset((a[i],a[k])) in G and frozenset((a[j],a[q])) in G
        legs=sum(frozenset(e) in M for e in ((a[i],a[q]),(a[j],a[k])))
        assert legs==(2 if i%4!=(0 if mode==2 else 1) else 1)
assert not left and counts==[7,7,12]
print('Independent 1607 ledger join and exact chart placements:',counts)
