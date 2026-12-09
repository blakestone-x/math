"use strict";
const strict={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,63:18,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29,108:30,109:30,110:30,112:31,113:31,114:31};


const c=a=>Math.ceil(5*a/19);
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

Object.assign(strict,{95:27,102:29,106:30,113:32,117:33,127:36,128:36,129:36});

Object.assign(strict,{54:16,58:17,76:22,87:25,98:28});


const specification={
 109:{
   target:31, bridge:[], cut:[[11,97,3,28],[14,94,4,27],[25,83,7,24],[43,65,12,19]],
   noncaps:[[40,11],[44,23]], necklace:[40,11,35,9,8,36,10],cross:[44,23,0,42,20,12]
 },
 120:{
   target:34,bridge:[],cut:[[11,108,3,31],[14,105,4,30],[25,94,7,27]],
   noncaps:[[44,12],[48,24]],necklace:[44,12,39,10,9,40,11],cross:[48,24,2,46,21,13]
 }
};
function partitionScore(A,d,k){
 let count=0,minimum=Infinity;
 function rec(S,h,lo,scoreSoFar){
  if(h===0){if(S===0){count++;minimum=Math.min(minimum,scoreSoFar);}return;}
  for(let x=lo;x*h<=S;x++)if(possible(x))rec(S-x,h-1,x,scoreSoFar+score(x));
 }
 rec(A-3+d-k,k,3,0);
 return [count,minimum];
}
function visitOmit(A,T,ks){
 const scores=[];
 for(let d=1;d<=3;d++)for(let k=1;k<=(d===3?2:1);k++){
  const result=partitionScore(A,d,k);
  if(!result[0]||result[1]<T)throw Error(JSON.stringify([A,T,d,k,result]));
  scores.push([d,k,...result]);
 }
 if(!eq(scores.map(v=>v[2]),ks))throw Error(JSON.stringify([A,scores,ks]));
 console.log("one-port omission",A,T,JSON.stringify(scores));
}
for(const a of [109,120]){
 const S=specification[a],T=S.target,bridge=[],cut=[],normal=[],missed=[],F=litcap(64);
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 if(!eq(bridge,S.bridge)||!eq(cut,S.cut.map(row=>row.slice(0,2))))
  throw Error(JSON.stringify([a,bridge,cut]));
 for(const [x,y,z,f] of S.cut){
  if(score(y+2)<f||z+f<T)throw Error(JSON.stringify([a,x,y,z,f]));
  if(x===25||x===43)visitOmit(x,z,x===25?[1,1,1,4]:[1,1,1,13]);
  else if(x===11?z!==3:x!==14||z!==4) throw Error(JSON.stringify([a,x,z]));
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const r=3*n-a,d=2*(a+1)-5*n,b=F.C[n][r];
  if(d===0){normal.push([n,r,"cubic"]);missed.push([n,r]);}
  else{
   if(b<0)throw Error(JSON.stringify([a,n,r,b]));
   normal.push([n,r,n-b]);if(n-b<T)missed.push([n,r]);
  }
 }
 if(!eq(missed,S.noncaps))throw Error(JSON.stringify([a,normal,missed]));
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),JSON.stringify(normal));
 const [n,r,N,R,B,outside,neck]=S.necklace;
 if(r!==3*n-a||N!==n-5||R!==r-2||F.B[N][R]!==B||n-1-B<T||
    outside!==n-4||outside!==4*(r-2)||n-1-(r-3)!==T||
    n-Math.floor(2*(r-1)/3)<T||neck!==r-1||3*neck+1!==T)
  throw Error(JSON.stringify([a,S.necklace,F.B[N][R]]));
 console.log("necklace and longer ring",a,JSON.stringify(S.necklace),T);
 const [n0,r0,d,n1,r1,b]=S.cross;
 if(r0!==3*n0-a||d!==2*(a+1)-5*n0||n1!==n0-2||r1!==r0-3||
    F.B[n1][r1]!==b||n1-b+1!==T)throw Error(JSON.stringify([a,S.cross,F.B[n1][r1]]));
 console.log("singleton cross",a,JSON.stringify(S.cross),T);
 strict[a]=T;
}
const want=[[1,1,1,34],[2,1,1,34],[2,2,53,34],[3,1,1,34],[3,2,53,34],[3,3,821,34]];
const reserve=[];
for(let d=1;d<=3;d++)for(let k=1;k<=d;k++)reserve.push([d,k,...partitionScore(123,d,k)]);
if(!eq(reserve,want))throw Error(JSON.stringify(reserve));
console.log("a123 bridge-mouth reserve",JSON.stringify(reserve));
