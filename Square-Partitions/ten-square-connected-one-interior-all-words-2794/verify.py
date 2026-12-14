#!/usr/bin/env python3
"""Independent integer replay for every connected one-interior marked word.

Every input body is a literal integer polygon, scaled by 1e6.  Any host optimizer
that proposed it is absent from this checker and is not a proof dependency.
"""
import sys,json,hashlib,math,re
from itertools import combinations,product
from functools import lru_cache
from pathlib import Path
if not __debug__:
    raise RuntimeError('assertions must be enabled')

N=10
S=10**6
pair=list(combinations(range(N),2))
pbit={p:1<<k for k,p in enumerate(pair)}
edge=lambda a,b:pbit[tuple(sorted((a,b)))]

@lru_cache(None)
def sectors(X):
    side=edge(X[0],X[-1])
    if len(X)==2:return (side,)
    return tuple(a|b|side
                 for t in range(1,len(X)-1)
                 for a in sectors(X[:t+1])
                 for b in sectors(X[t:]))

def graphs():
    A=[]
    for t in range(3,10):
        for C in combinations(range(9),t):
            fan=sum(edge(i,9) for i in C)
            arc=[tuple(i%9 for i in range(a,b+1))
                 for a,b in zip(C,C[1:]+(C[0]+9,))]
            for w in product(*(sectors(p) for p in arc)):
                e=fan
                for q in w:e|=q
                assert e.bit_count()==18
                A.append(e)
    assert len(A)==len(set(A))==5005
    return A
GG=graphs()

def rho(mask,d):
    return sum(edge(d[i],d[j]) for m,(i,j) in enumerate(pair) if mask>>m&1)
def dihedral(i,s): return tuple((s*j+i)%9 for j in range(9))+(9,)
D=tuple(dihedral(i,s) for i in range(9) for s in (-1,1))
sig=lambda w,d: ''.join(w[d[j]] for j in range(9))
canonical_words=sorted({min(sig(w,d) for d in D) for I in combinations(range(9),4)
                        for w in [''.join('1' if i in I else '0' for i in range(9))]})
assert len(canonical_words)==10
counts=[sum(sum(bool(g&edge(9,i)) for i in range(9))==k for g in GG) for k in range(3,10)]
assert counts==[3003,1287,495,165,45,9,1]

def setup(w):
    sym=[d for d in D if sig(w,d)==w]
    need={i for i,g in enumerate(GG) if g==min(rho(g,d) for d in sym)}
    assert len(sym) in (1,2) and len(need)==(5005 if len(sym)==1 else 2514)
    roster=''.join(f'{e:012x}\n' for e in sorted(GG[i] for i in need))
    sha=hashlib.sha256(roster.encode()).hexdigest()
    wall=[[] for _ in range(4)]
    s=0
    for i,b in enumerate(map(int,w)):
        for k in range(b+1):wall[(s+k)%4].append(i)
        s=(s+b)%4
    assert s==0 and sum(map(len,wall))==13 and all(wall)
    return need,wall,len(sym),sha

WORDS={w:setup(w) for w in canonical_words}
assert sum(len(x[0]) for x in WORDS.values())==35104
exception_word="001010101"
special=4835
verify_E=((0,1),(0,7),(0,8),(0,9),(1,2),(1,3),(1,9),(2,3),(3,4),(3,9),(4,5),(4,9),(5,6),(5,7),(5,9),(6,7),(7,8),(7,9))
assert special in WORDS[exception_word][0]
assert GG[special]==sum(edge(i,j) for i,j in verify_E)
assert WORDS[exception_word][3]=='5ca4720ee4f289511fd603211e4438777ef3778562c1242812914017c0171d91'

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

def val(P,wall):
    assert len(P)==N and all(P)
    M=[hull(Q) for Q in P]
    twice=[sum(a[0]*b[1]-a[1]*b[0] for a,b in zip(H,H[1:]+H[:1])) for H in M]
    assert min(twice)>=0
    Z=[max(dot(normal[s],p) for i in I for p in M[i]) for s,I in enumerate(wall)]
    return sum(math.isqrt(a//5) for a in twice)-sum(Z),M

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
    remain={w:x[0].copy() for w,x in WORDS.items()}
    print("center degrees",*counts)
    for w,(G,_,h,sha) in WORDS.items():
        print("roster",w,h,len(G),sha)
    # Public 2775 v2 has this exact roster word and the exact edge list above.
    remain[exception_word].remove(special)
    number={w:0 for w in WORDS}
    weak={w:100*S for w in WORDS}
    have=set()
    for name,text in inputs():
        m=re.fullmatch(r'witness-([01]{9})-[a-z0-9]+\.jsonl',name)
        assert m and name not in have
        w=m.group(1)
        assert w in WORDS
        have.add(name)
        assert text.endswith('\n') and text.isascii() and '\r' not in text
        initial=len(remain[w])
        B0=number[w]
        for line in text.splitlines():
            hits,kind,r=json.loads(line)
            assert type(kind) is int
            P=reconstruct(kind,r)
            assert hits and all(type(k) is int and k in remain[w] for k in hits) and len(hits)==len(set(hits))
            score,M=val(P,WORDS[w][1])
            assert score>4_229_706,(name,hits,score)
            c=0
            for k in hits:c|=GG[k]
            assert cap(M,c),(name,hits)
            remain[w].difference_update(hits)
            weak[w]=min(weak[w],score)
            number[w]+=1
        print("file",name,len(text),hashlib.sha256(text.encode()).hexdigest(),number[w]-B0,initial-len(remain[w]),flush=True)
    # Only genuinely excluded 4835 is handled analytically, never by a missing-row waiver.
    assert all(not r for r in remain.values()),{w:sorted(r) for w,r in remain.items() if r}
    for w,(G,_,h,_) in WORDS.items():
        ex=int(w==exception_word)
        print("word",w,len(G),len(G)-ex,ex,number[w],weak[w])
    print("static",sum(len(x[0]) for x in WORDS.values())-1,"public_2775",1,"all",35104)
    print("polygons",sum(number.values()),"files",len(have),"weakest numerator in 1/1000000",min(weak.values()))

if __name__=='__main__':main()
