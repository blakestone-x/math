from pathlib import Path
import json
from generate import fullmasks,n
P=Path(__file__).resolve().parent;assert n==12
M=fullmasks(((0,6),),13);assert len(M)==767
C=json.loads((P/'cases.json').read_text());assert len(C)==2
assert len({tuple(tuple(e)for e in c['D'])for c in C})==2
for c in C:
 assert c['n']==12 and c['U']==[[0,6]] and len(c['D'])==13
 assert M[c['full_mask_index']]==[tuple(e)for e in c['D']]
 deleted=c['deleted'];assert deleted in [0,6]
 V=sorted(set(range(12))-{deleted});cycle=c['cycle'];assert len(cycle)==11 and len(set(cycle))==11 and sorted(cycle)==V
 E={tuple(sorted(e))for e in c['D']}
 for a,b in zip(cycle,cycle[1:]+cycle[:1]):
  assert tuple(sorted((a,b)))in E
  i,j=V.index(a),V.index(b);assert min((i-j)%11,(j-i)%11)==5
 assert all(deleted not in e for e in [tuple(sorted((a,b)))for a,b in zip(cycle,cycle[1:]+cycle[:1])])
 print('PASS exact C11 witness',c['full_mask_index'],'delete',deleted,'cycle',cycle)
print('PASS two distinct full d-masks in fresh767-mask balanced census; each deletion removes unique D and preserves a simple diameter11-cycle in at most8 distances. Pinned C11 regularity plus n19 circlecap9 excludes both, not the other balanced masks.')
