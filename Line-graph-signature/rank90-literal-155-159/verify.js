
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

const stages=[
 [50,15,[[11,39],[25,25]],[[11,38,11],[14,35,14],[21,28,21],[24,25,25]],[]],
 [68,20,[[11,57]],[[11,56,11],[14,53,14],[21,46,21],[25,42,25],[28,39,39]],[25,27]],
 [137,39,[[11,126]],[[11,125,11],[14,122,14],[21,115,21],[25,111,25]],[50,51,54,55]],
 [155,44,[[11,144]],[[11,143,11],[14,140,14],[21,133,21],[25,129,25],[28,126,126],[39,115,39]],[57,58,59,61,62]],
 [156,44,[],[[11,144,11]],[57,62]],
 [157,44,[],[],[63]],[158,44,[],[],[63]],[159,44,[],[],[64]],
];
const cross={68:[[27,13,3,25,10,6]],137:[[54,25,6,52,22,14],[55,28,1,53,25,15]],
155:[[61,28,7,59,25,16],[62,31,2,60,28,17]],156:[[62,30,4,60,27,17]],157:[[63,32,1,61,29,18]],
158:[[63,31,3,61,28,18]],159:[[64,33,0,62,30,18]]};
const neck={68:[25,7],137:[50,13],156:[57,15]};
const mix={
137:[[51,16,4,[[0,10,[[7,4,2]]],[0,9,[[11,5,3]]]]]],
155:[
 [57,16,4,[[0,12,[[5,2,1]]],[1,11,[[8,3,2]]],[0,11,[[9,3,2]]],[0,10,[[5,1,1],[8,3,2]]],[0,10,[[13,4,3]]],[0,9,[[17,5,4]]],[0,8,[[21,6,5]]]]],
 [57,16,5,[[0,11,[[8,3,2]]]]],
 [58,19,4,[[0,10,[[14,7,4]]]]],
 [59,22,4,[[0,8,[[23,12,7]]]]],
]};
function poorReserve(A,need){
 let count=0,minimum=Infinity,bad=[];
 for(let d=1;d<=3;d++)for(let k=1;k<=d;k++){
  function rec(left,h,lo,z,f){if(!h){if(!left){count++;minimum=Math.min(minimum,f);if(f<need)bad.push([d,k,z,f]);}return;}
   for(let x=lo;x*h<=left;x++)if(possible(x))rec(left-x,h-1,x,z.concat(x),f+score(x));}
  rec(A-3+d-k,k,3,[],0);
 }return [count,minimum,bad];
}
{
 const {B}=litcap(74,50);
 if(3*20-10!==50||2*(50+1)-5*20!==2||B[18][7]!==4||18-B[18][7]+1!==15)throw Error("factor50 exact bridgeless block");
 console.log("block-cross",50,20,10,2,18,7,4,15);
}
for(const [a,T,Ebridge,Ecut,Esub] of stages){
 const bridge=[],cut=[],sub=[],miss=[],F=litcap(74,a);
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
  const J=x+y-A+2,[count,m]=omit(A,false),f=A===14?4:m,g=score(J);
  if(!count||Math.min(f,g)<1||f+g<T)throw Error([a,x,y,A,J,count,f,g]);
  console.log("cut",a,A,J,count,f,g);
 }
 if(a===50){
  const [count,f,bad]=poorReserve(39,11);
  if(count!==48||f!==10||!eq(bad,[[2,2,[11,25],10],[3,3,[11,11,14],10]])||3+f+2!==T||7+7+1!==T)throw Error([a,count,f,bad]);
  console.log("reserve",39,count,f,JSON.stringify(bad),T);
  console.log("two-reserved-mouths",25,25,7,7,T);
 }
 const Rsv={68:[57,138,16],137:[126,984,35],155:[144,1335,40]}[a];
 if(Rsv){
  const [A,Ecount,Ef]=Rsv,[count,f]=omit(A,true);
  if(count!==Ecount||f!==Ef||3+f+1!==T)throw Error([a,A,count,f]);
  console.log("reserve",A,count,f);
 }
 if(neck[a]){
  const [n,r]=neck[a];if(r!==3*n-a||r<4||n>=5*(r-1)||n-r+2!==T)throw Error([a,n,r]);
  console.log("necklace",a,n,r,T);
 }
 for(const [n,r,d,N,R,b] of cross[a]||[]){
  if(3*n-a!==r||2*(a+1)-5*n!==d||N!==n-2||R!==r-3||F.B[N][R]!==b||N-b+1<T||d<0||d>7)throw Error([a,n,r,d,N,R,b,F.B[N][R]]);
  console.log("cross",a,n,r,d,N,R,b,N-b+1);
 }
 if(a===137||a===155||a===156){
  const leaves=a===137?[[2,[2,3,4,5,6]],[4,[1,2,3]],[6,[2,3]]]:a===155?[[2,[2,3,4,5,6,7]],[4,[1,2,3]],[6,[2,3]],[8,[3]]]:[[2,[2,3]],[4,[2]]];
  for(const [v,ls] of leaves)for(const l of ls){
   const n=v+l,r=v/2,A=3*n-r,J=a+1-A,f=v===8?n-3:v>=6||v===4&&l===3?n-2:n-1,b=score(J);
   if(f+b<T)throw Error(["leaf",a,v,l,n,r,A,J,f,b]);
   console.log("saturated-leaf",a,v,l,A,J,f,b);
  }
 }
 if(mix[a]){
  const {B,C}=F;
  for(const [n,r,ell,z] of mix[a]){
   const N=n-ell,R=r-2,D=n-T,out=[];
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
   const expect=z.map(([s,k,other])=>[s,Array.from({length:k},()=>[4,1,1]).concat(other)]);
   if(B[N][R]!==D||!eq(out,expect)||z.some(([s,k,other])=>k<8||s+other.length>3|| s+3*k+other.reduce((f,[o,r,c])=>f+o-c,0)+(ell-1)+1!==T))throw Error([a,n,r,N,R,D,z,out,B[N][R]]);
   console.log("mixed-necklace",a,n,r,ell,N,R,D,JSON.stringify(z),T);
  }
  const small=a===137?[[46,14,11]]:[[51,14,12],[53,17,13],[54,20,14]];
  for(const [o,r,b] of small){if(B[o][r]!==b)throw Error([a,o,r,b,B[o][r]]);console.log("long-ring",a,o,r,b);}
 }
 strict[a]=T;
}
