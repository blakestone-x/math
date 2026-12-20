"""Interval proof of Hopf in two fixed swap circuits. Python 3, assertions on."""
from pathlib import Path
from itertools import combinations, permutations
from math import isqrt, prod
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/'2026-12-19-nine-poles'))
from exact import C,Q,S,pi,mat,solve
if not __debug__:raise RuntimeError('enable assertions')
c=pi*pi/3
N=32
def dec(s):return [C(Q(x)) for x in s.split()]
def F(x):
    assert x.p==x.q==0 and x.norm()<200
    flip=x.h>0
    if flip:x=-x
    a=C(1)
    for j in range(60,0,-1):a=1+x*a/(256*j)
    a=a.pad(Q(1,10**75),False)
    for _ in range(8):a=a*a
    return a/(1+a) if flip else 1/(1+a)
def leg(x):
    p=1;q=x
    for j in range(2,N+1):p,q=q,((2*j-1)*x*q-(j-1)*p)/j
    return q,N*(p-x*q)/(1-x*x)
def quadrature():
    from math import cos,pi as approx
    out=[]
    for i in range(1,N+1):
        x=C(Q.from_float(cos(approx*(i-.25)/(N+.5))))
        for _ in range(7):
            f,df=leg(x)
            y=x-f/df
            x=C(Q((y.l+y.h)//2,S))
        r=Q(1,10**44)
        a,b=x-r,x+r
        fa,fb=leg(Q(a.l,S))[0],leg(Q(b.h,S))[0]
        assert fa*fb<0
        z=x.pad(r,False)
        assert z.norm()<1 and (not out or z.h<out[-1][0].l)
        der=C(leg(Q(x.l,S))[1]).pad(N**4*r,False)
        out.append((z,1/((1-z*z)*der*der)))
    return out
nodes=quadrature()
def circuit(h):
    if h==2:
        data='0.9437215466 11.63716255 4.94734489 5.565449505 11.70074541 7.688517052e-07 1.548423805e-09 7.582219497e-09 5.462084841e-05 .004'
        seed='4.7589975020948956172278730179 .4549263629960858626620149934 11.0611529517067262211983342771 .0640189095826380867999238371 -.8498153848144267885978793163'
    else:
        assert h==8
        data='6.683805061 18.02592904 9.784452243 11.01700597 18.16655742 2.248828105e-05 8.885787124e-07 4.620565097e-06 .0005373043143 .02'
        seed='9.4586146136704829439882836966 .8847166230954560823494845191 17.2494584478953045525486858159 .1417990712520154378120343327 -3.6114269974871660627150177098'
    V,x,p,a,y,w1,w2,wa,wx,wy=dec(data)
    assert min(w.l for w in (w1,w2,wa,wx,wy))>0
    assert (p+w2/2).h<(a-wa/2).l and (a+wa/2).h<(x-(w1+wx)/2).l and (x+(w1+wx)/2).h<(y-wy/2).l
    gates=[(x,w1,0,1),(p,w2,0,1),(a,wa,0,3),(y,wy,1,3)]
    for k in (-1,1):gates.append((x+k*(2*w1+wx)/4,wx/2,1,2))
    return C(h),V,gates,dec(seed)
R=range(4)
def zero(n):return [C() for i in range(n)]
def square(n):return [zero(n) for _ in range(n)]
def plus(x,y,k=1):return [u+k*v for u,v in zip(x,y)]
def dot(x,y):return sum(a*b for a,b in zip(x,y))
def linear(M,b):return [row[0] for row in solve(M,[[u] for u in b])]
def roots(Ct,z,nonlinear=False):
    # For each gate the oriented signs are + at i and - at j.
    # res is in raw inventories. J and its derivatives are in the
    # local inventory basis recentered at the candidate equilibrium.
    TH,V,gates,_=Ct
    m=[z[0],z[2],z[4],V]
    T=[z[1],z[3],TH,C(1)]
    assert min(t.l for t in T)>S//20
    res=zero(4);J=square(4);dres=[zero(5) for _ in R]
    dJ=[square(4) for _ in R];hot=zero(2)
    cub=[[zero(7) for i in [0,1]] for k in R]
    dI=zero(4)
    for center,width,i,j in gates:
        assert width.h<S and center.norm()<20
        for t in (T[i],T[j]):
            assert width.h*4<t.l
        for node,weight in nodes:
            E=center+node*width/2
            wt=width*weight*(10**9 if TH.h==2*S else 10**6)
            pair=(i,j)
            r={k:(E-m[k])/T[k] for k in pair}
            f={k:F(r[k]) for k in pair}
            g={k:f[k]*(1-f[k]) for k in pair}
            signs={i:1,j:-1}
            diff=f[i]-f[j]
            if j==2:
                hot[0]-=wt*diff
                hot[1]-=wt*diff*(E-m[2])
                dI[2]-=wt*g[1];dI[3]-=wt*g[1]*r[1]/c
            for k in pair:
                if k>=2:continue
                inv=1/T[k]
                for a in (0,1):
                    l=2*k+a
                    raw=-signs[k]*wt*(1 if a==0 else E)
                    res[l]+=raw*diff
                    base=-signs[k]*wt*inv
                    row=base*(1 if a==0 else r[k])
                    for source in pair:
                        if source==3:continue
                        g0=g[source];r0=r[source];F0=f[source]
                        factor=signs[source];u=2*source
                        dc=raw*factor*g0/T[source]
                        dres[l][u]+=dc
                        if source==2:continue
                        dres[l][u+1]+=r0*dc
                        for b in (0,1):
                            phi=factor*g0*(r0/c if b else 1)
                            phimu=((1-2*F0)*phi-(factor*g0/c if b else 0))/T[source]
                            v=u+b
                            J[l][v]+=row*phi
                            dJ[u][l][v]+=row*phimu
                            dJ[u+1][l][v]+=row*r0*phimu
                            if a:dJ[2*k][l][v]-=base*inv*phi
                            dJ[2*k+1][l][v]-=(a+1)*row*inv*phi
                        if nonlinear:
                            p=coefs(r0,F0,g0)
                            cub[l][source]=plus(cub[l][source],p,factor*row)
    # Taylor tails, an independent bound for each integrated scalar.
    def pad(x):return x.pad(Q(1,10**31),False)
    res=list(map(pad,res));J=[list(map(pad,row)) for row in J]
    dres=[list(map(pad,row)) for row in dres]
    dJ=[[list(map(pad,row)) for row in M] for M in dJ]
    A,B,H,grad=char(J,dJ)
    cub=[[[pad(q) for q in row] for row in M] for M in cub]
    return res+[H],dres+[grad+[C()]],J,A,B,cub,list(map(pad,hot)),list(map(pad,dI))
def coefs(r,f,g):
    # Coefficients in order u², uv, v², u³, u²v, uv², v³.
    k=1-2*f;t=(6*g-1)/6;z=r/c
    return [g*vv for vv in (
       -z/2+k/2, -1/c+k*z, -3*z/(2*c)+k*z*z/2,
       1/(2*c)-k*z/2-t,3*z/(2*c)-k*(1/c+z*z/2)-3*t*z,
       3/(2*c*c)-5*k*z/(2*c)-3*t*z*z,
       5*z/(2*c*c)-3*k*z*z/(2*c)-t*z*z*z)]
def char(J,dJ):
    A=[];B=[]
    for k in range(1,5):
        u=C();v=zero(4)
        for ids in combinations(R,k):
            for p in permutations(ids):
                inv=sum(x>y for x,y in combinations(p,2))
                w=(-1)**(k+inv)
                terms=list(zip(ids,p))
                u+=w*prod(J[i][j] for i,j in terms)
                for l,(i,j) in enumerate(terms):
                    q=w*prod(J[a][b] for a,b in terms if a!=i)
                    for r in R:v[r]+=q*dJ[r][i][j]
        A.append(u);B.append(v)
    s,t,u,v=A
    H=s*t*u-u*u-s*s*v
    grad=[a*t*u+s*b*u+s*t*d-2*u*d-2*s*a*v-s*s*e for a,b,d,e in zip(*B)]
    return A,B,H,grad
def mid(x):return C(Q((x.l+x.h)//2,S))
def diagnostics(name,x):
    # Outward, common scale
    assert x.p==x.q==0
    t=10**15
    print(name,x.l*t//S,-(-x.h*t//S),'e-15',flush=True)
def certify(h,setup=circuit):
    data=setup(h)
    print('TH',h)
    z=data[-1]
    rad=Q(1,10**23)
    for key,x in zip(('muA','TA','muB','TB','muH'),z):diagnostics(key,x.pad(rad,False))
    f,M,*_=roots(data,z)
    M=[[mid(x) for x in row] for row in M]
    L=solve(M,mat(5,lambda i,j:int(i==j)))
    step=max(dot(row,f).norm() for row in L)
    print('step <',1+(step*10**28)//1,'e-28')
    box=[x.pad(rad,False) for x in z]
    _,D,J,A,B,coeffs,hot,dI=roots(data,box,True)
    contr=max(sum((int(i==j)-dot(row,col)).norm() for j,col in enumerate(zip(*D))) for i,row in enumerate(L))
    print('contraction <',1+(contr*10**15)//1,'e-15')
    assert step<rad/2 and contr<Q(1,2)
    assert min(v.l for v in A)>0
    theta=linear([row[:4] for row in D[:4]],[-row[4] for row in D[:4]])
    Hp=dot(D[4][:4],theta)
    diagnostics('H derivative',Hp)
    assert Hp.l>0
    w2=A[2]/A[0]
    w=C.raw(isqrt(w2.l*S),isqrt(w2.h*S)+1,0,0)
    z=C(0,1)*w
    def eigen(M):
        tail=mat(3,lambda i,j:M[i+1][j+1]-z*(i==j))
        return [C(1)]+linear(tail,[-row[0] for row in M[1:]])
    q=eigen(J);qc=[x.conj() for x in q]
    p=eigen([list(col) for col in zip(*J)])
    p=[x/dot(p,q) for x in p]
    def poly(y,n):
        out=[]
        for l in R:
            val=C()
            for u,v,row in [(y[0],y[1],coeffs[l][0]),(y[2],y[3],coeffs[l][1])]:
                val+=dot(row[:3],[u*u,u*v,v*v]) if n==2 else dot(row[3:],[u*u*u,u*u*v,u*v*v,v*v*v])
            out.append(val)
        return out
    def bil(x,y):return plus(plus(poly(plus(x,y),2),poly(x,2),-1),poly(y,2),-1)
    tri=plus(plus(poly(plus(q,qc),3),poly(plus(q,qc,-1),3),-1),poly(qc,3),-2)
    a1=bil(q,linear(J,bil(q,qc)))
    a2=bil(qc,linear(mat(4,lambda i,j:2*z*(i==j)-J[i][j]),bil(q,q)))
    l1=dot(p,plus(plus(tri,a1,-2),a2,1)).re()/(2*w)
    diagnostics('l1',l1)
    assert l1.h<0
    mult=10**9 if h==2 else 10**6
    sig=dot(dI,q).re()/mult
    diagnostics('real response',sig)
    assert sig.l*sig.h>0
    diagnostics("efficiency",(data[1]-box[4])*hot[0]/hot[1])
    for key,v in zip(['angular frequency','current','heat','power'],[w,*hot,(data[1]-box[4])*hot[0]]):
        diagnostics(key,v/mult)
        assert v.l>0
    return l1
if __name__=='__main__':
    for h in [2,8]:certify(h)
