import mpmath as m
m.mp.dps=60
root=m.findroot(lambda x:m.log(1+m.exp(-x))-x/(1+m.exp(x)),1)
P0=root*m.log(1+m.exp(-root))
Q0=2*P0-3*m.polylog(2,-m.exp(-root))
print(P0,Q0)

def at(s,b,x):
    if x=='+':
        return m.matrix(5,1)
    if x=='-':
        return m.matrix([s/b,(-s*s/2-m.pi**2/6)/b**2,-1/b,s/b**2,-(s*s+m.pi**2/3)/b**3])
    F=1/(1+m.exp(s+b*x))
    I=-m.log(1+m.exp(-s-b*x))/b
    J=x*I+m.polylog(2,-m.exp(-s-b*x))/b**2
    return m.matrix([I-min(0,x),J-min(0,x)**2/2,-F/b,(I-x*F)/b,(2*J-x*x*F)/b])

def F(v,a,b,d,e,A,B,C,D,L,z,t,report=False):
    s=[v,a,d,v];u=[m.mpf('.5'),b,e,1];p=[v*(1-2*L),A,C,0];q=[-L,B,D,0]
    j=m.matrix(4,2);h=m.matrix(4,2)
    pairs=[(0,2),(1,3),(0,3),(2,1)]
    cuts=[]
    for k,(i,l) in enumerate(pairs):
        if k==2:ranges=[(z,t)]
        else:
            lo,hi=sorted([-(s[i]-s[l])/(u[i]-u[l]),-(p[i]-p[l])/(q[i]-q[l])]);cuts+=[lo,hi]
            if k==3:ranges=[(lo,hi)]
            else:ranges=[('-',lo),(hi,z),(t,'+')]
        for x,y in ranges:
            for n,mult in [(i,1),(l,-1)]:
                g=at(s[n],u[n],y)-at(s[n],u[n],x)
                for c in range(2):
                    j[i,c]+=mult*g[c];j[l,c]-=mult*g[c]
                    h[n,c]-=mult*((p[i]-p[l])*g[c+2]+(q[i]-q[l])*g[c+3])
    def score(x):
        f=[1/(1+m.exp(s[i]+u[i]*x)) for i in range(4)]
        return [(f[i]-f[l])*(p[i]-p[l]+(q[i]-q[l])*x) for i,l in pairs]
    def gap(x):
        g=score(x)
        return g[0]+g[1]-g[2]
    if report:
        print('Power,Gain',v*j[0,0],100*(v*j[0,0]/P0-1))
        for c in cuts: print(c)
    return (h[0,0]+h[3,0]+j[0,0]*(1-2*L),h[1,0],h[1,1],h[2,0],h[2,1],
        j[1,0],j[1,1],j[2,0],j[2,1],Q0-2*v*j[0,0]-j[0,1],gap(z),-gap(t))

y=tuple(m.mpf(t) for t in open('stationary.txt'))
q=m.findroot(F,y)
F(*q,report=True)
for x in q:print(m.nstr(x,35))
with open('root.generated.txt','w') as out:
    for x in q: print(m.nstr(x,35),file=out)
