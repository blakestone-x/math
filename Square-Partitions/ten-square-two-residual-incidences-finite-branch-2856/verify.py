import math
from collections import Counter
from itertools import combinations
if not __debug__:
    raise RuntimeError('run with assertions enabled')
pi=math.pi
S=lambda t:math.sin(t)/t if abs(t)>1e-8 else 1-t*t/6
K=lambda t:(1-math.cos(t))/t if abs(t)>1e-7 else t/2
B=lambda t:(t-math.sin(t)*math.cos(t))/t**2 if abs(t)>1e-6 else 2*t/3
F=lambda t:(t-math.sin(t))/t**2 if abs(t)>1e-6 else t/6
v=lambda a:complex(math.cos(a),math.sin(a))
C=lambda a,t:S(t/2)*v(a+t/2)
det=lambda z,w:(z.conjugate()*w).imag
principal=lambda a:(a+pi)%(2*pi)-pi
raw=[[14427,[[0,1],[0,2],[0,6],[0,7],[0,8],[0,9],[1,2],[2,3],[2,9],[3,4],[3,9],[4,5],[4,8],[4,9],[5,6],[5,8],[6,7],[6,8],[8,9]],[[0,1,2],[0,2,9],[0,6,7],[0,8,6],[0,9,8],[2,3,9],[3,4,9],[4,5,8],[4,8,9],[5,6,8]],[0.005506851086580659,0.5283333685279221,0.518091924511717,0.4716666314720768,0.07501901894098015,0.07501901894098167,-0.39372331273652483,0.3478877178784071,0.34788771787840744,0.3037048440005262]],[14428,[[0,1],[0,6],[0,7],[0,8],[0,9],[1,2],[1,9],[2,3],[2,9],[3,4],[3,9],[4,5],[4,8],[4,9],[5,6],[5,8],[6,7],[6,8],[8,9]],[[0,1,9],[0,6,7],[0,8,6],[0,9,8],[1,2,9],[2,3,9],[3,4,9],[4,5,8],[4,8,9],[5,6,8]],[0.4392264898625434,0.49846058863422527,0.6357194647314865,0.24615970223555037,-0.04094299937221397,0.07903761011262875,-0.22384682827593022,0.12937233115386534,0.3367244698630751,0.3038051376106525,0.34479356482496076]]]
def get(ID):
  itm=next(z for z in raw if z[0]==ID)
  _,E,TT,U=itm
  WW=[0,1,1,1+1j,1j,1j,0,0]
  corner={1:1,3:1+1j,5:1j,7:0}
  N=[-1j,1,1,1j,1j,-1,-1,-1j]
  vv=lambda a,b,c: next(k for k,t in enumerate(TT) if set(t)=={a,b,c})
  warm=U
  rj=2 if ID==14427 else 1
  def deq(Z,extra=False):
   V={}
   Ang={}
   A0={}
   ED={}
   area=[0.0]*10
   emax=0.;minL=9.
   p={}
   def av(v0,ln):
     if (v0,ln) in Ang:return Ang[v0,ln]
     raise ValueError((v0,ln,Ang))
   def setv(v0,x,a,L):
     if v0<10:
        L0=TT[v0]
        k=L0.index(L)
        for j in range(3):
           t=a+2*pi/3*(j-k)
           if (v0,L0[j]) in Ang:
              nonlocal emax
              emax=max(emax,abs(principal(t-Ang[v0,L0[j]])))
           else:Ang[v0,L0[j]]=t
     if v0 in V:emax=max(emax,abs(V[v0]-x))
     else:V[v0]=x
   def arc(f,g,i,j,l,a,t,forced=None):
     nonlocal minL
     x=V[f]
     y=x+l*C(a,t)
     if forced is not None:
       nonlocal emax
       emax=max(emax,abs(y-forced))
       y=forced
     setv(f,x,a,i);setv(g,y,a+t+pi,j)
     ED[tuple(sorted([i,j]))]=(f,g,i,j,x,y,l,a,t)
     A=det(x,y)/2+l*l*F(t)/2
     area[i]+=A;area[j]-=A
     minL=min(minL,l)
     return y
   def cp(a,r,c):
     b=a-pi/6
     Q=r*(1-r)*S(a)*S(b)+(r*r*B(a)-(1-r)**2*B(b))/2
     l=math.sqrt(.1/max(1e-12,Q));u,v0=l*r,l*(1-r)
     x=v0*S(b);y=u*S(a);w1=x+u*K(a);w2=y-v0*K(b)
     if c==1:
        V[11]=complex(1,w1);V[10]=1-w2
        p[1]=-b/v0;p[2]=p[1]-a/u
        C1=vv(0,1,2)
        arc(11,C1,1,2,u,pi,a)
        arc(10,C1,0,1,v0,pi/2,b)
     else:
        V[17]=w1;V[16]=1j*w2
        p[7]=a/u;p[6]=p[7]+b/v0
        C7=vv(0,6,7)
        arc(17,C7,7,0,u,pi/2,a)
        arc(16,C7,6,7,v0,0,b)
   def wall(fromV,w,i,j):
      a=av(fromV,i); n=N[w]
      d=principal(math.atan2(n.imag,n.real)-a)
      l=((WW[w]-V[fromV]).conjugate()*n).real/max(1e-12,S(d))
      aend=arc(fromV,10+w,i,j,l,a,d)
      if i in p:p[j]=p[i]-d/l
      else:p[i]=p[j]+d/l
      return d,l
   def elbow(startV,midV,endV,i,j,m,n):
      # first i left,j right; final m left,n right.
      x=V[startV];z=V[endV]
      a=av(startV,i)
      c=principal(pi+2*pi/3*(TT[midV].index(m)-TT[midV].index(j)))
      beta=av(endV,n)+pi
      al=(a+c+beta)/2
      b=(z-x)/v(al)
      k=p[i]-p[j]
      den=k*b.real+2*math.sin(a-al)
      if abs(den)<1e-12:raise ValueError('ordinary regression elbow determinant')
      H=k*b.imag/den
      r=2*b.imag/den*(math.atan(H)/H if H else 1)
      Y=arc(startV,midV,i,j,r,a,k*r)
      th0=principal(beta-av(midV,m))
      d0=((z-Y)/v(av(midV,m)+th0/2)).real
      l=d0/max(1e-12,S(th0/2))
      arc(midV,endV,m,n,l,av(midV,m),th0,forced=z)
      return th0,l,r,den
   try:
    L=list(map(float,Z));p[0]=0
    a,r=L[:2];L=L[2:]
    if ID==14427:
       cp(a,r,1);a,r=L[:2];L=L[2:]
    cp(a,r,7)
    if ID==14427:
       s,t,SR=L[:3];L=L[3:];R0=vv(0,1,2)
       PR=vv(0,2,9);arc(R0,PR,0,2,s,av(R0,0),-p[2]*s)
    else:
       xi,w,et,t,SR=L[:5];L=L[5:];V[10]=xi;p[1]=-et/w
       PR=vv(0,1,9);arc(10,PR,0,1,w,pi/2,et)
    PL=vv(0,6,8);L0=vv(0,6,7);arc(L0,PL,6,0,t,av(L0,6),p[6]*t)
    Q=vv(0,8,9);BR=av(PR,0);BL=av(PL,8)
    SUM=principal(BL-BR+2*pi/3)
    # Actual SUM follows from explicit raw Gauss–Bonnet, not the principal range.
    if ID==14427:
       SUM=-2*pi/3-th_cap(ED,0,1)+th_cap(ED,7,0)+p[2]*s+p[6]*t
    else:SUM=-pi/3-et+th_cap(ED,7,0)+p[6]*t
    SL=SUM-SR
    CR= C(BR,SR);CL=C(BL,-SL);delta=V[PL]-V[PR]
    de=det(CR,CL)
    if abs(de)<1e-12:raise ValueError('ordinary regression determinant')
    U,W=det(delta,CL)/de,det(delta,CR)/de
    p[9]=-SR/U;p[8]=-SL/W
    arc(PR,Q,0,9,U,BR,SR);arc(PL,Q,8,0,W,BL,-SL,forced=V[Q])
    tR,tL,t89=L[:3];L=L[3:]
    SR1=vv(rj,rj+1,9);SL1=vv(5,6,8);QU=vv(4,8,9)
    arc(PR,SR1,9,rj,tR,av(PR,9),(p[9]-p[rj])*tR)
    arc(PL,SL1,6,8,tL,av(PL,6),(p[6]-p[8])*tL)
    arc(Q,QU,8,9,t89,av(Q,8),(p[8]-p[9])*t89)
    wall(SR1,rj,rj+1,rj)
    wall(SL1,5,6,5)
    if ID==14428:
       l=L.pop();T0=vv(2,3,9)
       arc(SR1,T0,9,2,l,av(SR1,9),(p[9]-p[2])*l)
       SR1=T0;wall(SR1,2,3,2)
    TR=vv(3,4,9);TL=vv(4,5,8)
    t49,l49,x39,d39=elbow(SR1,TR,QU,9,3,9,4)
    t48,l48,x58,d58=elbow(SL1,TL,QU,5,8,4,8)
    wall(TR,3,4,3);p4r=p.pop(4)
    wall(TL,4,5,4);p4l=p[4]
    pressure=[p4r-p4l,(p[9]-p4r)*l49-t49,(p4l-p[8])*l48-t48]
    for i in range(8):
       Z1,Z2=V[10+(i-1)%8],V[10+i]
       area[i]+=((det(Z1,corner[i])+det(corner[i],Z2)) if i in corner else det(Z1,Z2))/2
    remove={1,7,9} if ID==14427 else {7,9}
    err=pressure+[(area[i]-.1)*10 for i in range(10) if i not in remove]
    if not extra:return err
    return dict(err=err,areas=area,L=sum(a[6] for a in ED.values()),emin=minL,emax=emax,p=p,angles=[t[8] for t in ED.values()],
           wall=[(V[10+i].real,V[10+i].imag) for i in range(8)],den=[d39,d58],el=[x39,x58],V={i:[w.real,w.imag] for i,w in V.items()})
   except (ValueError,ZeroDivisionError,OverflowError) as err:
    if extra: raise
    raise
  return warm,deq
def th_cap(E,a,b):
 e=E[tuple(sorted([a,b]))]
 return e[8] if e[2]==a else -e[8]

def top_check(ID,E,T):
    E=set(map(tuple,E))
    assert len(E)==19 and len(T)==10
    assert sorted(tuple(sorted(t)) for t in T)==[q for q in combinations(range(10),3) if all(e in E for e in combinations(q,2))]
    D=Counter((a,b) for t in T for a,b in zip(t,t[1:]+t[:1]))
    assert all(k==1 for k in D.values())
    assert set(tuple(sorted(e)) for e in D)==E
    rim={(j,(j+1)%8) for j in range(8)}
    assert {e for e in D if e[::-1] not in D}==rim
    days=Counter(z for e in E for z in e)
    b=[8-2*days[i] if i<8 and i%2==0 else 5-2*days[i] if i<8 else 12-2*days[i] for i in range(10)]
    wanted=([-4,1,0,-1,0,-1,0,1,2,2] if ID==14427 else [-2,-1,2,-1,0,-1,0,1,2,0])
    assert b==wanted and sum(b)==0
    for i in range(10):
      link=[tuple(x for x in t if x!=i) for t in T if i in t]
      deg=Counter(x for e in link for x in e)
      expected={((i-1)%8),((i+1)%8)} if i<8 else set()
      assert set(deg)=={x for e in E if i in e for x in e if x!=i}
      assert all(v0 in (1,2) for v0 in deg.values())
      assert {k for k,v0 in deg.items() if v0==1}==expected
      seen={next(iter(deg))}
      while True:
         more={x for e in link if seen&set(e) for x in e}
         if more<=seen:break
         seen|=more
      assert len(seen)==len(deg)
    print(ID, 'exact cyclic links, 19 edges and 10 turn defects')

def controls():
    # An analytic support-pair regression for the exceptional top-wall formula.
    n1,n2=1+0j,complex(.5,math.sqrt(3)/2)
    q=.5+.5j;pJ=0.;pI=6.
    nwall=n1-n2
    pK=pJ-nwall.imag/(1-q.imag)
    k1,k2=pI-pJ,pI-pK
    D=det(n1,n2)
    z0=complex((-k1/2*n2.imag+k2/2*n1.imag)/D,(-n1.real*k2/2+n2.real*k1/2)/D)
    z=z0/abs(z0)**2
    assert abs((n1.conjugate()*z).real+k1*abs(z)**2/2)<1e-13
    assert abs((n2.conjugate()*z).real+k2*abs(z)**2/2)<1e-13
    assert abs((q-nwall/(pK-pJ)).imag-1)<1e-13
    # A parallel central chord has two candidates for this signed area.
    H=lambda a:(a-math.sin(a)*math.cos(a))/math.sin(a)**2
    segment=lambda u: H(-pi/6)*(u*u+(.4-u)**2)/4
    assert abs(segment(.15)-segment(.25))<1e-15
    assert abs(segment(.2)-segment(.15))>1e-4
    # Closed-form wall-area derivative at a non-flat representative.
    alpha0=.9;k=.7;r=.21;x0=.57
    def fv(r):
      al=alpha0+k*r;gam=al-pi/3
      x=x0+(math.sin(al)-math.sin(alpha0))/k
      dd=1-x
      # Primitive for int[(1-x_0+sin(alpha_0)/k) sin(alpha)-sin^2(alpha)/k]dr.
      prim=(1-x0+math.sin(alpha0)/k)*(-math.cos(al))/k-(al/2-math.sin(2*al)/4)/k**2
      return prim+dd*dd*H(gam)/2
    al=alpha0+k*r;gam=al-pi/3
    dd=1-x0-(math.sin(al)-math.sin(alpha0))/k
    R=H(gam)*math.sin(gam)**2/(math.sin(gam)-gam*math.cos(gam))
    Hp=2*(1-gam/math.tan(gam))/math.sin(gam)**2
    val=dd*Hp*(k*(1-x0)+math.sin(alpha0)+math.sqrt(3)*R/2)/2
    assert abs(val-(fv(r+1e-5)-fv(r-1e-5))/2e-5)<1e-7
    print('Exceptional elbow, parallel area, and side area derivative regressions pass.')

for ID,E,T,_ in raw:
    top_check(ID,E,T)
    z,g=get(ID)
    actual=g(z,True)
    assert max(map(abs,actual['err']))<1e-10
    assert actual['emin']>.07 and actual['emax']<1e-10
    assert max(abs(t) for t in actual['angles'])<1
    P=actual['wall']
    assert P[7][0]<P[0][0] and P[1][1]<P[2][1] and P[3][0]>P[4][0] and P[5][1]>P[6][1]
    want=4.27243568322472 if ID==14427 else 4.247639379689085
    assert abs(actual['L']-want)<1e-10
    print(ID, f"19 arc warm geometry: L={actual['L']:.9f}; residual below 1e-10 (numerical only)")
controls()
