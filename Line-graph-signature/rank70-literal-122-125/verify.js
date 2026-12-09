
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

const {C}=four(57), strong=four(57,true), enhanced=strong.C, c=a=>Math.ceil(5*a/19);
function possible(a){for(let n=1;2*n<=a+1;n++){
 const m=4*n-a-1;
 if(m>=n-1&&m<=Math.min(2*n,Math.floor(n*n/4)))return true;
}return false;}
const score=a=>Math.max(c(a),strict[a]||0);
const eq=(a,b)=>JSON.stringify(a)===JSON.stringify(b);

Object.assign(strict,{115:32,116:32,117:32});

Object.assign(strict,{29:9,40:12,44:13,48:14,59:17,74:21,85:24,89:25,100:28,104:29,111:31,118:33,119:33,120:33,121:33});
const stages=[
 [55,16,[],[[11,43]],[18,16,16,16],true],
 [66,19,[],[[11,54],[14,51]],[21,19,19,19],true],
 [70,20,[],[[11,58]],[23,21,20,20,20],true],
 [77,22,[],[[11,65],[14,62],[25,51]],[25,24,22,22,22,21],true],
 [81,23,[],[[11,69]],[26,24,23,23,23],true],
 [88,25,[],[[11,76],[14,73],[25,62],[36,51]],[29,27,25,25,25,25],true],
 [96,27,[],[[11,84]],[31,29,27,27,27,27],true],
 [107,30,[],[[11,95],[14,92]],[35,34,32,30,30,30,30,29],true],
 [121,34,[[11,110]],[[6,114],[11,109],[14,106],[17,103],[21,99],[25,95],[28,92],[36,84],[47,73],[51,69],[58,62]],[40,38,36,34,34,34,34,34],true],
 [122,34,[],[[11,110]],[40,39,37,35,34,34,34,34,33],true],
 [123,34,[],[],[40,38,36,34,34,34,34,34],false],
 [124,34,[],[],[41,39,37,35,34,34,34,34,34],false],
 [125,34,[],[],[41,40,38,36,35,35,34,34,34],false],
];
for(const [a,T,Ebridge,Ecut,Esub,useEnh] of stages){
 const bridge=[],cut=[],sub=[];
 for(let mode=0;mode<=1;mode++)for(let x=3;2*x<=a-mode;x++){
  const y=a-mode-x;
  if(!possible(x)||!possible(y)||score(x)+score(y)>=T||mode&&x===3)continue;
  if(mode&&c(x)+c(y)===T-1&&c(x+2)>c(x)&&c(y+2)>c(y))continue;
  (mode?cut:bridge).push([x,y]);
 }
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++)sub.push(n-(useEnh?enhanced:C)[n][3*n-a]);
 if(!eq(bridge,Ebridge)||!eq(cut,Ecut)||!eq(sub,Esub)||sub.some((f,i)=>f<T&&(![77,107,122].includes(a)||i!==sub.length-1||f!==T-1)))
  throw Error(JSON.stringify([a,bridge,cut,sub]));
 strict[a]=T;
 console.log("factor",a,T,JSON.stringify(bridge),JSON.stringify(cut),sub.join(","));
}
for(const [a,n,m,r,N,R,omit,T] of [[77,31,46,16,29,13,8,22],[107,43,64,22,41,19,12,30],[122,49,73,25,47,22,14,34]]){
 if(a!==4*n-m-1||r!==m-n+1||3*n-2*m!==1||N!==n-2||R!==r-3||strong.B[N][R]!==omit||N-omit+1!==T)throw Error([a,n,r]);
 console.log("single-low-cross",a,n,r,N,R,omit,T);
}
const omitted = [
 [110,30,true,[]],
 [103,28,false,[]],[21,6,false,[]],[25,7,false,[]],[36,10,false,[]],[47,13,false,[]],[51,14,false,[]],[62,17,false,[]],[92,25,false,[]]
];
for(const [A,T,isBridge,Ebad] of omitted){
 let count=0,minimum=Infinity,bad=[];
 for(let d=1;d<=3;d++)for(let k=1;k<=(isBridge?d:d===3?2:1);k++){
  function search(left,num,lo,value,Q){
   if(num===0){if(!left){count++;minimum=Math.min(minimum,value);if(value<T)bad.push([d,k,...Q]);}
    return;}
   for(let x=lo;x*num<=left;x++)if(possible(x))search(left-x,num-1,x,value+score(x),Q.concat(x));
  }
  search(A-3+d-k,k,3,0,[]);
 }
 if(!count||!eq(bad,Ebad)||minimum!==(Ebad.length?T-1:T))throw Error([A,T,count,minimum,bad]);
 console.log(isBridge?"reserve":"omit",A,count,minimum,JSON.stringify(bad));
}
