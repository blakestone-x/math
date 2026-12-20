"""Guaranteed small neighborhoods of attraction at bias 13."""
from folds import C,Q,S,pi,mat,mul,solve,b

def field(y):
    F,J,_,_=b.moments(y)
    G=b.inventory(y)
    v=solve(G,F)
    for i in (0,2):
        a,s=y[i:i+2]
        h=pi*pi/3
        j,k=v[i][0],v[i+1][0]
        J[i][i]+=k/(s*s)
        J[i+1][i]+=j/(s*s)-2*a*k/(s*s*s)
        J[i][i+1]+=j/(s*s)-2*a*k/(s*s*s)
        J[i+1][i+1]+=-2*a*j/(s*s*s)+3*(a*a+h)*k/(s*s*s*s)
    return v,solve(G,J)

def capture(seed,raw,radius,inner,decay):
    center=[C(Q(q,10**14)) for q in seed]
    V=mat(4,lambda i,j:Q(raw[i][j],10**9))
    W=solve(V,mat(4,lambda i,j:int(i==j)))
    assert max(sum(v.norm() for v in row) for row in W)*inner<radius
    Y=[x.pad(radius*sum(v.norm() for v in row),False) for x,row in zip(center,V)]
    value,_=field(center)
    _,J=field(Y)
    B=mul(W,mul(J,V))
    speed=max(x[0].norm() for x in mul(W,value))
    rate=-max(Q(row[i].h,S)+sum(x.norm() for j,x in enumerate(row) if j!=i) for i,row in enumerate(B))
    print('seed',seed)
    print('inner radius',inner,'outer transformed radius',radius,'decay >',rate*10**9//1,'e-9, center speed <',1+speed*10**17//1,'e-17')
    assert rate>decay and speed<rate*radius

if __name__=='__main__':
    capture([162378289859831,26382888293178,-142573356064541,30450905626363],
            [[-225569303,-964205902,383297305,425892730],
             [-17193970,-68462300,474484484,-374917227],
             [970908069,-255519314,-414743568,293538738],
             [-78488077,18159619,675229904,769342229]],
            Q(1,10**5),Q(4,10**6),Q(1,1000))
    capture([95296143883216,2678430842694,-80810045714443,2603798461660],
            [[757148830,-728198549,728277695,-720974267],
             [4772503,-53973327,-7942573,-4116209],
             [-653214728,681243807,685183738,-692941013],
             [3659429,-52159650,8471114,3451979]],
            Q(1,10**6),Q(1,10**8),Q(1,10**5))
