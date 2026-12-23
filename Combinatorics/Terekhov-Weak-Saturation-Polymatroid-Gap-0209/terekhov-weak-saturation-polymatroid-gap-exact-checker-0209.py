
from itertools import combinations,permutations
from collections import Counter
from functools import lru_cache
N=6
E=list(combinations(range(N),3)); M=len(E); FULL=(1<<M)-1
index={e:i for i,e in enumerate(E)}
H=7368
perms=[tuple(index[tuple(sorted(p[v] for v in e))] for e in E) for p in permutations(range(N))]
def image(mask,p):
    result=0
    while mask:
        b=mask&-mask; mask-=b;result|=1<<p[b.bit_length()-1]
    return result
copies={image(H,p) for p in perms}
rules={}
for C in copies:
    x=C
    while x:
        b=x&-x;x-=b
        rules[C^b]=rules.get(C^b,0)|b
@lru_cache(None)
def close(S):
    while True:
        T=S
        for A,b in rules.items():
            if S&A==A:T|=b
        if T==S:return S
        S=T
@lru_cache(None)
def canon(S):
    return min(image(S,p) for p in perms)
def cr(S):
    return canon(close(S))
# For k=6 require every labelled mask, compressed by exact orbit.
remain={sum(1<<i for i in X) for X in combinations(range(M),6)}
count=len(remain);reps=0;maxcl=0;witness=None
while remain:
    S=min(remain);orb={image(S,p) for p in perms};remain.difference_update(orb); reps+=1
    C=close(S); assert C!=FULL
    maxcl=max(maxcl,C.bit_count())
    if witness is None:
        x=FULL^C
        while x:
            b=x&-x;x-=b
            if close(S|b)==FULL:witness=S|b;break
assert witness is not None and witness.bit_count()==7
print("H",H,"copies",len(copies),"rules",len(rules),"six masks",count,"orbits",reps,"max closed size",maxcl,"seven",witness,[E[i] for i in range(M) if witness>>i&1])
cert=[
(7,'cap',0,1,0),
(4,'sub',0,1,2),
(1,'sub',1,2,32),
(2,'cap',3,65536,0),
(1,'cap',21,2,0),
(1,'cap',23,262144,0),
(2,'cap',1044,512,0),
(2,'cap',1556,2048,0),
(1,'cap',1580,256,0),
(1,'sub',3164,1,256),
(1,'cap',3164,2,0),
(2,'cap',3348,32768,0),
(1,'cap',3356,1,0),
(1,'sub',3356,32,512),
(1,'sub',3420,1,512)]
lhs=Counter();rhs=0
for mult,kind,S,b,c in cert:
 assert b&(b-1)==0 and S&b==0
 if kind=='cap':
  lhs[cr(S|b)]+=mult;lhs[cr(S)]-=mult;rhs+=mult
  print(mult,kind,S,b,c,'classes',cr(S|b),cr(S))
 else:
  assert c&(c-1)==0 and (S|b)&c==0
  for X,sign in [(S,1),(S|b|c,1),(S|b,-1),(S|c,-1)]:lhs[cr(X)]+=mult*sign
  print(mult,kind,S,b,c,'classes',*[cr(X) for X in [S,S|b|c,S|b,S|c]])
lhs.pop(cr(0),None);lhs={S:a for S,a in lhs.items() if a}
print(lhs,rhs)
assert lhs=={FULL:3} and rhs==20
print('EXACT PASS')

# The following integer groups specify 12 times a feasible rank on
# canonical closures. No numerical optimization is used in the checks.
groups = {
0:[0],
12:[1],
24:[3,20,1536],
36:[7,19,21,28,1044,1064,1537],
48:[15,23,29,54,58,184,1043,1045,1052,1062,1065,1066,1188,1192,1539,1541,1556,1572,1576,3840,12576],
58:[55,183],
60:[31,59,62,185,220,1047,1063,1067,1070,1078,1082,1084,1132,1189,1193,1196,1208,1228,1543,1555,1557,1564,1573,1574,1577,1578,1580,1700,3220,3224,3348,3368,3400,3841,3842,3968,7368,12577,12640],
62:[207,3219,3912,3969,8064,8065,12486,14016,77128,77640],
64:[3164],
68:[126,3126,3356,12579],
70:[63,127,187,191,221,223,254,255,495,511,1023,1071,1079,1083,1133,1191,1197,1207,1209,1212,1229,1260,1551,1559,1575,1581,1594,1596,1644,1645,1701,3127,3221,3223,3225,3254,3255,3256,3347,3370,3384,3402,3404,3476,3843,3846,3849,3860,3970,3976,11443,11447,11600,12581,12593,12768,13104,14112,76983],
72:[1134,1195,1231,1244,1579,1582,1590,3130,3227,3228,3349,3350,3369,3420,3496,3977,7370,11604,11612,12642,14032,31200,78740,241500],
74:[12583,12591,12595,13619],
75:[14128],
76:[7388],
78:[1516,3385,3386,3406,3497,3498,3847,3851,3861,3974,3978,3982,3988,11448,11601,12646,13666,13792,31440],
80:[1199,1211,1261,1262,1517,1583,1591,1595,1646,1703,1719,3257,3258,3351,3418,3478,3855,11449,11603,1048575]
}
tab={S:w for w, ss in groups.items() for S in ss}
assert len(tab)==217==sum(map(len,groups.values()))
# Enumerate all mask orbits via the adjacent transpositions. Each orbit's
# smallest member is its exact canonical representative.
from array import array
adj=[]
for i in range(N-1):
    p=list(range(N)); p[i],p[i+1]=p[i+1],p[i]
    adj.append(tuple(index[tuple(sorted(p[v] for v in e))] for e in E))
rep=array('i',[-1])*(FULL+1); all_reps=[]
for S in range(FULL+1):
    if rep[S]>=0:continue
    rep[S]=S; queue=[S]
    for A in queue:
        for p in adj:
            B=image(A,p)
            if rep[B]<0:rep[B]=S;queue.append(B)
    all_reps.append(S)
assert len(all_reps)==2136
closed_reps={rep[close(S)] for S in all_reps}
assert closed_reps==set(tab)
assert all(rep[close(S)]==S for S in closed_reps)
rr={S:tab[rep[close(S)]] for S in all_reps}
def rank12(S):return rr[rep[S]]
assert rank12(0)==0 and rank12(FULL)==80
checks=0
for S in all_reps:
    assert 0<=rank12(S)<=12*S.bit_count()
    x=FULL^S
    while x:
        b=x&-x;x-=b
        assert 0<=rank12(S|b)-rank12(S)<=12
        y=x
        while y:
            c=y&-y;y-=c
            assert rank12(S)+rank12(S|b|c)<=rank12(S|b)+rank12(S|c)
            checks+=1
for C in copies:
    x=C
    while x:
        b=x&-x;x-=b
        assert rank12(C)==rank12(C^b)
print("Primal rank",rank12(FULL),"/12; closed orbit classes",len(tab),
      "; local submod checks",checks)
print("FULL EXACT CERTIFICATE PASS")
