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

def first(V,D,M,H):
 for rev in (1,-1):
  for anchor in C:
   for L,R in permutations(V,2):
    d=''.join(str((int(anchor)+rev*i)%9) for i in range(9) if str((int(anchor)+rev*i)%9) in C+L+R)
    if d[2]!=L or d[7]!=R:continue
    p=dict(zip('QALBPUFR',d))
    def pair(ab):return frozenset(p[a] for a in ab)
    used={frozenset(e) for e in combinations(d,2)}
    if sum(pair(k) in H for k in 'BP UF PU QA'.split())<2:continue
    for mode in range(4):
     big='BF FL BR PQ AU'+(' PR' if mode==2 else '')
     marks='AF BQ LU'+(' LR' if mode!=1 else '')+(' PR' if mode<2 else '')
     if D&used!={pair(k) for k in big.split()}:continue
     for m in ('PA','QU'):
      if M&used=={pair(k) for k in (marks+' '+m).split()}:return mode
 return None
# Chart number, BFRPQUA, direction for counterclockwise digit traversal,
# and extra hull W,T if used.
rows=[
 (0,"6124073", 1,"","5"),
 (1,"6114072", 1,"3","5"),
 (0,"6014872", 1,"","5"),
 (4,"1652784",-1,"","0"),
 (2,"1652784",-1,"",""),
 (2,"6125873", 1,"",""),
 (3,"6115872", 1,"3","0")]

mapping=dict(zip("0416263748 0416273748 0616273748 151626273748 1516273748 1626374858 1627374858".split(),rows))
stat=Counter()
for lab in lines:
 V,g,m,h=lab.split()
 D,M,H=map(pairs,[g,m,h])
 C=''.join(str(i) for i in range(9) if str(i) not in V)
 starts={i for i in range(6) if frozenset([C[i],C[(i+2)%6]])in M}
 assert len(starts)==3
 if not any({i,(i+1)%6,(i+2)%6}==starts for i in range(6)):continue
 q=first(V,D,M,H)
 if q is not None:stat['first',q]+=1;continue
 assert V=='025'
 (q,d,sign,W,T)=mapping[g]
 p=dict(zip("BFRPQUAWT",list(d)+[W,T]))
 same=q in (1,3)
 assert len(set(d+W+T))==len(d+W+T)-same and (p["R"]==p["F"])==same
 def pair(ab):
  return frozenset(p[a] for a in ab)
 def cycle(letters):
  offsets=[sign*(int(p[a])-int(p[letters[0]]))%9 for a in letters]
  assert offsets==sorted(set(offsets))
 cycle("BUQFAP" if same else "BUQFRAP")
 slots="BU PB" if q in (0,1) else "BU QF"
 centers="134678"
 for ab in slots.split():
  i,j=(centers.index(p[a]) for a in ab)
  assert (j-i)%6==sign%6 and pair(ab) in H
 big="BF BR PQ UA"
 marks="BQ BA RU"
 if q==4:big+=" FP";marks+=" PR"
 else:marks+=" FP"
 if same:
  cycle("UAW")
  big+=" UW"
 if T:
  a,b={0:"QF",1:"QF",3:"PB",4:"RA"}[q]
  cycle(a+b+"T")
  marks+=" "+a+"T "+b+"T"
 used={frozenset(e) for e in combinations(set(d+W+T),2)}
 assert D&used=={pair(k)for k in big.split()}
 if q==0 and pair('PU')in M:marks+=' PU'
 if q==3 and pair('WQ')in M:marks+=' WQ'
 assert M&used=={pair(k)for k in marks.split()}
 stat["second",q]+=1
print(sorted(stat.items()))
assert sum(stat.values())==126
