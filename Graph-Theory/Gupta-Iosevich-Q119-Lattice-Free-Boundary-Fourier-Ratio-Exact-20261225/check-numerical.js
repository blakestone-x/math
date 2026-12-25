// Exact finite-box coefficient identity diagnostic (floating-point complex arithmetic).
const TAU=2*Math.PI;
const e=x=>[Math.cos(TAU*x),Math.sin(TAU*x)], add=(a,b)=>[a[0]+b[0],a[1]+b[1]], mul=(a,b)=>[a[0]*b[0]-a[1]*b[1],a[0]*b[1]+a[1]*b[0]], abs=a=>Math.hypot(a[0],a[1]), scale=(a,c)=>[a[0]*c,a[1]*c];
const dot=(a,b,m)=>a.reduce((s,x,i)=>s+x*b[i]/m[i],0);
function list(m){let a=[[]];for(const q of m)a=a.flatMap(x=>Array.from({length:q},(_,j)=>[...x,j]));return a}
let checked=0,maxErr=0;
function test(m,steps){
 const V=list(m),N=V.length,d=m.length;let l1=0,l2=0;
 for(const alpha of V)for(const beta of V){
  let u=[0,0],v=[0,0];
  for(const x of V)for(const [s,w] of steps){
    const y=x.map((p,i)=>p+s[i]);
    if(y.some((p,i)=>p<0||p>=m[i]))continue;
    u=add(u,scale(e(dot(x,alpha,m)+dot(y,beta,m)),w/N));
  }
  const k=alpha.map((a,i)=>(a+beta[i])%m[i]);
  for(const [s,w] of steps){
   if(s.some((p,i)=>Math.abs(p)>=m[i]))continue;
   let q=scale(e(dot(s,beta,m)),w);
   for(let i=0;i<d;i++){
    const a=s[i],l=Math.abs(a);
    if(k[i]===0)q=scale(q,1-l/m[i]);
    else {
     let f=[0,0];for(let r=0;r<l;r++)f=add(f,e((a>0?r-l:r)*k[i]/m[i]));
     q=mul(q,scale(f,-1/m[i]));
    }
   }v=add(v,q);
  }
  const err=abs(add(u,scale(v,-1)));maxErr=Math.max(maxErr,err);if(err>1e-10)throw Error('coefficient mismatch');
  l1+=abs(u);l2+=abs(u)**2;checked++;
 }
 const expect=steps.reduce((S,[s,w])=>S+N*w*w*s.reduce((r,a,i)=>r*Math.max(1-Math.abs(a)/m[i],0),1),0);
 if(Math.abs(l2-expect)>1e-8)throw Error('Parseval mismatch');
 return l1/Math.sqrt(l2*N);
}
const values=[];
for(let m of [3,4,7,13])values.push({m:[m],value:test([m],[[[1],1],[[-1],1]])});
for(let m of [[3,4],[4,5],[5,6]])values.push({m,value:test(m,[[[1,0],1],[[-1,0],1],[[0,1],1],[[0,-1],1],[[1,1],0.3],[[-1,-1],0.3],[[2,-1],-0.2],[[-2,1],-0.2]])});
for(let m of [[3,4,3]])values.push({m,value:test(m,[[[1,0,1],2],[[-1,0,-1],2],[[0,1,-1],-1],[[0,-1,1],-1],[[0,0,1],3],[[0,0,-1],3]])});
console.log({checked,maxErr,values,pathLimit:4*Math.SQRT2/Math.PI});