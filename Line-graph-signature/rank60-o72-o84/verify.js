'use strict';

// Kernel feedback caps for simple triangle-free subcubic graphs.
function four(max){
 const C=Array.from({length:max+1},()=>Array(30).fill(-999)),B=C.map(x=>x.slice());
 for(let o=0;o<=max;o++){B[o][0]=C[o][0]=0;
 for(let r=1;r<25;r++){const min=r===1?4:r===2?5:Math.max(6,2*(r-1));
 if(o>=min){const basic=r<=2?1:r===3?2:r===5?3:Math.floor(2*(r-1)/3);
 C[o][r]=Math.max(basic,(o>=4&&r>=3&&B[o-4][r-2]>=0)?1+B[o-4][r-2]:-999);}
 if(o)C[o][r]=Math.max(C[o][r],C[o-1][r]);B[o][r]=C[o][r];
 for(let j=1;j<r;j++)for(let v=4;v<=o-4;v++)if(C[v][j]>=0&&B[o-v][r-j]>=0)B[o][r]=Math.max(B[o][r],C[v][j]+B[o-v][r-j]);
 }}return {B,C};}
const {C}=four(48);
const ceil=a=>Math.ceil(5*a/19);
const known=[[105,29],[106,29]], allDeficits={};
for(const [a,T] of known){
 const bridges=[],cuts=[],forests=[];
 for(let x=3;x<=a-x;x++){const y=a-x;if(ceil(x)+ceil(y)<T)bridges.push([x,y]);}
 for(let x=3;x<=a-1-x;x++){const y=a-1-x;
  if(ceil(x)+ceil(y)<T&&(ceil(x+2)===ceil(x)||ceil(y+2)===ceil(y)))cuts.push([x,y]);}
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){
  const f=n-C[n][3*n-a];if(f<T)throw Error([a,n,f]);forests.push(f);
 }
 allDeficits[a]=[bridges,cuts];
 console.log("factor "+[a,T,JSON.stringify(bridges),JSON.stringify(cuts),forests.join(",")].join(" "));
}
const lit={15:5,18:6,19:6,22:7,26:8,30:9,33:10,34:10,37:11,38:11,41:12,45:13,49:14,52:15,53:15,56:16,57:16,60:17,64:18,67:19,68:19,71:20,72:20,75:21,76:21,78:22,79:22,82:23,83:23,86:24,87:24,90:25,91:25,93:26,94:26,95:26,97:27,98:27,101:28,102:28,105:29,106:29};


const special={
  105:[new Set(),new Set()],
  106:[new Set(),new Set()],
};
for(const [a,target] of known)for(let cut=0;cut<=1;cut++){
 const unsupported=[];
 for(const [x,y] of allDeficits[a][cut]){
  if([4,5,7,8,10].includes(x)||cut&&x===3)continue;
  if(Math.max(ceil(x),lit[x]||0)+ceil(y)>=target||ceil(x)+Math.max(ceil(y),lit[y]||0)>=target)continue;
  unsupported.push([x,y].join());
 }
 if(unsupported.length!==special[a][cut].size||unsupported.some(p=>!special[a][cut].has(p)))
  throw Error([a,cut,unsupported]);
}

function row(O,R,d,t){
 const j=d-t,cmax=t<=1?1:Math.floor(3*t/2),memo=new Map();
 const h=(O+R-d)/2;
 if(j)throw Error('only j0 rows belong here');
 if(h+t>=54)return [O,R,d,t,'AMT'].join(' ');
 if(5*(h+59+t-cmax)>28*19)return [O,R,d,t,'Shi-Xu'].join(' ');
 function* next(o,b,s,q,c,lower){
  if(c>=cmax)return;
  for(let B=lower;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;
   if(tree&&(t===2&&v<=2||t===3&&(v===2||v===3)))continue;
   if(tree&&v===1)continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[B]||6))continue;
   for(const l of j===2&&R>=22?Array.from({length:q+1},(_,v)=>v):q?[0,q]:[0])
   for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(t===3&&!l&&!tree&&v<=8||t===4&&!l&&!tree&&v<=7)continue;
    if(u<[0,10,12,14,15][l]||l&&tree||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=!l?lit[a]||0:0;
    
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),Math.ceil(5*a/19),small);
    yield [[o-v,b-B,s-u,q-l,c+1,B],f,[v,B,u,l,a,f]];
   }
  }
 }
 function visit(...S){
  const [o,b,s,q,c]=S;
  if(o===0)return b===0&&s===0&&q===0?[1,0]:[0,Infinity];
  if(c>=cmax)return [0,Infinity];
  const key=S.join();
  if(memo.has(key))return memo.get(key);
  let count=0,minimum=Infinity;
  for(const [Q,f] of next(...S)){const [a,b]=visit(...Q);count+=a;minimum=Math.min(minimum,b+f);}
  const x=[count,minimum];memo.set(key,x);return x;
 }
 const start=[O-t,3*t,R-j,j,0,t?2:0], [count,minimum]=visit(...start);
 if(!count||minimum<29)throw Error([O,R,d,t,count,minimum]);
 return [O,R,d,t,count,minimum].join(' ');
}
for(let O=72;O<=84;O+=2){const R=59-O/2;for(let d=R%2;d<=Math.floor(R/3);d+=2)console.log(row(O,R,d,d));}
