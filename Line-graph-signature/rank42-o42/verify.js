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
const {C}=four(30);
const raw=a=>Math.ceil(5*a/19);
const pairs=(a,ok)=>Array.from({length:Math.floor(a/2)},(_,i)=>i+1).filter(x=>ok(x,a-x)).map(x=>[x,a-x]);
const expectedBridge=[[3,68],[7,64],[11,60],[14,57],[15,56],[18,53],[19,52],[22,49],[26,45],[30,41],[33,38],[34,37]];
const expectedCut=[[13,57],[15,55],[17,53],[19,51],[32,38],[34,36]];
const bridge=pairs(71,(x,y)=>raw(x)+raw(y)<20);
const cut=pairs(70,(x,y)=>raw(x)+raw(y)<20&&(raw(x+2)===raw(x)||raw(y+2)===raw(y)));
if(JSON.stringify(bridge)!==JSON.stringify(expectedBridge)||JSON.stringify(cut)!==JSON.stringify(expectedCut))throw Error("literal factor 71 side pairs");
const kernel=[];
for(let n=24;n<=28;n++){const r=1+4*n-72-n;const f=n-C[n][r];if(f<20)throw Error("literal kernel");kernel.push(f);}
console.log("factor71 bridge",JSON.stringify(bridge));
console.log("factor71 cut",JSON.stringify(cut));
console.log("factor71 subcubic",kernel.join(" "));
function row(d,t){
 const O=42, R=20, q0=d-t; let count=0,minimum=Infinity;
 function rec(o,b,s,q,c,score,lower,A){
  if(o===0){if(b===0&&s===0&&q===0){const trees=A.filter(([v,B])=>v===B-2);if(t===3&&trees.length>1&&trees.some(([v])=>v===1))return;count++;minimum=Math.min(minimum,score)}return}
  const cmax=t<=1?1:Math.floor(3*t/2); if(c>=cmax)return;
  for(let B=lower;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;if(tree&&(t===2&&v<=2||t===3&&(v===2||v===3)))continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[B]||6))continue;
   for(const l of q?[0,q]:[0])for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(t===3&&!l&&!tree&&v<=8)continue;
    if(u<[0,10,12,14][l]||l&&tree||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=l===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,38:11,49:14,53:15,57:16,71:20,72:20}[a]||0):0;
    const p=Math.min(l,2), red=a-3*p;
    const virtual=p===2&&red===64?20:p===1&&red===68?20:0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),p+Math.ceil(5*red/19),small,virtual);
    rec(o-v,b-B,s-u,q-l,c+1,score+f,B,A.concat([[v,B,u,l,n,m,a,f]]));
   }
  }
 }
 rec(O-t,3*t,R-q0,q0,0,0,t?2:0,[]);
 if(!count||minimum<20)throw Error(JSON.stringify([d,t,count,minimum]));
 return [d,t,count,minimum].join(" ");
}
for(const pair of [[0,0],[2,0],[2,1],[2,2],[4,1],[4,2],[4,3],[4,4],[6,3],[6,4],[6,5],[6,6]])console.log(row(...pair));
