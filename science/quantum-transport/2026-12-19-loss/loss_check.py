"""Interval certificate for three resonances, mixer imbalance and simultaneous attenuation."""
from pathlib import Path
from fractions import Fraction as F
import json
import sys

if not __debug__:
    raise RuntimeError("Assertions required")

sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"2026-12-19-three-poles"))
from check import (coeff, zeros, stability, angle, upper, sqrt_product,
                   TOL, tail, benchmark, certify, ALL, PAIRS, quad)
from integrate import fermi, S


def load(index):
    data=json.loads(Path(__file__).with_name("loss.json").read_text(),
                    parse_float=F,parse_int=F)
    row=data[index]
    v=row["v"]; c=row["center"]
    row["states"]=[(v,F(1,2)),(-c[0],-c[1]),(-c[2],-c[3]),(v,F(1))]
    assert 0<v<2 and len(row["Y"])==6 and len(c)==len(row["radius"])==4
    for i in (0,2):
        ra,rb=row["radius"][i:i+2]
        assert abs(c[i])+ra<2 and F(".5")<-c[i+1]-rb<-c[i+1]+rb<1
        assert 0<ra and ra+64*rb<1
    assert row["w"]==[[],[],0] and len(row["s"][0])==3
    return row


ROUND=F(1,10**30)
def endpoints(x,states):
    logits=[a+b*x for a,b in states]
    return [F(fermi(z.numerator,z.denominator),S) for z in logits]


def support(z,chi):
    # Order HB HC AB AC BC HA. Each of HC and AB conflicts with each of HA and BC.
    positive=[max(0,t) for t in z]
    return sum(abs(t) for t in z[:4])+positive[4]+positive[5]-(1-chi)*min(
            positive[1]+positive[2],positive[4]+positive[5])


def residual_independent(M,E,coeffs):
    # For chi=1 no pair conflict is imposed. Integrate using constant-sign cells.
    for c in coeffs[:6]:
        out=[F(0),F(0)]
        for edge,(a,b) in enumerate(c):
            x,y=M["one",-1,edge]
            val=a*x+b*y
            er=(abs(a)+abs(b))*E
            for d,sign in enumerate((-1,1)):
                out[d]+=er+(abs(val) if edge<4 else max(0,sign*val))
        yield out


def residual_rules(L,U,states,coeffs,chi):
    # Integrate the support function using endpoint chords and curvature.
    h=U-L
    assert 0<h<=F(1,2)
    left,right=endpoints(L,states),endpoints(U,states)
    G=[(f*(1-f)+ROUND)/(1-h) for f in left]
    for c in coeffs[:6]:
        M=F(0)
        values=[[],[]]
        for e,(i,j) in enumerate(ALL):
            a,b=c[e]
            p,q=a+b*L,a+b*U
            P=max(abs(p),abs(q))
            M+=(P+2*abs(b))*(G[i]+G[j])
            values[0].append(p*(left[i]-left[j]))
            values[1].append(q*(right[i]-right[j]))
        error=h**3*M/12+2*h*ROUND*sum(max(abs(a+b*L),abs(a+b*U)) for a,b in c)
        yield [upper(error+h/2*sum(support([sgn*t for t in z],chi) for z in values))
               for sgn in (-1,1)]


def spectral(M,edge,node,m,a,b,E,ang,row,ripple):
    # Center errors use the shared residual rule outside this function.
    # Derivative errors use independent absolute envelopes instead.
    def moment(label):
        values=M[label,node,edge]
        return a*values[m]+b*values[m+1]
    er=E*(abs(a)+abs(b))
    one=moment("one"); J=abs(one)+er
    residual=J*row["extra"]/row["norm"]
    rx=1 if node>=0 else 0
    if edge>=4:
        return F(0),upper(rx*residual),F(0),F(0),F(0)
    t=moment("t"); T=abs(t)+er
    slope=2*sqrt_product(T,abs(one-t)+2*er)
    A,da=ang
    nonlinear=(A*A+row["sigma"]**2)*J
    mixer=4*row["mix"]**2*J
    full=slope*A+nonlinear+mixer
    margin=er+ripple*(T+full)
    if node>=0:
        margin+=full+residual
    else:
        margin+=slope*da+nonlinear
    # Two signed integrated coefficients for the two mixing-angle directions.
    return t,upper(margin),(one if edge in (0,3) else 0)-t,(one if edge in (1,2) else 0)-t,2*er

def check(row):
    C=coeff(row)
    norm=row["norm"]
    ripple=(1-norm)/norm
    K=F(".025")/norm
    mx=[[F(0)]*3 for k in range(6)]
    support_cost=[[F(0)]*2 for k in range(6)]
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
            q0=q1=(aa+bb)*tail/norm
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
        ang=angle(L,U,groups[0],row["rho"],row["phase"])
        residual=(residual_independent(M,E,C) if row["chi"]==1
                  else residual_rules(L,U,states,C,row["chi"]))
        for k,cost in enumerate(residual):
            for b in range(2):
                support_cost[k][b]+=cost[b]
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
                    val,margin,r,s,e=spectral(M,edge,-1,0,a,b,E,ang,row,ripple)
                    mx[k][0]+=r; mx[k][1]+=s; mx[k][2]+=e
                    mid[k]+=val
                    err[k]+=margin
                for node,sign in ((i,1),(j,-1)):
                    if node not in (1,2):
                        continue
                    j0=2*node-2
                    s=h[j0]+h[j0+1]*max(abs(L),abs(U))
                    for m in (0,1):
                        val,margin,*_=spectral(M,edge,node,m,a,b,E,ang,row,ripple)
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
        err[k]+=upper(row["extra"]*max(support_cost[k])/norm)
        r,s,e=mx[k]
        err[k]+=4*row["mix"]**2*(max(abs(r),abs(s))+e)
    assert counters[0]<10**5
    print("panels",counters[0])
    bounds=[]
    for k in range(6):
        nominal=sum(abs(a)*b for a,b in zip(deriv[k],h))
        span=err[k]+path[k]+nominal
        bounds.append((mid[k]-span,mid[k]+span))
        print(k,*(float(t) for t in [*bounds[-1],lip[k]+nominal]))
        if k<4:
            assert abs(mid[k])+span<F(".95")*h[k]
            assert lip[k]+nominal<F(".24")*h[k]
            print("fractions",float((abs(mid[k])+span)/h[k]),float((lip[k]+nominal)/h[k]))
    stability(deriv[6:],dev[6:])
    P=bounds[4][0]*norm
    Q=bounds[5][1]*norm
    net=F(".999")*P-F(".0001")
    heat=Q+F(".0004")
    print('Minimum net',float(net),'net gain',float(net/F(".31634672")-1),
          'maximum Q loaded',float(heat))
    assert net>row["net"]>(1+row["gain"])*F(".31634672")
    assert 0<bounds[5][0] and heat<row["heat"]<F("1.52092505")
    return bounds


if __name__=="__main__":
    Pstar,Qstar=benchmark()
    assert Pstar.hi<F(".31634672") and Qstar.lo>F("1.52092505")
    for idx in map(int,sys.argv[1:] or range(9)):
        row=load(idx)
        print("design",idx)
        assert certify(row)>F(".36")
        assert row["v"]==F([1538,1546,1543,1531,1538,1539,1538,1536,1535][idx],1000)
        assert row["rho"]==row["phase"]==F([100,50,50,100,50,50,30,25,10][idx],10000)
        assert row["sigma"]==F([100,100,100,100,100,100,100,25,10][idx],10000)
        assert row["mix"]==F([50,50,100,50,50,50,50,25,10][idx],10000)
        assert row["norm"]==F([9900,9900,9900,9975,9950,10000,9950,9900,9900][idx],10000)
        assert row["extra"]==F(".001") and row["chi"]==(F(".05") if idx<3 else F(1))
        assert row["net"]==F([31715,32008,31821,31714,31804,32178,31873,31648,31695][idx],100000)
        assert row["heat"]==F([151902,151831,151834,151639,151607,151502,151567,152022,151974][idx],100000)
        assert row["gain"]==F([25,118,58,25,53,171,75,4,19][idx],10000)
        check(row)
