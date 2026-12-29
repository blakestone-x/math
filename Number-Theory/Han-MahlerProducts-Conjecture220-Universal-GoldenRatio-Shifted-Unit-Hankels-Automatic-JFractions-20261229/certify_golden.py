from itertools import combinations
from collections import deque

# Golden ring Z[c], c^2+c-1=0; exact integer pairs.
Z=(0,0); I=(1,0); c=(0,1)
def add(x,y):return (x[0]+y[0],x[1]+y[1])
def neg(x):return (-x[0],-x[1])
def sub(x,y):return add(x,neg(y))
def mul(x,y):
    a,b=x;u,v=y
    return (a*u+b*v,a*v+b*u-b*v)
def prod(xs):
    u=I
    for x in xs:u=mul(u,x)
    return u
def summ(xs):
    u=Z
    for x in xs:u=add(u,x)
    return u
def norm(x):a,b=x;return a*a-a*b-b*b
def inv(x):
    a,b=x;N=norm(x)
    assert N in (-1,1)
    return ((a-b)//N,-b//N)
def div(x,y):return mul(x,inv(y))
def det(M):
    if not M:return I
    return summ(mul(neg(v) if j%2 else v,
                    det([r[:j]+r[j+1:] for r in M[1:]]))
                for j,v in enumerate(M[0]))
cp=inv(c);c2=mul(c,c);cp2=mul(cp,cp)
nc=neg(c);mi=neg(I);ncp=neg(cp)

# Columns, associated types A=0,B=1,C=2, nonzero scalars.
TABLE=[
 [((I,Z,Z,Z,Z),0,I),((Z,Z,Z,I,Z),1,c),((Z,Z,Z,I,nc),1,nc),
  ((Z,I,nc,nc,I),2,I),((I,Z,mi,c,c),2,mi)],
 [((Z,Z,Z,I,Z),1,I),((Z,Z,I,nc,Z),1,c),((Z,Z,I,nc,nc),1,nc),
  ((I,Z,mi,c,c),2,c),((I,nc,nc,I,Z),2,nc)],
 [((Z,Z,Z,I,Z),1,cp),((Z,Z,Z,I,ncp),1,ncp),
  ((Z,I,Z,ncp,cp),2,I),((I,ncp,Z,cp,mi),2,mi),((I,ncp,I,Z,Z),2,I)]]
def matadd(A,B):
    return [[add(x,y) for x,y in zip(r,s)] for r,s in zip(A,B)]
def pencils():
    a=[I,c,I,Z,Z];R=[];S=[]
    for k in (0,1):
        R.append([[a[i+j+k] if i+j+k<5 else Z for j in range(5)] for i in range(5)])
        S.append([[a[i+j+k-5] if i+j+k>=5 else Z for j in range(5)] for i in range(5)])
    return list(zip(R+[matadd(*R)],S+[matadd(*S)]))
def bil(u,M,v):
    return summ(mul(mul(u[i],M[i][j]),v[j]) for i in range(5) for j in range(5))
def validate():
    for q,(R,S),expected,bc in zip(TABLE,pencils(),(c,neg(c2),cp),((2,2),(3,2),(2,3))):
        D=det([list(v) for v,_,_ in q]);assert D==expected
        inv(D)
        assert prod(s for _,_,s in q)==mul(D,D)
        assert (sum(t==1 for _,t,_ in q),sum(t==2 for _,t,_ in q))==bc
        for i,(u,t,s) in enumerate(q):
            inv(s)
            for j,(v,_,_) in enumerate(q):
                assert bil(u,R,v)==(s if i==j and t!=1 else Z)
                assert bil(u,S,v)==(s if i==j and t!=0 else Z)

# Exact five possible consecutive normalized ratio states.
E=[(c,cp),(neg(cp2),mi),(neg(c2),mi),(I,cp2),(I,c2)]
NEXT=[[0,1,2,3,4],[3,1,4,3,4],[2,1,2,3,4],[3,1,2,3,4],[2,1,4,3,4]]
def weights(t,u):
    d=sub(t,u);inv(d)
    return (I,neg(mul(c,d)),div(d,c),neg(div(prod([c,t,u]),d)),div(mul(t,u),mul(c,d)))
def next_pairs(t,u):
    d=sub(t,u)
    return [(neg(mul(c,d)),neg(mul(cp,d))),(neg(cp2),mi),
            (div(mul(c,t),d),div(mul(c,u),d)),(I,cp2),(I,c2)]

# Independently evaluate each scaled complementary minor from the actual table.
def normalized_minor(q,r,t,u):
    deleted=tuple(range(r,5)) if r else ()
    v=(I,t,u)
    X=Z
    for J in combinations(range(5),len(deleted)):
        D=det([[q[i][0][j] for i in J] for j in deleted])
        w=mul(D,D)
        for i,(_,ty,s) in enumerate(q):
            if i in J:w=mul(w,inv(s))
            elif r:w=mul(w,v[ty])
        X=add(X,w)
    return X

def explicit_W(t,u):
    d=sub(t,u);d2=mul(d,d)
    return [(I,I,I),
            (I,neg(mul(c,d)),neg(mul(cp,d))),
            (neg(mul(c,d)),neg(d2),neg(d2)),
            (neg(d2),neg(mul(t,d2)),neg(mul(u,d2))),
            (prod([c,t,u,d]),prod([c,t,t,u,d]),prod([cp,t,u,u,d]))]
def certify():
    validate()
    for i,(t,u) in enumerate(E):
        inv(t);inv(u);inv(sub(t,u))
        assert next_pairs(t,u)==[E[j] for j in NEXT[i]]
        W=explicit_W(t,u)
        assert W==[tuple(normalized_minor(q,r,t,u) for q in TABLE) for r in range(5)]
        for a,b,g in W:inv(a);inv(b);inv(g)
        # normalized ratio states at the six successive indices.
        gains=[(div(b,a),div(g,a)) for a,b,g in W]+[(t,u)]
        assert [(div(gains[r+1][0],gains[r][0]),div(gains[r+1][1],gains[r][1]))
                for r in range(5)]==[E[j] for j in NEXT[i]]
        # adjacent A ratio from normalized first-coordinate factors.
        ka=weights(t,u)
        assert ka==tuple(div(([w[0] for w in W]+[prod([t,t,u,u])])[r+1],W[r][0])
                         for r in range(5))
        for k in ka:inv(k)
    # Seed e(0)=(c,c^-1), beta(1)=c; one graph for both quantities.
    root=(0,c);seen={root};queue=deque([root])
    while queue:
        i,beta=queue.popleft();inv(beta)
        k=weights(*E[i])
        for r,j in enumerate(NEXT[i]):
            v=div(k[r+1],k[r]) if r<4 else div(beta,k[4])
            s=(j,v);inv(v)
            if s not in seen:seen.add(s);queue.append(s)
    assert len(seen)==7
    print('Golden ring: five edge states; seven joint edge/beta states.')
    print(sorted(seen))
if __name__=='__main__':certify()

