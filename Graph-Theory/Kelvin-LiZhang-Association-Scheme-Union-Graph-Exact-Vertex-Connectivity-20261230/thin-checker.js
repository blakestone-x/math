// Exact finite corroboration in thin abelian schemes (not a proof).
"use strict";
let results=[];
for(let [name,n,op] of Array.from({length:7},(_,i)=>{let n=i+4;return ["Z"+n,n,(a,b)=>(a+b)%n]}).concat([["F2^3",8,(a,b)=>a^b],["Z3^2",9,(a,b)=>((a%3+b%3)%3)+3*((Math.floor(a/3)+Math.floor(b/3))%3)]])){
let full=(1<<n)-1,inv=Array.from({length:n},(_,a)=>Array.from({length:n},(_,i)=>i).find(b=>op(a,b)===0)),pop=x=>{let t=0;while(x){x&=x-1;t++}return t},members=x=>Array.from({length:n},(_,i)=>i).filter(i=>x>>i&1),subgroups=[];
for(let h=1;h<=full;h+=2){let a=members(h);if(a.every(x=>a.every(y=>(h>>op(x,y))&1)))subgroups.push(h)}
let graphs=0,frags=0,atoms=0,eq=0,proper=0;
for(let s=2;s<=full;s+=2){if(s===full-1)continue;let sm=members(s);if(sm.some(x=>!(s>>inv[x]&1)))continue;let adj=Array.from({length:n},(_,x)=>sm.reduce((z,y)=>z|1<<op(x,y),0));let reached=1;while(true){let nr=reached;for(let x of members(reached))nr|=adj[x];if(nr===reached)break;reached=nr;}if(reached!==full)continue;graphs++;
let best=n,amin=n,at=[];const nb=a=>members(a).reduce((z,x)=>z|adj[x],0)&(full^a);
for(let a=1;a<full;a++){let ne=nb(a);if((a|ne)===full)continue;frags++;let k=pop(ne),sz=pop(a);if(k<best||k===best&&sz<amin){best=k;amin=sz;at=[a];}else if(k===best&&sz===amin)at.push(a);}
let mb=n;for(let h of subgroups){let ne=nb(h);if((h|ne)!==full)mb=Math.min(mb,pop(ne));}if(mb!==best)throw Error("formula");
for(let a of at){atoms++;let x0=members(a)[0],h=members(a).reduce((z,x)=>z|1<<op(inv[x0],x),0);if(!subgroups.includes(h))throw Error("atom not coset");let b=nb(a);if(members(b).some(x=>members(h).some(y=>!(b>>op(x,y)&1))))throw Error("boundary not union");if(pop(a)>1)proper++;}
const d=pop(s);
if(best < (d===3 ? 3 : 2*Math.floor(d/3)+2)) throw Error("rounded bound");
const partition=at.reduce((u,a)=>{if(u&a)throw Error("overlapping atoms");return u|a},0);
if(partition!==full)throw Error("atom cover");
if(3*best<2*(d+1))throw Error("bound");
if(3*best===2*(d+1)){
  eq++;
  for(const a of at){
    const b=nb(a), target=(a|b);
    if(pop(b)!==2*pop(a))throw Error("equality quotient degree");
    for(const x of members(a)) if(adj[x] !== (target^(1<<x)))throw Error("equality non-clique");
  }
}
}results.push({name,graphs,frags,atoms,proper,eq,subgroups:subgroups.length})
}
console.log(JSON.stringify(results,null,2));
