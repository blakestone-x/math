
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

Object.assign(strict,{95:27,102:29,106:30,113:32,117:33,127:36,128:36,129:36});

Object.assign(strict,{54:16,58:17,76:22,127:36,128:36,129:36,130:36,131:36,132:36,133:36});
const stages=[
 [131,[[11,120]],[[11,119],[14,116],[21,109],[25,105],[32,98],[43,87],[65,65]],null,[48,52]],
 [132,[],[[11,120]],null,[53]],
 [133,[],[],null,[]],
 [134,[],[],null,[54]],
 [135,[],[],null,[]],
 [136,[],[],null,[]],
];
for(const [a,Ebridge,Ecut,Esub,allowed] of stages){
 const T=37,bridge=[],cut=[],sub=[],F=litcap(67);
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 const lo=Math.ceil((a+1)/3), missed=[];
 for(let n=lo;n<=Math.floor(2*(a+1)/5);n++){
  const r=3*n-a,b=F.C[n][r];
  if(2*(a+1)===5*n){sub.push(null);missed.push(n);}
  else {if(!Number.isInteger(b)||b<0)throw Error([a,n,r,b]);sub.push(n-b);if(n-b<T)missed.push(n);}
 }
 if(!eq(bridge,Ebridge)||!eq(cut,Ecut)||Esub&&!eq(sub,Esub)||!eq(missed,allowed))throw Error([a,bridge,cut,sub]);
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.map(v=>v===null?"cubic":v).join(","));
 if(a===131){
  const b=F.B[43][11];
  if(b!==10||48-1-b!==37||48-4!==4*11||3*12+1!==37)throw Error([a,b]);
  console.log("necklace",a,48,13,44,11,12,b,T);
 }
 const X={131:[52,25,50,22,14],132:[53,27,51,24,15],134:[54,28,52,25,16]}[a];
 if(X){
  const [n,r,N,R,b]=X,d=2*(a+1)-5*n;
  if(r!==3*n-a||N!==n-2||R!==r-3||F.B[N][R]!==b||N-b+1!==T||d<0||d>4)throw Error([a,X,d,F.B[N][R]]);
  console.log("cross",a,d,n,r,N,R,b,T);
 }
 strict[a]=T;
}
const omitted=[[120,33,true],[21,6,false],[25,7,false],[32,9,false],[43,12,false],[65,18,false]];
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

// Saturated simple leaf: weighted diamond (theta routes 1,3,3), with two outer ports.
(function verifySaturatedDiamond(){

const Q=[[0,1],[0,2],[2,3],[3,1],[0,4],[4,5],[5,1]];
const P=[3,4],A=Array.from({length:6},()=>[]);
Q.forEach(([v,w],i)=>{A[v].push(i);A[w].push(i);});
const ring=[ [0,2,3,1], [0,4,5,1], [0,2,3,1,5,4] ];
const ebit=(v,w)=>Q.findIndex(([x,y])=>x===v&&y===w||x===w&&y===v);
function exact(E,ports,separation){
 const Adj=Array(12).fill(0);for(const [v,w] of E){Adj[v]|=1<<w;Adj[w]|=1<<v;}
 const FULL=(1<<12)-1;
 for(let drop=0;drop<12;drop++)for(let miss=drop+1;miss<12;miss++){
 const full=FULL^(1<<drop);
  let M=full^(1<<miss),seen=0,edges=0,comps=0;
  for(let q=M;q;q&=q-1){const v=31-Math.clz32(q&-q);for(let Z=Adj[v]&M;Z;Z&=Z-1)edges++;
   if(seen>>v&1)continue;comps++;
   let T=1<<v;while(T){const w=T&-T;T^=w;if(seen&w)continue;seen|=w;T|=(Adj[31-Math.clz32(w)]&M)&~seen;}
  }
  if(edges!==2*(10-comps))continue;
 if(ports.every(v=>M>>v&1)){
  if(!separation)continue;
  let reach=0,Q=1<<ports[0];while(Q){let x=Q&-Q;Q^=x;if(reach&x)continue;reach|=x;Q|=Adj[31-Math.clz32(x)]&M&~reach;}if(reach>>ports[1]&1)continue;
 }
  let W=M;
  while(W){let chose=false;for(let q=W;q;q&=q-1){const x=q&-q,d=Adj[31-Math.clz32(x)]&W;
    if(d&&!(d&(d-1))){W^=x|d;chose=true;break;}}
   if(!chose)break;
  }
  if(!W)return true;
 }
 return false;
}
let n=0,fail=0,sep=0;
function solve(v,choices){
 if(v===6){
  const e=(h,i)=>choices[h]>>A[h].indexOf(i)&1;
  if(ring.some(R=>R.length+R.filter((v,i)=>e(v,ebit(v,R[(i+R.length-1)%R.length]))!==e(v,ebit(v,R[(i+1)%R.length]))).length<7))return;
  const E=Array.from({length:6},(_,j)=>[2*j,2*j+1]).concat(Q.map(([x,y],i)=>[2*x+e(x,i),2*y+e(y,i)]));
  const ports=P.map(v=>2*v+(choices[v]>>2&1));
  n++;
  if(!exact(E,ports,false)){if(exact(E,ports,true))sep++;else fail++;}
  return;
 }
 const deg=A[v].length+(P.includes(v)?1:0);
 for(let q=0;q<1<<deg;q++){if(q&1)continue;if(deg===3&&(q===0||q===7))continue;
  solve(v+1,choices.concat(q));}
}
solve(0,[]);
if(n!==73||sep!==1||fail)throw Error(JSON.stringify([n,sep,fail]));
console.log("diamond",n,n-sep,sep,fail);

})();
