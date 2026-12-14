"""Exact pair multiplicities from the immutable published real-plane census.
Run Python 3.10+ with SymPy 1.14. This checker fetches, pins and reads five public files.
It does not re-prove the cited classification theorems."""
import builtins, concurrent.futures, hashlib, io, sys, types, urllib.request
from collections import Counter, defaultdict
from itertools import combinations

N = range(7,14)
assert [1+(n*(n-1)//2-1)//(n+1) for n in N] == [3,4,4,5,5,6,6]
T1=[(0,0),(1,0),(0,1),(-1,1),(-1,0),(0,-1),(1,-1),(1,1),(-1,2)]
T2=[(0,0),(1,0),(0,1),(-1,1),(1,-1),(1,1),(-1,0),(2,-1),(0,2)]
def q(a,b): return a*a+a*b+b*b
def tf(T):
    return Counter(q(a-c,b-d) for (a,b),(c,d) in combinations(T,2))
assert tf(T1)=={1:16,3:9,4:7,7:4}
assert tf(T2)=={1:15,3:9,4:6,7:6}
def add(p,q): return p[0]+q[0],p[1]+q[1]
def sub(p,q): return p[0]-q[0],p[1]-q[1]
def mul(p,q): return p[0]*q[0]+3*p[1]*q[1],p[0]*q[1]+p[1]*q[0]
A=[(1,0),(1,1),(-2,-1)]
S=Counter()
for a in A:
    x,y=mul(a,a); S[3*x,3*y]+=3
for a,b in combinations(A,2):
    aa,bb=mul(a,a),mul(b,b)
    S[mul(sub(a,b),sub(a,b))]+=3
    S[add(add(aa,bb),mul(a,b))]+=6
assert S=={(3,0):6,(6,3):18,(12,6):6,(21,12):6}
assert sorted([12,6,3])==[3,6,12] and sum([12,6,3])==21
print("Original small-order palette bounds and exact nonregular 9-site profiles checked")

BASE='https://raw.githubusercontent.com/alonamit1729/planar-distance-sets/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/seven-distances/'
PINS={
'fewdist.py':'ad122f1e69dadfbb78c4994f9e45a005a0d088c1f14bc9f3696579d571e4feff',
'fifteen/fifteen.py':'97ec143994a6f5eb0483f57e179e3ddcb980329a4e0244e285d8196a4d54ce54',
'six/six_distances.py':'6680402a08baa22204b64151427fa1674d10c47e70e7b1a35de9864bf76cd52f',
'data/L10.json':'39a9595682162a7e9e5ec48d65c6a1f42210856668349bd4ced5fadf8cd6cc3f',
'data/solutions.json':'0009b7ebf3dce76c4d57d6e4f11688f239736307eed1a6a7b57964b41139b3b6',
}
files=list(PINS)
def get(f):
    with urllib.request.urlopen(BASE+f,timeout=45) as r:
        x=r.read()
    assert hashlib.sha256(x).hexdigest()==PINS[f]
    return x.decode()
with concurrent.futures.ThreadPoolExecutor() as pool:
    pkt=dict(zip(files,pool.map(get,files)))
real=builtins.open
def op(p,*a,**k):
    for f in files[3:]:
        if str(p).endswith(f): return io.StringIO(pkt[f])
    return real(p,*a,**k)
def load(name,f):
    m=types.ModuleType(name)
    m.__file__='/audit/'+f
    sys.modules[name]=m
    exec(compile(pkt[f],m.__file__,'exec'),m.__dict__)
    return m
fd=load('fewdist',files[0]); fi=load('fifteen',files[1]); si=load('sixdist',files[2])
builtins.open=op
try:
    si.main()
    pats=fd.load_patterns(files[3]); sols=fd.load_solutions(files[4],pats)
finally:
    builtins.open=real
shapes=defaultdict(dict)
def save(X,n,root,field):
    key=fi.shape_key(X,root,field)
    profile=tuple(sorted(Counter(X.d2(a,b) for a,b in combinations(X.points,2)).values()))
    assert len(profile)==len(X.distances()) and sum(profile)==n*(n-1)//2
    assert sum(j<=n for j in profile)>=2,(n,profile)
    assert shapes[n].setdefault(key,profile)==profile
for row in sols:
    for sol in row:
        K=fd.place(sol.pattern,sol.lengths); d=len(K.distances())
        if d<=5:
            for root in sol.embeddings:
                K.root=root;save(K,10,root,sol.field)
        c,sbs=fd.grow(K,6-d)
        for s in sbs:
            if not s:continue
            X=K.with_points(c[j] for j in s); n=len(X.points)
            if n==11 and len(X.distances())>5:continue
            for root in sol.embeddings:
                X.root=root;save(X,n,root,sol.field)
assert {n:len(d) for n,d in shapes.items()}=={10:19,11:4,12:15,13:3}
for n,d in sorted(shapes.items()): print(n,len(d),sorted(Counter(d.values()).items()))
