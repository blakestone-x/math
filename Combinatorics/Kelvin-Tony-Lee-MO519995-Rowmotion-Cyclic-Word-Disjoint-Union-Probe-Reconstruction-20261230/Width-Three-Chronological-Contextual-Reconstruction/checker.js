
"use strict";
function assert(x,s){if(!x)throw Error(s)}
function shape(a,b,c,D){return D?[a,b,...Array(c).fill(1)]:[a,b,c]}
function canon(a,b,c,D){let A=shape(a,b,c,D),T=Array.from({length:a},(_,j)=>A.filter(x=>x>j).length);return A.join(",")<T.join(",")?A.join(","):T.join(",")}
function F(a,b,c,D){let N=a+b+c,Q=a*b-b*(b+1)/2,K=D?Q+c*(N-c-2):Q+c*(N-c)-c*(c+1),num=D?6*c*(Q-a+1):c*(6*Q-3*a*(c+1)+(c+1)*(c+2));assert(num%6===0,"nonintegral");return [N,K,num/6]}
function rec(a,b,c,D){let i=0,j=0,l=0,w=[],d=Math.min(a-2,b-1,c),N=a+b+c,Lword=-1;for(let t=0;t<=N;t++){let sym=D?+(i>j)+ +(j>0&&(j>1||l===0))+ +(l>0):+(i>j)+ +(j>l)+ +(l>0);w.push(sym);let base=t<2?t:((t-2)%(d+1)===0?2:3);if(Lword<0&&sym!==base)Lword=t;if(Lword>=0&&t>=d+4)break;let p=i<a?i+1:0,q=i>j&&j<b?j+1:0,r=(D?j>0:j>l)&&l<c?l+1:0;i=Math.max(p,q,D?+(r>0):r);j=Math.max(q,D?+(r>0):r);l=r}
assert(w[0]===0&&w[1]===1&&w[2]===2&&w.slice(3,d+3).every(x=>x===3)&&w[d+3]!==3,"d");
assert(Lword>=0&&Lword<=N,"first departure");
if(c===d)assert(Lword===Math.min(a,b+1)+1,"generic");
if(D&&b===d+1&&c>d&&a>=d+3)assert(Lword===Math.min(a+1,c+3),"exception B");
return [d,Lword,w[d+3],w[d+4]]}
function main(B){let map=new Map(),counts=[0,0],collisions=0,distinct=0,comparisons=0;let sameD=[0,0,0];for(let D=0;D<=1;D++)for(let a=D?4:3;a<=B;a++)for(let b=2;b<=a;b++)for(let c=D?2:1;c<=(D?B:b);c++){counts[D]++;let f=F(a,b,c,D),z=rec(a,b,c,D),key=f.concat(z[0]).join(","),list=map.get(key)||[];for(let old of list){comparisons++;let [a0,b0,c0,D0]=old,can0=canon(a0,b0,c0,D0),can1=canon(a,b,c,D);if(can0!==can1){distinct++;sameD[D===D0?D:2]++;let z0=rec(a0,b0,c0,D0);if(z0.join(",")===z.join(","))throw Error("counterexample "+JSON.stringify([old,[a,b,c,D],f,z,z0]));}else collisions++}
list.push([a,b,c,D]);map.set(key,list)}
return {B,counts,shapes:counts[0]+counts[1],comparisons,transposePairs:collisions,nontransposeFDcollisions:distinct,split: sameD,unseparated:0}}
console.log(JSON.stringify(main(100)));

