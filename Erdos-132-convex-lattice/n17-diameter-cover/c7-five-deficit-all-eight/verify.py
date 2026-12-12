"""Five-deficit diameter C7 interval certificate with triangle cones."""
ROWS = "\"use strict\";\nconst assert=require(\"node:assert/strict\");\nconst N=7,D=5;\nconst canon=w=>{const s=w.join(\"\");return [s,s.split(\"\").reverse().join(\"\")].every(t=>Array.from({length:N},(_,i)=>t.slice(i)+t.slice(0,i)).every(u=>u>=s));};\nconst dominated=(a,b)=>a[0]<=b[0]&&a[1]<=b[1]&&(a[0]<b[0]||a[1]<b[1]);\nconst states=[];for(let a=0;a<=2;a++)for(let b=a;b<=2;b++)for(let c=b;c<=2;c++)for(let d=c;d<=2;d++)for(let e=d;e<=2;e++)states.push([a,b,c,d,e]);\nconst totals=[0,0,0,0], types=new Map(), counts=new Map();\nfunction run(w){\n if(!canon(w))return;\n totals[0]++;\n const wt=Array(D).fill(0);for(const i of w)wt[i]++;\n const hull=states.filter(z=>z.reduce((s,x,i)=>s+x*wt[i],0)<6);\n const pairs=[...new Set(w.map((x,j)=>{const y=w[(j+1)%N];return Math.min(x,y)*D+Math.max(x,y);} ))].sort((a,b)=>a-b).map(k=>[Math.floor(k/D),k%D]);\n const n=pairs.length, pre=new Set(), keep=new Set();\n // H is the largest novel level, necessarily above all old side labels.\n // X is an optional second novel label, inserted in any gap before H.\n for(let gap=0;gap<=D;gap++){\n   const levels=Array.from({length:D},(_,k)=>String(k));\n   levels.splice(gap,0,\"X\");levels.push(\"H\");\n   const targets=levels.map(x=>x===\"H\"?D:x===\"X\"?gap:Number(x));\n   const oldIndex=Array.from({length:D},(_,i)=>levels.indexOf(String(i)));\n   const labels=Array(n).fill(-1);\n   function visit(k,st,hasHigh,hasExtra){\n     if(k===n){\n       if(!hasHigh)return;\n       const key=(hasExtra?gap:\"none\")+\":\"+labels.map(x=>levels[x]).join(\"\");\n       pre.add(key);if(st.length)keep.add(key);return;\n     }\n     const [a,b]=pairs[k];\n     for(let h=0;h<=D+1;h++){\n       if(pairs.slice(0,k).some((p,j)=>(dominated(p,pairs[k])&&labels[j]<=h)||(dominated(pairs[k],p)&&labels[j]>=h)))continue;\n       let bad=false;\n       for(let j=0;j<k&&!bad;j++){\n         const other=pairs[j];\n         for(const pivot of [...new Set(pairs[k])]){\n           if(!other.includes(pivot))continue;\n           const x=a===pivot?b:a, y=other[0]===pivot?other[1]:other[0];\n           if(x<y && h>=oldIndex[y] && labels[j]<=oldIndex[x])bad=true;\n           if(y<x && labels[j]>=oldIndex[x] && h<=oldIndex[y])bad=true;\n         }\n       }\n       if(bad)continue;\n       labels[k]=h;\n       const t=targets[h], use=t<D?st.filter(z=>z[a]+z[t]>=2&&z[b]+z[t]>=2):st;\n       visit(k+1,use,hasHigh||levels[h]===\"H\",hasExtra||levels[h]===\"X\");\n     }\n   }\n   visit(0,hull,false,false);\n }\n if(pre.size)totals[1]++;\n if(keep.size){\n   totals[2]++;totals[3]+=keep.size;\n   const key=wt.slice().sort((a,b)=>b-a).join(\"\");\n   types.set(key,(types.get(key)||0)+keep.size);\n   for(const p of [...keep].sort()) console.log(JSON.stringify([w,p]));\n }\n}\nfunction words(w,mask){if(w.length===N){if(mask===31)run(w);return;}for(let i=0;i<D;i++)words(w.concat(i),mask|(1<<i));}\nwords([],0);\n"

from functools import lru_cache
from fractions import Fraction as Q
from math import factorial
from collections import Counter
import subprocess,json,hashlib
import math
D=15*(1<<24); T=1<<52; U=D//3; ONE=(T,T)
def fl(x):return x.numerator//x.denominator
def ce(x):return -fl(-x)
# Fix exact pi bracket by Machin and alternating sums. Use 32 and 16 terms.
def atan(u,n):
    s=sum(((-1)**k)*u**(2*k+1)/(2*k+1) for k in range(n))
    return s,s+u**(2*n+1)/(2*n+1)
a,b=atan(Q(1,5),32);c,d=atan(Q(1,239),16)
P0=16*a-4*d; P1=16*b-4*c
P=fl(T*P0); PP=ce(T*P1)
assert PP-P<=2 and P<4*T
@lru_cache(maxsize=250000)
def trig(k,q):
    # q=0 cosine, q=1 sine. Horner coefficients exact scaled by T.
    assert 0<=k<=D
    xlo=P*k//D; xhi=(PP*k+D-1)//D
    # Interleaved power recurrence; sum through exponent <= 41.
    lo=hi=0; zlo=zhi=T
    for m in range(42):
        if m%2==q:
            fact=FF[m]; tl=zlo//fact; th=(zhi+fact-1)//fact
            if (m//2)%2==0:lo+=tl;hi+=th
            else:lo-=th;hi-=tl
        zlo=zlo*xlo//T;zhi=(zhi*xhi+T-1)//T
    return lo-1,hi+1
FF=[factorial(m) for m in range(42)]
assert Q(4**42,factorial(42))<Q(1,T)
def sides(k):
    a,b=trig(k,0);return 2*(T-b),2*(T-a)
def three(a,b):
    x,y=trig(a,0);z,w=trig(b,0);c,d=trig(a+b,0)
    return 3*T-2*(y+w-c),3*T-2*(x+z-d)
def closure(w,L,H):
    for i in range(7):
        x0=x1=T;y0=y1=0; m=[0]*5
        for j in range(1,7):
            m[w[(i+j-1)%7]]+=1
            r0=max(sum(k*a for k,a in zip(m,L)),D-sum((v-k)*b for v,k,b in zip(W,m,H)))
            r1=min(sum(k*b for k,b in zip(m,H)),D-sum((v-k)*a for v,k,a in zip(W,m,L)))
            if r0>r1:return False
            c=trig(r1,0)[0]; d=trig(r0,0)[1]
            s0=trig(r0,1); s1=trig(r1,1)
            a=min(s0[0],s1[0]);b=T if 2*r0<=D<=2*r1 else max(s0[1],s1[1])
            if j&1: x0-=d;x1-=c;y0+=a;y1+=b
            else:x0+=c;x1+=d;y0-=b;y1-=a
        if not (x0<=0<=x1 and y0<=0<=y1):return False
    return True

def vF(y,z):
    a=math.pi*y/D;b=math.pi*z/D
    return 3-2*math.cos(a)-2*math.cos(b)+2*math.cos(a+b)
def vs(y):return 2-2*math.cos(math.pi*y/D)
def ic(x):return math.acos(min(1,max(-1,x)))*D/math.pi
def ift(y):return ic(1-y/2)
def iv(b,t,diag):
    if diag:return ic((1+math.sqrt(max(0,vs(t))))/2)
    s=math.sin(math.pi*b/(2*D))
    if s==0:return 0
    return math.asin(max(-1,min(1,(1+4*s*s-vs(t))/(4*s))))*D/math.pi-b/2

def triangle_cone(w,Rel,W):
    cuts=[k for k in range(1,5) if sum(W[k:])==3]
    if not cuts:return None
    k,=cuts
    eps=[int(i>=k) for i in range(5)]+[None,None]
    for a,b,t in Rel:
        val=1-eps[a]*eps[b]
        if eps[t] is not None and eps[t]!=val:return None
        eps[t]=val
    cr=[0]*7;ci=[0]*7;u=v=s=0; hist=[]
    for j in range(7):
        sig=1 if j%2==0 else -1
        r=sig*[2,1,-1,-2,-1,1][s];i=sig*[0,-1,-1,0,1,1][s]
        u+=r;v+=i
        for a in hist:cr[a]+=i;ci[a]-=r
        hist.append(w[j]);s+=eps[w[j]]
    if (u,v)!=(0,0):return None
    E=[list(W)+[0,0],cr,ci]
    for a,b,t in Rel:
        r=[0]*7
        r[a]+=eps[a]-int(bool(eps[a] or eps[b]))
        r[b]+=eps[b]-int(bool(eps[a] or eps[b]))
        r[t]-=eps[t]
        # For both high sin(2pi/3)/sin(pi/3)=1, as for one high.
        if any(r):E.append(r)
    m=len(E); Z=[[Q(x) for x in r]+[Q(i==j) for j in range(m)] for i,r in enumerate(E)]
    row=0
    for c in range(7):
        v=next((i for i in range(row,m) if Z[i][c]),None)
        if v is None:continue
        Z[row],Z[v]=Z[v],Z[row]
        d=Z[row][c]; Z[row]=[x/d for x in Z[row]]
        for i in range(m):
            if i!=row and Z[i][c]:
                q=Z[i][c];Z[i]=[x-q*y for x,y in zip(Z[i],Z[row])]
        row+=1
    ws=[]
    for j in (k-1,k):
        unit=[Q(i==j) for i in range(7)]
        v=next((r for r in Z if r[:7]==unit),None)
        if v is None:return None
        assert [sum(c*r[i] for c,r in zip(v[7:],E)) for i in range(7)]==unit
        ws.append(sum(abs(z) for z in v[7:]))
    return k, max(ws)

def row(w, sig, budget=1000, depth=28):
    global W
    W=[w.count(i) for i in range(5)]
    gap,letters=sig.split(':')
    E=sorted({tuple(sorted((w[i],w[(i+1)%7]))) for i in range(7)})
    lev=[0,1,2,3,4,6] # H=6, X=5. Unit no coordinate.
    if gap!='none':lev.insert(int(gap),5)
    Rel=[(a,b,int(t) if t.isdigit() else 5 if t=='X' else 6) for (a,b),t in zip(E,letters)]
    selfeq=[a for a,b,c in Rel if a==b==c]
    corner=("".join(map(str,w)),sig)
    if corner==("0123444","5:HXX432"):return 0,0,None,None
    tc=triangle_cone(w,Rel,W)
    todo=[([0]*7,[U]*7,0)]
    c=0; dep=0
    def process(L,H):
        L[4]=max(L[4],D//5)
        for k in selfeq:
            L[k]=max(L[k],D//5);H[k]=min(H[k],D//5)
        for rp in range(7):
            old=(tuple(L),tuple(H))
            for i,j in zip(lev,lev[1:]):L[j]=max(L[j],L[i])
            for i,j in reversed(list(zip(lev,lev[1:]))):H[i]=min(H[i],H[j])
            sl=sum(wt*l for wt,l in zip(W,L));sh=sum(wt*h for wt,h in zip(W,H))
            if sl>D or sh<D:return False
            for j,wt in enumerate(W):
                lj,hj=L[j],H[j]
                L[j]=max(lj,hj+(D-sh)//wt)
                H[j]=min(hj,lj-((sl-D)//wt))
            if any(l>h for l,h in zip(L,H)):return False
            for i,j,t in Rel:
                flo,fhi=three(H[i],H[j])[0],three(L[i],L[j])[1]
                slo,shi=sides(L[t])[0],sides(H[t])[1]
                if fhi<slo or shi<flo:return False
                # Revise the target from the two known extreme chord values.
                def cut(k,upper,q,F):
                    x=math.ceil(q)+8 if upper else math.floor(q)-8
                    if L[k]<x<H[k] and F(x):
                        if upper:H[k]=x
                        else:L[k]=x
                cut(t,True,ift(vF(L[i],L[j])),lambda x:sides(x)[0]>fhi)
                cut(t,False,ift(vF(H[i],H[j])),lambda x:sides(x)[1]<flo)
                for a,b in [(i,j),(j,i)][:1 if i==j else 2]:
                    slo,shi=sides(L[t])[0],sides(H[t])[1]
                    cut(a,True,iv(L[b],L[t],a==b),lambda x:three(x,x if a==b else L[b])[1]<slo)
                    cut(a,False,iv(H[b],H[t],a==b),lambda x:three(x,x if a==b else H[b])[0]>shi)
            if (tuple(L),tuple(H))==old:break
        # Two local homogeneous obstructions in radians. If p/pi<=1/2000,
        # pi<22/7 gives p<1/500 as well as p<1/40.
        if corner==("0231134","none:H4H432") and 2000*(U-L[3])<=D:return False
        if corner==("0312444","5:HXHX43") and 200*(U-L[4])<=D:return False
        if tc is not None:
            k,C=tc
            g=max(H[k-1],U-L[k])
            if 54*C*22*g<7*D:return False
        return closure(w,L,H)
    while todo:
        L,H,d=todo.pop();c+=1;dep=max(dep,d)
        if not process(L,H):continue
        if d>=depth or c>=budget:return c,dep,L,H
        j=max(range(5),key=lambda j:H[j]-L[j]); m=(L[j]+H[j])//2
        if not L[j]<m<H[j]:return c,dep,L,H
        LH=H.copy();LH[j]=m;HL=L.copy();HL[j]=m
        todo.extend(((L.copy(),LH,d+1),(HL,H.copy(),d+1)))
    return c,dep,None,None
def main():
    cmd=subprocess.run(["node","-"],input=ROWS,check=True,capture_output=True,text=True)
    data=[json.loads(x) for x in cmd.stdout.splitlines()]
    # Strictly bounded exact exploratory pass.
    assert len(data)==4941 and len({tuple(w) for w,s in data})==544
    F=0; c=Counter(); kept=[]; closed=Counter()
    for index,(w,sig) in enumerate(data):
        r,p,l,h=row(w,sig,150,23)
        F+=r; c[(l is None,max(Counter(w).values()),w.count(4))]+=1
        scope=(sig.startswith("none:"), w.count(4)==3)
        if l is not None:kept.append(("".join(map(str,w)),sig));assert not any(scope)
        elif any(scope):closed[scope]+=1
    keys=sorted(kept)
    assert len(kept)==167 and len({w for w,s in keys})==78
    assert closed=={(True,False):115,(False,True):17}
    gaps=sorted(Counter(s.split(":")[0] for w,s in keys).items())
    assert gaps==[("2",16),("3",50),("4",32),("5",69)]
    raw=json.dumps(keys,separators=(",",":")).encode()
    print("profiles / eliminated / remaining:",len(data),len(data)-len(kept),len(kept))
    print("remaining words:",len({w for w,s in keys}))
    print("exact work boxes:",F)
    print("no extra / tripled maximum, all ruled out:",closed[(True,False)],closed[(False,True)])
    print("remaining by optional gap:", gaps)
    print("remaining profile digest:",hashlib.sha256(raw).hexdigest())
    if "--profiles" in __import__("sys").argv: print(raw.decode())
main()
