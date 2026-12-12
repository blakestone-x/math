from pathlib import Path
import json
from generate import fullmasks
P=Path(__file__).resolve().parent;M=fullmasks(((0,6),),13);assert len(M)==767
C=json.loads((P/'cases.json').read_text());U=json.loads((P/'union-cases.json').read_text());assert len(C)==2 and len(U)==30
assert sorted(c['terminal_index']for c in C)==[59,353]
assert len({c['full_mask_index']for c in U})==30 and not({c['full_mask_index']for c in U}&{131,179})
for c in U:
 assert M[c['full_mask_index']]==[tuple(e)for e in c['D']]and c['n']==12 and c['U']==[[0,6]]
 E={tuple(e)for e in c['D']}
 for w in c['witnesses']:
  V=w['cycle_hull'];cy=w['cycle'];ex=w['extra'];gone=w['deleted']
  assert gone in[0,6]and len(V)==9 and V==sorted(set(V))and len(cy)==9 and set(cy)==set(V)
  assert sorted(V+ex)==sorted(set(range(12))-{gone})and len(ex)==2
  ce={tuple(sorted((a,b)))for a,b in zip(cy,cy[1:]+cy[:1])}
  assert len(ce)==9 and ce=={e for e in E if set(e)<=set(V)}
  assert all(min((V.index(a)-V.index(b))%9,(V.index(b)-V.index(a))%9)==4 for a,b in ce)
  assert w['parents']==[sorted(y for y in V if tuple(sorted((a,y)))in E)for a in ex]
 print('PASS union raw',c['full_mask_index'],'terminal',c['terminal_index'])
for c in C:
 assert c['D']==next(r['D']for r in U if r['full_mask_index']==c['full_mask_index'])
 assert len(c['witnesses'])==1 and c['witnesses'][0]['parents']==[[],[]]
print('PASS2 newzero-contact masks;30 distinctC9maskunion;disjoint2C11. Geometric exclusion uses linked population-free strict-C9 size<=10 theorem.')
