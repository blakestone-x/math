"""Equal absolute turns in each branch. Build a verified modular RF table."""
from pathlib import Path
import sys
from count import I,ival,exact,scale
if not __debug__:raise RuntimeError("Enable assertions")
nu=exact(1,250)
a,b,k=exact(8255901,10**10),exact(3079217,10**10),exact(19672633,10**8)
s5,s2=ival(5).root(),ival(2).root()
def inv(z):
    if z.h<0:return -(-z).inv()
    return z.inv()
def fmt(z):
    y=ival(z)
    u=scale//10**29
    n=(y.l+y.h+u)//(2*u)
    assert (n-1)*u<y.l<=y.h<(n+1)*u
    return ('-' if n<0 else '')+str(abs(n)//10**29)+'.'+str(abs(n)%10**29).zfill(29)

lines=['module,part,frequency_over_f0,absolute_turns,signs']
def row(module,part,signs,n,x=None):
    assert n.l*10**4>6*scale and n.h<550*scale
    f='' if x is None else fmt(x)
    lines.append(','.join([module,part,f,fmt(n),signs]))
def side(tag,index):
    y=(index//2)*nu
    c=y+(1+y*y).root()
    g=a*nu if index==0 else 2*b*nu*c*c*(1+c*c).inv()
    assert g.l*10**6>scale and g.h*10**6<4*scale
    assert 99*scale<100*c.l and 100*c.h<101*scale
    L=(2*s2*g).inv().root()
    H=g*L
    for signs in ['++++','+-+-']:
        row(tag,'C',signs,c*L)
        row(tag,'L',signs,L)
    for signs in ['+++-','+---']:
        row(tag,'LC',signs,H,c)

for tag,index in [('LA0',0),('RB0',0),('LA2',2),('RB2',-2)]:side(tag,index)
# Central pair. The two center-frequency LC rows span a repeated mode.
g=(1+s5)*k*nu
for signs in ['+0','0+']:
    for part in ['C','L']:row('AB',part,signs,(2*g.inv()).root())
for signs in ['++','+-']:
    row('AB','LC',signs,(100*nu*((1+s5)*k).inv()).root(),ival(1))
beta=((1+s5)*(3+s5).inv()).root()
freq=[ival(1)]
for u,parity in [(ival(0),1),(beta,-1),(-beta,-1)]:
    real=3*(3+s5)*u*u-(1+s5)
    imag=-4*(1+s5)*u*u*u+2*(3+s5)*u
    du=(imag*u*u*u*u*u-parity*real)*(1+u.sq().sq().sq()*u*u).inv()
    assert du.l>0
    for sign in [-1,1]:
        E=(k*u+sign*((k*u).sq()+400).root())*exact(1,2)
        y=nu*E*exact(1,2)
        x=y+(1+y*y).root()
        alpha=du*(1+100*(E*E).inv())*(1+(x*x).inv())*(nu*k).inv()
        row('AB','LC','++' if parity==1 else '+-',(2*alpha.inv()).root(),x)
        freq.append(x)
freq.sort(key=lambda y:y.l)
assert all((h.l-l.h)*5000>scale*3//4 for l,h in zip(freq,freq[1:]))
assert len(lines)==37
path=Path('modules.csv')
data='\n'.join(lines)+'\n'
if sys.argv[1:]==['--write']:
    with path.open('x',encoding='ascii',newline='\n') as out:out.write(data)
assert path.read_text()==data
print('Verified 36 branches, error below 1e-29 in normalized frequency and absolute turns')
print('Absolute nonzero turns in (0.0006,550), minimum distinct spacing inside AB above 750 kHz')
# Independent numerical assembly of (1) of the Foster proof.
from rf import mp,test,f0,hz,slope,a,b,k,F,xi
def circuit(tag,x):
    m=2 if tag=='AB' else 4
    s=mp.j*x
    Z=mp.zeros(m,m)
    for row in lines[1:]:
        block,part,w,n,sign=row.split(',')
        if tag!=block:continue
        n=mp.matrix([mp.mpf(n)*{'+':1,'-':-1,'0':0}[v] for v in sign])
        if part=='C':r=1/s
        elif part=='L':r=s
        else:r=s/(s*s+mp.mpf(w)**2)
        Z+=r*n*n.T
    return mp.eye(m)-2*(mp.eye(m)+Z)**-1
def expected(tag,x):
    if tag=='AB':
        E=(x-1/x)*f0/(2*F)
        P=E*E-100
        W=k*E
        return (mp.matrix([[P**5,mp.j*W**5],[mp.j*W**5,P**5]])/mp.fprod(P-z*W for z in xi)).conjugate()
    i=int(tag[2])*(1 if tag.startswith('L') else -1)
    m=2*slope(i)*(a if i==0 else b)/f0
    r=x*x-(hz(i)/f0)**2
    p,q=r*r,m*m*x*x
    d=p-q+mp.sqrt(2)*mp.j*m*x*r
    V=mp.matrix([[p,-q],[q,p]])/d
    S=mp.zeros(4)
    S[2:,0:2]=V
    return (S+S.T).conjugate()

cases=[1_000_000_000,4_800_000_000,5_200_000_000]
for u in test:cases.extend(u+h for h in (-25,0,25) if u+h!=f0)
for tag in ['LA0','RB0','LA2','RB2','AB']:
    for f in cases:
        x=mp.mpf(f)/f0
        err=mp.norm(circuit(tag,x)-expected(tag,x))
        assert err<mp.mpf('1e-21'),(tag,f,err)
print('Numerical matrix recovery below 1e-21 at',5*len(cases),'module/frequency pairs')
