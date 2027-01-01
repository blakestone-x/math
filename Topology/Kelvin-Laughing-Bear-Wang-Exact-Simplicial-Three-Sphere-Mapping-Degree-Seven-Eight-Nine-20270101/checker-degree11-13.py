"""Exact degree 11-13 at fifteen vertices.
Degree 11 and 12 certified integral hulls. Degree 13 certified all-positive PL
sphere through legal Pachner path from degree-10 14-vertex polytope.
No claim of a polytopal degree-13 witness.
"""
from itertools import combinations,permutations
C=[0,0,1,2,3,4,1,2,3,4,2,4,1,3,0]
BASE="0238 023b 024a 024b 0258 025a 0358 035c 03bd 03cd 045a 045c 047b 047c 067b 067d 06bd 079c 079d 09cd 128a 128b 12ab 136b 136d 138b 138c 139c 139d 1467 146b 1479 149c 14ab 14ac 158a 158c 15ac 1679 169d 238b 24ab 258a 358c 36bd 39cd 45ac 467b 479c 679d"
F11="0238 023b 024a 024b 0258 025a 0358 035c 03bd 03cd 045a 045c 047b 047c 067b 067d 06bd 079c 079d 09cd 128a 128b 12ab 1368 136b 138b 1467 146b 1479 149c 14ab 14ac 1679 1689 189a 19ac 238b 24ab 258a 3568 356e 35ce 36bd 36de 39cd 39ce 39de 45ac 467b 479c 568e 58ae 5ace 679d 689e 69de 89ac 89ce 8ace"
F12="024a 024b 025a 025d 027b 027d 0356 035d 036d 045a 045c 047b 047c 0568 0578 057c 0678 0679 069d 079d 1235 123d 1258 128a 12ab 12bd 1358 1368 1369 139d 1469 146a 149c 14ab 14bc 168a 17bc 17bd 17cd 19cd 235d 24ab 258a 27bd 3568 369d 45ac 469a 47bc 49ae 49ce 4ace 578c 58ae 58ce 5ace 6789 689e 68ae 69ae 789e 78ce 79cd 79ce"
F13="0257 0258 027d 028a 02ab 02bd 0457 045c 047c 058a 05ac 079c 079d 09cd 0abd 0acd 1235 1238 1245 1247 127b 128b 1345 1346 1369 1389 146b 147b 169d 16ab 16ad 189c 18ab 18ac 19ac 19ad 2358 2457 27bd 28ab 345c 346b 34be 34ce 358e 35ce 3689 368e 36be 47bc 4bce 58ac 58ce 679d 679e 67de 689e 6abd 6bde 789c 789e 78ce 7bce 7bde 9acd"
P11=[[0,0,0,0],[0,0,0,100000],[100000,0,0,0],[0,100000,0,0],[-12493,-33912,-67019,76166],[-29540,-10811,74332,813],[-47143,130570,-78380,62415],[-38238,12508,-72935,63902],[0,0,100000,0],[-72207,36878,-39686,54854],[1449,-64368,38969,95329],[96570,62078,-120042,69137],[-80241,-18552,-12146,47457],[-40112,102586,-52702,42850],[-36174,-6581,62406,7207]]
P12=[[0,0,0,100000],[-84618,46929,171822,1147],[0,0,0,0],[-55911,12718,129372,43025],[-38484,125049,661,86391],[-30861,6589,6283,130577],[-65858,36340,94771,125574],[100000,0,0,0],[-58741,26999,43864,151054],[-9095,58451,160643,36371],[-73067,79608,9311,142126],[0,100000,0,0],[55350,105922,62903,26669],[0,0,100000,0],[-13814,76710,63502,97725]]
M13="679d|e 09|7cd 79d|ce 6e|79d 45|0ac 03c|5d 02a|45 0cd|57 0a|45c 245|0a 45|0ac 8b|123 023|8b 23|18b 7cd|5e 5cd|3e 79c|4e 7ce|45 7c|045 9de|7c 14c|9a 9e|47c 39|1cd 08b|23 7cd|9e 07d|56 0c|45a 57d|6e 0a|245 045|27 7c|49e 49c|ae 04|27b 69|17d 7de|69 7d|169 ab|124 19c|ad 14a|29 08|235 67b|04 7b|024 4c|5ae 17|469 046|7b 35c|8e 8a|125 16d|39 169|34 79|46e 8b|123 28|135 056|7d 49a|2e 16|34b 4a|25e 1b|234 39d|16 39|146 18|35c 5ce|8a 9c|ade 5ae|28 2b|034 2ae|89 8ae|9c ae|9cd 129|4a 25a|18 346|1b 249|ae 149|6a 56|7de 45|27e 047|2b 5a|18c 36|1bd 5c|138 13d|bc 8ce|39 247|be ad|19c ac|189 3de|5c 5de|7c 8c|139 35e|8c 35d|0c 023|45 29|8ae 3d|0bc 47|6be 02b|47 28e|5a 2b|47e be|467 047|2b 28|15a 6de|79 de|79c 23|145 12|45a 3e|89c 06|7bd 045|23 247|be 5d|07c 47|6be 345|12 2be|47 be|467 19a|68 247|be 189|36 19c|3d 35c|08 18a|56 58e|ac 58c|0a 03c|8b 58a|06 04|23b 47|6be 2be|47 be|467 18|356 58|036 34|12b 8e|9ac 6e|479 79e|4c 07b|2d 2a|45e 2e|457 1a|456 45a|6e 4a|69e 03b|28 23b|18 7e|45c 5ce|4a 69a|8e 469|7e 08c|ab 08b|2a 156|34 06a|58 19|36d 3b|18c 38c|19 146|3b 49|7ce 8bc|1a 06|358 456|3e 9a|8ce 0bc|ad 7cd|09 58a|06 346|be 58|036 46|7be 023|58 68e|9a 5ac|04 8e|9ac 5c|047 03|568 356|8e 3c|19d 8c|19a bc|1ad 47e|bc 06|58a 56|8ae 6a|89e 1bd|6a 3d|169 04a|5c 679|de 1c|9ad 24b|17 13b|46 4a|5ce 67|bde 1d|69a 45e|3c 39|168 9de|67 19|68a 5ae|8c 6ab|1d 6ad|19 6a|189 168|39 1bd|6a ae|89c 9ce|78 89a|1c"
def face(s):return frozenset(int(x,16) for x in s)
def decode(s):return {face(t) for t in s.split()}
def move(T,word):
 a,b=map(face,word.split("|"))
 assert not (a&b) and len(a|b)==5 and 2<=len(a)<=4
 assert not any(b<=t for t in T)
 old={(a|b)-{x} for x in b}
 assert {t for t in T if a<=t}==old
 new={(a|b)-{x} for x in a}
 assert not (new&(T-old)) and all(len(t)==4 for t in new)
 return (T-old)|new
def oriented_degree(T):
 inc={}
 for t in T:
  for i,x in enumerate(sorted(t)):inc.setdefault(t-{x},[]).append((t,(-1)**i))
 assert all(len(L)==2 for L in inc.values())
 root=min(T,key=lambda t:tuple(sorted(t)));z={root:1};queue=[root]
 for t in queue:
  for i,x in enumerate(sorted(t)):
   s,c=next(pair for pair in inc[t-{x}] if pair[0]!=t)
   v=-z[t]*(-1)**i*c
   if s in z:assert z[s]==v
   else:z[s]=v;queue.append(s)
 assert len(z)==len(T)
 plus=[0]*5;minus=[0]*5
 for t,s in z.items():
  colors=[C[i] for i in sorted(t)];assert len(set(colors))==4
  j,=set(range(5))-set(colors)
  sign=s*(-1)**(j+sum(colors[i]>colors[k] for i in range(4) for k in range(i+1,4)))
  (plus if sign>0 else minus)[j]+=1
 ds=[a-b for a,b in zip(plus,minus)];assert len(set(ds))==1
 return (plus,minus) if ds[0]>=0 else (minus,plus)
T=decode(BASE);assert oriented_degree(T)==([10]*5,[0]*5)
for step in M13.split():
 T=move(T,step);oriented_degree(T)
assert len(M13.split())==199 and T==decode(F13) and len(T)==65 and len(set().union(*T))==15
assert oriented_degree(T)==([13]*5,[0]*5)
print("PASS degree 13: 199 legal moves; 15 vertices, 65 facets, +",[13]*5,"-",[0]*5)
perms=[(q,(-1)**sum(q[i]>q[j] for i in range(4) for j in range(i+1,4))) for q in permutations(range(4))]
def det(A):return sum(s*A[0][q[0]]*A[1][q[1]]*A[2][q[2]]*A[3][q[3]] for q,s in perms)
def hull(P,F):
 g=set();count=0;mind=None;allmin=None;plus=[0]*5;minus=[0]*5
 for t in combinations(range(len(P)),4):
  a=P[t[0]];A=[[x-y for x,y in zip(P[i],a)] for i in t[1:]]
  vals=[det(A+[[x-y for x,y in zip(P[u],a)]]) for u in range(len(P)) if u not in t]
  assert all(vals);count+=len(vals);m=min(map(abs,vals));allmin=m if allmin is None else min(allmin,m)
  if all(v>0 for v in vals) or all(v<0 for v in vals):
   g.add(t);mind=m if mind is None else min(mind,m)
   colors=[C[i] for i in t];assert len(set(colors))==4
   j,=set(range(5))-set(colors);sign=(1 if vals[0]>0 else -1)*(-1)**(j+sum(colors[i]>colors[k] for i in range(4) for k in range(i+1,4)))
   (plus if sign>0 else minus)[j]+=1
 assert g==F and len(set().union(*map(set,g)))==len(P)
 d=[a-b for a,b in zip(plus,minus)];assert len(set(d))==1
 if d[0]<0:plus,minus=minus,plus
 print("PASS",abs(d[0]),len(g),count,mind,allmin,plus,minus)

hull(P11,{tuple(sorted(t)) for t in decode(F11)})
hull(P12,{tuple(sorted(t)) for t in decode(F12)})
assert oriented_degree(decode(F11))==([11,11,12,12,11],[0,0,1,1,0])
assert oriented_degree(decode(F12))==([12,12,13,12,13],[0,0,1,0,1])
print("PASS independent combinatorial orientation checks for both exact hulls.")

