"""Independent finite-L diagnostic. Read only gate inputs, not certificate code."""
from pathlib import Path
import json
import sys
import mpmath as m
from functools import lru_cache

if not __debug__:
    raise RuntimeError('Assertions required')

inside='--inside' in sys.argv[1:]
m.mp.dps=135
F=m.mpf
L=F('1e-32')
ETA=1-F('1e-12')
nodes,weights=m.gauss_quadrature(6,'legendre')
EX=m.exp
fermi=lambda x:1/(1+EX(x))
vp=m.findroot(lambda x:x*m.tanh(x/2)-3,F('3.24'))
gp=fermi(vp)*(1-fermi(vp))
mirror=[
 (1,'0.30582521','0.1','0.02914280','2.09025885'),
 (2,'0.20012296','0.22970516','0.03471358','2.11175353'),
 (5,'0.09156930','0.11821104','0.03757365','2.12596507'),
 (10,'0.04443971','0.06492213','0.03799396','2.12948519'),
 (32,'0.01228584','0.02157353','0.03805920','2.13082159')]
physical=['2.10054281','2.15050919','2.19571510','2.26934887','2.34963493',
          '2.39701985','2.19632462','2.43059064','2.44448907']


def evaluate(design,uniform,threshold):
    if uniform:
        M,first,other,rv,_=design
        f,h,r=map(F,[first,other,rv])
        v,chi=vp,F(2)
        hslot=cslot=(r,1-r)
    else:
        scale=F(design['scale'])
        xa,ya,xb,yb,sa,sb,ell=([F(x)/scale for x in design[k]]
            for k in ('xa','ya','xb','yb','sa','sb','ell'))
        M=len(ell)
        v,chi=design['v']/scale,F(design['ratio'])
        hslot=(xa[0],yb[0])
        cslot=(xb[0],ya[0])
    c=1-1/chi
    g=fermi(v)*(1-fermi(v))
    U=chi*v
    V=(chi-1)*v
    K=F(9)/8*(chi-1)*vp*c*(chi*vp)**2*gp
    H=(v,1/chi)
    C=(v,F(1))
    d=F(1) if uniform else min(F(1),min(ell)/(4*c))
    broad=(-2*d,-d) if inside else (F(1),F(3))
    zero=lambda:m.matrix([0,0])
    flows={'H':zero(),'C':zero()}
    stars={'H':H,'C':C}
    slots={'H':[],'C':[]}
    ts=[]

    def probe(k,state):
        stars[k]=state
        slots[k]=[]
        flows[k]=zero()

    @lru_cache(None)
    def primitive(state,band):
        a,b=state
        l,u=band
        if band==broad:
            def R(x):
                y=EX(-a-b*x)
                w=m.log1p(y)
                return m.matrix([-w/b,-x*w/b+m.polylog(2,-y)/(b*b)])
            return R(u)-R(l)
        # Direct integration on the narrow bands in e=E-U.
        out=zero()
        width=(u-l)/2
        for n,w in zip(nodes,weights):
            e=l+width*(1+n)
            out+=width*w*fermi(a+b*e)*m.matrix([1,e])
        return out

    def local(slot):
        return (L*slot[0],L*slot[1])

    def add(band,cycle,trans=1):
        assert len(cycle)==len(set(cycle))
        assert band[0]<band[1]
        assert 0<trans<=1
        for k,name in enumerate(cycle):
            source=cycle[k-1]
            assert name in ('H','C') or source in ('H','C')
            slots[name].append(band)
            flows[name]+=trans*(primitive(stars[name],band)-primitive(stars[source],band))

    for name,lead,ref,slot in [('P','H','C',hslot),('R','C','H',cslot)]:
        small=local(slot)
        def central(a,b):
            return primitive((a,b),small)-primitive(stars[lead],small)+primitive((a,b),broad)-primitive(stars[ref],broad)
        coord=tuple(m.findroot(central,stars[ref],tol=F('1e-120')))
        assert coord[1]>0
        if inside:
            assert 1/chi<coord[1]<1
        else:
            assert (coord[1]>1 if ref=='C' else coord[1]<1/chi)
        probe(name,coord)
        add(small,(lead,name))
        add(broad,(ref,name))

    offset={}
    for i in range(M):
        A,B=f'A{i}',f'B{i}'
        if uniform:
            w=f if i==0 else h
            rj=r if i==0 else F(0)
            x0=0 if i==0 else f+(i-1)*h
            x1=f+i*h
            center=x0+w/2
            s=m.sqrt(F('.5'))
            a=(1-s)/2+ETA*w*center/(2*(ETA*w+rj))
            probe(A,(v+c*L*a,H[1]+c*s))
            probe(B,(v-c*L*a,H[1]+c*(1-s)))
            X=(-x1,-x0)
            Y=(1+x0,1+x1)
            contacts=[(A,'H','C',X,Y),(B,'C','H',X,Y)]
            # Recover W by integrating leading currents at the probe directly.
            u=lambda t:s*t+a
            d=lambda t:t-u(t)
            def energy(slot,g):
                l,h=slot
                return (h-l)/2*sum(q*(l+(h-l)*(1+n)/2)*g(l+(h-l)*(1+n)/2) for n,q in zip(nodes,weights))
            W=ETA*(energy(Y,d)-energy(X,u))
            if i==0:
                for slot in ((0,r),(1-r,1)):
                    add(local(slot),('H',B,'C',A))
                    W+=energy(slot,d)
            width=L**2*W/s
            pos=-m.sqrt(L)
        else:
            Wa=[]
            contacts=[]
            for name,lead,ref,xx,yy,s,sign in [(A,'H','C',xa,ya,sa[i],1),(B,'C','H',xb,yb,sb[i],-1)]:
                X=(xx[i+1],xx[i])
                Y=(yy[i],yy[i+1])
                l,h=X[1]-X[0],Y[1]-Y[0]
                x,y=sum(X)/2,sum(Y)/2
                a=((1-s)*h*y-s*l*x)/(h+l)
                probe(name,(v+c*L*sign*a,H[1]+c*(s if sign>0 else 1-s)))
                j=l*(a+s*x)
                Wa.append((y-x)*j+((1-s)*h**3-s*l**3)/12)
                contacts.append((name,lead,ref,X,Y))
            pos=-ell[i]/c
            raw=[]
            for name,ref in [(A,'H'),(B,'C')]:
                delta=fermi(v+stars[name][1]*pos)-fermi(v+stars[ref][1]*pos)
                raw.append(abs(delta*pos))
            width=ETA*c*g*L**3*min(w/t for w,t in zip(Wa,raw))
        left=offset.get(pos,pos)
        offset[pos]=left+width
        add((left,left+width),('H',A,'C',B))
        for name,lead,ref,X,Y in contacts:
            mx=primitive(stars[name],local(X))-primitive(stars[lead],local(X))
            my=primitive(stars[name],local(Y))-primitive(stars[ref],local(Y))
            tx,ty=m.lu_solve(m.matrix([[mx[0],my[0]],[mx[1],my[1]]]),-flows[name])
            ts.extend((tx,ty))
            add(local(X),(lead,name),tx)
            add(local(Y),(ref,name),ty)

    for assigned in slots.values():
        ordered=sorted(assigned)
        assert all(a[1]<=b[0] for a,b in zip(ordered,ordered[1:]))
    assert all(t[1]>0 for t in stars.values())
    residual=max(max(abs(J[0])/L**2,abs(J[1])/L**3) for j,J in flows.items() if j not in ('H','C'))
    assert residual<F('1e-29')
    I,D=flows['H']
    Q=U*I+D
    delta=D/Q
    P=V*I
    Z=P/(K*delta**2)
    assert P>0 and Q>0 and delta>0 and Z>F(threshold)
    print('mirror' if uniform else 'physical',int(chi),2+2*M,
        'coefficient',m.nstr(Z,16),'excess',m.nstr(Z-F(threshold),4),'residual',m.nstr(residual,4),
        'min tau',m.nstr(min(ts),17),'slack',m.nstr(1-max(ts),6),'P',m.nstr(P,7),'Q',m.nstr(Q,7),
        'gap',m.nstr(delta,7),flush=True)


if __name__=='__main__':
    for case in mirror:
        evaluate(case,True,case[-1])
    for row,target in zip(json.loads(Path(__file__).with_name('gates.json').read_text()),physical,strict=True):
        evaluate(row,False,target)
