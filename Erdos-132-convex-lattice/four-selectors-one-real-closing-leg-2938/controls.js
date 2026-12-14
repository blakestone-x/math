// Exact original twelve-site controls and rational range checks for 2938.
"use strict";
const assert=require("node:assert/strict");
const masks=[];
for(let z=0;z<64;z++){
 const A=Array.from({length:6},(_,j)=>j+1).filter(j=>z&(1<<(j-1)));
 if(A.length===4&&!A.some(j=>A.includes(j+1)&&A.includes(j+2)))masks.push(A.join(""));
}
assert.deepStrictEqual(masks.sort(),["1245","1246","1256","1346","1356","2356"]);
assert(1732n**2n<3n*1000n**2n);
assert((1000n*169n+1732n*13n+1000n)*10000n**2n>10673n**2n*169n*1000n);
assert(162n**2n+1732n*162n>1143n**2n-1000n**2n);
assert(1000n*1000n>32n*13n*2n*1143n);
assert(22n*1000n<524n*42n);
let fact=1n;for(let j=2n;j<=13n;j++)fact*=j;
assert(1571n**13n*(1n<<23n)<1000n**13n*fact);
console.log("original reversal roster, strict scale, and 23-bit sine remainder: pass");
const controls={
  "1246": {
    "S": [
      1,
      2,
      4,
      6
    ],
    "index": [
      746,
      973,
      938
    ]
  },
  "1256": {
    "S": [
      1,
      2,
      5,
      6
    ],
    "index": [
      806,
      1073,
      654
    ]
  },
  "1346": {
    "S": [
      1,
      3,
      4,
      6
    ],
    "index": [
      869,
      864,
      977
    ]
  },
  "1356": {
    "S": [
      1,
      3,
      5,
      6
    ],
    "index": [
      876,
      613,
      642
    ]
  }
};
const run=(function(params){
const F=1n<<96n,iv=(l,r=l)=>[l,r],Z=iv(0n),O=iv(F),min=a=>a.reduce((x,y)=>x<y?x:y),max=a=>a.reduce((x,y)=>x>y?x:y);
const fd=(a,b)=>a/b-(a%b<0n?1n:0n),cd=(a,b)=>-fd(-a,b),fr=(a,b)=>iv(fd(BigInt(a)*F,BigInt(b)),cd(BigInt(a)*F,BigInt(b)));
const add=(a,b)=>iv(a[0]+b[0],a[1]+b[1]),neg=a=>iv(-a[1],-a[0]),sub=(a,b)=>add(a,neg(b)),mul=(a,b)=>{const p=a.flatMap(x=>b.map(y=>x*y));return iv(fd(min(p),F),cd(max(p),F));},sq=a=>iv(a[0]<=0n&&a[1]>=0n?0n:fd(min(a.map(x=>x*x)),F),cd(max(a.map(x=>x*x)),F));
const sr=z=>{if(z<2n)return z;let x=1n<<BigInt(Math.ceil(z.toString(2).length/2));for(;;){const v=(x+z/x)>>1n;if(v>=x)return x;x=v;}};
const rt=a=>{if(a[0]<0n)throw Error("bad radicand");const x=a.map(z=>sr(z*F));return iv(x[0],x[1]+1n);};
const va=(a,b)=>[add(a[0],b[0]),add(a[1],b[1])],vn=a=>[neg(a[0]),neg(a[1])],vs=(a,b)=>va(a,vn(b)),vm=(a,b)=>[sub(mul(a[0],b[0]),mul(a[1],b[1])),add(mul(a[0],b[1]),mul(a[1],b[0]))],ln=a=>add(sq(a[0]),sq(a[1]));
const cpx=(t,N=10000)=>[fr(N*N-t*t,N*N+t*t),fr(2*t*N,N*N+t*t)];
const show=x=>x.map(v=>Number(v)/Number(F));const checks={};
for(const [label,{S,index}] of Object.entries(params)){
 let ang=[cpx(index[0])],step=1;for(let j=1;j<=6;j++)ang[j]=S.includes(j)?ang[0]:cpx(index[step++]);
 let a=[O,Z],P=[[Z,Z]],dirs=[];
 for(let j=0;j<7;j++){dirs.push(a);P.push(va(P[j],j%2?vn(a):a));if(j<6)a=vm(a,vm(ang[j+1],ang[j+1]));}
 const d=ln(vs(P[6],P[0])),dd=ln(vs(P[7],P[1])),q=sub(ang[0][0],rt(sub(d,sq(ang[0][1])))),q2=sq(q),Q=[mul(q,ang[0][0]),mul(q,ang[0][1])];
 const lt=(a,b)=>a[1]<b[0];
 if(!lt(dd,d)||!lt(fr(1000000,1143*1143),d)||!lt(d,fr(100000000,10673*10673))||!lt(mul(d,fr(1,169)),q2)||!lt(q2,mul(d,fr(162*162,1000000))))throw Error(label+" scale");
 for(const j of S){let h=vm(dirs[j-1],Q);if(j%2)h=vn(h);P.push(va(P[j],h));}
 const skip=new Set,parts=[O,d,q2];
 for(let j=0;j<7;j++)skip.add(j+":"+(j+1));
 skip.add("0:6");
 for(let i=0;i<S.length;i++)for(let k=-1;k<=1;k++)skip.add((S[i]+k)+":"+(8+i));
 let lowest=null,highest=null;
 for(let j=0;j<P.length;j++)for(let k=0;k<j;k++){
   if(skip.has(k+":"+j))continue;
   const u=ln(vs(P[j],P[k]));
   if(!lt(q2,u)||!lt(u,d))throw Error(label+" extra rank equality/invalid "+k+":"+j+" "+[show(q2),show(u),show(d)]);
   parts.push(u);if(!lowest||u[0]<lowest[0])lowest=u;if(!highest||u[1]>highest[1])highest=u;
 }
 parts.sort((a,b)=>a[1]<b[1]?-1:a[1]>b[1]?1:0);let n=0,R=-1n;
 for(const p of parts)if(R<p[0]){n++;R=p[1];}
 if(n<11)throw Error(label+" insufficient diverse lengths");
 checks[label]={retained:8,actualSelectors:4,unitFanContacts:8,onlyClosingLeg:"0:6",den:d.map(String),otherClosing:dd.map(String),q2:q2.map(String),strictOtherMin:lowest.map(String),strictOtherMax:highest.map(String),pairwiseDisjointIntervals:n};
}
return checks;
});
console.log(JSON.stringify(run(controls),null,2));
