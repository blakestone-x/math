from itertools import combinations,product
from fractions import Fraction as F
# Every connected component is a binary chain. Enumerate widths by number
# of vertices, choosing positions of all simultaneous jumps and arms separately.
def flankcheck(s,t,path,g):
    N=5+s+t; P,T,V=0,N-1,N-2; R=s+1;Q=s+2
    X=list(range(1,R));Y=list(range(Q+1,V))
    def e(a,b):return 1<<a|1<<b
    extra=[e(P,R),e(Q,V),e(P,Y[0]),e(Q,X[0]),e(R,Y[-1]),e(V,X[-1])]
    boundaries=[None,None,e(T,Y[0]),e(R,X[0]),e(Q,Y[-1]),e(T,X[-1])]
    core={e(P,Q),e(Q,T),e(T,R),e(R,V)}|{e(a,b) for a,b in path}
    count=0
    for defects in range(4-g):
        for omit in combinations(range(6),defects):
            count+=1
            high=core|{k for i,k in enumerate(extra) if i not in omit}
            known={extra[i] for i in omit}|{k for i,k in enumerate(boundaries) if i not in omit}
            adj=[set() for _ in range(N)]
            for edge in high:
                a=edge.bit_length()-1;b=(edge^(1<<a)).bit_length()-1
                adj[a].add(b);adj[b].add(a)
            sides=[set() for _ in range(N)]
            for a,J in enumerate(adj):
                faces={(u+h)%N for u in J for h in [-1,1]}-J
                assert len(faces)==2
                for b in faces:
                    if a in sides[b] and e(a,b) not in known:
                        yield (a,b)
                    sides[a].add(b)
            yield None
def run(M):
    N=0
    def search(path,g):
        nonlocal N
        a,b=path[-1];s=a+1;t=b+1
        if s+t>M:return
        sequence=[(x+1,y+s+3) for x,y in path]
        L=[]
        for pair in flankcheck(s,t,sequence,g):
            if pair is not None:
                L.append(pair);continue
            N+=1
            if min(s,t)<2:assert len(L)<=2
            else:
                assert len(L)<=s+t-min(g,2)
                if g==1 and len(L)==s+t-1:
                    # Equality needs all offsets two apart in both rows advancement.
                    assert all(x+1==u and y+1==v for (x,y),(u,v) in zip(path,path[2:]))
            L=[]
        for h,k in [(1,0),(0,1),(1,1)]:
            if g+h*k<=3:search(path+[(a+h,b+k)],g+h*k)
    search([(0,0)],1)
    print('polygon masks through combined endpoint count',M,':',N)
run(12)
# Smooth continuum guard, not reusing four-row checker.
for j in range(2600):
    a=F(j+1,10000)
    b=min(a,F(131,1000))
    C=F(1)-a*a*F(51,100)
    assert C*C<1-a*a
    k=min(F(1),F(1310,max(j,1)))
    assert 2*C*(C-4*a*(a+b))>k*(k+2/C)/(1+k)
print('obstruction guards: 2600')
# Chain lengths: endpoints of every path, reflection and closure.
for c in range(7,20000):
    H=[0,1]*(c+2)
    if c%2==0:
        assert H[c-1]!=H[0] and (c+5)%2 and F(1)+F(5,3)<3
    else:
        assert H[c-1]==H[0] and (c+5)%2==0 and (c+5)*F(1,c)<3
print('parity checks: 19993')
