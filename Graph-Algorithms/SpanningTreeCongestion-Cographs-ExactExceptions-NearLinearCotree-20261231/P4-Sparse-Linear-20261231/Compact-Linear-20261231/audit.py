"""Independent checks of compressed red/white updates. No machine-word timing claims."""
from itertools import product
from random import Random
from collections import Counter
from marked import step,consume,diff
rng=Random(145713)
def prefix(word):
    p=[0]
    for x in word:p.append(p[-1]+x)
    return p

def lift(a,f,t):
    return [min(z+f,t,i) for i,z in enumerate(a)]

def gaps():
    count=0
    for n in range(1,9):
        for w in product([0,1],repeat=n):
            A=prefix(w)
            def visit(v,j,f):
                nonlocal count
                Q=prefix(v)
                P=lift(A,f,Q[-1])
                assert P==Q
                for a in range(n):
                    # Restrict the update to [a,n).
                    b=n
                    local=lift([r-A[a] for r in A[a:b+1]], f+A[a]-Q[a],Q[b]-Q[a])
                    assert local==[r-Q[a] for r in Q[a:b+1]]
                count+=1
                if j:
                    if 0 in v:
                        u=list(v);u[u.index(0)]=1;visit(u,j-1,f+1)
                    if 1 in v:
                        u=list(v);u[n-1-u[::-1].index(1)]=0;visit(u,j-1,f)
            visit(w,6,0)
    return count

def project(D,R,windows):
    # Keep activity coordinates and replace open gaps by colored counts.
    cells=[];pos=0
    for i in sorted(windows):
        if pos<i:cells.append((pos,i))
        cells.append((i,i+1))
        pos=i+1
    if pos<len(D):cells.append((pos,len(D)))
    return [[a,b,sum(R[a:b]),sum(D[a:b])-sum(R[a:b]),0] for a,b in cells]

def simulate(D,R,ops,clip):
    n=len(D)
    sites={x for j,s,c in ops for x in [s,c] if 0<=x<n}
    cells=project(D,R,sites)
    old=[e[:] for e in cells]
    for e in cells:
        for i in [2,3]:e[i]=min(e[i],clip)
    start=[e[:] for e in cells]
    for join,s,c in ops:
        # Delete one side vertex, then consume its mirrored offer at a join.
        order=list(reversed(cells)) if join else cells
        for e in order:
            if e[0]==s:
                if e[2+int(join)]>0:
                    e[2+int(join)]-=1
                    for a in order:
                        if (a[0]<=s if join else a[0]>=s) and a[3-int(join)]:
                            a[3-int(join)]-=1;a[2+int(join)]+=1
                            if not join:a[4]+=1
                            break
                    else:
                        if not join:return None
                else:
                    assert e[3-int(join)]>0
                    e[3-int(join)]-=1
                break
        if join:
            for e in order:
                if e[0]<=c and e[2]:
                    e[2]-=1;e[3]+=1
                    break
    out=[]
    for e,o,v in zip(cells,old,start):
        a,b=e[:2];target=o[2]+e[2]-v[2]
        if b==a+1:out.append(target);continue
        l=0;cap=r=0
        for i in range(a,b):
            cap+=D[i];r+=R[i]
            p=min(r+e[4],target,cap)
            out.append(p-l);l=p
    return out

def packets(N):
    for rep in range(N):
        n=rng.randrange(2,65)
        b=rng.randrange(1,25)
        T=rng.randrange(0,2*n+1)
        D=[rng.choice([0,1,2,3,10,1000]) for _ in range(n)]
        active=rng.sample(range(n),min(rng.randint(1,7),n))
        ops=[]
        for _ in range(b):
            s=rng.choice(active)
            D[s]+=1
            ops.append((rng.randrange(2),s,T-s))
        R=[rng.choice([0,x,rng.randint(0,x)]) for x in D]
        pred=simulate(D,R,ops,8*b+4)
        r=R.copy()
        d=D.copy()
        for j,s,c in ops:
            if j:
                d[s]-=1
                for lim in [s,c]:
                    for i in range(min(n-1,lim),-1,-1):
                        if r[i]:
                            r[i]-=1;break
            else:
                for i in range(s,n):
                    if d[i]>r[i]:
                        if i>s:r[i]+=1;r[s]-=1
                        break
                else:r=None;break
                d[s]-=1
        assert r==pred,(D,R,ops,pred,r)
    return N

def children(N):
    for _ in range(N):
        A,B=([rng.randrange(20) for _ in range(rng.randint(1,32))] for i in range(2))
        T=rng.randrange(39)
        red=[x for x in A+B if rng.randrange(2)]
        w=diff(A+B,red)
        assert sorted(consume(B,w+[T-x for x in A]))==sorted(step(True,B,A,red,T))
        leftover=[-x for x in consume([-y for y in B],[-z for z in red])]
        got=step(False,B,A,red,T)
        if len(B)-len(leftover)<len(red):assert got is None
        else:assert sorted(got)==sorted(diff(B,leftover))
    return N

if __name__=='__main__':
    print('gap prefixes',gaps(),flush=True)
    print('clipped packets',packets(30000),flush=True)
    print('pairs of light-child formulas',children(20000),flush=True)
