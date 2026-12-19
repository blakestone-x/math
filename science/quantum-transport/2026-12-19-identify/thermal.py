from grid import *
from leb import bounds,certify_leb
sys.path.insert(0,str(base.resolve()))
from verify import load,quad,coeff,zeros,tail,upper,TOL,ALL,benchmark
from heat_intervals import positive
if not __debug__:raise RuntimeError("Assertions required")

def test(idx,e,spread,h):
    row=load(idx)
    y=row['center']
    row['radius']=h
    v=row['v']
    for i in (0,2):
        assert abs(y[i])+h[i]<2 and F(".5")<-y[i+1]-h[i+1]<-y[i+1]+h[i+1]<1
        assert 0<h[i] and h[i]+64*h[i+1]<1
    C=coeff(row)[:6]
    states=row['states']
    K=row["K"]
    assert row["Kr"]==0 and row["survival"]==F(".995")
    mid=[F(0)]*6
    err=[F(0)]*6
    pos=[F(0)]*6
    neg=[F(0)]*6
    deriv=[[F(-int(j==k)) for j in range(4)] for k in range(6)]
    dev=[[F(0)]*4 for k in range(6)]
    for k,Y in enumerate(C):
        for edge,(i,j) in enumerate(ALL):
            a,b=Y[edge]
            w=K if edge in (0,2,3) else F(0)
            ti,tj=1/states[i][1],1/states[j][1]
            mid[k]+=w*b*(ti-tj)
            q=(abs(a)+abs(b))*tail
            err[k]+=q
            for node,sign in ((i,1),(j,-1)):
                if node not in (1,2):continue
                j0=2*node-2
                tt=1/states[node][1]
                tm=1/(states[node][1]-h[j0+1])
                deriv[k][j0+1]+=w*sign*b*tt*tt
                dev[k][j0]+=q
                full=abs(b)*(w*tm*tm-w*tt*tt)
                dev[k][j0+1]+=q+full
    gamma=F("1.84")
    one=(1+gamma)/2
    low=1-one*spread
    assert low>0
    factor=ceil(e/low)
    print("eps",float(e),"minimum q ratio",float(low))
    counters=[0]
    O=bounds(4)
    COLD=[1,3,4]
    nodes=sorted(set(zeros(row,C))|{c for x1,x2,z in O for c in (x1,x2) if -64<c<64})
    for L,U,M in quad(nodes,row,counters):
        E=(U-L)*TOL+F(1,10**21)
        leb=next(z for x1,x2,z in O if x1<=L<U<=x2)
        for k,Y in enumerate(C):
            for edge,(i,j) in enumerate(ALL):
                a,b=Y[edge]
                if (not a and not b) or edge==5:continue
                er=E*(abs(a)+abs(b))
                u,t=M[0,-1,edge]
                mid[k]+=a*u+b*t
                err[k]+=er
                for node,sign in ((i,1),(j,-1)):
                    if node not in (1,2):continue
                    j0=2*node-2
                    s=h[j0]+h[j0+1]*max(abs(L),abs(U))
                    for z in (0,1):
                        p,t=M[0,node,edge][z:z+2]
                        u=a*p+b*t
                        deriv[k][j0+z]+=sign*u
                        dev[k][j0+z]+=upper(er+s/(1-s/2)*(abs(u)+er))
            for i in range(3):
                a,b=Y[COLD[i]]
                if not a and not b:continue
                er=(abs(a)+abs(b))*E
                for j in range(3):
                    dark=(i==j and idx==2) or (i+j==1)
                    active=(i!=j and 2 in (i,j))
                    mag=ceil(factor*(leb if active else one if dark else gamma))
                    p,t=M[-1,-1,COLD[j]]
                    val=-a*p-b*t
                    pos[k]+=upper(mag*((max(val,0) if dark else abs(val))+er))
                    neg[k]+=upper(mag*((max(-val,0) if dark else abs(val))+er))
                    if j==0:continue
                    j0=2*j-2
                    s=h[j0]+h[j0+1]*max(abs(L),abs(U))
                    for z in (0,1):
                        p,t=M[-1,j,COLD[j]][z:z+2]
                        u=a*p+b*t
                        dev[k][j0+z]+=upper(mag*(abs(u)+er)*(1+s/(1-s/2)))
    assert counters[0]<10**5
    print("panels",counters[0])
    rad=[sum(u*(abs(a)+b) for u,a,b in zip(h,p,t)) for p,t in zip(deriv,dev)]
    out=[]
    for i in range(6):
        u=mid[i]+err[i]+pos[i]+rad[i]
        l=mid[i]-err[i]-neg[i]-rad[i]
        out.append((l,u))
        print(i,float(l),float(u),float(max(abs(l),abs(u))/h[i]) if i<4 else 0,float(rad[i]/h[i]) if i<4 else float(rad[i]))
        if i<4:
            assert max(abs(l),abs(u))<F(".75")*h[i]
            assert rad[i]<F(".051")*h[i]
    return out

if __name__=='__main__':
    from grid import certify
    certify()
    certify_leb()
    P,Q=benchmark()
    assert F(".31634670")<P.lo<P.hi<F(".31634672") and Q.lo>F("1.52092505")
    r=test(2,EPS[2],DIF[2],list(map(F,['.0007','.0005','.0006','.00013'])))
    assert F(".31416")<r[4][0]<r[4][1]<F(".31610")
    assert F("1.51566")<r[5][0]<r[5][1]<F("1.51892")
    a=F("1.152")
    _,L,D=positive(a)
    assert (a*L).lo>F(".31633") and (2*a*L+3*D).hi<r[5][0]
    r=test(3,EPS[3],DIF[3],list(map(F,['.005','.0035','.004','.001'])))
    assert F(".33041")<r[4][0]<r[4][1]<F(".34671")
    assert F("1.46802")<r[5][0]<r[5][1]<F("1.49511")
    assert F(".999")*r[4][0]-F(".0001")>F("1.043")*P.hi
    print("Both verdicts certified conditional on global_state.py.")
