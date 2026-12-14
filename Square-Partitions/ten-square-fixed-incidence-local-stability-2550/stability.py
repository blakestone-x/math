"""Constrained Euclidean stability of the 19-edge ten-square stationary net."""
from root2544 import I,Q,pt,F,PI,check,model,vals,coeff,factorial

def div(t,v):
    assert v.a>0 or v.b<0
    if v.b<0:return div(-t,-v)
    return t*I(Q*Q//v.b,-(-Q*Q//v.a))
def tt(t):
    return div(pt(1),t)
def trig2(name,t):
    assert t.mag()<=Q*(1 if name=='A' else 2)
    z=t*t
    s=ds=dds=pt(0)
    for a in coeff(name):
        dds=dds*z+2*ds
        ds=ds*z+s
        s=s*z+a
    if name in ('S','A'):
        s,ds,dds=t*s,s+2*z*ds,6*t*ds+4*t*z*dds
    else:
        ds,dds=2*t*ds,2*ds+4*z*dds
    assert 2*65*64*2**64*Q<factorial(64)
    tail=I(-1,1)
    return s+tail,ds+tail,dds+tail

from itertools import product
def check_hessian():
    z=check(F(1,10**31))[0]
    a,R,C,g,r,b,u,v,t=z
    w=u+v
    _,(A,B,D,M,S,T),_=model(z,PI,vals)
    H=pt(F(1,2))
    A=(a,pt(0)); S=(H,S[1]); T=(T[0],H)
    types=['A','B','D','S','T']
    vertices={}
    rights=(1,-1)
    for sx in rights:
        vertices[('A',sx)]=(sx*A[0],A[1])
    def vertex(name,sx,sy):
        return ('A',sx) if name=='A' else (name,sx,sy)
    for name,(x,y) in zip(types[1:],(B,D,S,T)):
        for sx,sy in product(rights,repeat=2):
            vertices[vertex(name,sx,sy)]=(sx*x,sy*y)
    nv={}; idx=0
    for k in vertices:
        j=(k[0]=='S',k[0]=='T')
        arr=[]
        for fixed in j:
            if fixed:arr.append(None)
            else:arr.append(idx);idx+=1
        nv[k]=arr
    assert idx==28
    p={}
    for d in rights:
        p[('I',d)]=pt(0)
        p[('J',d)]=-div(u,R)
        p[('H',d)]=div(w,g)
    for sx,sy in product(rights,repeat=2):p[('K',sx,sy)]=-div(v,C)
    edges=[]
    def edge(U,V,L,R,t,l,ori):
        if ori<0:L,R=R,L
        edges.append((U,V,L,R,t*ori,l))
    edge(vertex('A',-1,0),vertex('A',1,0),('I',1),('I',-1),pt(0),2*a,1)
    for sx,sy in product(rights,repeat=2):
        aa,bb,dd,ss,ta=[vertex(k,sx,sy) for k in types]
        ii,jj,hh,kk=('I',sy),('J',sx),('H',sy),('K',sx,sy)
        edge(aa,bb,ii,jj,u,R,sx*sy)
        edge(bb,dd,ii,kk,v,C,sx*sy)
        edge(bb,ss,kk,jj,-u,r,sx*sy)
        edge(dd,ta,hh,kk,t,b,sx*sy)
    for sy in rights:
        edge(vertex('D',1,sy),vertex('D',-1,sy),('I',sy),('H',sy),-2*w,2*g,sy)
    assert len(edges)==19
    ni=idx+len(edges)
    Mat=[[pt(0) for i in range(ni)] for j in range(ni)]
    G={k:[pt(0) for i in range(ni)] for k in p}
    weights=[]
    Dinc=[]
    def hess(i,j,x):
        if i is not None and j is not None:Mat[i][j]+=x
    def grd(lbl,i,x):
        if i is not None:G[lbl][i]+=x
    def ddet(U,V):
        return [V[1]/2,-V[0]/2],[-U[1]/2,U[0]/2]
    for e,(U,V,L,J,turn,l) in enumerate(edges):
        iU,iV=nv[U],nv[V]
        delta=[y-x for x,y in zip(vertices[U],vertices[V])]
        curv=p[L]-p[J]
        defect=curv-div(turn,l)
        assert defect.a<=0<=defect.b,(U,V,L,J)
        hc,hp,hpp=trig2('H',turn/2)
        cc,cp,cpp=trig2('A',turn/2)
        hp=hp/2; hpp=hpp/4; cp=cp/2; cpp=cpp/4
        Ak=tt(hc)
        Ap=-hp*Ak*Ak
        App=(2*hp*hp-hc*hpp)*Ak*Ak*Ak
        Bk=Ak*Ak*cc/2
        Bp=Ak*Ap*cc+Ak*Ak*cp/2
        Bpp=(Ap*Ap+Ak*App)*cc+2*Ak*Ap*cp+Ak*Ak*cpp/2
        c=l*hc
        assert c.a>0 and Bp.a>0
        ic=tt(c)
        Tchord=[[Ak*ic*(pt(int(i==j))-x*y*ic*ic)-2*curv*Bk*int(i==j) for i,x in enumerate(delta)]
                for j,y in enumerate(delta)]
        mix=[(Ap*ic-2*curv*Bp)*x for x in delta]
        turnturn=c*App-curv*c*c*Bpp
        tvar=idx+e
        hess(tvar,tvar,turnturn)
        for i in range(2):
            for j in range(2):
                d=Tchord[i][j]
                hess(iU[i],iU[j],d);hess(iV[i],iV[j],d)
                hess(iU[i],iV[j],-d);hess(iV[i],iU[j],-d)
                y=curv*(j-i)/2
                hess(iU[i],iV[j],-y);hess(iV[j],iU[i],-y)
            hess(iU[i],tvar,-mix[i]);hess(tvar,iU[i],-mix[i])
            hess(iV[i],tvar,mix[i]);hess(tvar,iV[i],mix[i])
        dU,dV=ddet(vertices[U],vertices[V])
        for lbl,sn in ((L,1),(J,-1)):
            for i in range(2):
                grd(lbl,iU[i],sn*(dU[i]-2*Bk*delta[i]))
                grd(lbl,iV[i],sn*(dV[i]+2*Bk*delta[i]))
            grd(lbl,tvar,sn*c*c*Bp)
        weights.append(c*c*Bp)
        Dinc.append((L,J))
    for sx,sy in product(rights,repeat=2):
        vertices[('W',sx,sy)]=(sx*H,sy*H)
        nv[('W',sx,sy)]=[None,None]
    wallrows=[
        (('W',-1,-1),('T',-1,-1),('T',1,-1),('W',1,-1),('K',-1,-1),('H',-1),('K',1,-1)),
        (('W',1,-1),('S',1,-1),('S',1,1),('W',1,1),('K',1,-1),('J',1),('K',1,1)),
        (('W',1,1),('T',1,1),('T',-1,1),('W',-1,1),('K',1,1),('H',1),('K',-1,1)),
        (('W',-1,1),('S',-1,1),('S',-1,-1),('W',-1,-1),('K',-1,1),('J',-1),('K',-1,-1))
    ]
    for q1,q2,q3,q4,k1,k2,k3 in wallrows:
        for U,V,k in [(q1,q2,k1),(q2,q3,k2),(q3,q4,k3)]:
            dU,dV=ddet(vertices[U],vertices[V])
            for i in range(2):
                grd(k,nv[U][i],dU[i]);grd(k,nv[V][i],dV[i])
    # Choose a spanning tree in the dual adjacency graph and 9 dependent turns.
    def flood(t,uu):
        v=set(uu)
        while True:
            w=v.copy()
            for e in t:
                L,J=Dinc[e]
                if L in v or J in v:w.update((L,J))
            if w==v:return v
            v=w
    Tree=[]
    for e,(L,J) in enumerate(Dinc):
        if J not in flood(Tree,[L]):Tree.append(e)
    assert len(Tree)==9
    Indep=[i for i in range(ni) if i-idx not in Tree]
    red=[[pt(int(i==j)) for j in Indep] for i in range(ni)]
    for e in Tree:
        L,J=Dinc[e]
        labels=flood([f for f in Tree if f!=e],[L])
        assert L in labels and J not in labels and weights[e].a>0
        red[idx+e]=[-div(sum((G[k][j] for k in labels),pt(0)),weights[e]) for j in Indep]
    # Independent interval sanity check on the exact dual-cut nullspace basis.
    pairs=[{k:v for k,v in enumerate(rr) if v.a or v.b} for rr in zip(*red)]
    for g0 in G.values():
        for v0 in pairs:
            chk=sum((g0[j]*v for j,v in v0.items()),pt(0))
            assert chk.a<=0<=chk.b
    def compress(H):
        return [[sum((sum((H[i][j]*v for j,v in V.items()),pt(0))*u
                     for i,u in U.items()),pt(0)) for V in pairs] for U in pairs]
    redh=compress(Mat)
    def insert_sym(H):
        n=len(H)
        for i in range(n):
            for j in range(i):
                a=max(H[i][j].a,H[j][i].a);b=min(H[i][j].b,H[j][i].b)
                H[i][j]=H[j][i]=I(a,b)
    insert_sym(redh)
    print('analysis variables',ni,'degrees of freedom',len(pairs),'dual tree',Tree)
    gram=compress([[pt(int(i==j))for j in range(ni)]for i in range(ni)])
    num_witness=[0, 15135033, 0, -15135033, -5287003, 44967206, 5287003, 44967206, -5287003, -44967206, 5287003, -44967206, 48462444, -24613431, -48462444, -24613431, 48462444, 24613431, -48462444, 24613431, 38137218, 38137218, -38137218, -38137218, 51273413, -51273413, 51273413, -51273413, 100000000, 26474252, 100000000, 100000000, -30486150, 26474252, 100000000, -30486150, 0, 0]
    witness=[pt(F(k,10**8)) for k in num_witness]
    def quadratic(m,v):
        return sum((sum((u*w for u,w in zip(row,v)),pt(0))*x
                    for row,x in zip(m,v)),pt(0))
    gg=quadratic(gram,witness)
    hh=quadratic(redh,witness)
    assert gg.a>0 and hh.b<(gg*pt(F(992,100000))).a
    for i in range(len(redh)):
        for j in range(len(redh)):redh[i][j]-=pt(F(99,10000))*gram[i][j]
    piv=[]
    for i in range(len(redh)):
        d=redh[i][i]
        assert d.a>0, (i,d.a,d.b)
        piv.append(d)
        for j in range(i+1,len(redh)):
            x=div(redh[j][i],d)
            for k in range(j,len(redh)):
                a=redh[j][k]-x*redh[i][k]
                redh[k][j]=redh[j][k]=a
    assert min(d.a for d in piv)*200>Q
    assert max(d.b for d in piv)<28*Q
    print('exact LDL: 38 shifted pivots in (1/200, 28)')
    print('least constrained Euclidean Hessian eigenvalue in (0.0099, 0.00992)')
if __name__=='__main__':
    if not __debug__:raise RuntimeError('Run without -O')
    check_hessian()
