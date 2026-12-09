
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

const {C}=four(60), strong=four(60,true), enhanced=strong.C, c=a=>Math.ceil(5*a/19);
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


Object.assign(strict,{92:26,99:28,103:29,110:31,114:32,124:35,125:35,126:35,127:35,128:35,129:35});
const stages=[
 [36,11,[[11,25]],[[11,24]],[11,11],null],
 [47,14,[],[[11,35],[14,32]],[15,14,14,13],[19,10,17,7,4]],
 [51,15,[],[[11,39]],[16,15,15],null],
 [62,18,[],[[11,50]],[20,19,18,18,17],[25,13,23,10,6]],
 [69,20,[[11,58]],[[11,57],[14,54],[25,43]],[22,20,20,20,null],[28,15,26,12,7]],
 [73,21,[],[[11,61],[14,58]],[24,22,21,21,21],null],
 [80,23,[],[[11,68],[14,65],[21,58],[25,54]],[26,25,23,23,23,22],[32,16,30,13,8]],
 [84,24,[],[[11,72],[25,58]],[27,25,24,24,24,null],[34,18,32,15,9]],
 [91,26,[],[[11,79],[14,76],[25,65],[32,58]],[30,28,26,26,26,26],null],
];
for(const [a,T,Ebridge,Ecut,Esub,X] of stages){
 const bridge=[],cut=[],sub=[],F=litcap(54);
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const r=3*n-a,w=F.C[n][r];
  if(2*(a+1)===5*n)sub.push(null);
  else {if(!Number.isInteger(w)||w<0)throw Error([a,n,r,w]);sub.push(n-w);}
 }
 if(!eq(bridge,Ebridge)||!eq(cut,Ecut)||!eq(sub,Esub)||sub.some((f,j)=>(f===null||f<T)&&(!X||j!==sub.length-1)))throw Error([a,bridge,cut,sub]);
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.map(v=>v===null?"cubic":v).join(","));
 if(X){
 const [n,r,N,R,b]=X,d=2*(a+1)-5*n;
 if(r!==3*n-a||N!==n-2||R!==r-3||F.B[N][R]!==b||N-b+1!==T||d<0||d>2)throw Error([a,X,d,F.B[N][R]]);
 console.log("cross",a,d,n,r,N,R,b,T);
 }
 strict[a]=T;
}

const omitted=[[25,7,true,[[2,2,11,11]]],[58,16,true,[]],[25,7,false,[]],[21,6,false,[]],[32,9,false,[]]];
for(const [A,T,br,Ebad] of omitted){
 let count=0,minimum=Infinity,bad=[];
 for(let d=1;d<=3;d++)for(let k=1;k<=(br?d:d===3?2:1);k++){
  function rec(left,h,lo,f,Q){
   if(!h){if(!left){count++;minimum=Math.min(minimum,f);if(f<T)bad.push([d,k,...Q]);}return;}
   for(let x=lo;x*h<=left;x++)if(possible(x))rec(left-x,h-1,x,f+score(x),Q.concat(x));
  }
  rec(A-3+d-k,k,3,0,[]);
 }
 if(!count||!eq(bad,Ebad)||minimum!==(Ebad.length?T-1:T))throw Error([A,T,minimum,count,bad]);
 console.log(br?"reserve":"omit",A,count,minimum,JSON.stringify(bad));
}
