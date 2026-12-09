
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,112:31,113:31,114:31};


// Kernel feedback caps for simple triangle-free subcubic graphs.
function four(max,properLiteral=false){
 const C=Array.from({length:max+1},()=>Array(30).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<29;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
 if(o>=min&&(!properLiteral||3*o-2*(o+r-1)>=1)){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);}
 if(properLiteral&&o===6&&r===3)C[o][r]=Math.min(C[o][r],1);
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

const {C}=four(53), strong=four(53,true), enhanced=strong.C, c=a=>Math.ceil(5*a/19);
function possible(a){for(let n=1;2*n<=a+1;n++){
 const m=4*n-a-1;
 if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
}return false;}
const score=a=>Math.max(c(a),strict[a]||0);
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);



const stages=[
 [29,9,[[11,17]],[9,9,8]],
 [40,12,[[11,28]],[13,12,12]],
 [44,13,[[11,32]],[14,13,13,12]],
 [48,14,[[11,36]],[15,14,14]],
 [59,17,[[11,47]],[19,18,17,17,16]],
 [74,21,[[11,62]],[24,23,21,21,21,20]],
 [85,24,[[11,73],[14,70]],[28,26,24,24,24,24]],
 [89,25,[[11,77]],[29,28,26,25,25,25,24]],
];
const cross={29:[12,7,10,4,2],44:[18,10,16,7,4],59:[24,13,22,10,6],74:[30,16,28,13,8],89:[36,19,34,16,10]};
for(const [a,T,Ecut,Esub] of stages){
 const bridge=[],cut=[],sub=[];
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++)
  sub.push(n-([40,48,85].includes(a)?enhanced:C)[n][3*n-a]);
 if(bridge.length||!eq(cut,Ecut)||!eq(sub,Esub)||sub.some((f,i)=>f<T&&(!cross[a]||i!==sub.length-1||f!==T-1)))
  throw Error(JSON.stringify([a,bridge,cut,sub]));
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.join(","));
 if(cross[a]){
  const [n,r,N,R,omit]=cross[a];
  if(4*n-(3*n/2)-1!==a||r!==n/2+1||N!==n-2||R!==r-3||strong.B[N][R]!==omit||N-omit+1!==T)
   throw Error([a,n,r]);
  console.log("singleton-cross",a,n,r,N,R,omit,T);
 }
 strict[a]=T;
}
