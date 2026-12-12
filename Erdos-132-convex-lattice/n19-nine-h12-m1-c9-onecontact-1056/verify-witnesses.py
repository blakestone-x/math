from pathlib import Path
import json
from generate import fullmasks
P=Path(__file__).resolve().parent;M=fullmasks(((0,6),),13);assert len(M)==767
C=json.loads((P/'cases.json').read_text());old=json.loads((P/'prior-twoleaves.json').read_text());assert len(C)==16 and len(old)==16
oldmap={c['full_mask_index']:c for c in old};ids=set()
for c in C:
 i=c['full_mask_index'];assert i not in ids;ids.add(i)
 assert M[i]==[tuple(e)for e in c['D']]and c['U']==[[0,6]]and c['n']==12
 assert c['previously_excluded']==(i in oldmap)
 if i in oldmap:assert c['D']==oldmap[i]['D']and c['terminal_index']==oldmap[i]['terminal_index']
 assert len(c['witnesses'])==1
 w=c['witnesses'][0];V=w['cycle_hull'];cy=w['cycle'];ex=w['extra'];gone=w['deleted'];E={tuple(e)for e in c['D']}
 assert gone in[0,6]and V==sorted(set(V))and len(V)==9 and set(cy)==set(V)and len(cy)==9
 assert sorted(V+ex)==sorted(set(range(12))-{gone})and len(ex)==2
 ce={tuple(sorted((a,b)))for a,b in zip(cy,cy[1:]+cy[:1])}
 assert len(ce)==9 and ce=={e for e in E if set(e)<=set(V)}
 assert all(min((V.index(a)-V.index(b))%9,(V.index(b)-V.index(a))%9)==4 for a,b in ce)
 parents=[sorted(y for y in V if tuple(sorted((x,y)))in E)for x in ex]
 assert parents==w['parents']and sorted(map(len,parents))==[0,1]
 print('PASS raw',i,'terminal',c['terminal_index'],'deleted',gone,'extra',ex,'parents',parents,'previous',c['previously_excluded'])
assert sorted(c['terminal_index']for c in C if not c['previously_excluded'])==[113,118,120,191,194,204,267,270,280,338,348,351]
assert len(ids&set(oldmap))==4 and len(ids|set(oldmap))==28 and not((ids|set(oldmap))&{131,179})
print('PASS16 exact one-contact witnesses;12 new distinct masks;union with16 two-leaf masks=28,disjoint2 C11. Geometric exclusion requires separately audited regular-contact theorem plus classified model exclusions.')
