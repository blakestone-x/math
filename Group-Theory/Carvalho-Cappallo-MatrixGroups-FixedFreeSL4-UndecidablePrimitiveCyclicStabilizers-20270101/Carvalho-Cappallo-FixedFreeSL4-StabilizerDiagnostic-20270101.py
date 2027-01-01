"""Exact finite diagnostics for the fixed twisted free-group stabilizer construction.

Small programs only; this does not decide unbounded halting, certify the
Cappallo compiler, or replace the symbolic proof. Python 3, stdlib only.
"""
from itertools import product

# 1,2 = binary letters; 3,4 = markers h,p; negatives are inverses.
def inv(w): return tuple(-a for a in w[::-1])

def red(w):
    s=[]
    for a in w:
        if s and s[-1]==-a:s.pop()
        else:s.append(a)
    return tuple(s)

def step(U,i,a):
    m=len(U)
    if a==1:return (i+1)%m,(3,)
    if a==2:return (i+1)%m,U[i]+(3,)
    if a in (3,4):return i,(a,)
    j=(i-1)%m if a in (-1,-2) else i
    k,out=step(U,j,-a)
    assert k==i
    return j,inv(out)

def read(U,w):
    i=0;out=()
    for a in w:
        i,o=step(U,i,a)
        out=red(out+o)
    return i,out

def trajectory(U,w,limit):
    d=w+(4,); i=0; tau=();t=0
    seen=set()
    while any(a in (1,2) for a in d) and len(tau)<limit:
        assert (d,i) not in seen
        seen.add((d,i))
        a=d[0];i,o=step(U,i,a)
        d=red((-a,)+d+o)
        tau+=(a,)
        t+=(a in (1,2))
        assert all(a>0 for a in d) and d.count(4)==1 and d.count(3)==t
    if any(a in (1,2) for a in d):return None
    assert len(d)==t+1 and set(d)<={3,4}
    assert len({d[j:]+d[:j] for j in range(len(d))})==len(d)
    return red(tau+d+inv(tau))

def words(L,p=()):
    if p:yield p
    if len(p)<L:
        for a in (1,2,3,4,-1,-2,-3,-4):
            if not p or a!=-p[-1]:yield from words(L,p+(a,))

def cored(w):
    while len(w)>=2 and w[0]==-w[-1]:w=w[1:-1]
    return w

def power(w,j):
    if j<0:return power(inv(w),-j)
    return red(w*j)

def onehot_cycle(P,tag,k):
    E=lambda xs:tuple(bit for z in xs for bit in tuple(int(j==z) for j in range(k)))
    U=tuple(E(p) for p in P)+((),)*k
    q=E(tag)
    for j in range(2*k):
        assert q
        q=q[1:]+(U[j] if q[0] else ())
    return q,E(tag[2:]+P[tag[0]])

def main():
    app=((),(1,),(2,),(1,2),(2,1))
    prog=[(u,) for u in app]+list(product(app,repeat=2))
    ws=[tuple(w) for n in range(3) for w in product((1,2),repeat=n)]
    W=list(words(5))
    cases=loops=halted=bounded=0
    for U in prog:
        # explicit Schreier images, all wrap cases
        m=len(U)
        assert read(U,(1,)*m)==(0,(3,)*m)
        for i in range(m):
            r=(i+1)%m
            assert read(U,(1,)*i+(2,)+(-1,)*r)==(0,red((3,)*i+U[i]+(3,)+(-3,)*r))
            assert read(U,(1,)*i+(3,)+(-1,)*i)==(0,(3,))
            assert read(U,(1,)*i+(4,)+(-1,)*i)==(0,(3,)*i+(4,)+(-3,)*i)
        actual=[(x,*read(U,x)) for x in W]
        for w in ws:
            cases+=1
            d=w+(4,)
            g=trajectory(U,w,100)
            fixed={x for x,i,y in actual if i==0 and red(inv(x)+d+y)==d}
            loops+=len(fixed)
            if g is None:
                # The first 100 forward moves were nonrepeating, enough
                # to exclude a reduced return path of length <=5.
                bounded+=1;assert not fixed
            else:
                halted+=1
                core=cored(g);assert core.count(4)==1
                expected={power(g,j) for j in range(-5,6) if j and len(power(g,j))<=5}
                assert fixed==expected,(U,w,g,fixed,expected)
    # One-hot check for every small tag table and >=2 symbols, plus
    # terminal singleton whose production is itself.
    macro=0
    for k in (2,3):
        app=tuple([()]+[(j,) for j in range(k)])
        for P in product(app,repeat=k):
            for n in (2,3):
                for tag in product(range(k),repeat=n):
                    a,b=onehot_cycle(P,tag,k);assert a==b;macro+=1
            for j in range(k):
                if P[j]==(j,):
                    a,b=onehot_cycle(P,(j,),k)
                    assert a==() # special singleton cleanup
                    macro+=1
    print(f'PASS programs={len(prog)} inputs={cases} bounded_words={len(W)} fixed_nonidentity={loops} halted_cases={halted} bounded_unresolved_cases={bounded} onehot_cases={macro}')
if __name__=='__main__': main()
