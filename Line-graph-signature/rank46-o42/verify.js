function ordinary(max=36){
const inf=-999;const B=Array.from({length:max+1},()=>Array(25).fill(inf)), C=B.map(r=>r.slice());for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;for(let r=1;r<25;r++){
const deficit=o-2*(r-1);if(o>=(r===1?6:r===2?8:r===3?10:r===4?11:12)&&deficit>=2&&!(deficit===2&&o<14)&&!(deficit===3&&o<13)&&!(deficit===4&&o<12)&&!(deficit===5&&o<11)){
const simple=r===1||r===2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
const double=(r>=3&&o>=6&&B[o-6][r-2]>=0)?1+B[o-6][r-2]:inf;C[o][r]=Math.max(simple,double);}
if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];for(let i=1;i<r;i++)for(let v=6;v<=o-6;v++)if(C[v][i]>=0&&B[o-v][r-i]>=0)B[o][r]=Math.max(B[o][r],C[v][i]+B[o-v][r-i]);}}
return B;}
const B=ordinary(42);
"use strict";
const ceil=(a,b)=>Math.ceil(a/b),Ord=42,R=24,mins={2:14,3:13,4:12,5:11},reached=[0,10,12,14,15,17,18];
function score(x,d,t,z,star=false){const {o,b,s,q,tree}=x,n=(o+s)/2,m=(2*o+s-b)/2-q,a=4*n-m-1;
const k=q;const v1={26:8,30:9,34:10,38:11,49:14,53:15,57:16,68:19,71:20,72:20,75:21,37:11},v2={34:10,38:11,53:15,57:16,64:18,67:19,68:19,71:20,41:12,45:13,37:11}; const vir=q>0?Math.max(v1[a-3]?1+v1[a-3]:0,q>=2&&(!star||a-6!==67)&&v2[a-6]?2+v2[a-6]:0,q>=4&&a-12===60?21:0,q>=4&&a-12===64?22:0,q>=3&&a-9===68?22:0,q>=3&&a-9===49?17:0,q>=3&&a-9===45?16:0,q>=4&&a-12===49?18:0,q>=4&&a-12===45?17:0,q===4&&a-12===63?22:0,q===3&&a-9===67?22:0):0;const rr=m-n+1;let f=Math.min(B[o][rr],Math.floor((o-1+rr)/5)); if(d>=2&&t===0&&z===3&&!q&&rr===2&&o===12)f=Math.min(f,1);if(q&&rr===2&&o<=(q===1?13:12))f=Math.min(f,1); if(q>=2&&rr===3&&o<=(q>=3?19:18))f=Math.min(f,2);if(rr===6&&o===18&&(q===1&&s===10||q===2&&s===12))f=Math.min(f,3);if(rr===5&&o===22&&q===2&&s===12)f=Math.min(f,3);const ord=n-f;
const shi=k+ceil(5*(a-3*k),19);
const amtExact=ceil(4*n-m,4); 
 
return tree?n:Math.max(ord,shi,amtExact,vir,q===1?({29:9,56:16,60:17,67:19}[a]||0):0, q===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,38:11,49:14,53:15,57:16,64:18,68:19,33:10,37:11,41:12,45:13,56:16,60:17,71:20,72:20,75:21,76:21,52:15,63:18,78:22}[a]||0):0);}
function enumParts(O0,D0,S0,Q0,d,t,z,star=false){
 let count=0,minimum=Infinity,bad=[];
 const totalQ=d-t;
 const lim=Math.floor(D0/2)||1;
 function visit(O,D,S,Q,A,start){
  if(!O){if(D||S||Q)return;count++;const f=A.reduce((a,x)=>a+score(x,d,t,z,star),0);minimum=Math.min(minimum,f);if(f<22)bad.push({A,f});return;}
  if(A.length>=lim)return;
  for(let b=(t||z?Math.max(2,start):0);b<=D;b++){
if(A.length&&b===0)continue;
for(let o=1;o<=O;o++){
if((o-b)%2||o<b-2)continue;
const tree=(o===b-2);if(!z&&o===1)continue;if(z===3&&t===0&&tree&&o<=4)continue;if(tree&&(z&&o<=3||z&&t===1&&(o===4||o===5)||t===2&&o<=2||t===3&&(o===2||o===3||o===1&&A.some(x=>x.o===1))))continue;if(!z&&t===3&&!tree&&o<=8)continue;if(!z&&(t===4||t===5)&&!tree&&o<=7)continue; if(!z&&tree&&o===1&&t<=5&&A.filter(a=>a.o===1).length>=(t===5?2:1))continue; if(!z&&tree&&t===4&&(o===1&&A.some(a=>a.o===2)||o===2&&A.some(a=>a.o===1)))continue;if(z&&!tree&&o===6)continue;if(z&&!tree&&o===7&&t<=1)continue;if(z&&t===2&&!tree&&o===b&&o<=8)continue;if(z&&t===2&&tree&&o===4)continue;
if(!tree&&o<(mins[b]||6))continue;

for(let q=0;q<=Q;q++) {
if(q&&tree)continue; if(q&&q!==totalQ&&totalQ!==2||star&&q&&q!==2)continue;
for(let s=o%2;s<=Math.min(o,S);s+=2){
if(s<reached[q]||star&&q&&s!==22)continue;if(!z&&t===4&&o===2&&s===0&&A.some(a=>a.o===2&&a.s===0))continue;
if(s+q>(3*o-b)/2+b)continue;
const n=(o+s)/2,m=(2*o+s-b)/2-q;if(B[o][m-n+1]<0||m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
visit(O-o,D-b,S-s,Q-q,[...A,{b,o,s,q,tree}],b);
}
}
}
}
}

 visit(O0,D0,S0,Q0,[],t||z?2:0);return {count,minimum,bad};
}
function report(d,t,z,star){
 const q=d-t, R0=enumParts(42-t-2*z,3*t+4*z,24-q,q,d,t,z,star);
 let local=new Map(),repair=0,min=Infinity,fail=[];
 for(const {A,f} of R0.bad){
   if(d===4&&t===2&&z===0){
    let ok=false;
    for(let i=0;i<A.length;i++){
     const x=A[i];if((x.o-x.s)/2<=x.b)continue;
     const Y=enumParts(x.o-2,x.b+4,x.s,x.q,d,t,1,star);
     const gain=Y.minimum+A.filter((_,j)=>j!==i).reduce((s,y)=>s+score(y,d,t,0,star),0);
     if(Y.count&&gain>=22){ok=true;repair++;min=Math.min(min,gain);break;}
    }
    if(!ok)fail.push({A,f});continue;
   }
   if(d===2&&t<=1&&f===21){
    let hit=null;
    for(const x of A)if(!x.q){
     const {o,b,s}=x,r=1+(o-b)/2,n=(o+s)/2,p=(o-s)/2;
     if(!t&&o===16&&r===4&&(s===6||s===8)){hit=["analytic",o,r,t,z,s,n-2];break;}
     if(r===1&&((!t&&((o===8&&[0,2,4,6].includes(s))||(o===9&&[1,3,5].includes(s))||(o===10&&[0,2,4].includes(s))))||t===1&&((o===8&&[0,2,4].includes(s))||(o===9&&[1,3].includes(s))))){hit=["local",o,r,t,z,p,n,0];break;}
     if(r===3&&o===10&&s===6){hit=["local",o,r,t,z,p,n-1,10];break;}
     if(r===3&&o===11&&s===5&&t===1){hit=["local",o,r,t,z,p,n-1,11];break;}
     if(r===5&&o===12&&s===8&&!t){hit=["local",o,r,t,z,p,n-2,125];break;}
    }
    if(hit){local.set(hit.join(","),hit);continue;}
   }
   fail.push({A,f});
 }
 if(!R0.count||fail.length)throw Error(JSON.stringify({d,t,z,star,fail}));
 console.log(star?"star":"row",d,t,z,R0.count,R0.bad.length,repair,min===Infinity?"-":min);
 return [...local.values()];
}
const obligations=new Map();
const rows=[[2,0,3],[2,1,2],[2,2,1],[4,0,0],[4,1,0],[4,2,0],[4,3,0],[4,4,0],[6,2,0],[6,3,0],[6,4,0],[6,5,0],[6,6,0],[8,4,0],[8,5,0],[8,6,0],[8,7,0],[8,8,0]];
for(const a of rows)for(const req of report(...a,false))obligations.set(req.join(),req);
for(const a of [[2,0,3],[4,2,0],[6,4,0],[8,6,0]])for(const req of report(...a,true))obligations.set(req.join(),req);
for(const k of [...obligations.keys()].sort((a,b)=>a.localeCompare(b,"en",{numeric:true})))console.log(k);
