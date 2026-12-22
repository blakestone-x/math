// Run with Node. Initial condition: seven particles at the same site.
function check(){
const N=7,T=6,D=56n**42n;
function distribution(law,den){
 const cache=new Map();
 function step(x){
  if(cache.has(x))return cache.get(x);
  const a=x.split(",").map(Number), rows=[new Map(),new Map()];
  function visit(i,b,w){
   if(i===N){b.sort((m,n)=>n-m);const g=b[0],z=b.slice(0,N).map(u=>u-g).join(",");rows[g].set(z,(rows[g].get(z)||0n)+w);return;}
   for(const [r,s,p] of law)visit(i+1,b.concat(Array(r).fill(a[i]+1),Array(s).fill(a[i])),w*p);
  }
  visit(0,[],1n);cache.set(x,rows);return rows;
 }
 const sum=m=>[...m.values()].reduce((s,x)=>s+x,0n);
 let paths=new Map([["",new Map([[Array(N).fill(0).join(","),1n]])]]);
 for(let k=0;k<T;k++){
  let next=new Map();
  for(const [w,m] of paths)for(const [x,u] of m)step(x).forEach((row,g)=>{
   if(!next.has(w+g))next.set(w+g,new Map());
   const target=next.get(w+g);
   for(const [y,v] of row)target.set(y,(target.get(y)||0n)+u*v);
  });
  paths=next;
 }
 return [...paths].sort().map(([w,m])=>[w,sum(m)*(56n/den)**BigInt(N*T)]);
}
const A=distribution([[2,0,3n],[1,4,1n],[0,1,24n]],28n);
const B=distribution([[2,0,7n],[0,8,1n],[0,1,48n]],56n);
for(const law of [A,B]) if(law.length!==64||law.reduce((s,[,p])=>s+p,0n)!==D)throw Error("Mass");
const s=128,t=129,G=Array.from({length:130},()=>[]);
function add(i,j,c){G[i].push({j,c,r:G[j].length});G[j].push({j:i,c:0n,r:G[i].length-1});}
function order(x,y){let d=0;for(let k=0;k<T;k++){d+=Number(x[k])-Number(y[k]);if(d<0)return false;}return true;}
A.forEach(([x,p],i)=>{add(s,i,p);B.forEach(([y],j)=>{if(order(x,y))add(i,64+j,D);});});
B.forEach(([,p],j)=>add(64+j,t,p));
let total=0n;
while(true){
 const prev=Array(130).fill(null),q=[s];prev[s]=[-1,-1];
 for(let i=0;i<q.length&&prev[t]===null;i++)G[q[i]].forEach(({j,c},k)=>{if(c>0n&&prev[j]===null){prev[j]=[q[i],k];q.push(j);}});
 if(prev[t]===null)break;
 let f=D;
 for(let j=t;j!==s;){const [i,k]=prev[j];if(G[i][k].c<f)f=G[i][k].c;j=i;}
 for(let j=t;j!==s;){const [i,k]=prev[j],e=G[i][k];e.c-=f;G[j][e.r].c+=f;j=i;}
 total+=f;
}
if(total!==D)throw Error("Dominance failed");
return {N,T,mass:D.toString(),transported:total.toString()};
}
console.log(check());
