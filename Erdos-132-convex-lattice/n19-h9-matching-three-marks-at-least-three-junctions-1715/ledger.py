"""Read predecessor --left output; no assumptions on the order of its raw labels."""
from itertools import combinations,permutations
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

letters="BPEFQA"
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
   nam=dict(zip(k,letters))
   nam.update(zip((x for x in order if x in V),'XYZ'))
   def words(S):return ' '.join(sorted(''.join(sorted(nam[x] for x in e))for e in S))
   ways.append((len(hull|doubles),''.join(nam[i]for i in order),words(G),words(M),''.join(map(str,sorted(doubles)))))
 assert len(ways)==1
 return ways[0]
rows=[r for r in map(decode,lines) if r]
assert len(rows)==986
counts=Counter(n for n,*rest in rows)
print("actual",sorted(counts.items()))
few={(o,g,m,h)for n,o,g,m,h in rows if n==2}
for row in sorted(few):print(*row)
assert counts=={2:10,3:435,4:541}
assert few=={(o,"AE AX BF EZ PQ",M,h)
 for o,M in [("BPXEFQYAZ","BE BQ FP FZ PY QX XY XZ"),("BPXEYFQAZ","BE BQ BY FP FZ QX XZ YZ")]
 for h in "02 04 23 24 34".split()}
