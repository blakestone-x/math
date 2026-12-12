// Node.js, no dependencies. Ledger entries are ordinary shore parameters, not host graphs.
"use strict";
const NEG=-999;
function feedbackCaps(){
  // C[o][r]: one cyclic block; B[o][r]: arbitrary cyclic blocks on at most o vertices.
  const C=Array.from({length:39},()=>Array(26).fill(NEG));
  const B=C.map(row=>row.slice());
  for(let o=0;o<=38;o++){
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

function triples(m) {
 let slack=Infinity;
 for(let e=0;e<=2*m-1;e++){
  const k=Math.floor(2*e/m),p=2*e-k*m;
  const choose2=x=>x*(x-1)/2;
  const independent=m*(m-1)*(m-2)/6-(m-2)*e+(m-p)*choose2(k)+p*choose2(k+1);
  const forbidden=Math.floor((4*m-2*e)/3)+(m===9?Math.floor(4*m/3):2*m);
  slack=Math.min(slack,independent-forbidden);
 }
 if(slack<=0)throw Error("triple count");
 console.log("triple",m,"minimum surplus",slack);
}
triples(9);triples(10);
const reach=[0,10,12,14,15];
function row(d,t,z,special=false){
 const h=(58-d)/2, j=d-t, raw=z>0;
 const O=(special?34:38-t)-2*z, D=(special?6:3*t)+4*z, S=20-j;
 const cmax=D ? Math.floor(D/2) : 1;
 let count=0,worst=raw?-1:Infinity,exception=0;
 function rec(O,D,S,Q,A,lower) {
  if(!O){
   if(D||Q||(!raw&&S))return;
   let sum=0;
   for(const [o,b,q,s] of A){
    const r=1+(o-b)/2-q;
    let f=floors(o,b,q);
    if(q&&r===2&&o<=12)f=Math.min(f,1);
    if(q===2&&r===3&&o<=18 || q===3&&r===3&&o<=19)f=Math.min(f,2);
    if(raw){
     if(t===0&&d===2&&q===0&&r===2&&o===12)f=Math.min(f,1);
     sum+=f; continue;
    }
    const n=(o+s)/2,m=(2*o+s-b)/2-q,a=4*n-m-1,k=q===2?2:q?1:0;
    const lit=q===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,53:15,57:16,68:19}[a]||0):0;
    const one=q>0?({29:9,56:16,60:17}[a]||0):0;
    sum+=Math.max(n-f,o===b-2?n:0,Math.ceil((a+1)/4),k+Math.ceil(5*(a-3*k)/19),lit,one);
   }
   if(!raw&&sum<19&&d===6&&t===3&&JSON.stringify(A)==='[[1,3,0,1],[34,6,3,16]]'){exception++;return;}
   count++;worst=raw?Math.max(worst,sum):Math.min(worst,sum);return;
  }
  if(A.length>=cmax || !raw&&t<=1&&A.length)return;
  for(let b=lower;b<=D;b++)for(let o=Math.max(1,b-2);o<=O;o++){
   if((o-b)%2)continue;
   const tree=o===b-2;
   if(tree&&(raw&&o<=3||!raw&&t===2&&o<=2||!raw&&t===3&&(o===2||o===3||o===1&&A.some(x=>x[0]===1))))continue;
   if(!tree&&o<({2:14,3:13,4:12,5:11}[b]||6))continue;
   for(let q=0;q<=Q;q++){
    if(q&&q!==j||o<reach[q]||q&&tree)continue;
    const r=1+(o-b)/2-q;if(r<0||r>25||B[o][r]<0)continue;
    if(raw){
      if(!q&&r===1&&(o===6||t===1&&o===7))continue;
      rec(O-o,D-b,0,Q-q,A.concat([[o,b,q,0]]),b);continue;
    }
    if(t===3&&!tree&&!q&&o<=8)continue;
    for(let s=o%2;s<=Math.min(S,o);s+=2){
     if(s<reach[q]||s+q>(3*o+b)/2)continue;
     const n=(o+s)/2,m=(2*o+s-b)/2-q;
     if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
     rec(O-o,D-b,S-s,Q-q,A.concat([[o,b,q,s]]),b);
    }
   }
  }
 }
 rec(O,D,S,j,[],2);
 if(!count || raw&&worst>h-19-z || !raw&&worst<19)throw Error(JSON.stringify([d,t,z,special,count,worst,exception]));
 console.log(d,t,z,special?"singleton":"standard",count,worst,exception);
}
for(const a of [[0,0,3],[2,0,3],[2,1,2],[2,2,1],[4,1,2],[4,2,0],[4,3,0],[4,4,0],[6,3,0],[6,3,1,true],[6,4,0],[6,5,0],[6,6,0]])row(...a);
