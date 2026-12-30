// Double-precision sanity check only; exact proof uses IVT and real trace inertia.
let maxErr=0,pairs=0;const add=(a,b)=>a.map((x,i)=>x+b[i]),sub=(a,b)=>a.map((x,i)=>x-b[i]),mul=(a,b)=>[a[0]*b[0]-a[1]*b[1]-a[2]*b[2]-a[3]*b[3],a[0]*b[1]+a[1]*b[0]+a[2]*b[3]-a[3]*b[2],a[0]*b[2]-a[1]*b[3]+a[2]*b[0]+a[3]*b[1],a[0]*b[3]+a[1]*b[2]-a[2]*b[1]+a[3]*b[0]],conj=a=>[a[0],-a[1],-a[2],-a[3]],sc=(a,c)=>a.map(x=>x*c),sq=a=>a.reduce((s,x)=>s+x*x,0),ws=[[0,1,1,1],[0,1,-1,-1],[0,-1,1,-1],[0,-1,-1,1]].map(v=>sc(v,1/Math.sqrt(3))),phase=(w,A)=>add([Math.cos(A),0,0,0],sc(w,Math.sin(A)));
for(let n=1;n<=20;n++){
 let R=Math.sqrt(5/8),d=.5,p=d/n,b=R-d+p,B=Math.asin(Math.sqrt(3*p*d/(8*b*R))),A=0;
 if(n>1){let l=0,h=Math.PI/2;for(let s=0;s<80;s++){let m=(l+h)/2,F=R*Math.sin(m)**2-b*Math.sin(m-B)**2-3*d/8;if(F<0)l=m;else h=m}A=(l+h)/2;}
 let pts=ws.map(w=>({z:Array.from({length:n},()=>[0,0,0,0]),t:sc(w,Math.sqrt(3/8))}));
 for(let w of ws)for(let i=0;i<n;i++){
   let z=n===1?[sc(phase(w,Math.asin(Math.sqrt(3/20))),Math.sqrt(R))]:Array.from({length:n},(_,j)=>add(sc(phase(w,A),Math.sqrt(d)*((i===j?1:0)-1/n)),sc(phase(w,B),Math.sqrt(b/n))));
   pts.push({z,t:[0,0,0,0]});
 }
 for(let i=0;i<pts.length;i++)for(let j=0;j<i;j++){
   let x=pts[i],y=pts[j],ip=x.z.reduce((a,z,k)=>add(a,mul(conj(z),y.z[k])),[0,0,0,0]);ip[0]=0;
   let dx=x.z.reduce((a,z,k)=>a+sq(sub(z,y.z[k])),0),dt=add(sub(x.t,y.t),sc(ip,2));
   let err=Math.abs(dx*dx+sq(dt)-1);maxErr=Math.max(maxErr,err);pairs++;
 }
}
if(pairs!==26020||maxErr>1e-12)throw Error("diagnostic failed");
console.log({dimensions:"1..20",pairs,maxErr});
