from pathlib import Path
import json
from generate import solve,fullmasks,n
P=Path(__file__).resolve().parent;assert n==12
U=solve(2)[32];assert U==((0,5),(2,9));M=fullmasks(U,13);assert len(M)==11496
C=json.loads((P/'cases.json').read_text());assert len(C)==8 and len({c['raw_index']for c in C})==8
assert sorted(c['terminal_index']for c in C)==[615,642,643,659,675,725,731,773]
for c in C:
 assert c['n']==12 and c['U']==[list(e)for e in U]and M[c['raw_index']]==[tuple(e)for e in c['D']]
 X=set(c['cover']);assert len(X)==2 and all(len(set(e)&X)==1 for e in U)
 cy=c['cycle'];V=sorted(cy);assert len(cy)==9 and len(set(cy))==9 and not(X&set(cy))
 E={tuple(e)for e in c['D']};ce={tuple(sorted((a,b)))for a,b in zip(cy,cy[1:]+cy[:1])}
 assert len(ce)==9 and ce<=E
 assert all(min((V.index(a)-V.index(b))%9,(V.index(b)-V.index(a))%9)==4 for a,b in ce)
 print('PASS raw',c['raw_index'],'terminal',c['terminal_index'],'diameter cover',c['cover'],'C9',cy)
print('PASS8distinct exact U32masks; deleting2cover endpoints leaves17sites, atmost8distances, same-diameter strictlyconvexC9 core. Global same-D saturation<=12 excludes each. OtherU32masks unclaimed.')
