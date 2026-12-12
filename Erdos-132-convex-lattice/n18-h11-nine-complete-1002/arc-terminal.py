"""One residual step2 rank word; exact cyclotomic exclusion of added sites."""
from itertools import combinations
import json,sys
E=list(combinations(range(11),2));I={e:i for i,e in enumerate(E)}
arc=list(range(2,11))+[0];pos={v:j for j,v in enumerate(arc)}
expected=[8 if 1 in (a,b) else abs(pos[a]-pos[b]) for a,b in E]
for path in sys.argv[1:] or ['masks-11-2.json.native-terminal']:
 words=[w for r in json.load(open(path)) for w in r['words']]
 assert len(words)==2 and all(w==expected for w in words)
 assert sum(x==8 for x in expected)==12
# Primitive 48th root z, with Phi_48(z)=z^16-z^8+1=0.
def red(p):
 p=p+[0]*max(0,16-len(p))
 for k in range(len(p)-1,15,-1):
  v=p[k];p[k]=0;p[k-8]+=v;p[k-16]-=v
 return tuple(p[:16])
def z(k):
 p=[0]*48;p[k%48]=1;return red(p)
def expr(const,terms):return tuple((const if k==0 else 0)+sum(c*z(t)[k] for c,t in terms) for k in range(16))
palette=[expr(2,[(-1,k),(-1,-k)]) for k in range(1,10)]
assert len(set(palette))==9
for i in list(range(-7,0))+list(range(1,8)):
 squared=expr(3,[(-1,i),(-1,-i),(-1,1),(-1,-1),(1,i-1),(1,1-i)])
 assert squared not in palette
print('PASS step2: two occurrences, one exact arc rank word;12 hull d-pairs;14 extra-site candidates excluded by exact Phi48 remainders against nine distinct squared lengths.')
