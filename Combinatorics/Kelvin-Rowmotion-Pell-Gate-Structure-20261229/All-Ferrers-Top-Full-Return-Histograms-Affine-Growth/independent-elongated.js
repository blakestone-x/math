"use strict";
function* shapes(k,m,p=[]){if(p.length)yield p;if(k)for(let x=1;x<=m;x++)yield* shapes(k-1,x,[...p,x])}
function* ideals(L,i=0,m=L[0]||0,p=[]){if(i===L.length){yield p;return}for(let x=0;x<=Math.min(m,L[i]);x++)yield* ideals(L,i+1,x,[...p,x])}
const key=x=>x.join(",");
function makeSweep(L){
 const order=[];for(let r=0;r<L.length;r++)for(let c=1;c<=L[r];c++)order.push([r,c]);
 order.sort((a,b)=>(b[0]+b[1])-(a[0]+a[1]));
 return x=>{x=x.slice();for(const [r,c]of order){if(x[r]===c&&(r===L.length-1||x[r+1]<c))x[r]--;else if(x[r]===c-1&&(r===0||x[r-1]>=c))x[r]++;}return x};
}
function blocked(L,x){
 const cand=[];
 for(let r=1;r<L.length;r++){let c=x[r]+1;if(c<=L[r]&&c<=x[r-1])cand.push([r,c]);}
 return L.map((_,i)=>cand.reduce((b,[j,c])=>j>=i?Math.max(b,c):b,0));
}
function weight(x){let n=0;for(let i=0;i<x.length;i++)if(x[i]>(x[i+1]||0))n++;return n}
let shapeCount=0,states=0,orbits=0,sections=0,checks=0,emptyChecks=0,wraps=0;
function check(L) {
 shapeCount++;
 const k=L.length,a=L[0],S=L.slice(1),R=makeSweep(L),Q=makeSweep(S),sec=[...ideals(S)],map=new Map,cycles=[];
 for(let x of sec)if(!map.has(key(x))){
  let path=[],p=x;
  do{if(map.has(key(p)))throw Error("lower orbit");map.set(key(p),[cycles.length,path.length]);path.push(p);p=Q(p);}while(key(p)!==key(x));
  let n=path.length,P=[Array(k).fill(0)];
  for(let j=0;j<2*n;j++){let h=P.at(-1).slice();h[weight(path[j%n])]++;P.push(h)}
  cycles.push({path,P,n});
 }
 let seen=new Set,recs=[],emptyFull=null;
 for(let x of ideals(L))if(!seen.has(key(x))){
  let p=x,H=Array(k+1).fill(0);
  do{if(seen.has(key(p)))throw Error("orbit");seen.add(key(p));H[weight(p)]++;p=R(p);states++;}while(key(p)!==key(x));
  recs.push(String(H));orbits++;if(x.every(v=>!v))emptyFull=String(H);
 }
 let zero=Array(S.length).fill(0),e=Array(k).fill(0),empty=zero;
 for(let t=0;t<a-1;t++)empty=Q(empty);
 for(let t=0;t<a;t++)e=R(e);
 if(key(e)!==key([a,...empty]))throw Error("empty section");
 const used=new Set,out=[];
 for(let x of sec)if(!used.has(key(x))){
  let p=x,Ho=Array(k+1).fill(0),isEmpty=false;
  do{
   if(used.has(key(p)))throw Error("section cycle");used.add(key(p));sections++;if(key(p)===key(empty))isEmpty=true;
   let u=Q(p),u1=u[0]||0,H=Array(k+1).fill(0),duration=1,ret=u;
   H[weight(p)+ +(a>(p[0]||0))]++;
   if(u1<a) {
    let d=a-u1-1,v=blocked(S,u),[ci,i]=map.get(key(v)),{path,P,n}=cycles[ci];
    duration=d+2;H[weight(u)]++;ret=path[(i+d)%n];
    const h=Math.floor(d/n),r=d%n;if(h)wraps++;
    for(let b=0;b<k;b++)H[b+1]+=h*P[n][b]+P[i+r][b]-P[i][b];
   }
   let full=[a,...p],actual=Array(k+1).fill(0);
   for(let t=0;t<duration;t++){
    if(t>0&&full[0]===a)throw Error("early return");
    actual[weight(full)]++;full=R(full);checks++;
   }
   if(key(full)!==key([a,...ret])||String(actual)!==String(H))throw Error("roof");
   Ho=Ho.map((x,i)=>x+H[i]);p=ret;
  }while(key(p)!==key(x));
  if(isEmpty){if(String(Ho)!==emptyFull)throw Error("empty histogram");emptyChecks++}
  out.push(String(Ho));
 }
 if(recs.sort().join(";")!==out.sort().join(";"))throw Error("multiset");
}
for(const L of shapes(5,5))check(L);
for(let a of [7,12,25,100])for(const tail of [[],[1],[2,1],[3,2,1],[4,4,2]])check([a,...tail]);
console.log({shapeCount,states,orbits,sections,checks,emptyChecks,roofWholeCycleWraps:wraps,pass:true});