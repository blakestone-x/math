
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,112:31,113:31,114:31};


// Kernel feedback caps for simple triangle-free subcubic graphs.
function four(max,properLiteral=false){
 const C=Array.from({length:max+1},()=>Array(34).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<33;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
 if(o>=min&&(!properLiteral||3*o-2*(o+r-1)>=1)){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);}
 if(properLiteral&&o===6&&r===3)C[o][r]=Math.min(C[o][r],1);
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

const {C}=four(64), strong=four(64,true), enhanced=strong.C, c=a=>Math.ceil(5*a/19);
function possible(a){for(let n=1;2*n<=a+1;n++){
 const m=4*n-a-1;
 if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
}return false;}
const score=a=>Math.max(c(a),strict[a]||0);
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);

Object.assign(strict,{115:32,116:32,117:32});

Object.assign(strict,{29:9,40:12,44:13,48:14,59:17,74:21,85:24,89:25,100:28,104:29,111:31,118:33,119:33,120:33,121:33});

Object.assign(strict,{55:16,66:19,70:20,77:22,81:23,88:25,96:27,107:30,121:34,122:34,123:34,124:34,125:34});
function litcap(max,K=0){
 const C=Array.from({length:max+1},()=>Array(35).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<34;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1)),a=3*o-r;
 if(o>=min&&3*o-2*(o+r-1)>=1){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.min(Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999),(strict[a]||0)>0&&a!==K?o-strict[a]:999);}
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

Object.assign(strict,{36:11,47:14,51:15,62:18,69:20,73:21,80:23,84:24,91:26,92:26,99:28,103:29,110:31,114:32,124:35,125:35,126:35,127:35,128:35,129:35});
const stages=[
 [95,27,[],[[11,83]],[31,30,28,27,27,27,26],[38,19,36,16,10]],
 [102,29,[],[[11,90],[14,87],[25,76],[43,58]],[33,31,29,29,29,29,28],[41,21,39,18,11]],
 [106,30,[],[[11,94]],[35,33,31,30,30,30,30],null],
 [113,32,[],[[11,101],[14,98],[25,87],[54,58]],[37,36,34,32,32,32,32,31],[45,22,43,19,12]],
 [117,33,[],[[11,105],[58,58]],[38,36,34,33,33,33,33,32],[47,24,45,21,13]],
 [127,36,[[11,116]],[[6,120],[11,115],[14,112],[17,109],[21,105],[25,101],[28,98],[32,94],[39,87],[43,83],[50,76],[54,72],[58,68],[61,65]],[42,40,38,36,36,36,36,36,35],[51,26,49,23,14]],
 [128,36,[],[[11,116]],[42,41,39,37,36,36,36,36,35],[51,25,49,22,14]],
 [129,36,[],[],[42,40,38,36,36,36,36,36,null],[52,27,50,24,15]],
];
for(const [a,T,Ebridge,Ecut,Esub,X] of stages){
 const bridge=[],cut=[],sub=[],F=litcap(64);
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const r=3*n-a,b=F.C[n][r];
  if(2*(a+1)===5*n)sub.push(null);
  else {if(!Number.isInteger(b)||b<0)throw Error([a,n,r,b]);sub.push(n-b);}
 }
 if(!eq(bridge,Ebridge)||!eq(cut,Ecut)||!eq(sub,Esub)||sub.some((f,j)=>(f===null||f<T)&&(!X||j!==sub.length-1)))throw Error([a,bridge,cut,sub]);
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.map(v=>v===null?"cubic":v).join(","));
 if(X){
  const [n,r,N,R,b]=X,d=2*(a+1)-5*n;
  if(r!==3*n-a||N!==n-2||R!==r-3||F.B[N][R]!==b||N-b+1!==T||d<0||d>3)throw Error([a,X,d,F.B[N][R]]);
  console.log("cross",a,d,n,r,N,R,b,T);
 }
 strict[a]=T;
}
const omitted=[
 [116,32,true],
 [25,7,false],[43,12,false],[54,15,false],[58,16,false],
 [109,30,false],[21,6,false],[98,27,false],[32,9,false],[39,11,false],[50,14,false],[65,18,false],
];
for(const [A,T,br] of omitted){
 let count=0,minimum=Infinity;
 for(let d=1;d<=3;d++)for(let k=1;k<=(br?d:d===3?2:1);k++){
  function rec(left,h,lo,f){
   if(!h){if(!left){count++;minimum=Math.min(minimum,f);}return;}
   for(let x=lo;x*h<=left;x++)if(possible(x))rec(left-x,h-1,x,f+score(x));
  }
  rec(A-3+d-k,k,3,0);
 }
 if(!count||minimum!==T)throw Error([A,T,minimum,count]);
 console.log(br?"reserve":"omit",A,count,minimum);
}
