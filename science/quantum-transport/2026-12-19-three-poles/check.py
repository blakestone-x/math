"""Verify bounds on floating equilibria for explicit two-filter input rows."""
import sys
import json
from fractions import Fraction as F
from pathlib import Path
from math import factorial, isqrt
from integrate import PAIRS,S,N,quad,ALL
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"2026-12-19-matched-heat"))
from heat_intervals import benchmark
from poles import certify
from itertools import product

if not __debug__:
    raise RuntimeError("Assertions required")

K=F(".025")
TOL=F(1,10**9)
tail=F(2,10**9)
assert 4*343*2*65**2*F(4,3)/4**N < TOL/2
assert F(2,factorial(36)) < 1/F(S)
assert sum(F(30**k,factorial(k)) for k in range(61))>10**13
assert tail>2*(2*64**2+8*64+16)*F(1,10**13)


def coeff(row):
    v=row['v']
    result=[]
    for k,Y in enumerate(row['Y']+[[F(i==j) for j in range(4)] for i in range(4)]):
        assert len(Y)==4
        lines=[(v*int(k==4)+2*v*int(k==5),F(int(k==5))),
               Y[:2],Y[2:],(F(0),F(0))]
        result.append([[x-y for x,y in zip(lines[i],lines[j])]
                       for i,j in (*PAIRS,(0,1))])
    return result


def load(index):
    data=json.loads(Path(__file__).with_name('inputs.json').read_text(),
                    parse_float=F,parse_int=F)
    row=data[index]
    v=row['v']
    c=row['center']
    row['states']=[(v,F(1,2)),(-c[0],-c[1]),(-c[2],-c[3]),(v,F(1))]
    assert 0<v<2 and len(row['Y'])==6 and len(c)==len(row['radius'])==4
    for i in (0,2):
        ra,rb=row['radius'][i:i+2]
        assert abs(c[i])+ra<2 and F(".5")<-c[i+1]-rb<-c[i+1]+rb<1
        assert 0<ra and ra+64*rb<1
    return row


def zeros(row,C):
    cuts={F(i,2) for i in range(-128,129)}
    cuts.update(F(i,8) for i in range(-64,65))
    for k,(i,j) in enumerate(ALL):
        a,b=[x-y for x,y in zip(row['states'][i],row['states'][j])]
        if b:
            cuts.add(-a/b)
        for mat in C:
            a,b=mat[k]
            if b:
                cuts.add(-a/b)
    return sorted(u for u in cuts if -64<=u<=64)


def stability(J,R):
    for tail in product((-1,1),repeat=3):
        signs=[1,*tail]
        W=[[x-signs[i]*signs[j]*R[i][j] for j,x in enumerate(row)]
           for i,row in enumerate(J)]
        Q=[[(W[i][j]+W[j][i])/2 - F(".10")*(i==j) for j in range(4)]
           for i in range(4)]
        while Q:
            a=Q[0][0]
            assert a>0, (float(a),signs)
            Q=[[x-row[0]*y/a for x,y in zip(row[1:],Q[0][1:])] for row in Q[1:]]
    print("32 positive pivots")

RES=10**13
R=F(1,10**9)
def upper(x):
    return F((x*RES).__ceil__(),RES)


def sqrt_product(x,y):
    assert x>=0 and y>=0
    return F(isqrt((x*y*RES**2).__floor__())+1,RES)


def angle(L,U,group,rho,phase):
    # Bound the change of half the phase difference on a cell.
    # Linear pole response + remainder from arg(1+z) and rounded centers.
    max_lin=phase
    rem=F(0)
    for a,b in group:
        b=abs(b)
        near=max(F(0),L-a-R,a-U-R)/(b+R)
        far=max(a-L+R,U-a+R)/(b-R)
        if near>=F(".415"):
            g=(1+near)/(1+near**2)
        elif far<=F(".414"):
            g=(1+far)/(1+far**2)
        else:
            g=F("1.208")
        max_lin+=upper(rho*g)
        rem+=upper(rho**2/((1+near**2)*(1-F("1.415")*rho)) + 2*rho*R/(b-R))
    return max_lin+rem, rem


def spectrum(M,edge,node,m,a,b,E,angles,row):
    def moment(label):
        v=M[label,node,edge]
        return a*v[m]+b*v[m+1]
    er=E*(abs(a)+abs(b))
    tot=moment("one")
    J=abs(tot)+er
    base=row["extra"]*J
    if edge==5 or (edge==4 and not row["w"][0]):
        return F(0),base
    t=moment("t")
    T=abs(t)+er
    (A,da),(B,db)=angles
    s2=row["sigma"]**2
    if node>=0:
        # Jacobian variations use the entire angular deviation.
        da,db=A,B
    if edge<2 or not row["w"][0]:
        sa=2*sqrt_product(T,abs(tot-t)+2*er)
        rem=sa*da+(A*A+s2)*J
    else:
        u,v=moment("u"),moment("v")
        U,V=abs(u)+er,abs(v)+er
        sa=2*sqrt_product(T,abs(v-t)+2*er)
        sb=2*sqrt_product(T,abs(u-t)+2*er)
        ua=2*sqrt_product(U,abs(tot-u)+2*er)
        vb=2*sqrt_product(V,abs(tot-v)+2*er)
        mix=A*B*min(J,ua+A*J,vb+B*J)
        rem=sa*da+sb*db+A*A*V+B*B*U+mix+3*s2*J
    return t,upper(er+base+rem)


def check(row):
    C=coeff(row)
    groups=row["root_centers"]
    ns,nw=map(len,groups)
    parameters=[(branch,k) for branch,n in enumerate((ns,nw)) for k in range(2*n+1)]
    sensitivity=[{p:F(0) for p in parameters} for _ in range(6)]
    amplitudes={p:(row["phase"] if p[1]==2*len(groups[p[0]]) else row["rho"])
                for p in parameters}
    integrated={}
    h=row['radius']
    mid=[F(0)]*10
    err=[F(0)]*10
    lip=[F(0)]*10
    path=[F(0)]*10
    deriv=[[F(-int(u==k)) for u in range(4)] for k in range(10)]
    states=row['states']
    dev=[[F(0)]*4 for k in range(10)]
    for k,Y in enumerate(C):
        for edge,(i,j) in enumerate((*PAIRS,(0,1))):
            a,b=Y[edge]
            w=K if edge in (0,2,3) else F(0)
            ti,tj=1/states[i][1],1/states[j][1]
            mid[k]+=w*b*(ti-tj)
            err[k]+=w*abs(b*(ti-tj))
            aa,bb=abs(a),abs(b)
            q0=q1=(aa+bb)*tail
            err[k]+=q0
            for node,sign in ((i,1),(j,-1)):
                if node not in (1,2):
                    continue
                j0=2*node-2
                tt=1/states[node][1]
                tm=1/(states[node][1]-h[j0+1])
                deriv[k][j0+1]+=w*sign*b*tt*tt
                dev[k][j0]+=q0
                dev[k][j0+1]+=q1+w*bb*(2*tm**2-tt**2)
                rad=q0*h[j0]+q1*h[j0+1]
                lip[k]+=rad+w*bb*h[j0+1]*(2*tm**2-tt**2)
                path[k]+=rad+w*bb*h[j0+1]*(2*tm*tt-tt**2)
    counters=[0]
    for L,U,M in quad(zeros(row,C),row,counters):
        E=(U-L)*TOL+F(1,10**21)
        angles=[angle(L,U,g,row["rho"],row["phase"]) for g in groups]
        for key,value in M.items():
            if isinstance(key[0],tuple):
                if key not in integrated:
                    integrated[key]=[0,0]
                integrated[key][0]+=value[0]
                integrated[key][1]+=value[1]
        for k,Y in enumerate(C):
            for edge,(i,j) in enumerate(ALL):
                a,b=Y[edge]
                if not a and not b:
                    continue
                if k<6:
                    val,margin=spectrum(M,edge,-1,0,a,b,E,angles,row)
                    mid[k]+=val
                    err[k]+=margin
                for node,sign in ((i,1),(j,-1)):
                    if node not in (1,2):
                        continue
                    j0=2*node-2
                    s=h[j0]+h[j0+1]*max(abs(L),abs(U))
                    for m in (0,1):
                        val,margin=spectrum(M,edge,node,m,a,b,E,angles,row)
                        deriv[k][j0+m]+=sign*val
                        full=upper(margin+s/(1-s/2)*(abs(val)+margin))
                        mean=upper(margin+s/2/(1-s/3)*(abs(val)+margin))
                        dev[k][j0+m]+=full
                        lip[k]+=h[j0+m]*full
                        path[k]+=h[j0+m]*mean
    for (p,_,edge),(x,y) in integrated.items():
        for k in range(6):
            a,b=C[k][edge]
            sensitivity[k][p]+=a*x+b*y
            # Fewer than 1e5 cells. A signed moment spans length 128.
            err[k]+=amplitudes[p]*(abs(a)+abs(b))*(128*TOL+F(1,10**16))
    for k in range(6):
        err[k]+=sum(abs(t)*amplitudes[p] for p,t in sensitivity[k].items())
    assert counters[0]<10**5
    print("panels",counters[0])
    bounds=[]
    for k in range(6):
        nominal=sum(abs(a)*b for a,b in zip(deriv[k],h))
        span=err[k]+path[k]+nominal
        bounds.append((mid[k]-span,mid[k]+span))
        print(k,*(float(t) for t in [*bounds[-1],lip[k]+nominal]))
        if k<4:
            assert abs(mid[k])+span < F(".92")*h[k]
            assert lip[k]+nominal < F(".24")*h[k]
    stability(deriv[6:],dev[6:])
    P,Q=bounds[-2][0],bounds[-1][1]
    print('Minimum net',float(F(".999")*P-F(".0001")),
          'net gain',float((F(".999")*P-F(".0001"))/F(".31634672")-1),
          'maximum Q loaded',float(Q+F(".0004")))
    net=F(".999")*P-F(".0001")
    heat=Q+F(".0004")
    assert net>row['net']>(1+row['gain'])*F(".31634672")
    assert 0<bounds[5][0]<heat<row['heat']<F("1.52092505")
    assert net/heat>row['efficiency']
    return bounds


if __name__=='__main__':
    Pstar,Qstar=benchmark()
    assert Pstar.hi<F(".31634672") and Qstar.lo>F("1.52092505")
    for idx in map(int,sys.argv[1:] or range(6)):
        row=load(idx)
        print("design",idx)
        assert certify(row)>F([4022,4028,4131,3773,1568,1572][idx],10000)
        assert row["v"]==F([1561, 1557, 1489, 1504, 1536, 1525][idx],1000)
        assert row["net"]==F([33244,33545,33621,34049,34816,35504][idx],100000)
        assert row["heat"]==F([151719,151574,151789,151740,151790,151841][idx],100000)
        assert row["gain"]==F([50,60,62,76,100,122][idx],1000)
        assert row["efficiency"]==F([219,221,221,224,229,233][idx],1000)
        assert row["phase"]==row["rho"]==F([10,5,10,10,10,5][idx],1000)
        assert row["sigma"]==F([10,10,10,10,10,5][idx],1000)
        assert row["extra"]==F(1,100000)
        assert tuple(map(len,row["root_centers"]))==[(3,0),(3,0),(3,1),(3,2),(4,4),(4,4)][idx]
        check(row)
