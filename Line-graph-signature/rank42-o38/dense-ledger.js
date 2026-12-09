"use strict";
// Induced ordinary-block caps and bounded shore profiles. No ambient graph enumeration.
function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(25).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<25;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(40);
"use strict";
let pending=[];
const ceil=(a,b)=>Math.ceil(a/b),Ord=38,R=22,mins={2:14,3:13,4:12,5:11},reached=[0,10,12,14,15,16,19];
for(const [d,t,z] of [[4,0,3],[6,1,2],[6,2,1]]){
  const totalQ=d-t,totalS=R-totalQ;
  let all=0,fail=[];
function rec(O,D,S,Q,A,start){
if(!O){if(D||S||Q)return;if(A.length>Math.max(1,Math.floor((3*t+4*z)/2)))return;
let best=0;
for(const x of A){
const {o,b,s,q,tree}=x,n=(o+s)/2,m=(2*o+s-b)/2-q,a=4*n-m-1;
const k=Math.min(q,4);const rr=m-n+1;let f=Math.min(B[o][rr],Math.floor((o-1+rr)/5)); if(t===0&&z===3&&!q&&rr===2&&o===12)f=Math.min(f,1);if(q&&rr===2&&o<=(q===1?13:12))f=Math.min(f,1); if(q>=2&&rr===3&&o<=(q>=3?19:18))f=Math.min(f,2);const ord=n-f;
const shi=k+ceil(5*(a-3*k),19);
const amtExact=ceil(4*n-m,4); 
 
best+=tree?n:Math.max(ord,shi,amtExact,q===1?({29:9,56:16,60:17,67:19}[a]||0):0, q===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,38:11,49:14,53:15,57:16,64:18,68:19}[a]||0):0);
}
++all;if(best<20)fail.push({A,best});
return;}
if(A.length===Math.max(1,Math.floor((3*t+4*z)/2)))return;
for(let b=(t||z?Math.max(2,start):0);b<=D;b++){
if(A.length&&b===0)continue;
for(let o=1;o<=O;o++){
if((o-b)%2||o<b-2)continue;
const tree=(o===b-2);if(tree&&(z&&o<=3||t===2&&o<=2||t===3&&(o===2||o===3||o===1&&A.some(x=>x.o===1))))continue;if(!z&&t===3&&!tree&&o<=8)continue;if(!z&&tree&&o===1)continue;if(z&&!tree&&o===6)continue;if(z&&!tree&&o===7&&t<=1)continue;if(z&&t===2&&!tree&&o===b&&o<=8)continue;if(z&&t===2&&tree&&o===4)continue;
if(!tree&&o<(mins[b]||6))continue;

for(let q=0;q<=Q;q++) {
if(q&&tree)continue; if(q&&q!==totalQ)continue;
for(let s=o%2;s<=Math.min(o,S);s+=2){
if(s<reached[q])continue;
if(s+q>(3*o-b)/2+b)continue;
const n=(o+s)/2,m=(2*o+s-b)/2-q;if(B[o][m-n+1]<0||m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
rec(O-o,D-b,S-s,Q-q,[...A,{b,o,s,q,tree}],b);
}
}
}
}
}

  rec(Ord-t-2*z,3*t+4*z,totalS,totalQ,[],0);
  
const actual=fail.map(({A,best})=> {if(A.length!==2||best!==19)throw Error(JSON.stringify(A));const small=A.find(x=>x.q===0),large=A.find(x=>x.q===totalQ);if(!small||!large||small.tree||small.o!==small.b)throw Error(JSON.stringify(A));return [small.o,t,z,small.s];}).sort((a,b)=>JSON.stringify(a).localeCompare(JSON.stringify(b)));
const expected=d===4?[[8,0,3,0],[8,0,3,2]]:t===1?[[8,1,2,0],[9,1,2,1]]:[];
if(JSON.stringify(actual)!==JSON.stringify(expected))throw Error(JSON.stringify({d,t,actual,expected}));
console.log("dense",d,t,z,all,JSON.stringify(actual));
}

