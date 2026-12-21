'use strict';
const A=x=>{if(!x)throw Error("check")};
const reverse=x=>x.slice().reverse();
function walk(m,L,j,even){
 let K=even?L/2:L,a=[0];
 for(let h=0;h<m;h++){
 if(h===j)for(let k=0;k<K-m;k++)a.push(k%2?h:h+1);
 a.push(h+1);
 }
 if(!even)return [a,reverse(a)];
 let b=reverse(a);
 return [a.concat(b.slice(1)),b.concat(a.slice(1))];
}
function testPhysical(m,even){
 let L=(even?10:5)*m,K=L/2,E=[],spine=Array.from({length:L+1},(_,i)=>i),bags=[],lift=[],U=[],count=0;
 for(let i=1;i<=L;i++)E.push([i-1,i]);
 let n=L+1;
 const add=(a,t,s)=>{const v=n++;E.push([a,v]);lift.push([v,t,s]);return v;};
 for(let i=40;i<(even?K-40:L/2-40);i+=40){
  const z=even?K+i:L-i,v=add(z,even?z+1:z,1);
  add(v,even?z+1:z,0);add(v,even?z+1:z,0);add(i,i+1,1);count++;
 }
 const deg=Array(n).fill(0);for(const [u,v]of E){deg[u]++;deg[v]++;}
 const W=4;
 A(E.length>=m*W*(even?2:1));
 for(let j=0;j<m;j++){
   const [a,b]=walk(m,L,j,even);
   const loads=Array(m).fill(0),charge=Array(m+1).fill(0);
   for(let f of [a,b]){
    const g=f.slice();
    for(const [v,t,s]of lift){
     const neighbor=E.find(e=>e[1]===v)[0], prev=g[neighbor];g[v]=f[t-1]===prev?f[t]:f[t-1];
    }
    for(const [u,v]of E){A(Math.abs(g[u]-g[v])===1);loads[Math.min(g[u],g[v])]++;}
    for(let v=0;v<n;v++)charge[g[v]]+=deg[v]-2;
   }
   A(charge[0]===-2&&charge[m]===-2&&charge.slice(1,-1).every(c=>!c));
   A(loads.every((e,i)=>i===j||e<=2*W*(even?2:1)));
   A(loads.reduce((a,b)=>a+b,0)===2*E.length);
 }
 return [m,count];
}
let z=923873;const R=n=>((z=Math.imul(z,1664525)+1013904223|0)>>>8)%n;
function chargeIdentity(m,P,even,b){
 let K=m+P,L=(even?2:1)*K;
 const reserve=i=>i>=m&&i<=P+1;
 const d=i=>even?b[i-1]-b[K+i-1]:b[i-1];
 const mirror=Array.from({length:K},(_,j)=>j+1).every(i=>reserve(i)||d(i)===d(K+1-i));
 let all=true;
 for(let j=0;j<m;j++){
  const Q=Array(m).fill(0);
  let [a,c]=walk(m,L,j,even);
  for(let i=1;i<=L;i++){
   const e=Math.min(a[i-1],a[i]),f=Math.min(c[i-1],c[i]);
   Q[e]+=b[i-1];Q[f]-=b[i-1];
  }
  all&&=Q.every(x=>x===0);
 }
 A(all===mirror);
}
let fixtures=0,columns=0,profiles=0;
for(const m of [43,61,83,101])for(const e of [false,true]){testPhysical(m,e);fixtures++;columns+=m;}
for(let m=3;m<=31;m+=2)for(let P=0;P<=3*m;P+=2)for(const t of [false,true]){
 let K=m+P,L=(t?2:1)*K,b=Array.from({length:L},()=>R(21)-10);
 chargeIdentity(m,P,t,b);profiles++;
 for(let i=1;i<=K/2;i++){
  if(i>=m&&i<=P+1)continue;
  if(t){b[K-i]=b[i-1]-b[K+i-1]+b[2*K-i];}else b[K-i]=b[i-1];
 }
 chargeIdentity(m,P,t,b);profiles++;
}
console.log({fixtures,columns,profiles});
