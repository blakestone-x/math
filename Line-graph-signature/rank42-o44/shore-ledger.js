"use strict";
const ceil=(a,b)=>Math.ceil(a/b),ordinary=44,R=19,mins={2:14,3:13,4:12,5:11},reached=[0,8,10];
for(const [d,t,want] of [[3,2,216],[3,3,1087],[5,3,813],[5,4,5614],[5,5,16612]]){
 const totalQ=d-t,totalS=R-totalQ;
 let all=0,fail=[];
function rec(O,D,S,Q,A,start){
if(!O){if(D||S||Q)return;if(A.length>(t===2?3:Math.max(1,t)))return;
let best=0;
for(const x of A){
const {o,b,s,q,tree}=x,n=(o+s)/2,m=(2*o+s-b)/2-q,a=4*n-m-1;
const k=q;
const shi=k+ceil(5*(a-3*k),19);
const amtExact=ceil(4*n-m,4); 
 
best+=tree?n:Math.max(shi,amtExact, q===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,38:11,49:14,53:15,57:16,64:18,68:19,72:20}[a]||0):0);
}
++all;if(best<20)fail.push(A);
return;}
if(A.length===(t===2?3:Math.max(1,t)))return;
for(let b=(t?Math.max(2,start):0);b<=D;b++){
if(A.length&&b===0)continue;
for(let o=1;o<=O;o++){
if((o-b)%2||o<b-2)continue;
const tree=(o===b-2);
if(!tree&&o<(mins[b]||6))continue;

for(let q=0;q<=Q;q++) {
if(q&&tree)continue;
for(let s=o%2;s<=Math.min(o,S);s+=2){
if(s<reached[q])continue;
if(s+q>(3*o-b)/2+b)continue;
const n=(o+s)/2,m=(2*o+s-b)/2-q;if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
rec(O-o,D-b,S-s,Q-q,[...A,{b,o,s,q,tree}],b);
}
}
}
}
}

 rec(ordinary-t,3*t,totalS,totalQ,[],0);
 if(all!==want||fail.length)throw Error(JSON.stringify({d,t,all,fail}));
 console.log(d,t,all,fail.length);
}
