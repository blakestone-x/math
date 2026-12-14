#!/usr/bin/env python3
"""Exact q=3 connected, x=0 ten-square static + defect complete coverage."""
import sys,re,json,hashlib,math
from fractions import Fraction as F
from pathlib import Path
if not __debug__:raise RuntimeError("assertions must be enabled")


from itertools import combinations
from functools import lru_cache
pair=list(combinations(range(10),2))
bit={p:1<<i for i,p in enumerate(pair)}
def e(i,j):return bit[tuple(sorted((i,j)))]
@lru_cache(None)
def disks(P,I):
 if len(P)==2:return () if I else (e(*P),)
 out=[]
 a,b=P[:2];ab=e(a,b)
 # Third vertex on boundary. Child loops include all choices of interior split.
 for j in range(2,len(P)):
  cut=P[j]
  left=(a,)+P[j:]
  right=P[1:j+1]
  for t in range(1<<len(I)):
   L=tuple(i for k,i in enumerate(I) if t>>k&1)
   R=tuple(i for k,i in enumerate(I) if not t>>k&1)
   for x in disks(left,L):
    for y in disks(right,R):
     out.append(x|y|ab)
 # Third vertex interior. The former boundary edge lies outside the smaller disk.
 for z in I:
  R=tuple(i for i in I if i!=z)
  for x in disks((a,z)+P[1:],R):
   if not x&ab:out.append(x|ab)
 return tuple(out)
def masks(n):
 M=disks(tuple(range(n)),tuple(range(n,10)))
 assert len(set(M))==len(M)
 assert all(a.bit_count()==30-3-n for a in M)
 return M

from itertools import permutations
N=10
n=7
GG=masks(n)
S=10**6
expected={
 '0001111':(12,8126,[369,3054,2658,2045]),
 '0010111':(6,16170,[728,6090,5271,4081]),
 '0011011':(12,8126,[369,3054,2658,2045]),
 '0101011':(12,8126,[369,3054,2658,2045]),
}
D=[tuple((t*i+j)%n for i in range(n)) for t in (-1,1) for j in range(n)]
canon=sorted({min(''.join(w[d[i]] for i in range(n)) for d in D)
             for I in combinations(range(n),4) for w in [''.join('1' if i in I else '0' for i in range(n))]})
def rho(g,bits):
    r=0
    while g:
        x=g&-g
        r|=bits[x.bit_length()-1]
        g-=x
    return r
def setup(w):
    sym=[d+P for d in D if all(w[i]==w[d[i]] for i in range(n)) for P in permutations(range(n,10))]
    dbits=[tuple(e(d[i],d[j]) for i,j in pair) for d in sym]
    full=set(GG);M=set(full);representatives=set()
    while M:
        g=M.pop()
        O={rho(g,bits) for bits in dbits}
        assert O<=full
        M.difference_update(O);representatives.add(min(O))
    R={i for i,g in enumerate(GG) if g in representatives}
    counts=[0]*4
    for r in R:
        j=sum(bool(GG[r]&e(a,b)) for a,b in combinations(range(n,10),2))
        counts[j]+=1
    assert (len(sym),len(R),counts)==expected[w]
    h=hashlib.sha256(''.join(f'{i:012x}\n' for i in sorted(representatives)).encode()).hexdigest()
    cap=[[] for _ in range(4)]
    s=0
    for i,b in enumerate(map(int,w)):
        for t in range(b+1):cap[(s+t)%4].append(i)
        s=(s+b)%4
    assert s==0 and sum(map(len,cap))==11 and all(cap)
    return R,cap,len(sym),h
assert set(canon)==set(expected) and len(GG)==97020
WORDS={w:setup(w) for w in canon}
assert sum(len(z[0]) for z in WORDS.values())==40548
defect={92945}
wstar='0101011'
assert defect<=WORDS[wstar][0]
def inflated(w,g):
    out=[]
    E=[p for z,p in enumerate(pair) if g>>z&1]
    for i in range(10):
        d=sum(i in p for p in E)
        b=F(6-d,3) if i>=len(w) else F(5-2*d,6) if w[i]=='1' else F(4-d,3)
        t=F(314159,100000)*min(F(1),max(F(0),-b))/d
        out.append(F(1,10)+d*(t**3/6-t**5/120)/F(67,10)**2)
    return out

def pi_guard():
    def arctan(x,m):
        a=sum((-1)**j*x**(2*j+1)/(2*j+1) for j in range(m))
        b=a+(-1)**m*x**(2*m+1)/(2*m+1)
        return min(a,b),max(a,b)
    a,b=arctan(F(1,5),20)
    c,d=arctan(F(1,239),12)
    assert 16*a-4*d>F(314159,100000) and 16*b-4*c<F(22,7)
normal=((0,-1),(1,0),(0,1),(-1,0))
dot=lambda a,b:a[0]*b[0]+a[1]*b[1]
cross=lambda a,b,c:(b[0]-a[0])*(c[1]-a[1])-(b[1]-a[1])*(c[0]-a[0])
def hull(Q):
    V=sorted(set(map(tuple,Q)))
    def chain(A):
        B=[]
        for p in A:
            while len(B)>1 and cross(B[-2],B[-1],p)<=0:B.pop()
            B.append(p)
        return B[:-1]
    return chain(V)+chain(V[::-1]) if len(V)>1 else V

def val(P,wall,G=None):
    assert len(P)==N and all(P)
    M=[hull(Q) for Q in P]
    twice=[sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(H,H[1:]+H[:1])) for H in M]
    assert min(twice)>=0
    Z=[max(dot(normal[s],p) for i in I for p in M[i]) for s,I in enumerate(wall)]
    areas=G if G is not None else [F(1,10)]*N
    return sum(math.isqrt(2*q.numerator*a//q.denominator) for q,a in zip(areas,twice))-sum(Z),M

def cap(P,e):
    return all((x-xx)**2+(y-yy)**2<=S*S for z,(a,b) in enumerate(pair) if e>>z&1
               for x,y in P[a] for xx,yy in P[b])

def reconstruct(kind,B):
    assert len(B)==10
    if kind==0:
        assert all(all(len(p)==2 and all(type(x) is int for x in p) for p in Q) for Q in B)
        return B
    n=[(1,0),(1,1),(0,1),(-1,1),(-1,0),(-1,-1),(0,-1),(1,-1)]
    assert kind in (4,8)
    if kind==4:n=n[::2]
    assert all(len(q)==kind and all(type(x) is int for x in q) for q in B)
    R=[]
    for H in B:
        P=[]
        for k,(a,b) in enumerate(n):
            j=(k+1)%kind;c,d=n[j]
            assert a*d-b*c==1
            P.append((H[k]*d-H[j]*b,a*H[j]-c*H[k]))
        R.append(P)
    return R


def inputs():
    if sys.argv[1:]==['--stream']:
        # Memory-only check: one JSON [filename,text] per line, then null.
        for line in sys.stdin:
            row=json.loads(line)
            if row is None:return
            assert len(row)==2 and all(type(x) is str for x in row)
            yield row
        raise AssertionError('stream was not terminated')
    else:
        p=Path(__file__).resolve().parent
        files=sorted(p.glob('witness-*.jsonl')) if len(sys.argv)==1 else list(map(Path,sys.argv[1:]))
        for path in files:yield path.name,path.read_bytes().decode('ascii')


def main():
    pi_guard()
    require={w:x[0].copy() for w,x in WORDS.items()}
    for w,(G,_,h,sha) in WORDS.items():
        print("roster",w,h,len(G),sha)
    for i in sorted(defect):
        print("defect graph",wstar,i,format(GG[i],'012x'),' '.join(f'{a}{b}' for k,(a,b) in enumerate(pair) if GG[i]>>k&1))
    count={w:[0,0,0,100*S] for w in WORDS}
    filenames=set()
    actual_defect=set()
    for filename,content in inputs():
        r=re.fullmatch(r'witness-([01]{7})-([a-z0-9-]+)\.jsonl',filename)
        assert r and r.group(1) in WORDS and filename not in filenames
        assert content.isascii() and content.endswith('\n') and '\r' not in content
        filenames.add(filename)
        w,tag=r.groups()
        pressure=tag.startswith('defect-')
        if pressure:assert w==wstar
        nr=nt=0
        for line in content.splitlines():
            hits,kind,raw=json.loads(line)
            assert type(kind) is int and type(hits) is list and hits
            assert all(type(i) is int and i in require[w] for i in hits) and len(set(hits))==len(hits)
            P=reconstruct(kind,raw)
            j=0
            for i in hits:j|=GG[i]
            if pressure:
                assert all(i in defect for i in hits)
                actual_defect.update(hits)
                vals=[val(P,WORDS[w][1],inflated(w,GG[i])) for i in hits]
                score=min(x[0] for x in vals); B0=vals[0][1]
            else:
                assert w!=wstar or all(i not in defect for i in hits)
                score,B0=val(P,WORDS[w][1])
            assert score>4229706,(filename,hits,score)
            assert cap(B0,j),(filename,hits)
            require[w].difference_update(hits)
            box=count[w]
            box[0]+=1;box[1+int(pressure)]+=len(hits);box[3]=min(box[3],score)
            nr+=1;nt+=len(hits)
        print("file",filename,len(content),hashlib.sha256(content.encode()).hexdigest(),nr,nt,flush=True)
    assert actual_defect==defect
    assert all(not r for r in require.values()),{w:sorted(r) for w,r in require.items() if r}
    for w,(G,_,h,_) in WORDS.items():
        print("word",w,len(G),*count[w])
    print("static",sum(v[1] for v in count.values()),"defect",len(defect),"total",40548)
    print("polygons",sum(v[0] for v in count.values()),"files",len(filenames),"weakest score",min(v[3] for v in count.values()))
if __name__=='__main__':main()
