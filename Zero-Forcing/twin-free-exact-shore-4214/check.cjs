'use strict';
const A=v=>{if(!v)throw Error('assert')};
let families=0,forces=0,cutProfiles=0,mandatoryPairs=0;
for(const k of [12,13,16]){
 const h=38*k,x=h-2,b=100*k,p=20*k+2,n=4*h+48*k+1,star=b+80*k-2,firstGuard=star+1;
 A(n===200*k+1&&n-firstGuard===p);
 const adj=Array.from({length:n},()=>[]),add=(u,v)=>{adj[u].push(v);adj[v].push(u)};
 for(let i=0;i<h;i++)add(2*i,2*i+1);
 const matched=new Set(), used=new Set();
 function match(a,b){A(!matched.has(b)&&!used.has(a)&&adj[a].includes(b));matched.add(b);used.add(a);}
 let row=b;
 for(let i=0;i<x;i++,row++){add(row,2*i);add(row,2*i+1);add(row,2*((i+1)%x));match(row,2*i);}
 for(let i=0;i<24*k;i++,row++){add(row,2*i);add(row,2*i+1);add(row,2*h+i);match(row,2*i+1);}
 for(let i=0;i<6*k;i++){
   const group=Array.from({length:4},(_,j)=>2*h+4*i+j);
   for(const [omit,mi] of [[0,1],[1,2],[2,0]]){for(let j=0;j<4;j++)if(j!==omit)add(row,group[j]);match(row++,group[mi]);}
   for(let a=0;a<4;a++)for(let b=a+1;b<4;b++){A(adj[group[a]].some(r=>r>=row-3&&r<row&&adj[r].includes(group[b])));mandatoryPairs++;}
 }
 A(row===star);
 for(let i=24*k;i<24*k+2;i++){add(star,2*i);add(star,2*i+1);}
 match(star,48*k+1);
 for(let i=b;i<star;i++)add(i,i+1===star?b:i+1);
 add(star,firstGuard);
 const miss=[2*x,2*x+1,2*x+2,2*x+3,...[...matched].slice(0,p-4)];
 const open=new Set(),closed=new Set();
 for(let j=firstGuard;j<n;j++)for(let i=0;i<b;i++)if(i!==miss[j-firstGuard])add(j,i);
 for(let j=0;j<4;j++)match(firstGuard+j,2*x+((j+1)%4));
 let nextGuard=firstGuard+4;
 for(let i=0;i<b;i++)if(!matched.has(i))match(nextGuard++,i);
 for(let i=0;i<n;i++){
  const u=adj[i].slice().sort((a,b)=>a-b).join(),v=[...adj[i],i].sort((a,b)=>a-b).join();
  A(!open.has(u)&&!closed.has(v));open.add(u);closed.add(v);
 }
 A(matched.size===b&&adj.every(L=>L.length>=5));
 for(let i=0;i<b;i++)A(adj[i].filter(j=>j>=b&&j<star).length<=4);
 for(let a=0;a<=p;a++)for(let y=0;y<=b;y++){let s=a+y;if(!s||2*s>p+b)continue;A(2*(b*a+p*y-2*a*y)>=p*s);cutProfiles++;}
 for(let z=0;z<31;z++){
   const seed=Math.floor((2*x-1)*z/30),blue=new Uint8Array(n);blue.fill(1,b);blue[seed]=1;
   const ct=adj.map(L=>L.reduce((s,j)=>s+1-blue[j],0)),Q=[];
   for(let i=0;i<n;i++)if(blue[i]&&ct[i]===1)Q.push(i);
   for(let l=0;l<Q.length;l++){const a=Q[l];if(ct[a]!==1)continue;const t=adj[a].find(j=>!blue[j]);A(t!==undefined);blue[t]=1;if(ct[t]===1)Q.push(t);for(const v of adj[t]){ct[v]--;if(blue[v]&&ct[v]===1)Q.push(v);}}
   A(Array.from(blue,(v,i)=>v?-1:i).filter(i=>i>=0).join(',')===[2*x,2*x+1,2*x+2,2*x+3].join(','));forces++;
 }
 A(6*k+4<b-Math.floor(468*n/1000)&&1000*h*2<400*n&&1000*h*2<410*n);
 families++;
}
console.log({families,forces,cutProfiles,mandatoryPairs});