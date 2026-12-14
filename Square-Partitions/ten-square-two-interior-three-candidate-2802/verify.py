#!/usr/bin/env python3
"""Exact q=2 connected, x=0 ten-square static + defect coverage; three explicit residuals."""
import sys,re,json,hashlib,math
from fractions import Fraction as F
from pathlib import Path
if not __debug__:raise RuntimeError("assertions must be enabled")

from itertools import combinations,product
from functools import lru_cache
N=10
n=8
pairlist=list(combinations(range(10),2)); pairnum={e:i for i,e in enumerate(pairlist)}
edg=lambda a,b:1<<pairnum[tuple(sorted((a,b)))]
@lru_cache(None)
def arcs(P):
  if len(P)==2:return (edg(P[0],P[-1]),)
  return tuple(a|b|edg(P[0],P[-1]) for k in range(1,len(P)-1)
                for a in arcs(P[:k+1]) for b in arcs(P[k:]))
@lru_cache(None)
def sector_with_inner(P):
  if len(P)<3:return ()
  out=[]
  for k in range(3,len(P)+1):
    for I in combinations(range(len(P)),k):
      outer=0
      for j in I:outer|=edg(P[j],9)
      base=[P[i:j+1] for i,j in zip(I,I[1:])]
      base.append(P[I[-1]:]+P[:I[0]+1])
      for state in product(*(arcs(x) for x in base)):
        m=outer
        for q in state:m|=q
        out.append(m)
  assert len(out)==len(set(out))
  return tuple(out)
def nonadjacent():
  for j in range(3,n+1):
    for R in combinations(range(n),j):
      P=[tuple(z%n for z in range(a,b+1)) for a,b in zip(R,R[1:]+(R[0]+n,))]
      E=sum(edg(a,8) for a in R)
      for t,P0 in enumerate(P):
        F=sector_with_inner(P0)
        if not F:continue
        for L in product(*(F if u==t else arcs(A) for u,A in enumerate(P))):
          M=E
          for e in L:M|=e
          yield M
@lru_cache(None)
def side(P,k):
  E=edg(P[0],k)|edg(P[-1],k)
  R=[]
  for r in range(len(P)-1):
    for z in combinations(range(1,len(P)-1),r):
      Q=(0,)+z+(len(P)-1,)
      H=E|sum(edg(P[i],k) for i in z)
      for V in product(*(arcs(P[i:j+1]) for i,j in zip(Q,Q[1:]))):
        M=H
        for e in V:M|=e
        R.append(M)
  return tuple(R)
def adjacent():
  for a in range(n):
    for b in range(n):
      if a==b:continue
      be=b if b>a else b+n
      P=tuple(i%n for i in range(a,be+1))
      R=tuple(i%n for i in range(be,a+n+1))
      for u,v in product(side(P,8),side(R,9)):
        M=u|v|edg(8,9)
        if M.bit_count()==19:yield M
A=tuple(nonadjacent());B=tuple(adjacent())
assert len(A)==len(set(A)) and len(B)==len(set(B))
U=A+B; assert len(U)==len(set(U)) and all(m.bit_count()==19 for m in U)
def dihedral(i,s,z=0):return tuple((s*j+i)%n for j in range(n))+(8+z,9-z)
D=tuple(dihedral(i,s) for i in range(n) for s in (-1,1))
def rho(M,d):return sum(edg(d[i],d[j]) for k,(i,j) in enumerate(pairlist) if M>>k&1)
def canonical_W():
  return sorted({min(''.join(w[d[i]] for i in range(n)) for d in D)
    for p in combinations(range(n),4) for w in [''.join('1' if i in p else '0' for i in range(n))]})
def reps(w):
  sym=[d for z in (0,1) for s in (-1,1) for i in range(n)
       for d in [dihedral(i,s,z)] if all(w[j]==w[d[j]] for j in range(n))]
  return sym,[i for i,e in enumerate(U) if e==min(rho(e,d) for d in sym)]

GG=list(U)
S=10**6
pair=pairlist
expected={
 '00001111':(4,5157,2004,3153),
 '00010111':(2,10296,4004,6292),
 '00011011':(4,5207,2031,3176),
 '00100111':(4,5207,2031,3176),
 '00101011':(2,10296,4004,6292),
 '00101101':(4,5157,2004,3153),
 '00110011':(8,2613,1024,1589),
 '01010101':(16,1361,540,821),
}
def setup(w):
    sym=[u for z in (0,1) for j in range(n) for t in (-1,1)
         for u in [dihedral(j,t,z)] if all(w[i]==w[u[i]] for i in range(n))]
    full=set(GG);M=set(full);representatives=set()
    while M:
        g=M.pop()
        O={rho(g,d) for d in sym}
        assert O<=full
        M.difference_update(O);representatives.add(min(O))
    R={i for i,g in enumerate(GG) if g in representatives}
    assert (len(sym),len(R),sum(i<len(A) for i in R),sum(i>=len(A) for i in R))==expected[w]
    h=hashlib.sha256(''.join(f'{i:012x}\n' for i in sorted(representatives)).encode()).hexdigest()
    cap=[[] for _ in range(4)]
    s=0
    for i,b in enumerate(map(int,w)):
        for t in range(b+1):cap[(s+t)%4].append(i)
        s=(s+b)%4
    assert s==0 and sum(map(len,cap))==12 and all(cap)
    return R,cap,len(sym),h
assert set(canonical_W())==set(expected) and len(A)==8008 and len(B)==12584
WORDS={w:setup(w) for w in canonical_W()}
assert sum(len(z[0]) for z in WORDS.values())==45294
hard={14427,14428,14470}
defect={12888,14425,14637}
wstar='01010101'
assert hard|defect<=WORDS[wstar][0]
def inflated(w,g):
    out=[]
    E=[p for z,p in enumerate(pair) if g>>z&1]
    for i in range(10):
        d=sum(i in p for p in E)
        b=F(6-d,3) if i>=len(w) else F(5-2*d,6) if w[i]=='1' else F(4-d,3)
        t=F(314159,100000)*min(F(1),max(F(0),-b))/d
        out.append(F(1,10)+d*(t**3/6-t**5/120)/F(779,100)**2)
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
    for i in sorted(hard):
        print("explicit residual",wstar,i,format(GG[i],'012x'),' '.join(f'{a}{b}' for k,(a,b) in enumerate(pair) if GG[i]>>k&1))
    require[wstar].difference_update(hard)
    count={w:[0,0,0,100*S] for w in WORDS}
    filenames=set()
    actual_defect=set()
    for filename,content in inputs():
        r=re.fullmatch(r'witness-([01]{8})-([a-z0-9-]+)\.jsonl',filename)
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
    print("static",sum(v[1] for v in count.values()),"defect",len(defect),"explicit residual",len(hard),"total",45294)
    print("polygons",sum(v[0] for v in count.values()),"files",len(filenames),"weakest score",min(v[3] for v in count.values()))
if __name__=='__main__':main()
