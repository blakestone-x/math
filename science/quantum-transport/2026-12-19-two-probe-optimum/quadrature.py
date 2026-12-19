"""Optional numerical check of selected support integrals. Not used in either proof."""
from pathlib import Path
from tempfile import TemporaryDirectory
import math
import re
import subprocess

from scipy.integrate import quad
from middle import grid, S, here

def sample_vertices():
    text = (here/"choices.txt").read_text()
    roots = [(1150,1950),(-550,-120),(750,960),(40,300),(500,580)]
    def lower(k):
        return (k*2**32//1000)*2**23
    box = [(lower(a),-lower(-b)) for a,b in roots]
    selected = {1:0, 7013:31, 20021:15, 30011:16, 42001:7, 51007:24, 60596:5}
    log = (here/"middle.log").read_text()
    m = re.search(r"at priced box (\d+) vertex (\d+)",log)
    if m:
        selected[int(m[1])] = int(m[2])
    i = j = 0
    ans = []
    def visit(box):
        nonlocal i,j
        ch = text[i]
        i += 1
        if ch=='L':
            return
        if ch=='P':
            j += 1
            end = text.index('\n',i)
            if j in selected:
                mask = selected[j]
                y = [b[(mask>>k)&1] for k,b in enumerate(box)]
                w = [int(a)*2**15 for a in text[i:end].split()]
                ans.append((j,mask,y,w))
            i=end+1
            return
        k=int(ch)
        l,h=box[k]
        mid=(l+h)//2
        visit(box[:k]+[(l,mid)]+box[k+1:])
        visit(box[:k]+[(mid,h)]+box[k+1:])
    visit(box)
    assert j==60596 and len(ans)==len(selected)
    return ans

def integrate(y,w,h):
    v,r,b,t,e = [x/S for x in y]
    A,B,C,D,lam = [x/S for x in w]
    occ = [(v,.5),(v+r,b),(v+t,e),(v,1)]
    price = [(v*(1-2*lam),-lam),(A,B),(C,D),(0.,0.)]
    points = {i/h for i in range(-100*h+1,100*h)}
    for lines in [occ,price]:
        for i,(a,b) in enumerate(lines):
            for c,d in lines[:i]:
                if b!=d and abs(c-a)<100*abs(b-d):
                    points.add((c-a)/(b-d))
    def gain(x):
        z=[a+b*x for a,b in occ]
        p=[a+b*x for a,b in price]
        # Linear shift in all four occupations avoids cancellation on x<0.
        if x<0:
            f=[-1/(1+math.exp(-u)) for u in z]
        else:
            f=[1/(1+math.exp(u)) for u in z]
        def swap(i,j):
            return max((f[i]-f[j])*(p[i]-p[j]),0.)
        return max(swap(0,1)+swap(2,3),swap(0,2)+swap(1,3),swap(0,3)+swap(1,2))
    q,_ = quad(gain,-100,100,points=sorted(points),epsrel=3e-13,epsabs=4e-14,limit=4000)
    return q+lam*1.520925068455434282

def main():
    cases = sample_vertices()
    src = (here/"middle.cpp").read_text().split("int main(){",1)[0] + """
int main(){
   readTable();
   V y,w;
   while(std::cin>>y[0]){
      for(int j=1;j<5;j++)std::cin>>y[j];
      for(auto& v:w)std::cin>>v;
      std::cout<<small(Support().bound(y,w))<<std::endl;
   }
}
"""
    with TemporaryDirectory() as tmp:
        folder = Path(tmp)
        (folder/'test.cpp').write_text(src)
        binary=folder/'test'
        subprocess.run(["g++","-std=c++17","-O3",str(folder/'test.cpp'),"-o",str(binary)],check=True)
        inputs = ''.join(grid()) + ''.join(' '.join(map(str,y+w))+'\n' for _,_,y,w in cases)
        out = subprocess.check_output([str(binary)],input=inputs,text=True)
    print("priced box, vertex, quadrature, integer upper, excess, grid change")
    upper = list(map(int,out.splitlines()))
    for (j,mask,y,w),n in zip(cases,upper,strict=True):
        a = integrate(y,w,2)
        b = integrate(y,w,5)
        print(j,mask,f"{b:.14f} {n/S:.14f} {n/S-b:.3g} {abs(a-b):.3g}")
        assert abs(a-b)<1e-9 and -1e-11 < n/S-b < 2e-9

if __name__=="__main__":
    main()
