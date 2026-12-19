"""Exact example showing how residual transmission added after attenuation can defeat the gain."""
from loss_check import (load, F, Path, json, coeff, zeros, TOL, tail, ALL, certify, quad,
                        benchmark, upper)
from copy import deepcopy


def witness(nominal):
    r=json.loads(Path(__file__).with_name('adverse.json').read_text(),parse_float=F,parse_int=F)
    assert r['w']==nominal['w']==[[],[],0]
    assert r['v']==nominal['v']==F('1.538') and r['Y']==nominal['Y']
    assert nominal['rho']==nominal['sigma']==nominal['phase']==F('.01')
    assert nominal['mix']==F('.005') and nominal['extra']==F('.001')
    assert nominal['norm']==F('.99')
    for q in (nominal,r):
        assert len(q['s'][0])==3
        certify(q)
    # Compare the exact shift using disjoint disks and a tangent difference.
    a,b=nominal['s'][2],r['s'][2]
    assert abs(a-b)<F('.01')*(1+a*b)
    R=F(1,10**9)
    for (x,y),(u,v) in zip(nominal['root_centers'][0],r['root_centers'][0],strict=True):
        assert y*v>0
        assert max(abs(x-u),abs(y-v))+2*R < F('.01')*(abs(y)-R)
    for x,h,y,q in zip(r['center'],r['radius'],nominal['center'],nominal['radius'],strict=True):
        assert 0<h and abs(x-y)+h<q
    return r


def weights():
    # Exact sin^2(arctan(.01)) for the two-point centered half-phase noise.
    # Equal mixer offsets arctan(.005) multiply s by cos^2(2 arctan(.005)).
    z=F('.01')**2
    nu=z/(1+z)
    a=F('.005')**2
    C=((1-a)/(1+a))**2
    alpha=F('.98')*C*(1-2*nu)
    beta=F('.98')*C*nu
    # Actual probabilities are alpha * nominal gate probability + constant.
    # Add .001 each to HC, AB, BC, HA by a stationary mixture of two permutations.
    out=[]
    for e in range(6):
        if e in (0,3):
            out.append((alpha,beta))
        elif e in (1,2):
            out.append((alpha,F('.981')-alpha-beta))
        else:
            out.append((F(0),F('.001')))
    assert all(min(v)>=0 and sum(v)<=1 for v in out)
    return out


def enclose(row,small):
    r=deepcopy(row)
    y,h,v=r['center'],r['radius'],r['v']
    states=r['states']=[(v,F(1,2)),(-y[0],-y[1]),(-y[2],-y[3]),(v,F(1))]
    C=coeff(r)
    constants=weights()
    value=[F(0)]*6
    error=[F(0)]*6
    slope=[[F(-int(k==i)) for i in range(4)] for k in range(6)]
    deviation=[F(0)]*6
    for k in range(6):
        for e,(i,j) in enumerate(ALL):
            a,b=C[k][e]
            rem=(abs(a)+abs(b))*tail
            error[k]+=rem
            K=F('.05') if e==2 else F(0)
            value[k]+=b*K*(1/states[i][1]-1/states[j][1])
            for p,sgn in ((i,1),(j,-1)):
                if p not in (1,2):
                    continue
                r0=2*p-2
                t=1/states[p][1]; tmax=1/(states[p][1]-h[r0+1])
                slope[k][r0+1]+=sgn*b*K*t*t
                deviation[k]+=rem*(h[r0]+h[r0+1])+abs(b)*K*(tmax*tmax-t*t)*h[r0+1]
    counters=[0]
    for L,U,M in quad(zeros(r,C),r,counters):
        E=(U-L)*TOL+F(1,10**21)
        for k in range(6):
            for e,(i,j) in enumerate(ALL):
                a,b=C[k][e]
                if a==b==0:
                    continue
                alpha,beta=constants[e]
                def moment(p,m):
                    def linear(name):
                        F0=M[name,p,e]
                        return a*F0[m]+b*F0[m+1]
                    return beta*linear('one')+(alpha*linear('t') if alpha else 0)
                er=(abs(a)+abs(b))*E
                value[k]+=moment(-1,0)
                error[k]+=er
                for p,sgn in ((i,1),(j,-1)):
                    if p not in (1,2):
                        continue
                    r0=2*p-2
                    delta=h[r0]+max(abs(L),abs(U))*h[r0+1]
                    assert delta<1
                    for m in (0,1):
                        center=moment(p,m)
                        slope[k][r0+m]+=sgn*center
                        deviation[k]+=h[r0+m]*upper(er+delta/(1-delta/2)*(abs(center)+er))
    assert counters[0]<10**5
    bounds=[]
    for k in range(6):
        dev=deviation[k]+sum(abs(t)*b for t,b in zip(slope[k],h))
        if k<4:
            assert dev < F('.9')*h[k]
            if small:
                assert abs(value[k])+error[k]+dev < h[k]
        bounds.append((value[k]-error[k]-dev,value[k]+error[k]+dev))
    print('small' if small else 'large','box, panels',counters[0], 'power and heat',
          *[(float(a),float(b)) for a,b in bounds[4:]])
    return bounds


if __name__=='__main__':
    nominal=load(0)
    bad=witness(nominal)
    P,Q=benchmark()
    B=enclose(bad,True)
    assert F('.3161')<B[4][0]<=B[4][1]<F('.3163')<P.lo
    assert F('1.473')<B[5][0]<=B[5][1]<F('1.474')<Q.lo
    bad['center']=nominal['center']
    bad['radius']=nominal['radius']
    enclose(bad,False)
