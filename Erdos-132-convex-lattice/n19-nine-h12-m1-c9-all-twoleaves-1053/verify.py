from pathlib import Path
import json,subprocess,sys
from generate import fullmasks,n
P=Path(__file__).resolve().parent;assert n==12
M=fullmasks(((0,6),),13);assert len(M)==767
C=json.loads((P/'cases.json').read_text());assert len(C)==16 and sum(len(c['witnesses'])for c in C)==22
assert len({c['full_mask_index']for c in C})==16 and not({c['full_mask_index']for c in C}&{131,179})
assert sorted(c['terminal_index']for c in C)==[98,190,266,268,269,275,278,279,294,295,298,304,305,307,309,352]
counts={2:0,3:0,4:0}
for c in C:
 assert c['n']==12 and c['U']==[[0,6]]and len(c['D'])==13
 assert M[c['full_mask_index']]==[tuple(e)for e in c['D']]
 E={tuple(e)for e in c['D']}
 for w in c['witnesses']:
  gone=w['deleted'];V=w['cycle_hull'];cycle=w['cycle'];extra=w['extra'];assert gone in [0,6]
  assert len(V)==9 and V==sorted(set(V))and set(cycle)==set(V)and len(cycle)==9
  assert sorted(V+extra)==sorted(set(range(12))-{gone})and len(extra)==2
  cycleedges={tuple(sorted((a,b)))for a,b in zip(cycle,cycle[1:]+cycle[:1])}
  assert len(cycleedges)==9 and cycleedges=={e for e in E if set(e)<=set(V)}
  assert all(min((V.index(a)-V.index(b))%9,(V.index(b)-V.index(a))%9)==4 for a,b in cycleedges)
  parents=[sorted(y for y in V if tuple(sorted((x,y)))in E)for x in extra]
  assert parents==w['parents']and all(len(a)==1 for a in parents)
  a,b=(V.index(x[0])for x in parents);gap=min((a-b)%9,(b-a)%9);assert gap==w['gap']and gap in[2,3,4];counts[gap]+=1
  for shift in range(9):
   for sign in [-1,1]:
    x,y=(shift+sign*a)%9,(shift+sign*b)%9;assert min((x-y)%9,(y-x)%9)==gap
 print('PASS mask',c['full_mask_index'],'terminal',c['terminal_index'],'witnesses',[(w['deleted'],w['gap'])for w in c['witnesses']])
assert counts=={2:4,3:6,4:12}
for src,out in [('verify.py','replay.txt'),('interval-check.py','interval-replay.txt')]:
 text=subprocess.check_output([sys.executable,str(P/'regular9'/src)],text=True);assert text==(P/'regular9'/out).read_text()
text=subprocess.check_output([sys.executable,str(P/'finite291b'/'verify-pairs.py')],text=True);assert text==(P/'finite291b'/'replay.txt').read_text()
print('PASS16 distinct masks and22 witnesses:4 gap2,6 gap3,12 gap4. No overlap with2 C11 masks; all exact checks complete.')
