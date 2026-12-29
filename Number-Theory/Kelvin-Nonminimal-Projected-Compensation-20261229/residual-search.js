// Residual lift search. Run in Node (no dependencies).
"use strict";
function model(c,m,split){
 const mods=split?[2,2,c,m]:[2,2*m,c],size=mods.reduce((a,b)=>a*b,1);
 const decode=id=>mods.map(k=>{let r=id%k;id=Math.floor(id/k);return r});
 const encode=v=>{let a=0,s=1;for(let i=0;i<mods.length;i++){a+=((v[i]%mods[i]+mods[i])%mods[i])*s;s*=mods[i]}return a};
 const vec=Array.from({length:size},(_,i)=>decode(i));
 const add=vec.map(a=>Uint16Array.from(vec,b=>encode(a.map((x,j)=>x+b[j]))));
 const neg=vec.map(a=>encode(a.map(x=>-x)));
 const h=split?encode([0,0,0,1]):encode([0,2,0]);
 const bits=Array.from({length:size},(_,i)=>1n<<BigInt(i)),full=(1n<<BigInt(size))-1n;
 const q=vec.map(a=>[a[0],a[1]%2,a[2]]),qid=q.map(([a,b,j])=>a+2*b+4*j);
 const qadd=Array.from({length:4*c},(_,a)=>Array.from({length:4*c},(_,b)=>((a^b)&3)+4*((Math.floor(a/4)+Math.floor(b/4))%c)));
 const charQ=vec.map((a,i)=>{let mask=0;for(let k=1;k<8;k++)if(q[i].reduce((s,t,j)=>s+t*((k>>j)&1),0)%2)mask|=1<<(k-1);return mask});
 let P=1n,s=0;for(let i=0;i<m-2;i++){s=add[s][h];P|=bits[s]}
 function extend(seen,t){let nxt=seen;for(let i=0;i<size;i++)if(seen&bits[i])nxt|=bits[add[i][t]];return nxt}
 function check(seen){let v=127;for(let i=0;i<size;i++)if(!(seen&bits[i]))v&=charQ[i];return v}
 function minblock(L){let dist=Array(4*c).fill(1000);for(let t of L){let v=qid[t],next=dist.slice();next[v]=1;for(let k=0;k<dist.length;k++)if(dist[k]<1000){let z=qadd[k][v];next[z]=Math.min(next[z],dist[k]+1)}dist=next;}return dist[0]}
 return {size,vec,add,neg,h,bits,full,qid,P,extend,check,minblock};
}
function exhaustive(c,m,split){
 const {size,add,neg,bits,full,qid,P,extend,check}=model(c,m,split);
 let res={c,m,split,nodes:0,leaves:0,atoms:0,nonminimal:0,holes:0,counterQ:0},L=[];
 function rec(start,seen,total){
  res.nodes++;if(L.length===c+2){res.leaves++;if(qid[total]===0){res.atoms++;return}res.nonminimal++;
   if(seen===full)return;res.holes++;if(!check(seen))res.counterQ++;return;
  }
  for(let t=start;t<size;t++){if(seen&bits[neg[t]])continue;L.push(t);rec(t,extend(seen,t),add[total][t]);L.pop()}
 }
 rec(1,P,0);return res;
}
function sampled(c,m,split,trials=15000){
 const {size,vec,add,neg,h,bits,full,qid,P,extend,check,minblock}=model(c,m,split);
 let res={c,m,split,trials,completed:0,atom:0,nonminimal:0,holes:0,minBlock:{},holeMinBlock:{},counter:0};
 let seed=(0x1234abcd^(c<<16)^(m<<8)^(split?1:0))>>>0,rand=n=>{seed^=seed<<13;seed^=seed>>>17;seed^=seed<<5;return (seed>>>0)%n};
 for(let round=0;round<trials;round++){
  let L=[],seen=P,total=0,bias=[0,25,50,75,90][round%5];
  while(L.length<c+2){let t=0;for(let k=0;k<24;k++){let u=L.length&&rand(100)<bias?L[rand(L.length)]:1+rand(size-1);if(!(seen&bits[neg[u]])){t=u;break}}
   if(!t){let valid=[];for(let i=1;i<size;i++)if(!(seen&bits[neg[i]]))valid.push(i);if(!valid.length)break;t=valid[rand(valid.length)]}
   seen=extend(seen,t);L.push(t);total=add[total][t];
  }
  if(L.length!==c+2)continue;res.completed++;if(qid[total]===0){res.atom++;continue}res.nonminimal++;let k=minblock(L);if(k===1000)throw Error("D");res.minBlock[k]=(res.minBlock[k]||0)+1;
  if(seen===full)continue;res.holes++;res.holeMinBlock[k]=(res.holeMinBlock[k]||0)+1;
  if(!check(seen)){res.counter++;res.counterexample={T:L.map(i=>vec[i]),sum:vec[total],minBlock:k,missing:vec.filter((a,i)=>!(seen&bits[i]))};break}
 }
 return res;
}
const exhaustiveResults=[exhaustive(4,2,true),exhaustive(4,2,false)];
const sampleResults=[sampled(6,3,true),sampled(6,3,false),sampled(8,2,false),sampled(8,4,false),sampled(12,3,false),sampled(12,2,false)];
console.log(JSON.stringify({exhaustiveResults,sampleResults},null,2));
