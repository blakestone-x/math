// Independent finite regression of exact reversible f-critical set predicates and separation DP.
// Uses all colorings instead of universal family, which is valid for these tiny inputs.
const pop=x=>{let p=0; while(x){x&=x-1;p++;}return p};
const verts=(mask,n)=>Array.from({length:n},(_,i)=>i).filter(i=>mask>>i&1);
function check(adj,f,S){return adj.every((a,v)=>S>>v&1?pop(a&~S)<f[v]:pop(a&S)>=f[v]);}
function brute(adj,f,k){for(let S=0;S<(1<<adj.length);S++)if(pop(S)<=k&&check(adj,f,S))return true;return false;}
function dec(adj,f,k){
 const n=adj.length,all=(1<<n)-1; if(k>=n)return true;if(k===0)return n===0;
 let A=0,C=0;
 for(let v=0;v<n;v++){if(f[v]>k)A|=1<<v;if(pop(adj[v])-k>=f[v])C|=1<<v;}
 if((A&C)||pop(A)>k)return false;
 let B=all&~(A|C),Ap=0,Bp=0,Cp=0;
 for(let v=0;v<n;v++)if(A>>v&1){if(pop(adj[v]&~A)>=f[v])Ap|=1<<v;}
 else if(pop(adj[v]&A)<f[v]){if(B>>v&1)Bp|=1<<v;else Cp|=1<<v;}
 let F=verts(Ap|Bp|Cp,n),D=B&~Bp;
 if(F.length>2*k*k)return false;
 for(let R=Bp;;R=(R-1)&Bp){
   if(pop(A|R)<=k){
     let Y=A|R,b=k-pop(Y),caps=F.map(v=>Math.max(0,((Y>>v&1)?pop(adj[v])-f[v]+1:f[v])-pop(adj[v]&Y)));
     if(caps.reduce((x,y)=>x+y,0)<=(2*k-1)*b){
       for(let red=D;;red=(red-1)&D){
         let unseen=red,items=[];
         while(unseen){
           let part=unseen&-unseen;
           for(;;){let nxt=part;for(let v of verts(part,n))nxt|=adj[v]&red;if(nxt===part)break;part=nxt;}
           unseen&=~part;
           if(pop(part)<=b&&verts(part,n).every(v=>pop(adj[v]&~(Y|part))<f[v]))
             items.push([pop(part),F.map(v=>pop(adj[v]&part))]);
         }
         let dp=new Map([[caps.map(()=>0).join(),0]]);
         for(let [cost,h] of items){
           let next=new Map(dp);
           for(let [key,val] of dp){if(val+cost>b)continue;let x=key===""?[]:key.split(",").map(Number);
             let key2=x.map((a,i)=>Math.min(caps[i],a+h[i])).join();if(!next.has(key2)||next.get(key2)>val+cost)next.set(key2,val+cost);}
           dp=next;
         }
         if(dp.has(caps.join()))return true;
         if(red===0)break;
       }
     }
   }
   if(R===0)break;
 }
 return false;
}
let checks=0,graphs=0,cases=0;
function verify(adj,f){cases++;for(let k=0;k<=adj.length;k++){let a=brute(adj,f,k),b=dec(adj,f,k);checks++;if(a!==b)throw Error(JSON.stringify({adj,f,k,a,b}));}}
for(let n=1;n<=4;n++){
 let pairs=[];for(let i=0;i<n;i++)for(let j=i+1;j<n;j++)pairs.push([i,j]);
 for(let E=0;E<(1<<pairs.length);E++){
  let adj=Array(n).fill(0);for(let z=0;z<pairs.length;z++)if(E>>z&1){let [i,j]=pairs[z];adj[i]|=1<<j;adj[j]|=1<<i;}graphs++;
  let f=Array(n).fill(1);for(;;){verify(adj,f);let i=0;while(i<n&&f[i]===pop(adj[i])+1){f[i]=1;i++;}if(i===n)break;f[i]++;}
 }
}
let state=0x31a903d1;function rnd(){state=(Math.imul(state,1664525)+1013904223)>>>0;return state/4294967296;}
for(let j=0;j<4000;j++){
 let n=5+Math.floor(rnd()*5),adj=Array(n).fill(0),p=rnd();
 for(let a=0;a<n;a++)for(let b=a+1;b<n;b++)if(rnd()<p){adj[a]|=1<<b;adj[b]|=1<<a;}
 let f=adj.map(a=>1+Math.floor(rnd()*(pop(a)+1)));graphs++;verify(adj,f);
}
console.log(JSON.stringify({graphs,thresholdProfiles:cases,decisionChecks:checks,status:"PASS"}));

