from pathlib import Path
from itertools import combinations
import json
P=Path(__file__).resolve().parent;n=15

def edge(a,b):return tuple(sorted((a%n,b%n)))
def canon(u):return min(tuple(sorted(edge(a+s*x,a+s*y)for x,y in u))for a in range(n)for s in[-1,1])
def sep(u):
 A={v for e in u for v in e}
 return all((v+1)%n not in A for v in A)
def cross(e,f):
 a,b=e;c,d=f
 return ((a<c<b)!=(a<d<b)) and ((c<a<d)!=(c<b<d))
E=[e for e in combinations(range(n),2)if min(e[1]-e[0],n-e[1]+e[0])>=6];assert len(E)==30
pins=json.loads((P/'pinned-shapes.json').read_text());new=json.loads((P/'new-p3edge-shapes.json').read_text())
expected={'matching_step6':'391ddbd1a7c3cf6673fd9dc82a051131f0828544','matching_step7':'2cac7cb407b873ef8e0c6d002b5ff573217b37f2','path':'e341bc511a417b4cc8540adc7b65b1fd09ac8c72','m1':'acbdb1b9adb458cd36af60792dfe502dc1a02207','m2match':'80d9a53eedceb5c0a37a2dc2c523fb7642a630ad','m2contact':'ad6a96eba3433c1afbb7bff95ba49090c0946f30','m4':'552317add6f38506e3d3282a3c9dceecd79eb040','m5':'a88637d5204e965ccf1b56337862a353eb832676','m6':'a88637d5204e965ccf1b56337862a353eb832676','m7':'90381e2ae5ea033bc0e41b9614c964284d0fbe79'}
assert {r['sector']:r['sha']for r in pins}==expected
by={r['sector']:{canon(q['U'])for q in r['rows']if sep(q['U'])}for r in pins}
newshapes={canon(q['U'])for q in new};assert len(newshapes)==13
covered={1:by['m1'],2:by['m2match']|by['m2contact'],3:by['matching_step6']|by['matching_step7']|by['path']|newshapes,4:by['m4'],5:by['m5'],6:by['m6'],7:by['m7']}
assert len(by['m2match']&by['m2contact'])==0 and len(by['m2contact'])>0
for m in range(1,8):
 S=set();raw=0
 for u in combinations(E,m):
  if not sep(u):continue
  if any(not(set(e)&set(f))and not cross(e,f)for e,f in combinations(u,2)):continue
  A={v for e in u for v in e};assert len(A)<=7 and all(sum(v in e for e in u)<=2 for v in A)
  raw+=1;S.add(canon(u))
 assert S==covered[m]
 print('PASS multiplicity',m,'labeled',raw,'types',len(S),'exact pinned shape coverage')
print('PASS full h15 separated-active synthesis: m1..7 exact graph sets covered; m>=8 impossible by at most7active vertices and degree<=2. Depends on the new P3+edge proof plus the pinned published proofs, not just these shape counts.')
