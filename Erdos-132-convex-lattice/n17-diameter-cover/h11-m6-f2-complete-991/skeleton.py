import itertools,json,collections
R=json.load(open('lens-types.json'))
def can(U):return min(tuple(sorted(tuple(sorted(((a*s+t)%11,(b*s+t)%11))) for a,b in U)) for s in [-1,1] for t in range(11))
M=[(i+1,i+6) for i in range(4)];out=collections.Counter()
for gs in itertools.combinations(range(3),2):
 for bs in itertools.product(range(2),repeat=2):
  U=M+[(g+1,g+7) if not b else (g+2,g+6) for g,b in zip(gs,bs)]
  for k in range(10):
   W=[(a+(a>k),b+(b>k)) for a,b in U];out[can(W)]+=1
C={can(r['U']) for r in R if r['C']}
assert set(out)==C
print('SKELETON_MATCH',len(out),sum(out.values()),dict(collections.Counter(out.values())))
