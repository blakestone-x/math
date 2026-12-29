// Exact finite diagnostics for Fu series-parallel group connectivity theorems.
// Node.js, no dependencies. No numerical optimization.
const pc=x=>x.toString(2).replaceAll("0","").length;
function group(bases){
 const q=bases.reduce((a,b)=>a*b,1),F=(1<<q)-1;
 function add(a,b){let s=0,w=1;for(const d of bases){s+=((a%d+b%d)%d)*w;a=Math.floor(a/d);b=Math.floor(b/d);w*=d;}return s;}
 const singles=Array.from({length:q},(_,i)=>Uint16Array.from({length:F+1},(_,b)=>{let z=0;for(let j=0;j<q;j++)if(b>>j&1)z|=1<<add(i,j);return z;}));
 const sums=Array.from({length:F+1},(_,a)=>Uint16Array.from({length:F+1},(_,b)=>{let z=0;for(let i=0;i<q;i++)if(a>>i&1)z|=singles[i][b];return z;}));
 const paths=Array.from({length:q+1},(_,n)=>Array.from({length:F+1},(_,x)=>x).filter(x=>pc(x)===q-n));
 let ops=0;
 function combine(a,b,op){
  let all=new Set();for(let x of a)for(let y of b){ops++;let z=op==="I"?x&y:sums[x][y];if(!z)return [0];all.add(z);}
  let out=[];for(let z of [...all].sort((a,b)=>pc(a)-pc(b)||a-b))if(!out.some(x=>(x&z)===x))out.push(z);return out;
 }
 return {q,F,paths,combine,count:()=>ops};
}
function hist(a){let r={};for(let x of a)r[pc(x)]=(r[pc(x)]??0)+1;return r;}
function eq(a,b,msg){if(JSON.stringify(a)!==JSON.stringify(b))throw Error(msg+JSON.stringify([a,b]));}
for(const bases of [[9],[3,3]]){
 const g=group(bases),D=n=>g.paths[n],P=(a,b)=>g.combine(a,b,"A"),S=(a,b)=>g.combine(a,b,"I");
 const X=P(D(6),D(3)),Y=S(X,D(2)),W=P(Y,D(5)),A=S(W,W),B=S(W,X),R=P(A,B);
 const h=[X,Y,W,A,B,R].map(hist);
 eq(h,bases.length===1?[{6:3},{4:45},{7:9},{5:27,6:3},{4:18},{9:1}]:[{6:12},{4:126},{7:36},{5:126},{4:126},{8:9}],"witness histogram");
 console.log("witness",bases,h,g.count());
}
let thetaCases=0,thetaOps=0;
for(const bases of [[2],[3],[4],[2,2],[5],[6],[2,3],[7],[8],[4,2],[2,2,2],[9],[3,3]]){
 const g=group(bases),q=g.q;
 function recur(ls,a){
   if(ls.length){
    let ok=true;for(let d=1;d<=q;d++)if(q%d===0&&ls.reduce((s,l)=>s+Math.floor(l/d),0)>(ls.length-1)*(q/d-1))ok=false;
    if(ok!==(a.length===1&&a[0]===g.F))throw Error("theta "+JSON.stringify([bases,ls,a]));thetaCases++;
   }
   if(ls.length===4)return;
   for(let j=ls.length?ls.at(-1):1;j<=q;j++)recur([...ls,j],ls.length?g.combine(a,g.paths[j],"A"):g.paths[j]);
 }
 recur([],[]);thetaOps+=g.count();
}
console.log("theta",thetaCases,thetaOps);
// Enumerate all ordered binary TTSP expressions up to six edges.
const expr=[[],["e"]];for(let n=2;n<=6;n++){expr[n]=[];for(let j=1;j<n;j++)for(let a of expr[j])for(let b of expr[n-j])for(let op of ["S","P"])expr[n].push([op,a,b]);}
function graph(t){
 let n=0,edges=[],p=[];
 const mk=()=>{p.push(n);return n++;},find=x=>p[x]===x?x:(p[x]=find(p[x]));
 function merge(a,b){p[find(a)]=find(b);}
 function go(t){if(t==="e"){let a=mk(),b=mk();edges.push([a,b]);return[a,b];}let [s,u]=go(t[1]),[v,w]=go(t[2]);if(t[0]==="P"){merge(s,v);merge(u,w);return[s,u]}merge(u,v);return[s,w]}
 go(t);let v=[...new Set(p.map((_,i)=>find(i)))],ix=new Map(v.map((x,i)=>[x,i]));return {n:v.length,e:edges.map(([a,b])=>[ix.get(find(a)),ix.get(find(b))])};
}
let primeCases=0,subsets=0,primeOps=0;
for(const p of [3,5,7]){
 const g=group([p]);
 function color(t){if(t==="e")return g.paths[1];return g.combine(color(t[1]),color(t[2]),t[0]==="P"?"I":"A");}
 function d(t){if(t==="e")return 1;let a=d(t[1]),b=d(t[2]);return t[0]==="P"?Math.min(p,a+b):a===p||b===p?p:Math.max(0,a+b-p+1);}
 for(let m=1;m<=6;m++)for(let t of expr[m]){
  let G=graph(t),ok=true;
  for(let S=0;S<(1<<m);S++){
    let v=Array.from({length:G.n},(_,i)=>i),find=x=>v[x]===x?x:(v[x]=find(v[x]));let rank=0;
    for(let j=0;j<m;j++)if(S>>j&1){let [a,b]=G.e[j];a=find(a);b=find(b);if(a!==b){v[a]=b;rank++;}}
    if(pc(S)>(p-1)*rank)ok=false;subsets++;
  }
  const F=color(t),actual=p-Math.min(...F.map(pc));
  if(actual!==d(t)||ok!==(actual<p))throw Error("prime density "+JSON.stringify([p,t,actual,ok,d(t)]));primeCases++;
 }
 primeOps+=g.count();
}
console.log("prime",primeCases,subsets,primeOps);