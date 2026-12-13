"""Compare against the seven lines of batch 1696, then audit each chart."""
from itertools import combinations
from pathlib import Path
import sys

labels="""0416263748 050614152736 34466778
0416273748 050614151726 34466778
0616273748 040517265868 34466778
151626273748 040514172558 18346778
1516273748 040514172658 18346778
1626374858 050615273668 18346778
1627374858 050615172668 18346778""".splitlines()

if len(sys.argv)>1:
 old=Path(sys.argv[1]).read_text().split("remaining 025: diameter, marks, occupied pairs\n")[1]
 assert old.split("mode 0 open")[0].splitlines()==labels

# Chart number, BFRPQUA, direction for counterclockwise digit traversal,
# and extra hull W,T if used.
rows=[
 (0,"6124073", 1,"",""),
 (1,"6114072", 1,"3","5"),
 (0,"6014872", 1,"",""),
 (4,"1652784",-1,"","0"),
 (2,"1652784",-1,"",""),
 (2,"6125873", 1,"",""),
 (3,"6115872", 1,"3","0")]

def pairs(s):
 return {frozenset(s[i:i+2]) for i in range(0,len(s),2)}

assert len(rows)==len(labels)==7
for (q,d,sign,W,T),lab in zip(rows,labels):
 D,M,H=map(pairs,lab.split())
 p=dict(zip("BFRPQUAWT",list(d)+[W,T]))
 same=q in (1,3)
 assert len(set(d+W+T))==len(d+W+T)-same and (p["R"]==p["F"])==same
 def pair(ab):
  return frozenset(p[a] for a in ab)
 def cycle(letters):
  offsets=[sign*(int(p[a])-int(p[letters[0]]))%9 for a in letters]
  assert offsets==sorted(set(offsets))
 cycle("BUQFAP" if same else "BUQFRAP")
 slots="BU PB" if q in (0,1) else "BU QF UQ"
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
  a,b={1:"QF",3:"PB",4:"RA"}[q]
  cycle(a+b+"T")
  marks+=" "+a+"T "+b+"T"
 used={frozenset(e) for e in combinations(set(d+W+T),2)}
 assert D&used=={pair(k)for k in big.split()}
 assert M&used=={pair(k)for k in marks.split()}
 print("chart",q,"BFRPQUA",d,"slots",slots,"W",W or "-","T",T or "-")