from input import *
import json
R=[]
for idx,U in enumerate(solve(5)):
 A={v for e in U for v in e}
 if len(A)!=8:continue
 Z=sorted(set(range(11))-A)
 C=[e for e in combinations(Z,2) if all(allowed(e,f) for f in U)]
 G=[sum((v-Z[k])%11 < (Z[(k+1)%3]-Z[k])%11 for v in A) for k in range(3)]
 R.append({'idx':idx,'U':U,'Z':Z,'C':C,'G':G})
print('types',len(R),'noInactiveChord',sum(not r['C'] for r in R),'Ccounts',Counter(len(r['C']) for r in R),'gaps',Counter(tuple(sorted(r['G'])) for r in R))
assert len(R)==65 and Counter(len(r['C']) for r in R)=={0:52,1:9,2:4}
if '--check' in __import__('sys').argv:assert json.loads(json.dumps(R))==json.load(open('lens-types.json'))
else:json.dump(R,open('lens-types.json','w'))
