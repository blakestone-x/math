'use strict';
const c=a=>Math.ceil(5*a/19);
const g=a=>a===3?1:a===11?3:Math.ceil(5*(a+1)/19);
const old={18:6,33:10,37:11,52:15,56:16,67:19,71:20,94:26,113:31,128:35,132:36};
const score=a=>Math.max(g(a),old[a]||0);

function verifyFactor143(){
 const a=143,T=39;
 function feasible(A){
  for(let n=1;2*n<=A+1;n++){
   const m=4*n-A-1;
   if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
  }
  return false;
 }
 const bridge=[];
 for(let x=3;2*x<=a;x++){
  const y=a-x;
  if(!feasible(x)||!feasible(y)||g(x)+g(y)>=T)continue;
  if(score(x)+score(y)<T)throw Error(['bridge',x,y]);
  bridge.push([x,y]);
 }
 let dual=0;
 const square=[];
 for(let x=4;2*x<=a-1;x++){
  const y=a-1-x;
  if(!feasible(x)||!feasible(y)||g(x)+g(y)>=T)continue;
  if(c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y)){dual++;continue;}
  if(x!==11||3+g(y+2)<T)throw Error(['cut',x,y]);
  square.push([x,y]);
 }
 if(JSON.stringify(bridge)!=='[[11,132]]'||dual!==10||JSON.stringify(square)!=='[[11,131]]')
  throw Error([bridge,dual,square]);
 // Original triangle-free subcubic block cap (C: one block; B: union of blocks).
 const maxN=Math.floor(2*(a+1)/5),maxR=3*maxN-a;
 const C=Array.from({length:maxN+1},()=>Array(maxR+1).fill(-999)),B=C.map(row=>row.slice());
 for(let o=0;o<=maxN;o++){
  B[o][0]=C[o][0]=0;
  for(let r=1;r<=maxR;r++){
   const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
   if(o>=min){
    const base=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
    C[o][r]=Math.max(base,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);
   }
   if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);
   B[o][r]=C[o][r];
   for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)
    if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
  }
 }
 const forest=[];
 for(let n=Math.ceil((a+1)/3);n<=maxN;n++){
  const r=3*n-a,b=C[n][r];
  if(!Number.isInteger(b)||b<0||n-b<T)throw Error(['subcubic',n,r,b]);
  forest.push(n-b);
 }
 if(forest.join()!=='47,46,44,42,40,40,39,39,39,39')throw Error(forest);
 console.log('factor',a,T,JSON.stringify(bridge),dual,JSON.stringify(square),forest.join(','));
}

function splits(k,total,lo,T,exp){
 let tuples=0,rawDeficits=0,minimum=Infinity;
 function rec(k,total,lo,literal,raw){
  if(!k){
   if(total)return;
   tuples++;rawDeficits+=(raw<T);
   minimum=Math.min(minimum,literal);
   if(literal<T)throw Error([k,total,lo,literal,raw,T]);
   return;
  }
  for(let a=lo;k*a<=total;a++)rec(k-1,total-a,a,literal+score(a),raw+g(a));
 }
 rec(k,total,lo,0,0);
 if(!tuples||rawDeficits!==exp||minimum!==T)throw Error([k,total,lo,T,tuples,rawDeficits,minimum]);
 console.log('splits',k,total,lo,tuples,rawDeficits,minimum);
}

verifyFactor143();
splits(2,142,13,39,10);
splits(3,141,14,39,21);
splits(2,131,14,36,3);
