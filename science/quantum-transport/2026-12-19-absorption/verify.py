"""Integer interval certificate for four visible ports with common cold terminations."""
import os,sys,json
from fractions import Fraction as F
from itertools import pairwise,product
from pathlib import Path
from math import lcm
if not __debug__: raise RuntimeError("Run with assertions enabled")
root=Path(os.getenv("TRANSPORT_ROOT",Path(__file__).resolve().parents[1]))
sys.path.insert(0,str(root/"2026-12-19-three-poles"))
from check import benchmark,coeff,zeros,stability,tail,upper,sqrt_product,ALL
from integrate import NX,NODES,WEIGHTS,S,fermi,integers

def mul(a,b):
    return (a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0])
def dot(a,b):return a[0]*b[0]+a[1]*b[1]
def plus(a,b,s=1):return (a[0]+s*b[0],a[1]+s*b[1])
def norm(a):return dot(a,a)

def moments(x,q,poles,phase,survival,reflect):
    # q is the common denominator of energy and resonance data
    U,V=phase,(phase[0],-phase[1])
    den=4*norm(phase)
    info=[]
    for side,a,b,h in poles:
        d=x-a
        A=(d,h-b); B=(d,h+b)
        U=mul(U,A if side else B)
        V=mul(V,B if side else A)
        den*=norm(B)
        info.append((side,mul(A,B),b,h,d))
    M=plus(U,V,-1); N=plus(U,V)
    r,t=survival
    den*=t
    def channel(a,b,unit):
        return (a,unit-a,b,unit-b,unit-a-b,0)
    values=[channel(S*r*norm(M)//den,S*r*norm(N)//den,S*r//t if reflect else S)]
    if reflect: assert S%t==0
    for side,ab,b,h,d in info:
        c=(ab[0],-ab[1])
        for k in [(0,-2*b),(2*h,-2*d),(-2*b,0)]:
            W=mul(mul(U if side else V,k),c)
            num=2*S*q*r
            div=den*norm(ab)
            values.append(channel(num*dot(M,W)*(1 if side else -1)//div,num*dot(N,W)//div,0))
    # Half the difference of the two phase drifts.
    d1=(-N[1],N[0]);d2=(-M[1],M[0])
    values.append(channel(2*S*r*dot(M,d1)//den,2*S*r*dot(N,d2)//den,0))
    return values

TOL=F(1,10**10)
assert 4*10**8*F(5,4)/5**28 < TOL/2
def quad(cuts,row,counters):
    states=[(integers(a,10**8),integers(b,10**8)) for a,b in row["states"]]
    survival=row["survival"].as_integer_ratio()
    phase=tuple(reversed(row["gain"].as_integer_ratio()))
    roots=[(b>0,a,abs(b),h) for a,b,h in row["poles"]]
    Q=lcm(*(z.denominator for pol in roots for z in pol[1:]))
    table=[]
    for e,(i,j) in enumerate(ALL):
        for k in [-1,i,j]:
            if k in (0,3):continue
            for typ in range(-1,2+3*len(roots) if k==-1 else 1):
                table.append((typ,k,e))
    size=sum(2+(k>=0) for _,k,_ in table)
    def panel(c,h,q,acc):
        R=5*h
        if R>q or any((2*R)**2>(c-a*q)**2+((b+t)*q)**2 for _,a,b,t in roots):
            panel(2*c-h,h,2*q,acc);panel(2*c+h,h,2*q,acc)
            return
        counters[0]+=1
        m=NX*q
        u=lcm(Q,m)
        assert u%m==0
        p=[(side,int(a*u),int(b*u),int(t*u)) for side,a,b,t in roots]
        total=[0]*size
        for node,w in zip(NODES,WEIGHTS):
            x=NX*c+h*node
            t=moments(x*(u//m),u,p,phase,survival,row["reflect"])+[(S,)*6]
            f=[fermi(a*m+b*x,m*10**8) for a,b in states]
            g={-1:[w*(f[a]-f[b]) for a,b in ALL]}
            for i in (1,2):g[i]=[w*(f[i]*(S-f[i])//S)]*6
            a=0
            for typ,k,e in table:
                v=t[typ][e]*g[k][e]
                total[a]+=v
                total[a+1]+=v*x
                a+=2
                if k>=0:
                    total[a]+=v*x*x
                    a+=1
        a=0
        for _,k,_ in table:
            divisor=S*S*q
            for j in range(2+(k>=0)):
                acc[a]+=h*total[a]//divisor
                divisor*=m
                a+=1
    for L,U in pairwise(cuts):
        q=lcm(L.denominator,U.denominator)
        a,b=int(q*L),int(q*U)
        vals=[0]*size
        panel(a+b,b-a,2*q,vals)
        M={}
        j=0
        for key in table:
            k=2+(key[1]>=0)
            M[key]=[F(v,S) for v in vals[j:j+k]]
            j+=k
        yield L,U,M

def perturb(L,U,row):
    rho,phase,mix,sigma,alpha=[row[t] for t in ["rho","phase","mix","sigma","alpha"]]
    radii=[F(0),F(0)]
    errors=[F(0),F(0)]
    deficit=[F(0),F(0)]
    for a,bs,h in row["poles"]:
        k=int(bs>0);b=abs(bs)
        r=rho*b
        near=max(F(0),L-a,a-U)
        far=max(a-L,U-a)
        D=near**2+(h+b)**2
        l=2*sqrt_product((b*alpha+h*r)**2+r*r*(b+far)**2,F(1))/D
        t=sqrt_product(r*r+(alpha+r)**2,1/D)
        assert t<1
        B=upper(l/(1-t))
        errors[k]+=upper(B*(t+radii[k]))
        radii[k]+=B
        deficit[k]+=upper(4*(b+r)*(h+alpha)/(max(F(0),near-r)**2+(h+b-r-alpha)**2))
    # Rotation of the two ideal mixers and centered phase fluctuations.
    delta=max(deficit)/2
    B=sum(radii)/2+phase
    R=sum(errors)/2+phase*(sum(radii)+phase)/2
    extra=4*mix**2+2*mix*delta+sigma**2
    t2=upper(2*R+B*B+extra)
    t1=upper(2*B+B*B+extra)
    # BC is the missing power for B. It does not depend on the relative phase.
    d2=upper(sum(errors)+sum(z*z for z in radii)/2+2*mix*delta)
    d1=upper(sum(radii)+2*mix*delta)
    f=row["flat"]
    return [(t1+f,t2+f)]*4+[(d1+f,d2+f),(0,0)]

def check(row):
    C=coeff(row)
    amplitudes=[]
    for a,b,h in row["poles"]:
        r=abs(b)*row["rho"]
        amplitudes.extend([r,r,row["alpha"]])
    amplitudes.append(row["phase"])
    ne=len(amplitudes)
    h=row["radius"]; states=row['states']
    K=row["K"]; Kr=row["Kr"]
    mid=[F(0)]*10
    err=[F(0)]*10
    lip=[F(0)]*10
    path=[F(0)]*10
    deriv=[[F(-int(j==k)) for j in range(4)] for k in range(10)]
    dev=[[F(0)]*4 for k in range(10)]
    for k,Y in enumerate(C):
        for edge,(i,j) in enumerate(ALL):
            a,b=Y[edge]
            w,d=(K,Kr) if edge in (0,2,3) else (F(0),F(0))
            ti,tj=1/states[i][1],1/states[j][1]
            mid[k]+=w*b*(ti-tj)
            err[k]+=d*abs(b*(ti-tj))
            q=(abs(a)+abs(b))*tail
            err[k]+=q
            for node,sign in ((i,1),(j,-1)):
                if node not in (1,2):continue
                j0=2*node-2
                tt=1/states[node][1]
                tm=1/(states[node][1]-h[j0+1])
                deriv[k][j0+1]+=w*sign*b*tt*tt
                dev[k][j0]+=q
                full=abs(b)*((w+d)*tm*tm-w*tt*tt)
                mean=abs(b)*((w+d)*tm*tt-w*tt*tt)
                dev[k][j0+1]+=q+full
                lip[k]+=q*sum(h[j0:j0+2])+h[j0+1]*full
                path[k]+=q*sum(h[j0:j0+2])+h[j0+1]*mean
    integrated={}
    counters=[0]
    for L,U,M in quad(zeros(row,C),row,counters):
        E=(U-L)*TOL+F(1,10**21)
        intervals=perturb(L,U,row)
        for p in range(ne):
            for e in range(6):
                x,y=M[p+1,-1,e]
                z=integrated.setdefault((p,e),[0,0])
                z[0]+=x; z[1]+=y
        for k,Y in enumerate(C):
            for e,(i,j) in enumerate(ALL):
                a,b=Y[e]
                if (not a and not b) or e==5:continue
                er=E*(abs(a)+abs(b))
                def cost(node,j,r):
                    u,v=M[0,node,e][j:j+2]
                    q,t=M[-1,node,e][j:j+2]
                    return a*u+b*v,upper(er+r*(abs(a*q+b*t)+er))
                q1,q2=intervals[e]
                if k<6:
                    u,r=cost(-1,0,q2)
                    mid[k]+=u;err[k]+=r
                for node,sign in ((i,1),(j,-1)):
                    if node not in (1,2):continue
                    j0=2*node-2
                    s=h[j0]+h[j0+1]*max(abs(L),abs(U))
                    for z in (0,1):
                        u,r=cost(node,z,q1)
                        deriv[k][j0+z]+=sign*u
                        full=upper(r+s/(1-s/2)*(abs(u)+r))
                        mean=upper(r+s/2/(1-s/3)*(abs(u)+r))
                        dev[k][j0+z]+=full
                        lip[k]+=h[j0+z]*full
                        path[k]+=h[j0+z]*mean
    for k in range(6):
        for p,r in enumerate(amplitudes):
            z=0
            for e,(a,b) in enumerate(C[k]):
                x,y=integrated[p,e]
                z+=a*x+b*y
                err[k]+=r*(abs(a)+abs(b))*(128*TOL+F(1,10**16))
            err[k]+=r*abs(z)
    assert counters[0]<10**5
    print("panels",counters[0])
    bounds=[]
    for k in range(6):
        nominal=sum(abs(a)*b for a,b in zip(deriv[k],h))
        span=err[k]+path[k]+nominal
        bounds.append((mid[k]-span,mid[k]+span))
        print(k,*(float(t) for t in [*bounds[-1],err[k],path[k]]))
        if k<4:
            assert abs(mid[k])+span < F(".95")*h[k]
            assert lip[k]+nominal < F(".30")*h[k]
            print("fractions",float((abs(mid[k])+span)/h[k]),float((lip[k]+nominal)/h[k]))
    stability(deriv[6:],dev[6:])
    net=F(".999")*bounds[4][0]-F(".0001")
    heat=bounds[5][1]+F(".0004")
    print('Minimum net',float(net),'net gain',float(net/F(".31634672")-1),
          'maximum Q loaded',float(heat),flush=True)
    return bounds

def load(idx):
    row=json.loads(Path(__file__).with_name("data.json").read_text(),parse_float=F,parse_int=F)[idx]
    v=row["v"]; c=row["center"]
    row["states"]=[(v,F(1,2)),(-c[0],-c[1]),(-c[2],-c[3]),(v,F(1))]
    assert 0<v<2 and len(row["Y"])==6 and len(c)==len(row["radius"])==4
    for i in (0,2):
        ra,rb=row["radius"][i:i+2]
        assert abs(c[i])+ra<2 and F(".5")<-c[i+1]-rb<-c[i+1]+rb<1
        assert 0<ra and ra+64*rb<1
    assert len(row["poles"])==(2 if idx==1 else 3)
    assert v==F("1.467" if idx==1 else "1.538")
    assert row["gain"]==F("4.249" if idx==1 else "7.283")
    assert row["K"]==F(".025") and row["Kr"]==F(".025" if idx<2 else "0")
    assert row["reflect"] is (idx==3) and row["survival"]==F(1 if idx<2 else ".995")
    t=[25,20,0,0][idx]
    assert row["rho"]==row["phase"]==F(t,10000)
    assert row["sigma"]==row["mix"]==F(".005" if idx<2 else "0")
    assert row["alpha"]==F([2,1,0,0][idx],1000)
    assert row["flat"]==F(".00003" if idx<2 else "0")
    signs=[]
    for a,b,h in row["poles"]:
        assert F(".36")<abs(b)<4 and h==F([10,4,0,0][idx],1000)
        signs.append(b>0)
        for c,d,_ in row["poles"]:
            assert a==c or abs(a-c)>row["rho"]*(abs(b)+abs(d))
    assert len(set(a for a,b,h in row["poles"]))==len(row["poles"])
    assert signs==([True,False] if idx==1 else [True,False,True])
    return row

def rf(row,l,r):
    m,drift,d=row["mix"],row["rho"],row["alpha"]
    U,V=[F(1),F(1)],[F(1),F(1)]
    for a,b,h in row["poles"]:
        k=int(b>0)
        b=abs(b); u=b*drift
        near=max(0,l-a-u,a-u-r)
        far=max(abs(l-a),abs(r-a))+u
        U[k]*=1-4*(b-u)*(h-d)/(far**2+(b+u+h+d)**2)
        V[k]*=1-4*(b+u)*(h+d)/(near**2+(b-u+h-d)**2)
    assert min(V)>0
    return (F(".5")-m)*(2-sum(U)),(F(".5")+m)*(2-sum(V))+row["flat"]

def run(idx):
    row=load(idx)
    print("case",idx,flush=True)
    if idx<2:
        lo,hi=rf(row,*([F(".7"),F(".8")] if idx==0 else [F(".95"),F("1.05")]))
        assert lo>F([".047",".0075"][idx]) and hi<F([".077",".0132"][idx])
        lo2,hi2=rf(row,F("-7.3"),F("-7.1"))
        assert hi2<F([".00123",".00043"][idx])
        print("in-band deficits",float(lo),float(hi),"remote",float(lo2),float(hi2))
    bounds=check(row)
    a,b=bounds[4]
    l,u=bounds[5]
    assert l>2*b and u<F("1.52092505")
    if idx<2:
        net=a*F(".999")-F(".0001")
        heat=u+F(".0004")
        assert net>F([".32287",".31798"][idx])
        assert net>(1+F([".0206",".0051"][idx]))*F(".31634672")
        assert heat<F(["1.52041","1.51688"][idx])<F("1.52092505")
    elif idx==2:
        assert F(".3149945")<a<b<F(".3149948")
        assert F("1.5176184")<l<u<F("1.517619")
        assert b<F(".3156")<F(".3163467")*l/F("1.52092508")
        # The reservoir charge correction depends only on the two floating potentials.
        v=row["v"]
        corners=[]
        for signs in product((-1,1),repeat=4):
            y=[c+t*r for c,t,r in zip(row["center"],signs,row["radius"])]
            mu=[2*v-y[i]/y[i+1] for i in (0,2)]
            corners.append((1-row["survival"])*v*(3*v-sum(mu)))
        print("Hidden electrical debit",float(min(corners)),float(max(corners)))
        assert F(".023429")<min(corners)<=max(corners)<F(".023430")
        assert F(".338423")<a+min(corners)<b+max(corners)<F(".338426")
    else:
        assert F(".3387103")<a<b<F(".3387105")
        assert F("1.4821158")<l<u<F("1.4821162")

if __name__=="__main__":
    P,Q=benchmark()
    assert F(".3163467")<P.lo<P.hi<F(".31634672")
    assert F("1.52092505")<Q.lo<Q.hi<F("1.52092508")
    for key in ["poles","v","gain","survival","K","Kr"]:
        assert load(2)[key]==load(3)[key]
    for idx in map(int,sys.argv[1:] or range(4)): run(idx)
