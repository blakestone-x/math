import json,itertools
E=list(itertools.combinations(range(10),2));I={e:i for i,e in enumerate(E)}
def norm(w):
 R={v:i for i,v in enumerate(sorted(set(w)))};return tuple(R[v]for v in w)
def canon(w):
 w=norm(w)
 return min(tuple(w[I[tuple(sorted(((d*a+r)%10,(d*b+r)%10)))]]for a,b in E)for d in[-1,1]for r in range(10))
for step,expected in [(4,{1:7,0:2,5:2}),(5,{0:14,4:14,18:2})]:
 W=json.load(open(f'cm-cone-open-{step}.json'));groups={}
 for i,w in enumerate(W):groups.setdefault(canon(w),[]).append(i)
 assert len(groups)==len(expected)
 for rep,num in expected.items():
  assert len(groups[canon(W[rep])])==num
 print('PASS residual dihedral/order compression',step,expected)
