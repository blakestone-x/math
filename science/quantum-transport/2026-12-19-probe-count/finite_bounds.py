"""Finite exclusions by charging positive variation of polygon prices."""
from prices import polygons, area, Q, Interpolant, root, UNIT, CAP, IH
from grids import PI_U

STEP=Q(1,10**20)
C=PI_U**2/6


def at(line,E):
    return line[0]*E+line[1]


def trim(grid,row,cuts,upper):
    """Keep x below every cut (or above every cut), integrating angular length."""
    l,h,a,b,c,d=row
    left=(a,b)
    right=(c,d)
    ends=[l,h]
    lines=[left,right,*cuts]
    for j,(s,t) in enumerate(lines):
        for u,v in lines[:j]:
            if s==u:
                continue
            e=(v-t)/(s-u)
            if l<e<h:
                ends.append(e)
    ends.sort()
    value=0
    for x,y in zip(ends,ends[1:]):
        mid=(x+y)/2
        f=lambda line:at(line,mid)
        lower=left if upper else max([left,*cuts],key=f)
        higher=min([right,*cuts],key=f) if upper else right
        if f(lower)<f(higher):
            value+=area(grid,(x,y,*lower,*higher))
    return value


class Certificate:
    def __init__(self):
        self.grid=Interpolant(True,30)
        ps=list(polygons())
        ws=[Q(int(t),UNIT) for t in open("fine.txt").read().split()]
        assert len(ws)==len(ps)
        self.budget=Q(0)
        self.stripes=[]
        self.base=0
        start=0
        while start<len(ps):
            end=start+1
            while end<len(ps) and ps[end][:2]==ps[start][:2]:
                end+=1
            assert (end-start)%2==0
            n=(end-start)//2
            for i in [0,1]:
                j=start+i*n
                p=ps[j:j+n]
                w=ws[j:j+n]
                assert all(a[4:]==b[2:4] for a,b in zip(p,p[1:]))
                l,h=p[0][:2]
                lower=p[0][2:4]
                higher=p[-1][4:]
                # The representative side is always the one of slope 2/3.
                upper=higher[0]==Q(2,3)
                assert upper == (lower[0]!=Q(2,3))
                zmax=max(at(higher,t)-at(lower,t) for t in (l,h))
                tv=w[0]+sum(max(0,y-x) for x,y in zip(w,w[1:]))
                self.budget+=(h-l)*(tv+max(w)*zmax/4)
                base=[root(q)*area(self.grid,b) for b,q in zip(p,w)]
                self.base+=sum(base)
                self.stripes.append((l,h,lower,higher,i,upper,p,w,base))
            start=end

    def angular(self,p,t0,t1):
        states=[[(1/t,-mu/t) for t in (t0,t1) for mu in mus]
                for mus in [(-IH,-p/2),(2+p/2,2+IH)]]
        loss=Q(0)
        for l,h,low,high,i,upper,parts,prices,base in self.stripes:
            for E in (l,h):
                for cut in states[1-i]:
                    if i==0:
                        assert at(cut,E)<at(low,E)
                    else:
                        assert at(cut,E)>at(high,E)
            cuts=states[i]
            for part,q,original in zip(parts,prices,base):
                if upper and all(at(t,e)>=at(part[4:],e) for t in cuts for e in (l,h)):
                    continue
                if not upper and all(at(t,e)<=at(part[2:4],e) for t in cuts for e in (l,h)):
                    continue
                loss+=max(Q(0),original-root(q)*trim(self.grid,part,cuts,upper))
        return max(0,self.base-loss)

    def estimate(self,p,target):
        m=target-1
        A=5-(p+p*p/4)/C
        s=root(2*A)+STEP
        entropy=2*C*(s-3)
        h=Q(3)
        for iteration in range(1,26):
            r=root(2*A-h*h)+STEP
            t0=(h-r)/2
            t1=(s+r)/2
            assert t0>0
            angular=self.angular(p,t0,t1)
            cost=angular**2/(2*(self.budget+m*Q(CAP,UNIT)))
            if cost>entropy:
                return iteration, cost, entropy
            h=max(h,3+int(cost/(2*C*STEP))*STEP)
        return None


if __name__=="__main__":
    cert=Certificate()
    assert cert.base>=Q("1.351761") and cert.budget<Q("4.290562")
    for p,target,steps in [("0.69",94,6),("0.699",1032,6),("0.6999",13420,7)]:
        result=cert.estimate(Q(p),target)
        assert result is not None
        n,cost,entropy=result
        lower=int(cost*10**12)
        upper=int(entropy*10**12)+1
        assert n==steps and lower>upper
        print("PASS",p,"necessary",target,"passes",n,"cost floor",lower,"entropy ceiling",upper)
