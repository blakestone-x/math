// Node.js, no dependencies. Ledger entries are ordinary shore parameters, not host graphs.
"use strict";
const NEG=-999;
function feedbackCaps(){
  // C[o][r]: one cyclic block; B[o][r]: arbitrary cyclic blocks on at most o vertices.
  const C=Array.from({length:37},()=>Array(26).fill(NEG));
  const B=C.map(row=>row.slice());
  for(let o=0;o<=36;o++){
    C[o][0]=B[o][0]=0;
    for(let r=1;r<=25;r++){
      const boundaryCap=o-2*(r-1);
      const minimum=r===1?6:r===2?8:r===3?10:r===4?11:12;
      if(o>=minimum && boundaryCap>=2 && o>=({2:14,3:13,4:12,5:11}[boundaryCap]||0)){
        const simple=r<=2?1:r===3?2:r===5?3:Math.floor((2*r-2)/3);
        const doubled=r>=3&&o>=6&&B[o-6][r-2]>=0 ? 1+B[o-6][r-2] : NEG;
        C[o][r]=Math.max(simple,doubled);
      }
      if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);
      B[o][r]=C[o][r];
      for(let j=1;j<r;j++)for(let v=6;v<=o-6;v++)
        if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
    }
  }
  return B;
}
const B=feedbackCaps();
function floors(o,b,q){
  const r=1+(o-b)/2-q;
  return Math.min(B[o][r],Math.floor((o-1+r)/5));
}
const mu=[0,10,12,14,15,16,17,18];
const strict={15:5,18:6,19:6,22:7,26:8,30:9,38:11,49:14,53:15,57:16,64:18};
const rows=[
 ["10",1,0,3],["11",1,1,2],["30",3,0,3],["31",3,1,2],["32",3,2,1],
 ["33",3,3,0],["51",5,1,2],["52-independent",5,2,2],["52-adjacent",5,2,2],
 ["53",5,3,0],["54",5,4,0],["55",5,5,0],
 ["73",7,3,0],["73-dimer",7,3,1],["74",7,4,0],["75",7,5,0],["76",7,6,0],["77",7,7,0],
];
function ledger(id,d,t,k){
 const h=(57-d)/2, need=19, lost=d-t, unit=21-lost, raw=k>0,
   detached=id==="73-dimer",adjacent=id==="52-adjacent";
 const O=36-t-2*k-Number(detached), D=3*t+4*k-2*Number(adjacent)-3*Number(detached),
   removedOrdinaries=36-O-Number(detached), limit=raw?Math.floor(D/2):Math.max(1,t);
 let count=0, bad=new Map();
 function rec(o,b,s,q,lo,A,value){
  if(!o){if(b||q||(!raw&&s))return;
   const singleton=A.filter(([v])=>v===1).length, tree=A.filter(([v,c])=>v===c-2).length;
   if(id==="52-independent"&&singleton>1)return;
   if(!raw&&t===3&&singleton&&tree>1 || !raw&&t===4&&singleton>1)return;
   ++count;
   if(raw?value>h-need-k:value<need){
    let row=A.slice().sort((x,y)=>x[0]-y[0]||x[1]-y[1]||x[2]-y[2]||x[3]-y[3]);
    bad.set(JSON.stringify(row),row);
   }
   return;
  }
  if(A.length>=limit)return;
  for(let c=lo;c<=b;c++)for(let v=Math.max(1,c-2);v<=o;v++){
   if((v-c)%2)continue;
   const tree=v===c-2;
   if(tree&&(["10","11","30","31","51","73-dimer"].includes(id)&&v<=3 || ["32","52-adjacent"].includes(id)&&v<=2))continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[c]||6))continue;
   for(const e of q?[0,q]:[0]){
    const r=1+(v-c)/2-e;
    if(r<0||r>25||B[v][r]<0||e&&(r===0||v<mu[e]))continue;
    if(!e&&r===1&&(v<=7&&removedOrdinaries<=5 || adjacent&&v===6))continue;
    const f=floors(v,c,e);
    if(raw){rec(o-v,b-c,0,q-e,c,A.concat([[v,c,e,r]]),value+f);continue;}
    for(let u=v%2;u<=Math.min(s,v);u+=2){
     if(e&&u<mu[e]||u+e>(3*v+c)/2)continue;
     const n=(v+u)/2,m=(2*v+u-c)/2-e;
     if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
     const a=4*n-m-1, p=e===2?2:e?1:0;
     let best=Math.max(n-f, Math.ceil((a+1)/4), p+Math.ceil(5*(a-3*p)/19),!e?strict[a]||0:0);
     if(e===2&&(a-6===53||a-6===57))best=Math.max(best,2+strict[a-6]);
     if(tree)best=n;
     rec(o-v,b-c,s-u,q-e,c,A.concat([[v,c,e,r,u]]),value+best);
    }
   }
  }
 }
 rec(O,D,unit,lost,2,[],0);
 return {count,bad:[...bad.values()].sort((x,y)=>JSON.stringify(x).localeCompare(JSON.stringify(y)))};
}
const want={
 "30":[[[12,10,0,2],[18,2,3,6]],[[12,4,0,5],[18,8,3,3]],[[6,6,0,1],[24,6,3,7]]],
 "51":[[[12,4,0,5],[19,7,4,3]],[[13,5,0,5],[18,6,4,3]]],
 "52-independent":[[[6,6,0,1],[6,6,0,1],[18,2,3,6]]],
 "52-adjacent":[[[12,10,0,2],[18,2,3,6]],[[12,4,0,5],[18,8,3,3]]],
 "73":[[[1,3,0,0,1],[32,6,4,10,16]]],
 "73-dimer":[[[12,4,0,5],[18,6,4,3]]],
};
for(const [id,...v] of rows){
 const a=ledger(id,...v);
 if(!a.count||JSON.stringify(a.bad)!==JSON.stringify(want[id]||[]))throw Error(JSON.stringify([id,a]));
 console.log(id,a.count,JSON.stringify(a.bad));
}
const token=[[1,6,1],[2,6,1],[2,8,1],[3,10,2],[4,11,2],[5,12,3],[6,13,3]];
for(let r=7;r<=18;r++)token.push([r,2*r,Math.floor((2*r-2)/3)]);
function blockFails(o,r,cap,i=0,A=[],out=[]){
 if(!r){if(cap<0)out.push(A);return out;}
 for(let j=i;j<token.length;j++){
  const [z,v,c]=token[j];if(z<=r&&v<=o)blockFails(o-v,r-z,cap-c,j,A.concat([token[j]]),out);
 }
 return out;
}
for(const [o,r,cap,expected] of [[18,6,3,[[[1,6,1],[5,12,3]]]],[24,7,4,[[[1,6,1],[1,6,1],[5,12,3]]]]]){
 const out=blockFails(o,r,cap);
 if(JSON.stringify(out)!==JSON.stringify(expected))throw Error("block witnesses changed");
 console.log("block",o,r,cap,JSON.stringify(out));
}
if(B[12][4]!==2)throw Error("rank-four repair");

