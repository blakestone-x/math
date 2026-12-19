"""Rigorous rational polynomial quadrature for a five-terminal network."""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import sys

if not __debug__:
    raise RuntimeError('Enable assertions')
networks=Path(sys.argv[1]) if len(sys.argv)>1 else Path(__file__).resolve().parent.parent/'2026-12-19-networks'
sys.path.insert(0,str(networks.resolve()))
from banks import S,S2,fermi,scaled,mag,box,Box,preconditioner,benchmark
S3=S*S2
Z=10**15
XZ=10**6
NODES=(-999094, -995231, -988294, -978302, -965286, -949286, -930353, -908544, -883926, -856576, -826579, -794027, -759020, -721668, -682085, -640393, -596722, -551207, -503988, -455211, -405027, -353591, -301062, -247603, -193378, -138556, -83305, -27797, 27797, 83305, 138556, 193378, 247603, 301062, 353591, 405027, 455211, 503988, 551207, 596722, 640393, 682085, 721668, 759020, 794027, 826579, 856576, 883926, 908544, 930353, 949286, 965286, 978302, 988294, 995231, 999094)
pairs=list(combinations(range(5),2))
cuts=(-3000,-580,-47,19,104,268,611,2100)
edges=(((0,3),(2,4)),((0,3),(1,4)),((0,3),(2,4)),((0,4),),((0,4),(1,3)),((0,4),(2,3)),((0,4),))

def rule():
    ans=[]
    for i in NODES:
        p=[1]
        d=1
        for j in NODES:
            if i==j:continue
            d*=i-j
            p=[a*XZ-b*j for a,b in zip([0]+p,p+[0])]
        ans.append(sum(F(2*x,(k+1)*d) for k,x in enumerate(p) if k%2==0))
    assert len(ans)==56 and min(ans)>0 and all(abs(t)<=XZ for t in NODES)
    for k in range(len(ans)):
        assert sum(q*u**k for q,u in zip(ans,NODES))==(F(2*XZ**k,k+1) if k%2==0 else 0)
    return [(q*S).__floor__() for q in ans]

def setup(settings):
    assert len(settings)==len(edges)==7
    for band in edges:
        labels=[i for pair in band for i in pair]
        assert all(0<=i<5 for i in labels) and len(labels)==len(set(labels))
    out=[]
    for L,R,band,(m,q,c,k) in zip(cuts,cuts[1:],edges,settings):
        q,c,k=map(F,(q,c,k))
        assert q>1 and m>=1 and c>0 and k>0
        coeff=[]
        for j in range(-m,m+1):
            ratio=q**j/k
            p,d=ratio.numerator,ratio.denominator
            coeff.append((100*(d+p),-d*L-p*R,100*(d-p),-d*L+p*R))
        out.append((L,R,coeff,band,c.numerator,c.denominator))
    assert len(out)==7
    return out

def panels(rows):
    # On radius 4h the imaginary part of the normalized ratio or its
    # reciprocal must be at most min(1/(2c), c/4).
    U=10**12
    def safe(x,h,q):
        t=4*h
        if t>q:return False
        for L,R,coeff,band,p,d in rows:
            flip=not (L*q<=100*x<=R*q)
            low=high=U
            for u,v,g,f in coeff:
                a=u*x+v*q
                b=g*x+f*q
                if flip:a,b,u,g=b,a,g,u
                if abs(b)<=t*abs(g):return False
                # |A/B - a/b| <= t |u*b-g*a| / (|b| (|b|-t|g|))
                m=abs(b)-t*abs(g)
                high=-((-high*(abs(a)*m+t*abs(u*b-g*a)))//(abs(b)*m))
                low=low*abs(a)//abs(b)
            if (high-low)*2*p>U*d or (high-low)*4*d>U*p:return False
        return True
    def split(x,h,q):
        if safe(x,h,q):yield x,h,q
        else:
            assert q<2**60
            yield from split(2*x-h,h,q*2)
            yield from split(2*x+h,h,q*2)
    return list(split(0,112,1))

def probabilities(rows,x,q):
    V=[[S*int(i==j) for j in range(5)] for i in range(5)]
    W=[[0]*5 for _ in range(5)]
    for _,_,coeff,band,p,d in rows:
        n=b=1
        for u,v,g,f in coeff:
            n*=u*x+v*q
            b*=g*x+f*q
        # alpha=(h-1)/2=-i D/(B+i D), with B=D+cN.
        a=d*b+p*n
        b*=d
        den=a*a+b*b
        ar=(-S*b*b)//den
        ai=(-S*a*b)//den
        for i,j in band:
            for re,im in zip(V,W):
                z=re[i]-re[j]
                y=im[i]-im[j]
                r=(ar*z-ai*y)//S
                l=(ai*z+ar*y)//S
                re[i]+=r;re[j]-=r
                im[i]+=l;im[j]-=l
    out=[]
    for i,j in pairs:
        val=imag=0
        for a,b,c,d in zip(V[i],W[i],V[j],W[j]):
            val+=a*c-b*d
            imag+=a*d+b*c
        out.append((val**2+imag**2)//S3)
    return out

def integral(rows,states):
    plan=panels(rows)
    assert len(plan)<100000
    print('Panels',len(plan),flush=True)
    total=[[0]*8 for _ in pairs]
    weights=rule()
    for c,h,q in plan:
        m=q*XZ
        sums=[[0]*8 for _ in pairs]
        for u,w in zip(NODES,weights):
            x=XZ*c+h*u
            vals=probabilities(rows,x,m)
            y=[fermi(m*a+x*b,m*Z) for a,b in states]
            v=[a*(S-a)//S for a in y]
            for p,(i,j),b in zip(vals,pairs,sums):
                a=p*w
                l=a*(y[i]-y[j])
                b[0]+=l
                b[1]+=l*x
                for t,k in ((2,i),(5,j)):
                    g=a*v[k]
                    b[t]+=g
                    b[t+1]+=g*x
                    b[t+2]+=g*x*x
        for b,t in zip(total,sums):
            for j,e in enumerate((0,1,0,1,2,0,1,2)):
                b[j]+=h*t[j]//(q*S2*m**e)
    e=F(1,10**12)
    return [[Box(F(z,S)-e,F(z,S)+e) for z in b] for b in total]

PARAMS=[(8,'1.85','0.5','0.03125'),(13,'2','1.25','0.5'),(11,'2.1','2',1),
        (13,'2','2','0.75'),(14,'2','3','1.25'),(14,'2','2.5','3'),(9,'1.85','1.5','128')]
STATE=('1.549967071181304','1.311698888156818','0.907401966942994',
       '1.132691068285058','0.822879415294985','1.703900031579190','0.529775612550327')

def count_poles(rows,prime=1000003):
    # Check squarefreeness of the product after reduction at a good prime.
    assert all(prime%j for j in range(2,1001)) and prime<1001**2
    def mul(a,b):
        u=[0]*(len(a)+len(b)-1)
        for i,k in enumerate(a):
            for j,h in enumerate(b):
                u[i+j]=(u[i+j]+k*h)%prime
        return u
    D=[1]
    degree=det=0
    for _,_,terms,band,p,d in rows:
        a=b=[1]
        for u,v,g,f in terms:
            a=mul(a,[v,u])
            b=mul(b,[f,g])
        P=[(p*i+d*j)%prime for i,j in zip(a,b)]
        Q=[(d*j)%prime for j in b]
        D=mul(D,[(i+j)%prime for i,j in zip(mul(P,P),mul(Q,Q))])
        degree+=len(terms)
        det+=5*len(terms)+2*len(band)-5
    assert D[-1] and len(D)==2*degree+1
    E=[(i*D[i])%prime for i in range(1,len(D))]
    while E:
        inv=pow(E[-1],-1,prime)
        while len(D)>=len(E):
            r=D[-1]*inv%prime
            for j in range(1,len(E)+1):D[-j]=(D[-j]-r*E[-j])%prime
            while D and D[-1]==0:D.pop()
        D,E=E,D
    assert len(D)==1 and degree==171 and det==844
    print('Distinct poles',degree,'determinant degree',det,flush=True)

def main():
    rows=setup(PARAMS)
    count_poles(rows)
    y=list(map(F,STATE))
    r=F(2,10**9)
    v=y[0]
    states=[(v,F(1,2)),*zip(y[1::2],y[2::2]),(v,F(1))]
    assert all(abs(a)+r<2 for a,_ in states) and 1<v-r
    slopes=y[2::2]
    assert all(F(1,2)<b-r<b+r<1 for b in slopes)
    assert all(abs(b-c)>2*r for b,c in combinations(slopes,2))
    assert F(224*8*2*113**2*3**28,3*4**56)<F(1,10**13)
    values=integral(rows,[(scaled(a,Z),scaled(b,Z)) for a,b in states])
    N=[[box(0),box(0)] for _ in states]
    D=[[[box(0)]*7 for _ in range(2)] for _ in states]
    for (i,j),q in zip(pairs,values):
        for l in (0,1):
            N[i][l]+=q[l]
            N[j][l]-=q[l]
            for k,t,sgn in ((i,2,-1),(j,5,1)):
                col=0 if k in (0,4) else 2*k-1
                for u in range(2 if col else 1):
                    z=q[t+l+u]*sgn
                    D[i][l][col+u]+=z
                    D[j][l][col+u]-=z
    P,Q=benchmark()
    a,b=N[0]
    G=[2*v*a+b-Q]+N[1]+N[2]+N[3]
    J=[[2*v*z+w for z,w in zip(*D[0])]]+D[1]+D[2]+D[3]
    J[0][0]+=2*a
    A=preconditioner(J)
    norm=max(sum(map(abs,row)) for row in A)
    contraction=max(sum(mag(box(int(i==j))-sum(t*z for t,z in zip(u,col)))
                        for j,col in enumerate(zip(*J))) for i,u in enumerate(A))
    assert norm<18 and contraction+norm*11000*r<F(1,10)
    correction=norm*max(map(mag,G))
    print('Inverse bound',float(norm),'correction upper',float(correction))
    assert correction<r/2
    power=v*a+Box(-200*r,200*r)
    gain=100*(power/P-1)
    print('Power lower',float(power.lo),'gain percent lower',float(gain.lo))
    assert power.lo>F('0.3753016') and gain.lo>F('18.63618')

if __name__=='__main__':
    main()
