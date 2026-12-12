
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

Object.assign(strict,{115:32,116:32,117:32});
const stages=[
 [104,29,[],[[11,92],[14,89],[29,74],[48,55]],[34,33,31,29,29,29,29,28]],
 [118,33,[[11,107],[29,89],[44,74],[48,70],[59,59]],[[6,111],[11,106],[14,103],[17,100],[21,96],[25,92],[28,89],[29,88],[32,85],[36,81],[40,77],[43,74],[44,73],[47,70],[48,69],[51,66],[55,62],[58,59]],[39,37,35,33,33,33,33,33]],
 [119,33,[],[[11,107],[29,89],[44,74],[48,70]],[39,38,36,34,33,33,33,33,32]],
 [120,33,[],[],[39,37,35,33,33,33,33,33]],
 [121,33,[],[],[40,38,36,34,34,33,33,33]],
];
for(const [a,T,Ebridge,Ecut,Esub] of stages){
 const bridge=[],cut=[],sub=[];
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++)sub.push(n-(a===118?enhanced:C)[n][3*n-a]);
 if(!eq(bridge,Ebridge)||!eq(cut,Ecut)||!eq(sub,Esub)||sub.some((f,i)=>f<T&&(![104,119].includes(a)||i!==sub.length-1||f!==T-1)))
  throw Error(JSON.stringify([a,bridge,cut,sub]));
 strict[a]=T;
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.join(","));
}
for(const [a,n,m,r,N,R,omit,T] of [[104,42,63,22,40,19,12,29],[119,48,72,25,46,22,14,33]]){
 if(a!==4*n-m-1||r!==m-n+1||N!==n-2||R!==r-3||strong.B[N][R]!==omit||N-omit+1!==T)throw Error([a,n,r]);
 console.log("singleton-cross",a,n,r,N,R,omit,T);
}
const omitted = [
 [107,29,true],[29,8,true],[89,24,true],[44,12,true],[74,20,true],[48,13,true],[70,19,true],[59,16,true],
 [100,27,false],[21,6,false],[25,7,false],[29,8,false],[36,10,false],[40,11,false],[44,12,false],[48,13,false],[55,15,false],[59,16,false],[66,18,false],[70,19,false],[74,20,false],[85,23,false],[89,24,false]
];
for(const [A,T,isBridge] of omitted){
 let count=0,minimum=Infinity;
 for(let d=1;d<=3;d++)for(let k=1;k<=(isBridge?d:d===3?2:1);k++){
  function search(left,num,lo,value){
   if(num===0){if(!left){count++;minimum=Math.min(minimum,value);}return;}
   for(let x=lo;x*num<=left;x++)if(possible(x))search(left-x,num-1,x,value+score(x));
  }
  search(A-3+d-k,k,3,0);
 }
 if(!count||minimum!==T)throw Error([A,T,isBridge,count,minimum]);
 console.log(isBridge?"reserve":"omit",A,count,minimum);
}
