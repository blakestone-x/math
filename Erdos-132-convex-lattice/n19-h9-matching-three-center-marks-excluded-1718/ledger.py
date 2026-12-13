"""Read predecessor --left output; no assumptions on the order of its raw labels."""
from collections import Counter
from hashlib import sha256
from pathlib import Path
import sys
lines=Path(sys.argv[1]).read_text().splitlines()[-1112:]
assert len(set(lines))==1112
digest=sha256("\n".join(sorted(lines)).encode()).hexdigest()
assert digest=="1121867e221f97af947f339848e66090ec49386dc0af187276d654d03a79edfc"
print("label sha256",digest)

def pairs(s):
 return {frozenset(s[i:i+2]) for i in range(0,len(s),2)}

def slot(x,y,C):
 return frozenset([C[x%6],C[y%6]])
def decode(lab):
 V,g,m,h=lab.split()
 G,M,H=map(pairs,[g,m,h])
 C=''.join(str(i) for i in range(9) if str(i) not in V)
 starts={i for i in range(6)if slot(i,i+2,C)in M}
 if any({i,(i+1)%6,(i+2)%6}==starts for i in range(6)):return None
 ways=[]
 for s in (1,-1):
  for b in range(6):
   order=''.join(str((int(C[b])+s*i)%9)for i in range(9))
   k=''.join(i for i in order if i in C)
   if {i for i in range(6)if slot(i,i+2,k)in M}!={0,1,4}:continue
   def contacts(x):
    return {i for i in range(6)if frozenset([x,k[i]])in M}
   hull={i for i in range(6)for x in V if not any(x in e and e&set(C)for e in G) and contacts(x)=={i,(i+1)%6}}
   doubles={i for i in range(6)if slot(i,i+1,k)in H}
   assert len(doubles)==len(H)>=2 and not hull&doubles
   assert {e for e in G if e<=set(C)}=={slot(i,i+3,k)for i in range(3)}
   assert {e for e in M if e<=set(C)}=={slot(i,i+2,k)for i in (0,1,4)}
   ways.append((tuple(sorted(doubles)),tuple(sorted(hull)),len(M)))
 assert len(ways)==1
 return ways[0]
rows=[r for r in map(decode,lines) if r]
assert len(rows)==986

assert sum(len(D+H)==2 for D,H,e in rows)==10
left=[(D,H,e)for D,H,e in rows if len(D+H)>=3]
assert len(left)==976
single=Counter()
chosen=Counter()
def digits(indices):
 return ''.join(map(str,sorted(indices))) or '-'
for D,H,e in left:
 singles=10-len(D)
 assert singles>=6 and e+2*len(D)+singles==20
 assert not set(D)&set(H)
 single[singles]+=1
 # Take two nonvertex doubles first. Add a third double if
 # available; otherwise one hull occupant. This guarantees low pairs.
 T=tuple(sorted((D+H)[:3]))
 assert len(set(T))==3 and len(set(T)&set(D))>=2
 assert not ({0,3}<=set(T)or {2,5}<=set(T))
 chosen[digits(D),digits(H),digits(T),singles]+=1
print("singly supported nonvertices",sorted(single.items()))
print("doubles hull chosen singles labels")
for k,v in sorted(chosen.items()): print(*k,v)
