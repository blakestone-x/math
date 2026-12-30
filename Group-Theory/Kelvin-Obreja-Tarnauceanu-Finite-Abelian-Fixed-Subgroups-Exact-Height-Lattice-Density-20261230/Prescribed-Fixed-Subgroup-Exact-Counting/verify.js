'use strict';
const assert=(b,m)=>{if(!b)throw Error(m)};
function partitions(n,min=1){if(n===0)return [[]];let r=[];for(let e=min;e<=n;e++)for(let x of partitions(n-e,e))r.push([e,...x]);return r}
function fixture(p,es){
 const ns=es.map(e=>p**e),N=ns.reduce((a,b)=>a*b,1),xs=Array.from({length:N},(_,i)=>{let a=[];for(let n of ns){a.push(i%n);i=Math.floor(i/n)}return a}),idx=a=>{let m=1,z=0;for(let i=0;i<a.length;i++){z+=a[i]*m;m*=ns[i]}return z},add=(a,b)=>a.map((x,i)=>(x+b[i])%ns[i]),mul=(a,k)=>a.map((x,i)=>(x*k)%ns[i]),mask=a=>a.reduce((s,i)=>s|1n<<BigInt(i),0n);
 const all=xs.map((_,i)=>i),plus=xs.map(a=>xs.map(b=>idx(add(a,b)))),times=Array.from({length:N},(_,k)=>xs.map(a=>idx(mul(a,k)))),bit=i=>1n<<BigInt(i),aslist=H=>all.filter(i=>(H&bit(i))!==0n);
 let basis=ns.map((_,i)=>ns.slice(0,i).reduce((a,b)=>a*b,1));
 let maps=es.map(e=>all.filter(i=>idx(mul(xs[i],p**e))===0));
 // p**e may equal N, use zero row in cyclic case
 let F=new Set(),E=new Map(),autos=0;
 function rec(img){if(img.length===es.length){let Y=xs.map(x=>x.reduce((v,k,j)=>plus[v][times[k][img[j]]],0));if(new Set(Y).size===N){autos++;let fixed=mask(all.filter(i=>Y[i]===i));F.add(fixed);E.set(fixed,(E.get(fixed)||0n)+1n)}return}for(let i of maps[img.length])rec([...img,i])}
 rec([]);
 let Hs=new Set([1n]);function close(H,x){let list=aslist(H),S=H;for(let y=x;y!==0;y=plus[y][x])for(let i of list)S|=bit(plus[i][y]);return S}
 for(let H of Hs)for(let x of all)if(!(H&bit(x)))Hs.add(close(H,x));
 let M=Math.max(...es),m=Array.from({length:M+1},(_,e)=>es.filter(x=>x===e).length),singleton=es.filter(e=>m[e]===1);
 let Ae=Array.from({length:M+2},(_,e)=>e>=1?all.filter(i=>(i===0||idx(mul(xs[i],p))===0)&&xs[i].every((z,j)=>z%p**(e-1)===0)):all);
 function criterion(H){
   if(p!==2)return true;
   let list=aslist(H),rep=all.map(i=>Math.min(...list.map(j=>plus[i][j]))),zero=rep[0],Q=[...new Set(rep)];
   for(let e of singleton){
      let power=new Set(Q.map(i=>rep[idx(mul(xs[i],p**e))]));
      let Qe=Q.filter(i=>rep[idx(mul(xs[i],p))]===zero&&power.has(i));
      let projected=Ae[e].map(i=>rep[i]);
      let expanded=new Set(Qe.flatMap(i=>projected.map(j=>rep[plus[i][j]])));
      if(expanded.size>Ae[e+1].length)return false;
   }
   return true;
 }
 let countChecks=0,exactChecks=0,Cs=new Map();
 for(let H of Hs){
   let list=aslist(H),rep=all.map(i=>Math.min(...list.map(j=>plus[i][j]))),Q=[...new Set(rep)],zero=rep[0],pQ=[...new Set(Q.map(i=>rep[idx(mul(xs[i],p))]))];
   let numerator=1n,denominator=1n;
   for(let e=1;e<=M;e++)if(m[e]){
      let qtors=Q.filter(i=>rep[idx(mul(xs[i],p**e))]===zero);
      numerator*=BigInt(qtors.length)**BigInt(m[e]);
      let qtorsLow=Q.filter(i=>rep[idx(mul(xs[i],p**(e-1)))]===zero);
      let Dset=new Set(pQ.flatMap(i=>qtorsLow.map(j=>rep[plus[i][j]])));
      let proj=all.filter(i=>idx(mul(xs[i],p**e))===0).map(i=>rep[i]);
      let expand=new Set([...Dset].flatMap(i=>proj.map(j=>rep[plus[i][j]])));
      let ratio=expand.size/Dset.size,r=0;while(ratio>1){assert(ratio%p===0,'rank integer');ratio/=p;r++}
      for(let j=1;j<=r;j++){numerator*=BigInt(p)**BigInt(j)-1n;denominator*=BigInt(p)**BigInt(j)}
   }
   assert(numerator%denominator===0n,'integer count');let exact=numerator/denominator;
   let actual=0n;for(let [K,c] of E)if((K&H)===H)actual+=c;
   assert(exact===actual,'pointwise count');Cs.set(H,exact);countChecks++;
 }
 for(let H of Hs){
   let Epred=0n,hsize=aslist(H).length;
   for(let K of Hs)if((K&H)===H&&aslist(K).every(i=>H&bit(idx(mul(xs[i],p))))){
     let ratio=aslist(K).length/hsize,d=0;while(ratio>1){assert(ratio%p===0,'quotient d');ratio/=p;d++}
     Epred+=(d%2?-1n:1n)*BigInt(p)**BigInt(d*(d-1)/2)*Cs.get(K)
   }
   assert(Epred===(E.get(H)||0n),'exact count');exactChecks++;
 }
 let compares=0;for(let H of Hs){compares++;assert(F.has(H)===criterion(H),'criterion '+p+','+es+','+H)}
 let meet=true,join=true,dense=true;
 for(let a of F)for(let b of F){if(!F.has(a&b))meet=false;let J=a;for(let x of aslist(b))if(!(J&bit(x)))J=close(J,x);if(!F.has(J))join=false}
 for(let h of Hs)for(let k of Hs)if(h!==k&&(h&k)===h){let ints=[...Hs].filter(j=>j!==h&&j!==k&&(h&j)===h&&(j&k)===j);if(ints.length&&!ints.some(j=>F.has(j)))dense=false}
 let expectedL=p!==2||singleton.length===0||(m[M]===1&&singleton.every(e=>e>=M-1));
 const allow=h=>singleton.every(e=>e===h||e===h-1);
 let expectedD=p!==2||es.every(h=>h<2||allow(h))&&(allow(1)||m[1]<=1);
 assert((meet&&join)===expectedL,'lattice');assert(dense===expectedD,'density');return{p,es,N,autos,subgroups:Hs.size,realized:F.size,meet,join,dense,compares,countChecks,exactChecks};
}
let outcomes=[];
for(let [p,max] of [[2,5],[3,3]])for(let n=1;n<=max;n++)for(let es of partitions(n))if(!(p===2&&es.length===5))outcomes.push(fixture(p,es));
console.log(JSON.stringify({fixtures:outcomes.length,automorphisms:outcomes.reduce((a,b)=>a+b.autos,0),subgroupChecks:outcomes.reduce((a,b)=>a+b.compares,0),pointwiseCountChecks:outcomes.reduce((a,b)=>a+b.countChecks,0),exactCountChecks:outcomes.reduce((a,b)=>a+b.exactChecks,0),details:outcomes,status:'PASS'}));
