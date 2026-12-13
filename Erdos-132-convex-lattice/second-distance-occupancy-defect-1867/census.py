"""Finite cross-check of the jump accounting. Not used by proof."""
from itertools import combinations
from collections import Counter

def graphs(n):
    def walk(S,left,missing):
        if not missing:yield S
        for i,e in enumerate(left):
            u,v=e
            rem=[f for f in left[i+1:] if (u in f or v in f or
                 (u<f[0]<v)!=(u<f[1]<v))]
            new=missing-set(e)
            if new-set().union(*rem):continue
            yield from walk(S|{e},rem,new)
    yield from walk(set(),list(combinations(range(n),2)),set(range(n)))

def test(G,a):
    def E(x,y):return tuple(sorted((x%a,y%a)))
    def can(u,v):
        if u==v or E2(u,v) in dg:return False
        for x,y in dg:
            if len({x,y,u,v})<4:continue
            i,j,k,l=sorted([x,y,u,v])
            if (x,y) in [(i,k),(j,l)]:continue
            if (i,k) not in dg or (j,l) not in dg:return False
        return True
    def E2(x,y):return tuple(sorted((x%(2*a),y%(2*a))))
    dg={(2*x,2*y)for x,y in G}
    d=len(G)
    V=sorted((i,j+a*(j<i)) for x,y in G for i,j in [(x,y),(y,x)])
    V+= [(x+a,y+a) for x,y in V]
    assert all((x,y)==(v,u+a) for (u,v),(x,y) in zip(V[:2*d],V[d:]))
    code=[];active=set();half=set();both=set()
    for t in range(2*d):
        i,j=V[t];k,l=V[t+1]
        assert k-i in (0,1) and l-j in (0,1)
        if i!=k and j!=l:
            code.append('D');active.update((E(i,l),E(k,j)))
            both.add(E2(2*i+1,2*j+1))
        elif i!=k:code.append('X')
        else:code.append('Y')
        if k!=i:
            for r in (j,l):half.add(E2(2*i+1,2*r))
    b=u=0
    for t in range(d):
        c,n=code[t:t+2]
        if n=='D':continue
        if c=='D':b+=1
        elif n==c:u+=1
        elif c=='X':active.add(E(V[t][0],V[t+2][1]))
        else:active.add(E(V[t][1],V[t+2][0]))
    s=code[:d].count('D')
    assert a==d+s and len(active-{e for e in active if e[0]==e[1]})<=a-u-b
    for i,j in combinations(range(2*a),2):
        if not can(i,j):continue
        if i%2+j%2==0:assert (i//2,j//2) in active
        elif i%2+j%2==1:assert (i,j) in half
        else:assert (i,j) in both
    code=code+code
    for t in range(d):
        i,j=V[t];count=0
        for r in range(t+1,t+d):
            k,l=V[r]
            if len({i%a,j%a,k%a,l%a})<4:continue
            if not (can(*E2(2*i,2*l)) and can(*E2(2*k,2*j))):continue
            assert ''.join(code[t:r]) in ('D','XYX','YXY')
            count+=1
        assert count<=1
    return 'star' if any(all(i in e for e in G)for i in range(a)) else (
        'matching' if s==d else 'singles' if s==0 else 'mixed')

def matrix(m,n,i,j):
    # With forced interior mark (i,j), brute-force a maximum set of
    # occupied cells. Only the two diameter corners license inversions.
    def ok(e,f):
        x,y=e;z,w=f
        return (x-z)*(y-w)>=0 or (min(x,z),min(y,w))==(0,0) or (max(x,z),max(y,w))==(m,n)
    def walk(L):
        if not L:return 0
        a=L[0]
        return max(walk(L[1:]),1+walk([b for b in L[1:] if ok(a,b)]))
    return 1+walk([(x,y)for x in range(m+1)for y in range(n+1)
        if (x,y) not in [(0,0),(m,n),(i,j)] and ok((x,y),(i,j))])
if __name__=='__main__':
    for a in range(3,11):
        ct=Counter(test(G,a)for G in graphs(a))
        print(a,*(ct[k]for k in ['star','matching','singles','mixed']))
    count=0
    for m in range(2,5):
        for n in range(2,5):
            for i in range(1,m):
                for j in range(1,n):
                    assert matrix(m,n,i,j)==m+n+1
                    count+=1
    print('forced interior cells',count)
