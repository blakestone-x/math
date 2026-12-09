"use strict";
const pending=[];
function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(25).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<25;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(40);
"use strict";
const ceil=(a,b)=>Math.ceil(a/b),Ord=40,R=25,mins={2:14,3:13,4:12,5:11},reached=[0,10,12,14,15,17,18];
for(const [d,t,z] of [[1,1,2],[3,0,3],[3,1,2],[3,2,1],[5,1,2],[5,2,1],[5,3,0],[5,4,0],[5,5,0],[7,3,0],[7,4,0],[7,5,0],[7,6,0],[7,7,0],[3,3,0]]){
  const totalQ=d-t,totalS=R-totalQ;
  let all=0,fail=[];
function rec(O,D,S,Q,A,start){
if(!O){if(D||S||Q)return;if(A.length>Math.max(1,Math.floor((3*t+4*z)/2)))return;
let best=0;
for(const x of A){
const {o,b,s,q,tree}=x,n=(o+s)/2,m=(2*o+s-b)/2-q,a=4*n-m-1;
const k=q;const rr=m-n+1;let f=Math.min(B[o][rr],Math.floor((o-1+rr)/5)); if(q&&rr===2&&o<=(q===1?13:12))f=Math.min(f,1); if(q>=2&&rr===3&&o<=(q>=3?19:18))f=Math.min(f,2); if(q>0&&o===18&&rr===6)f=Math.min(f,3);if(q>0&&o===22&&rr===5)f=Math.min(f,3);if(q>0&&o===24&&rr===7||q>=4&&o===25&&rr===7)f=Math.min(f,4);if(q>=3&&(o===32||o===33)&&rr===12&&b<=4)f=Math.min(f,7);if(q===2&&o===33&&b===3&&rr===14)f=Math.min(f,8);const ord=n-f;
const shi=k+ceil(5*(a-3*k),19);
const amtExact=ceil(4*n-m,4); 
 
best+=tree?n:Math.max(ord,shi,amtExact,q===1?Math.max(({29:9,56:16,60:17,67:19}[a]||0),(({26:8,30:9,34:10,38:11,41:12,45:13,49:14,53:15,57:16,60:17,68:19,71:20,72:20}[a-3]||-100)+1)):0, q===2&&s<22?(({34:10,38:11,45:13,49:14,53:15,57:16,64:18,67:19,68:19}[a-6]||-100)+2):0, q===4&&a===72?21:0, q===0?({15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,53:15,56:16,57:16,60:17,64:18,68:19,71:20,72:20,75:21,76:21}[a]||0):0);
}
++all;if(best<22)fail.push({A,best});
return;}
if(A.length===Math.max(1,Math.floor((3*t+4*z)/2)))return;
for(let b=(t||z?Math.max(2,start):0);b<=D;b++){
if(A.length&&b===0)continue;
for(let o=1;o<=O;o++){
if((o-b)%2||o<b-2)continue;
const tree=(o===b-2);if(!z&&o===1)continue;if(tree&&(z&&o<=3||t===2&&o<=2||t===3&&(o===2||o===3||o===1&&A.some(x=>x.o===1))))continue;if(!z&&t===3&&!tree&&o<=8)continue;if(!z&&(t===4||t===5)&&!tree&&o<=7)continue; if(!z&&tree&&o===1&&t<=5&&A.filter(a=>a.o===1).length>=(t===5?2:1))continue; if(!z&&tree&&t===4&&(o===1&&A.some(a=>a.o===2)||o===2&&A.some(a=>a.o===1)))continue;if(z&&!tree&&o===6)continue;if(z&&!tree&&o===7&&t<=1)continue;if(z&&t===2&&!tree&&o===b&&o<=8)continue;if(z&&t===2&&tree&&o===4)continue;
if(!tree&&o<(mins[b]||6))continue;

for(let q=0;q<=Q;q++) {
if(q&&tree)continue; if(q&&q!==totalQ&&totalQ!==2&&totalQ!==3)continue;
for(let s=o%2;s<=Math.min(o,S);s+=2){
if(s<reached[q])continue;if(!z&&t===4&&o===2&&s===0&&A.some(a=>a.o===2&&a.s===0))continue;
if(s+q>(3*o-b)/2+b)continue;
const n=(o+s)/2,m=(2*o+s-b)/2-q;if(B[o][m-n+1]<0||m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
rec(O-o,D-b,S-s,Q-q,[...A,{b,o,s,q,tree}],b);
}
}
}
}
}

  rec(Ord-t-2*z,3*t+4*z,totalS,totalQ,[],0);
  
  console.log("ledger",d,t,z,all,fail.length);for(const {A,best} of fail)pending.push({d,t,z,A,best});
}


const fixtures=new Set(),doubleRings=[];
for (const p of pending){
 if(p.best!==21||p.A.length!==2)throw Error(JSON.stringify(p));
 const a=p.A.find(z=>z.q===0);if(!a)throw Error(JSON.stringify(p));
 const {d,t,z}=p,{o,b,s}=a,r=1+(o-b)/2,n=(o+s)/2;
 if(o===12&&r===2&&t===0&&z===3){doubleRings.push(s);continue;}
 if(r===1&&(o===8&&t<=1||o===9&&t===1)){fixtures.add([o,r,t,z,s,n].join(","));continue;}
 if(r===3&&o===10&&s===6){fixtures.add([o,r,t,z,s,n-1].join(","));continue;}
 throw Error(JSON.stringify(p));
}
if(JSON.stringify(doubleRings)!==JSON.stringify([8,6]))throw Error(JSON.stringify(doubleRings));
const expect=["10,3,2,1,6,7","8,1,0,3,0,4","8,1,0,3,2,5","8,1,0,3,4,6","8,1,0,3,6,7","8,1,1,2,0,4","8,1,1,2,2,5","8,1,1,2,4,6","9,1,1,2,1,5","9,1,1,2,3,6"];
if(JSON.stringify([...fixtures].sort())!==JSON.stringify(expect))throw Error(JSON.stringify([...fixtures].sort()));
console.log("double-hexagon",doubleRings);
console.log("bounded literals",[...fixtures].sort());
