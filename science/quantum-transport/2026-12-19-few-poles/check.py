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
        Q=[[(W[i][j]+W[j][i])/2 - F(".14")*(i==j) for j in range(4)]
           for i in range(4)]
        while Q:
            a=Q[0][0]
            assert a>0, (float(a),signs)
            Q=[[x-row[0]*y/a for x,y in zip(row[1:],Q[0][1:])] for row in Q[1:]]
    print("32 positive pivots")

def angular(nom,full,error,delta):
    # Cauchy-Schwarz with weights given by the absolute signed moment density
    if not delta:
        return F(0)
    z=(abs(nom)+error)*(abs(full-nom)+2*error)
    denom=10**18
    upper=F(isqrt((z*denom**2).__floor__())+1,denom)
    return 2*delta*upper+delta**2*(abs(full)+error)

def check(row,delta=F(0),sigma=F(0)):
    alpha=F(0) if delta else F(".01")
    C=coeff(row)
    extra=F(".00001")+4*sigma**2 if delta else row["extra"]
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
        for k,Y in enumerate(C):
            for edge,(i,j) in enumerate(ALL):
                a,b=Y[edge]
                if not a and not b: continue
                er=E*(abs(a)+abs(b))
                p,q=M[5+edge,-1]
                full=a*p+b*q
                err[k]+=extra*(abs(full)+er)
                p,q=M[edge,-1] if edge<5 else (0,0)
                val=a*p+b*q
                mid[k]+=(1-alpha)*val
                err[k]+=alpha*abs(val)+er
                if edge<5:
                    err[k]+=angular(val,full,er,delta)
                for node,sign in ((i,1),(j,-1)):
                    if node not in (1,2):
                        continue
                    j0=2*node-2
                    gr=M[edge,node] if edge<5 else (0,0,0)
                    s=h[j0]+h[j0+1]*max(abs(L),abs(U))
                    for m in (0,1):
                        g=a*gr[m]+b*gr[m+1]
                        deriv[k][j0+m]+=sign*(1-alpha)*g
                        rho=h[j0+m]
                        df=M[5,node]
                        gamma=a*df[m]+b*df[m+1]
                        absdf=extra*(abs(gamma)+er)
                        if edge<5:
                            absdf+=angular(g,gamma,er,delta)
                        dev[k][j0+m]+=absdf*(1+s/(1-s/2))+(1-alpha)*er+(alpha+s/(1-s/2))*(abs(g)+er)
                        lip[k]+=rho*absdf*(1+s/(1-s/2))
                        path[k]+=rho*absdf*(1+s/2/(1-s/3))
                        lip[k]+=rho*((1-alpha)*er+(alpha+s/(1-s/2))*(abs(g)+er))
                        path[k]+=rho*((1-alpha)*er+(alpha+s/2/(1-s/3))*(abs(g)+er))
    assert counters[0]<10**5
    print("panels",counters[0])
    bounds=[]
    for k in range(6):
        nominal=sum(abs(a)*b for a,b in zip(deriv[k],h))
        span=err[k]+path[k]+nominal
        bounds.append((mid[k]-span,mid[k]+span))
        print(k,*(float(t) for t in [*bounds[-1],lip[k]+nominal]))
        if k<4:
            assert abs(mid[k])+span < F(".94")*h[k]
            assert lip[k]+nominal < F(".23")*h[k]
    stability(deriv[6:],dev[6:])
    P,Q=bounds[-2][0],bounds[-1][1]
    print('Minimum net',float(F(".999")*P-F(".0001")),
          'net gain',float((F(".999")*P-F(".0001"))/F(".31634672")-1),
          'maximum Q loaded',float(Q+F(".0004")))
    net=F(".999")*P-F(".0001")
    heat=Q+F(".0004")
    assert net>(1+row["gain"])*F(".31634672")
    assert 0<bounds[-1][0]<heat<F("1.52092505")
    assert net/heat>F(".23")
    return bounds


if __name__=='__main__':
    Pstar,Qstar=benchmark()
    assert Pstar.hi<F(".31634672") and Qstar.lo>F("1.52092505")
    for idx in map(int,sys.argv[1:] or [0,1,2]):
        row=load(idx)
        assert certify(row)>F([".08847",".01260",".00609"][idx])
        assert (len(row["s"][0]),len(row["w"][0]))==[(4,6),(7,10),(8,12)][idx]
        assert row["extra"]==F([1,1,3][idx],10**5)
        assert row["gain"]==F([11,12,12][idx],100)
        assert row["v"]==F([1524,1544,1546][idx],1000)
        assert min(row["radius"])>=F(".00168")
        print("Transmission attenuation")
        b=check(row)
        assert b[4][0]>F([35163,35482,35478][idx],100000)
        assert b[4][0]*F(".999")-F(".0001")>F([35118,35436,35433][idx],100000)
        assert b[5][1]+F(".0004")<F([152043,152012,152016][idx],100000)

        print("Pole and phase errors")
        delta=F([18,30,33][idx],10000)
        sigma=F([10,25,25][idx],10000)
        rho=F(".0001")
        assert 2*rho+3*[10,17,20][idx]*rho/(2*(1-rho))<delta
        b=check(row,delta,sigma)
        net=b[4][0]*F(".999")-F(".0001")
        assert net>F([35822,36127,36149][idx],100000)
        assert net>(1+F([13,14,14][idx],100))*F(".31634672")
        assert b[5][1]+F(".0004")<F([1520914,1520678,1520388][idx],1000000)
