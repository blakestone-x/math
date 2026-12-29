from itertools import combinations
from collections import deque

# Eisenstein ring Z[w], w^2+w+1=0. Pairs encode a+b*w.
Z=(0,0); I=(1,0); W=(0,1)
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[0],-x[1])
def mul(x,y):
    a,b=x;c,d=y
    return (a*c-b*d,a*d+b*c-b*d)
def power(x,k):
    y=I
    for _ in range(k):y=mul(y,x)
    return y
def summ(xs):
    a=Z
    for x in xs:a=add(a,x)
    return a
def det(M):
    if not M:return I
    return summ(mul(neg(x) if j%2 else x,
                    det([r[:j]+r[j+1:] for r in M[1:]]))
                for j,x in enumerate(M[0]))
W2=mul(W,W); NW2=neg(W2); MI=neg(I)
UNITS={I,MI,W,neg(W),W2,NW2}
assert len(UNITS)==6 and all(power(u,6)==I for u in UNITS)

# Column vectors q_i, type (A=0,B=1,C=2), scalar
TABLE=[
 [((Z,Z,I),1,W),((I,Z,Z),0,I),((I,NW2,W),2,MI)],
 [((Z,I,Z),1,I),((Z,I,NW2),1,MI),((I,NW2,W),2,W)],
 [((Z,Z,I),1,W),((I,Z,NW2),2,NW2),((I,W,Z),2,W2)]]
R0=[[I,W,Z],[W,Z,Z],[Z,Z,Z]]
S0=[[Z,Z,Z],[Z,Z,I],[Z,I,W]]
R1=[[W,Z,Z],[Z,Z,Z],[Z,Z,Z]]
S1=[[Z,Z,I],[Z,I,W],[I,W,Z]]
def matadd(A,B):
    return [[add(x,y) for x,y in zip(a,b)] for a,b in zip(A,B)]
R2=matadd(R0,R1);S2=matadd(S0,S1)
def bil(u,M,v):
    return summ(mul(mul(u[i],M[i][j]),v[j]) for i in range(3) for j in range(3))
def validate():
    cdet=[]
    for q,R,S in zip(TABLE,[R0,R1,R2],[S0,S1,S2]):
        D=det([list(v) for v,_,_ in q]);assert D in UNITS;cdet.append(D)
        for i,(vi,ti,si) in enumerate(q):
            for j,(vj,_,_) in enumerate(q):
                assert bil(vi,R,vj)==(si if i==j and ti!=1 else Z)
                assert bil(vi,S,vj)==(si if i==j and ti!=0 else Z)
    assert cdet==[(1,1),(1,1),(0,1)]
def value(k,F,G,r):
    N=(k+(r!=0))%6
    removed=() if r==0 else tuple(range(r,3))
    result=[]
    for q in TABLE:
        D=det([list(v) for v,_,_ in q])
        factor=power(D,(-2*N)%6)
        z=Z
        for J in combinations(range(3),len(removed)):
            minor=det([[q[i][0][j] for i in J] for j in removed])
            x=mul(minor,minor)
            for i,(_,ty,scalar) in enumerate(q):
                small=(r==0 or i in J)
                x=mul(x,mul(power(scalar,k if small else N),(F if small else G)[ty]))
            z=add(z,x)
        result.append(mul(factor,z))
    return tuple(result)
def step(state,r):
    k,F,G=state
    L=[value(k,F,G,i) for i in range(3)]
    L.append(value((k+1)%6,G,None,0))
    return ((3*k+r)%6,L[r],L[r+1])
ROOT=(0,(I,I,I),(I,W,add(I,W)))
def certify():
    validate()
    assert step(ROOT,0)==ROOT
    queue=deque([ROOT]);seen={ROOT};outputs=set()
    while queue:
        S=queue.popleft()
        actual=set(S[1]+S[2])
        assert actual<=UNITS
        outputs|=actual
        for r in (0,1,2):
            T=step(S,r)
            if T not in seen:
                seen.add(T);queue.append(T)
    assert len(seen)==91 and outputs==UNITS
    print('Eisenstein exact:',len(seen),'states; outputs',sorted(outputs))
if __name__=='__main__':certify()

