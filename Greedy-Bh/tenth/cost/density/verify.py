"""Independent exact checks of the finite inputs, limiting geometry and periods."""
from count import *
from collections import Counter

def data():
    for r in range(600):
        j=old.model(r)
        check((j==1)==(r%30 in S) and (j==1 or j in PERM))
    print('residues',Counter(old.model(r) for r in range(30)))
    err_max=[0,0]
    for special in (False,True):
        m=10800 if special else 3000
        X,L,e=(AS,GS,ES) if special else (A,G,E)
        check(all(x[i]*10>=3*L and max(map(abs,x))<=L and not any(x[i+1:])
                  for i,x in enumerate(X)))
        M=tuple(zip(*(r[:8] for r in X)))
        d,D=inverse(M)
        verify_inverse(M,d,D)
        check(max(sum(map(abs,r)) for r in D)*L<=10*d)
        c=prod(F(x[i],L) for i,x in enumerate(X))*F(e[-1],L)
        if not special:
            check(c==F(1075251541,379687500000))
        print('scale',L,'gap coefficient',c)
        num=0
        for r in range(m):
            if special!=(old.model(r)==1):
                continue
            n=old.model(r)
            C=old.slope(n)
            l=old.period(n)
            Bo=old.basis(r)
            B=Bo if special else basis(r)
            B1=old.basis(r+m) if special else basis(r+m)
            check(all((y-x)*L==t*m for a,b,u in zip(B,B1,X) for x,y,t in zip(a,b,u)))
            for k,(Y,T0,scale) in enumerate(((Bo,C,l),(B,X,L))):
                q=sum(abs(scale*x-r*y) for b,c0 in zip(Y,T0) for x,y in zip(b,c0))
                err_max[k]=max(err_max[k],F(q,scale))
                check(q<=200*scale)
                check(all(10*v[i]>=3*scale and max(map(abs,v))<=scale
                          and not any(v[i+1:]) for i,v in enumerate(T0)))
            check(all(bo[i]*L==x[i]*l for i,(bo,x) in enumerate(zip(C,X))))
            check(all(a[8]==-int(i==7) for i,a in enumerate(B)))
            if not special:
                check(all(undo(perm(a,n,0),n,0)==a for a in Bo))
                check(undo(perm(E,n,1),n,1)==E)
            num+=1
        print('classes',m,num)
    print('maximal relation errors',*err_max)
    for special in (False,True):
        X,L,e=(AS,GS,ES) if special else (A,G,E)
        rows,R0=primary(X,L,e)
        print('primary',L,'det',inverse(tuple(u for _,u in rows))[0],'g',R0[-1])
        check(all(max(map(abs,z))<=4 for z,u in rows))
        if not special:
            print('primary rows')
            for z,u in rows:
                print(*z,'|',*u)
            print('secondary rows')
            for (z,u),b in zip(FACETS,B9):
                print(*z,'|',*u,'|',b)
    check(max(abs(x) for z,u in FACETS for x in z)<=2)

def determinant(A):
    n=len(A)
    A=[list(row) for row in A]
    d=1
    for i in range(n-1):
        k=next(j for j in range(i,n) if A[j][i])
        A[i],A[k]=A[k],A[i]
        d1=A[i][i]
        for j in range(i+1,n):
            r=A[j]
            for k in range(i+1,n):
                r[k]=(r[k]*d1-r[i]*A[i][k])//d
        d=d1
    return abs(A[-1][-1])

def pulling(n):
    V=polytope(n)
    incid=[set(I) for I,_,_,_ in V]
    # Pull the first vertex in every positive-dimensional face.
    def visit(vertices,dim):
        h=vertices[0]
        if not dim:
            check(len(vertices)==1)
            yield (h,)
            return
        for i in range(14):
            if i in incid[h]:
                continue
            sub=[k for k in vertices if i in incid[k]]
            if sub:
                for J in visit(sub,dim-1):
                    yield (h,)+J
    W=[tuple(int(x*d) for x in v)+(d,) for I,d,D,v in V]
    vol=F(0)
    total=0
    for J in visit(list(range(len(V))),n):
        vol+=F(determinant([W[i] for i in J]),prod(W[i][-1] for i in J))
        total+=1
    vol/=factorial(n)*G**n
    print('pulling',n,'simplices',total,'volume',vol)
    return vol

def leading(n):
    # Leading term of the vertex-cone constant term.
    w=tuple((2 if n==9 else 3)**i for i in range(n))
    return sum(F((-1)**n*d**(n-1),factorial(n)*G**n*prod(mul(D,w)))*dot(w,v)**n
               for I,d,D,v in polytope(n))

def faces():
    verts=polytope(9)
    lows=tuple(min(r) for r in zip(*(v for _,_,_,v in verts)))
    highs=tuple(max(r) for r in zip(*(v for _,_,_,v in verts)))
    print('min',*lows)
    print('max',*highs)
    check(lows[-1]>G//3 and highs[6]<E[6]-5000 and 0<lows[7]<=highs[7]<A[7][7])
    check(max(x-y for x,y in zip(highs,lows))*20<G)
    check(min(lows)>0 and max(highs)<G)
    proposals=set(shifts(tuple(x//1 for x in lows),tuple(-(-x//1) for x in highs)))
    rest=(-1,0,0,-1,0,0,1,-1)
    check(proposals=={z for z,u in FACETS}|{rest})
    print('candidate one-copy shifts',len(proposals))
    for z,u in FACETS:
        signs=tuple(1 if (bool(x)==bool(u[-1])) else -1 for x in u)
        check(min(s*(x+y) for _,_,_,v in verts for s,x,y in zip(signs,v,mul(A,z)))>2000)
    # Fixed negative linear form on the extra candidate, valid without a sign test.
    a=(-1,-1,-1,-1,-1,0,0,-1,0)
    m=min(dot(a,v)+dot(a,mul(A,rest))-G for _,_,_,v in verts)
    check(m==3988)
    print('unused shift margin',m)
    z=(-1,1,-1,0,0,0,0,-1)
    worst=tuple(max(cost(tuple(2*x+y for x,y in zip(v,mul(A,z))),s)
                    for _,_,_,v in verts) for s in (1,-1))
    check(max(worst)<G-30000)
    print('two-copy maxima',*worst)
    for n in (9,8):
        V=polytope(n)
        check(all(d<=33 for I,d,D,v in V))
        print('dimension',n,'vertices',len(V),'facets',len(set(i for I,_,_,_ in V for i in I)))
        vol=pulling(n)
        check(vol==leading(n))
        if n==9:
            f=vol/F(1075251541,379687500000)
            print('density',f,format(float(f),'.12g'))
        D=lcm(*((x/8).denominator for I,d,K,v in V for x in v))
        check(P%(36000*D)==0)
        print('translation multiplier',D)

if __name__=='__main__':
    data()
    faces()
