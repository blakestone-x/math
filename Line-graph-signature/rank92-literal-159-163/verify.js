
"use strict";
const INF = 1000000000;
const minCut={2:14,3:13,4:12,5:11};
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
 const C=Array.from({length:max+1},()=>Array(44).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<43;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1)),a=3*o-r;
 if(o>=min&&3*o-2*(o+r-1)>=1){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.min(Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999),(strict[a]||0)>0&&a!==K?o-strict[a]:999);}
 if(o===10&&r===5)C[o][r]=Math.min(C[o][r],2);
 if(o===20&&r===10)C[o][r]=Math.min(C[o][r],5);
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}

Object.assign(strict,{36:11,47:14,51:15,62:18,69:20,73:21,80:23,84:24,91:26,92:26,99:28,103:29,110:31,114:32,124:35,125:35,126:35,127:35,128:35,129:35});

Object.assign(strict,{95:27,102:29,106:30,113:32,117:33,127:36,128:36,129:36});

Object.assign(strict,{54:16,58:17,76:22,127:36,128:36,129:36,130:36,131:36,132:36,133:36});

Object.assign(strict,{87:25,98:28,131:37,132:37,133:37,134:37,135:37,136:37});
function omit(A,br){
 let count=0,minimum=Infinity;for(let d=1;d<=3;d++)for(let k=1;k<=(br?d:d===3?2:1);k++){
  function rec(left,h,lo,f){if(!h){if(!left){count++;minimum=Math.min(minimum,f);}return;}for(let x=lo;x*h<=left;x++)if(possible(x))rec(left-x,h-1,x,f+score(x));}
  rec(A-3+d-k,k,3,0);
 }
 return [count,minimum];
}

Object.assign(strict,{72:21,83:24,94:27,105:30,109:31,120:34,134:38,135:38,136:38,137:38,138:39,139:39,140:39,141:40,142:40,143:40,144:40,145:40,146:40,147:40,32:10,43:13,65:19,116:33});



Object.assign(strict,{79:23,90:26,101:29,112:32,145:41,146:41,147:41,148:41,149:41,150:41,151:41});


Object.assign(strict,{123:35,148:42,149:42,150:42,151:42,152:42,153:42,154:42});


Object.assign(strict,{61:18,86:25,97:28,108:31,119:34,130:37,152:43,153:43,154:43,155:43,156:43,157:43,158:43});


Object.assign(strict,{50:15,68:20,137:39,155:44,156:44,157:44,158:44,159:44,160:44,161:44,162:44});

const stages=[
 [57,17,[[11,46]],[[11,45,11],[14,42,14],[17,39,39],[21,35,21],[25,31,25],[28,28,-1]],[21,23]],
 [82,24,[[11,71]],[[6,75,0],[11,70,11],[14,67,14],[17,64,64],[21,60,21],[25,56,25],[28,53,53],[35,46,35],[39,42,39]],[30,31,33]],
 [93,27,[],[[11,81,11],[14,78,14],[17,75,75],[21,71,21],[25,67,25],[28,64,64],[39,53,39],[46,46,46]],[34,35,37]],
 [104,30,[],[[11,92,11],[14,89,14],[25,78,25],[28,75,75],[39,64,39]],[38,39,41,42]],
 [115,33,[],[[11,103,11],[14,100,14],[25,89,25],[39,75,39]],[42,43,46]],
 [126,36,[],[[11,114,11],[14,111,14],[25,100,25]],[46,47,50]],
 [159,45,[],[[11,147,11],[14,144,14],[25,133,25]],[58,59,63,64]],
 [160,45,[],[],[64]],[161,45,[],[],[64]],[162,45,[],[],[65]],[163,45,[],[],[]],
];
const cross={57:[[23,12,1,21,9,5]],82:[[33,17,1,31,14,8]],93:[[37,18,3,35,15,9]],
104:[[41,19,5,39,16,10],[42,22,0,40,19,11]],115:[[46,23,2,44,20,12]],126:[[50,24,4,48,21,13]],
159:[[63,30,5,61,27,17],[64,33,0,62,30,18]],160:[[64,32,2,62,29,18]],161:[[64,31,4,62,28,18]],162:[[65,33,1,63,30,18]]};
const neck={57:[21,6],82:[30,8],93:[34,9],104:[38,10],115:[42,11],126:[46,12],159:[58,15]};
const mix={82:[31,11],93:[35,12],104:[39,13],115:[43,14],126:[47,15],159:[59,18]};
function poorReserve(A,need,isBridge){
 let count=0,minimum=Infinity,bad=[];
 for(let d=1;d<=3;d++)for(let k=1;k<=(isBridge?d:d===3?2:1);k++){
  function rec(left,h,lo,z,f){if(!h){if(!left){count++;minimum=Math.min(minimum,f);if(f<need)bad.push([d,k,z,f]);}return;}
   for(let x=lo;x*h<=left;x++)if(possible(x))rec(left-x,h-1,x,z.concat(x),f+score(x));}
  rec(A-3+d-k,k,3,[],0);
 }return [count,minimum,bad];
}
for(const [a,T,Ebridge,Ecut,Esub] of stages){
 const bridge=[],cut=[],sub=[],miss=[],F=litcap(76,a);
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const r=3*n-a,b=F.C[n][r],d=2*(a+1)-5*n;
  if(!d){sub.push("cubic");miss.push(n);}
  else {if(!Number.isInteger(b)||b<0)throw Error([a,n,r,b]);sub.push(n-b);if(n-b<T)miss.push(n);}
 }
 if(!eq(bridge,Ebridge)||!eq(cut,Ecut.map(([x,y])=>[x,y]))||!eq(miss,Esub))throw Error([a,bridge,cut,sub,miss]);
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.join(","));
 for(const [x,y,A] of Ecut){
  if(A===0){const possibilities=[];for(let n=1;2*n<=x+1;n++){const m=4*n-x-1;if(n-1<=m&&m<=Math.min(2*n,Math.floor(n*n/4)))possibilities.push([n,m]);}
    if(!eq(possibilities,[[2,1]]))throw Error([a,x,y,possibilities]);console.log("impossible-cut",a,x,y);continue;}
  if(A===-1){const [count,f,bad]=poorReserve(28,8,false);
    if(!eq(bad,[[1,1,[25],7]])||score(30)!==9)throw Error([a,count,f,bad]);
    console.log("leaf-avoidance",a,28,count,f,JSON.stringify(bad),8,9);continue;}
  const J=x+y-A+2,[count,m]=omit(A,false),f=A===14?4:m,g=score(J);
  if(!count||Math.min(f,g)<1||f+g<T)throw Error([a,x,y,A,J,count,f,g]);
  console.log("cut",a,A,J,count,f,g);
 }
 const reserve={57:[46,77,12,21],82:[71,245,19,46]}[a];
 if(reserve){const [A,ec,ef,last]=reserve,[count,f,bad]=poorReserve(A,T-4,true);
  if(count!==ec||f!==ef||!eq(bad,[[3,3,[11,11,last],ef]])||3+f+2!==T)throw Error([a,A,count,f,bad]);
  console.log("nested-reserve",a,A,count,f,JSON.stringify(bad),T);
 }
 if(neck[a]){
  const [n,r]=neck[a];if(r!==3*n-a||r<4||n>=5*(r-1)||n-r+2!==T)throw Error([a,n,r]);
  console.log("necklace",a,n,r,T);
 }
 for(const [n,r,d,N,R,b] of cross[a]||[]){
  if(3*n-a!==r||2*(a+1)-5*n!==d||N!==n-2||R!==r-3||F.B[N][R]!==b||N-b+1<T||d<0||d>7)throw Error([a,n,r,d,N,R,b,F.B[N][R]]);
  console.log("cross",a,n,r,d,N,R,b,N-b+1);
 }
 if(a===104||a===126||a===159||a===161){
  const shapes=a===104||a===159?[[2,[2,3,4,5]],[4,[1,2]],[6,[2,3]]]:[[2,[2,3]],[4,[2]]];
  for(const [v,ls] of shapes)for(const l of ls){
   const n=v+l,r=v/2,A=3*n-r,J=a+1-A,f=v===6?n-2:n-1,b=score(J);
   if(f+b<T)throw Error(["saturated leaf",a,v,l,A,J,f,b]);
   console.log("saturated-leaf",a,v,l,A,J,f,b);
  }
 }
 if(mix[a]){
  const {B,C}=F,[n,r]=mix[a],N=n-4,R=r-2,D=n-T,m=(N-7)/4,out=[];
  function parts(o,k,t,lo,prior,p){
   if(!k){if(t<=0)out.push([o,p]);return;}
   for(let v=lo;v<=o;v++)for(let j=1;j<=k;j++){
    if(v===lo&&j<prior||C[v][j]<0)continue;
    const f=C[v][j];
    if(k>j&&(B[o-v][k-j]<0||f+B[o-v][k-j]<t))continue;
    if(k===j&&f<t)continue;
    parts(o-v,k-j,t-f,v,j,p.concat([[v,j,f]]));
   }
  }
  parts(N,R,D,4,1,[]);
  const expect=[[0,Array.from({length:m},()=>[4,1,1]).concat([[7,4,2]])],[0,Array.from({length:m-1},()=>[4,1,1]).concat([[11,5,3]])]];
  if(!Number.isInteger(m)||m<5||B[N-1][R]!==D-1||B[N][R]!==D||!eq(out,expect)||3*m+9!==T)throw Error([a,n,r,N,R,D,m,out,B[N-1][R],B[N][R]]);
  console.log("mixed-necklace",a,n,r,N,R,D,m,7,4,2,m-1,11,5,3,T);
 }
 strict[a]=T;
}
