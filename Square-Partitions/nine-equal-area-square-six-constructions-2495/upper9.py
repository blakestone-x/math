#!/usr/bin/env python3
from exact9 import *
from system9 import *
from pathlib import Path
from itertools import combinations
import json

def contract(J,center):
    assert len(center)==24 and all(type(t)==int for t in center)
    c=[pt(F(t,10**43))for t in center]
    rad=Q//10**31
    box=[v+I(-rad,rad)for v in c]
    f0=system(J,c,PI,vals)[0]
    variables=[Jet(v,{i:pt(1)})for i,v in enumerate(box)]
    rows=system(J,variables,Jet(PI),jets)[0]
    assert len(rows)==len(f0)==24
    C=inverse(rows)
    err=max(sum((b*t for b,t in zip(row,f0)),pt(0)).mag()for row in C)
    jac=[[y.g.get(i,pt(0))for y in rows]for i in range(24)]
    norm=max(sum((int(i==j)-sum((b*r for b,r in zip(row,col)),pt(0))).mag()
                   for j,col in enumerate(jac))for i,row in enumerate(C))
    print('contraction norm, error / 10^56',norm,err)
    assert norm<Q//10**5 and err<Q//10**38 and Q*err+norm*rad<Q*rad
    return system(J,box,PI,vals)[1]

def plus(a,b):return tuple(x+y for x,y in zip(a,b))
def neg(a):return tuple(-x for x in a)
def rot(i,u,v):
    return [(u,v),(-v,u),(-u,-v),(v,-u)][(i//2)%4]

def recover(J,data):
    x,w,K,h,X,Y,angle=data
    assert all(v.inside(0,1)for v in x)
    assert all(t.mag()<Q*3//5 for t in w)
    cycle,st,G,B,load=geom(J)
    corner=[(0,0),(1,0),(1,1),(0,1)]
    V=[None]*8
    for i in range(1,8,2):
        j=(i+1)%8
        r=corner[(j//2)%4]
        V[i]=plus(r,rot(i,-h[j]-X[i],h[i]))
        V[j]=plus(r,rot(i,-h[j],h[i]+Y[i]))
    points={}
    edges=[]
    def end(i):return ('B',(i+1)%8)if i in J else ('B',i)
    def node(i):return ('U',i)if i in st else end(i)
    gaps=[]
    for i in range(8):
        g=-x[i]*w[i]*vals('H',w[i]/2)*vals('H',w[i]/2)/2
        T=plus(V[i],neg(rot(i,g,h[i])))
        tang=rot(i,pt(1),pt(0))
        pos=sum((a*(b-c)for a,b,c in zip(tang,T,corner[i//2])),pt(0))
        assert pos.inside(0,1)
        if i%2:gaps.append((pos-previous).a)
        else:previous=pos;gaps.append(pos.a)
        if i%2:gaps.append(Q-pos.b)
        points['T',i]=T
        points[end(i)]=V[i]
        edges.append((('T',i),end(i)))
    assert min(gaps)>Q//10
    for i,e in st.items():points[node(i)]=plus(V[i],rot(i,*disp(x[e],angle[e],w[e],vals)))
    for i,e in cycle.items():
        j=(i+1)%8
        if j in J:j=(j+1)%8
        assert len(edges)==e
        edges.append((node(i),node(j)))
    for i,e in st.items():
        assert len(edges)==e
        edges.append((end(i),node(i)))
    assert len(edges)==16 and len(points)==16
    return points,edges,min(gaps)

def embedding(J,data):
    x,w,*_=data
    P,edges,gaps=recover(J,data)
    def cover(i,n=12):
        s,t=edges[i]
        # Euclidean interpolation error <= x |w|/8, hence also coordinatewise.
        radius=-((-x[i].b*w[i].mag())//(8*Q))
        for j in range(n):
            box=[]
            for y,z in zip(P[s],P[t]):
                u=(y*(n-j)+z*j)/n
                v=(y*(n-j-1)+z*(j+1))/n
                box.append(I(min(u.a,v.a)-radius,max(u.b,v.b)+radius))
            yield box
    boxes=[list(cover(i))for i in range(16)]
    for i,collection in enumerate(boxes):
        for box in collection:
            for a,c in enumerate(box):
                if i<8 and a!=(i//2)%2:continue
                assert c.inside(0,1)
    def sep(I,J):return max(I.a-J.b,J.a-I.b)
    minimum=Q;count=0
    for i,j in combinations(range(16),2):
        if set(edges[i])&set(edges[j]):continue
        count+=1
        for a in boxes[i]:
            for b in boxes[j]:
                gap=max(sep(u,v)for u,v in zip(a,b))
                if gap<=0:print('collision?',i,j,a,b)
                assert gap>0
                minimum=min(minimum,gap)
    print('wall gap, nonincident pairs, separating gap / 10^6',gaps//10**50,count,minimum//10**50)

def run():
    centers=json.loads(Path(__file__).with_name('centers.json').read_text())
    assert len(centers)==len(CASES)
    lengths=[]
    for J,c in zip(CASES,centers):
        print('forks',J)
        data=contract(J,c)
        L=sum(data[0],pt(0))
        a=L.a//10**32
        assert a*10**32<L.a<=L.b<(a+1)*10**32
        print('length between consecutive multiples of 1e-24:',a)
        embedding(J,data)
        lengths.append(a)
    best=lengths[2]
    assert best==3900960118029777144210855
    assert all(10**4*(t-best-1)>115*10**24 for i,t in enumerate(lengths)if i!=2)
    assert 3901*10**21>best+1
    assert 23702880*10**18 < 3*(4*10**24+best) < 3*(4*10**24+best+1)<23702881*10**18
    print('PASS: six constructions; adjacent pair shortest among the six by more than .0115.')

if __name__=='__main__':
    if not __debug__:raise RuntimeError('Enable assertions')
    run()
