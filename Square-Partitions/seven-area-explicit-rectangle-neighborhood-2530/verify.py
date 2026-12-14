#!/usr/bin/env python3
"""Near-rectangle seven-cell checks. Exact rational arithmetic; no solver."""
if not __debug__:raise RuntimeError('Enable assertions')
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import importlib.util,json,sys

HERE=Path(__file__).resolve().parent
def pinned(n,name,digest):
    slug='seven-equal-area-square-'+name+'-'+str(n)
    folder=next(p for p in (HERE.parent/slug,HERE.parent/f'freeze_{n}'/slug,
                            HERE.parent.parent/f'freeze_{n}'/slug) if p.is_dir())
    data=(HERE/f'{n}.sha256').read_bytes()
    assert sha256(data).hexdigest()==digest
    for line in data.decode('ascii').splitlines():
        h,f=line.split()
        assert sha256((folder/f).read_bytes()).hexdigest()==h
    return folder

old=pinned(2425,'exact-wheel','2dca46329f02805ebcbfca7f0771062f2081838ed5f5cc2f857ad2dbbdaad2c1')
stab=pinned(2453,'quadratic-stability','d83c1e5ab0e89b18cf099fdc0c6cb1529720285e17e97917277f56cd5c4ed203')
spec=importlib.util.spec_from_file_location('seven_stab',stab/'verify.py')
st=importlib.util.module_from_spec(spec)
spec.loader.exec_module(st)
assert st.base.resolve()==old.resolve()
from lengths import initial,LOW,HIGH,PI,ERR,check_pi,upper
from walls import D,GOAL,bound
from unique import Z,N,jets,inverse,Ball
from contract import series,clean,advance

eps=F(1,10**6)
a=F(1,7)
T=F('3.2808')
U=F('3.280769')
W=F('3.280734')
gamma=F(1,700)
eta0=F('.001')
lam=F(1,20000)
delta=3*eps
R=[F(z,10**7) for z in (33,41,16,28,78,52) for _ in range(6)]

def ceil(x):return -((-x)//1)
def upper_disp(s,v,b):print(s,ceil(v*b),'/',b)
def lo(x):return x.c-x.r
def hi(x):return x.c+x.r
def inside(x,a,b):return F(a)<lo(x) and hi(x)<F(b)
def times(c,x):return Ball(c)*x
def code(X):return (lo(X)*10**9//1,ceil(hi(X)*10**9))
def trig(y,key):
    assert y.bound()<2
    return Ball(clean(series(y.c,key)[0]),y.r+F(1,10**36))

def guards():
    check_pi()
    assert (1+eps)*U+9*delta<T
    assert 16*((1+eps)*(9+2*lam))**2*gamma<PI-ERR
    assert (1+eps)*F('8.894')+6*eta0<9
    assert 2*lam<eta0
    assert max(2*lam*F('.5')+eps, 2*lam*F('.42'))<eta0/2
    assert F('3.280726464272935999978909166')+F('1.21')*delta+F('3.281')*eps<W
    assert W+F(1,30000)<U
    assert lam-4*70*lam**2>F(1,30000)*(1+20*lam)**2
    assert F('2.34')+F('.89')+F('.35')*(F('1.20')+F('.35')/2)<4
    assert F('.89')+F('.35')*(F('1.20')+F('.35')/2)<F('1.4')
    assert 12*F('1.4')*4*2/2<70
    assert F(3,8)**2<a-delta and 16*D*delta/F('.75')+16*D*eps==80
    print('PASS tube, density, perturbation, pressure and envelope constants')

def lengths():
    data=json.loads((old/'edges.json').read_text())
    margins=[]
    for i,s,b,body in data:
        assert all(abs(x)<=4*D for poly in body for pair in poly for x in pair)
        C=bound(GOAL,body,b,i,s)
        x=F(LOW[i] if s==1 else HIGH[i],100)
        margins.append(C-80-b*T-s*D*x)
    assert len(margins)==8 and min(margins)>1257
    print('signed polygons, minimum margin',len(margins),min(margins))

def linear_data(rad):
    rows,features=jets(rad)
    J=[[g.g.get(i,Ball()) for i in range(N)] for g in rows]
    C=inverse(J)
    M=[[abs(F(int(i==j))-sum(p*v.c for p,v in zip(row,col)))+
        sum(abs(p)*v.r for p,v in zip(row,col)) for j,col in enumerate(zip(*J))] for i,row in enumerate(C)]
    return C,M,[g.v for g in features]

def outer():
    low,high=initial()
    pad=[F(0)]*12+[14*eta0]*12+[31*eta0]*12
    low=[x-y for x,y in zip(low,pad)]
    high=[x+y for x,y in zip(high,pad)]
    assert all(-3<x<y<3 for x,y in zip(low,high))
    assert max(map(abs,low[12:24]+high[12:24]))<1
    supports=json.loads((stab/'supports.json').read_text())
    assert len(supports)==7
    for k,S in enumerate(supports):
        low,high=advance(low,high,st.robust(low,high,eta0),S)
        print('outer round',k+1,'width 1e-8',int(10**8*max(y-x for x,y in zip(low,high))))
    rad=[max(c-x,y-c) for x,y,c in zip(low,high,Z)]
    assert min(rad)>F(1,10**5)
    assert max(high[:6])<F('.35') and max(high[6:12])<F('.34')
    assert max(high[i] for i in (7,8,10,11))<F('.21')
    assert max(map(abs,low[12:18]+high[12:18]))<F('.42')
    C,M,_=linear_data(rad)
    r=max(map(sum,M))
    assert r<F('.30')
    w=[F('.06')]*6+[F('.09')]*6+[F('.35')]*12+[0]*12
    cost=[sum(abs(p)*q for p,q in zip(row,w)) for row in C]
    assert max(cost)<12*(1-r)
    v=[F(12)]*36
    for k in range(12):
        v=[upper(c+sum(p*q for p,q in zip(row,v))) for row,c in zip(M,cost)]
    V=[max(v[j:j+6]) for j in range(0,36,6)]
    assert all(a<b for a,b in zip(V,map(F,['.75','.89','1.20','1.40','4','4'])))
    print('outer norm ceiling 1e-8',ceil(r*10**8),'minimum radius floor 1e-8',min(rad)*10**8//1)
    print('deviations / eta, 1e-8',*[int(x*10**8)for x in V])

def local():
    C,M,features=linear_data(R)
    r=max(map(sum,M))
    assert r<F('.00027')
    vals=[g.v for g in jets([F(0)]*N)[0]]
    costs=[]
    for i,row in enumerate(C):
        residual=abs(sum(p*v.c for p,v in zip(row,vals)))+sum(abs(p)*v.r for p,v in zip(row,vals))
        assert residual<F(1,10**30)
        u=sorted(row[:6]+[F(0)])
        mass=eps*(sum(u[-3:])-sum(u[:3]))
        v=row[8]+row[10]
        w=row[9]+row[11]
        shape=eps*(abs(v-w)+eps*abs(w))
        cost=residual+mass+shape+sum(x*y for x,y in zip(M[i],R))
        assert cost<R[i]
        costs.append(cost)
    print('local norm ceiling 1e-9',ceil(r*10**9))
    print('self-map costs ceiling 1e-9',*[ceil(max(costs[i:i+6])*10**9)for i in range(0,36,6)])
    norm=max(sum(map(abs,row)) for row in C)
    rest=r*r*norm/(1-r)
    H=[[Ball(-C[30+i][j],rest+sum(M[30+i][k]*abs(C[k][j])for k in range(N)))
        for j in range(6)]for i in range(6)]
    corners=(1,2,4,5);caps=(0,3)
    basis=[['1.033072925','-.622184055','-.093188865','.504077735'][i]for i in range(4)]
    ref=list(map(F,basis))
    tree=[]
    for i in corners:
        for j in corners:
            pair={i,j}
            k=0 if i==j else 1 if pair in ({1,2},{4,5}) else 2 if pair in ({1,4},{2,5}) else 3
            tree.append((H[i][j]-Ball(ref[k])).bound())
    err=max(tree)
    upper_disp('maximum corner Hessian error',err,10**9)
    assert err<F('.00016')
    d,b,c,a0=ref
    J=d-b;K=a0-c
    assert K>0 and (J-K)/4-err>F('.264') and J/4+err<F('.414')
    print('quadratic coefficient floors/ceilings 1e-9',((J-K)/4-err)*10**9//1,ceil((J/4+err)*10**9))
    return features,H

def switches(H):
    def diff(p,q):
        i,j=p
        k,l=q
        return times(F(1,2),H[i][k]-H[i][l]-H[j][k]+H[j][l])
    assert hi(diff((4,2),(5,1)))<0
    r=(1,2);l=(5,4);t=(3,0)
    for v in (r,l):assert inside(-diff(t,v),'.0146','.0157')
    for name,d,e,left,right in [('outer',(5,2),(1,4),70,80),('right',r,l,35,45),('left',l,r,35,45)]:
        p=diff(d,e);q=-diff(d,t)
        assert inside(q,'.0146','.0157') and lo(p)>left*hi(q) and hi(p)<right*lo(q)
        print(name,'differences 1e-9',code(p),code(q))

def geometry(f):
    z=[Ball(x,d)for x,d in zip(Z,R)]
    assert N==len(z)==36
    assert min(lo(x)for x in z[:12])>0 and max(hi(x) for x in z[:12])<F('.35')
    assert sum(hi(x)for x in z[:12])<F('3.281')
    assert max(x.bound()for x in z[12:24])<F('.42')
    assert max(x.bound()for x in z[24:])<2
    assert all(inside(-z[i+30],'.661','.662')for i in (0,3))
    assert all(inside(z[i+30],'.546','.547')for i in (1,2,4,5))
    ang=(0,0,1,2,2,3)
    def rot(i,x,y):
        return [(x,y),(-y,x),(-x,-y),(y,-x)][ang[i]]
    def plus(a,b):return tuple(x+y for x,y in zip(a,b))
    slope=Ball()
    for e in range(12):
        i=e%6
        if e<6:arg=z[12+i];sg=(-1)**(ang[i]+1)
        else:arg=Ball(PI/3,ERR)+times(2,z[12+i])+z[12+e];sg=(-1)**ang[i]
        slope=slope+times(sg,z[e])*trig(z[12+e],'H')*trig(arg,'C')
    print('log-width derivative interval 1e-9',code(slope))
    assert hi(slope)<F('-.433')
    h,X,Y=f[:6],f[6:12],f[12:18]
    side=Ball(1,eps);zero=Ball()
    corner={1:(side,zero),2:(side,side),4:(zero,side),5:(zero,zero)}
    V={}
    P=[(266,0),(734,0),(1000,500),(734,1000),(266,1000),(0,500),
       (336,333),(664,333),(773,500),(664,667),(336,667),(227,500)]
    def check(i,p):
        assert all((x-Ball(F(y,1000))).bound()<F('.004')for x,y in zip(p,P[i]))
    for i,Q0 in corner.items():
        j=(i+1)%6
        V[i]=plus(Q0,rot(i,-h[j]-X[i],h[i]))
        V[j]=plus(Q0,rot(i,-h[j],h[i]+Y[i]))
        check(6+i,V[i]);check(6+j,V[j])
    assert len(V)==6
    for i in range(6):
        u=trig(times(F(1,2),z[12+i]),'H')
        g=times(F(1,2),z[i]*z[12+i]*u*u)
        check(i,plus(V[i],rot(i,g,-h[i])))
    edges=[(i,6+i)for i in range(6)]+[(6+i,6+(i+1)%6)for i in range(6)]
    gaps=[]
    for i,j in combinations(range(12),2):
        if set(edges[i])&set(edges[j]):continue
        gaps.append(max(min(P[v][k]for v in edges[x])-max(P[v][k]for v in edges[y])
                        for x,y in [(i,j),(j,i)]for k in range(2)))
    assert len(gaps)==48 and min(gaps)==167
    assert F('.35')*F('.42')/8+F('.004')<F('.023')
    assert max(R[:6])+2*eps*(1+eps)<F(1,10**5)
    print('embedding boxes, nonincident pairs and chord gap 1e-3',len(P),len(gaps),min(gaps))

def limit():
    C,M,_=linear_data([F(1,10**31)]*36)
    r=max(map(sum,M))
    assert r<1
    norm=max(sum(map(abs,row))for row in C)
    err=r*norm/(1-r)
    h=lambda j:Ball(-C[31][j],err)
    gap=times(F(1,2),h(1)-h(2)-h(5)+h(4))
    assert inside(gap,'.52899518','.52899520')
    print('equal split limiting coefficient 1e-9',code(gap))

def example():
    s=F(1,10**7)
    a0=a-5*s
    d=a-2*s
    b=a+3*s
    for t in (-s,F(0),s):
        m=[a0,a0,d,b+t,b-t,b,b]
        assert sum(m)==1 and max(abs(v-a)for v in m)<eps and min(m[3:])>d>a0>0
        print('mass tuple / 70000000',*[int(v*70000000)for v in m])
    assert F('.264')*2*s*s==F(528,10**17)
    print('strict profile gap > 528 / 10^17')
    print('PASS explicit parameter checks')

if __name__=='__main__':
    guards();lengths();outer()
    f,H=local()
    switches(H);geometry(f);limit();example()
