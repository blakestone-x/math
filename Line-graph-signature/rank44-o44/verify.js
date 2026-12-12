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
const ceil=a=>Math.ceil(5*a/19);
const cmp=(a,b)=>JSON.stringify(a)===JSON.stringify(b);
const configs=[
 [33,10,[[3,30],[7,26],[11,22],[14,19],[15,18]],[[13,19],[15,17]]],
 [37,11,[[3,34],[7,30],[11,26],[15,22],[18,19]],[[17,19]]],
 [41,12,[[3,38],[7,34],[11,30],[15,26],[19,22]],[]],
 [45,13,[[7,38],[11,34],[15,30],[19,26]],[]],
 [56,16,[[3,53],[7,49],[11,45],[15,41],[18,38],[19,37],[22,34],[26,30]],[[17,38],[19,36]]],
 [60,17,[[3,57],[7,53],[11,49],[15,45],[19,41],[22,38],[26,34],[30,30]],[]],
 [67,19,[[3,64],[7,60],[10,57],[11,56],[14,53],[15,52],[18,49],[19,48],[22,45],[26,41],[29,38],[30,37],[33,34]],[[9,57],[11,55],[13,53],[15,51],[17,49],[19,47],[28,38],[30,36],[32,34]]],
 [71,20,[[3,68],[7,64],[11,60],[14,57],[15,56],[18,53],[19,52],[22,49],[26,45],[30,41],[33,38],[34,37]],[[13,57],[15,55],[17,53],[19,51],[32,38],[34,36]]],
];
for(const [a,T,B,D] of configs){
 const bridges=[],cuts=[],forests=[];
 for(let x=1;x<=a-x;x++){const y=a-x;if(ceil(x)+ceil(y)<T)bridges.push([x,y]);}
 for(let x=1;x<=a-1-x;x++){const y=a-1-x;if(ceil(x)+ceil(y)<T&&(ceil(x+2)===ceil(x)||ceil(y+2)===ceil(y)))cuts.push([x,y]);}
 for(let n=Math.ceil((a+1)/3);n<=Math.floor(2*(a+1)/5);n++){const r=1+4*n-a-1-n,v=n-C[n][r];if(v<T)throw Error([a,n,v]);forests.push(v);}
 if(!cmp(B,bridges)||!cmp(D,cuts))throw Error([a,bridges,cuts]);
 console.log("potential",a,JSON.stringify(bridges),JSON.stringify(cuts),forests.join(" "));
}
const O=44,R=21;function row(d,t){
 const q0=d-t; let count=0,minimum=Infinity;
 function rec(o,b,s,q,c,score,lower,A){
  if(o===0){if(b===0&&s===0&&q===0){const trees=A.filter(([v,B])=>v===B-2);if(t===3&&trees.length>1&&trees.some(([v])=>v===1)||t===4&&trees.filter(([v])=>v===1).length>1)return; count++;minimum=Math.min(minimum,score)}return}
  const cmax=t<=1?1:Math.floor(3*t/2); if(c>=cmax)return;
  for(let B=lower;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;if(tree&&(t===2&&v<=2||t===3&&(v===2||v===3)))continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[B]||6))continue;
   for(const l of (q0===2?Array.from({length:q+1},(_,v)=>v):q?[0,q]:[0]))for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(t===3&&!l&&!tree&&v<=8||t===4&&!l&&!tree&&v<=7)continue;
    if(u<(l===2?12:[0,10,12,14][l])||l&&tree||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=l===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,53:15,57:16,38:11,49:14,60:17,64:18,68:19,72:20,71:20,76:21,75:21,33:10,37:11,41:12,45:13,56:16}[a]||0):0;
    const k=Math.min(l,2),red=a-3*k;
    const virtual=k===1&&(red===71||red===72)?21:k===2&&red===67?21:k===2&&red===68?21:k===2&&red===64?20:k===2&&red===57?18:k===1&&a===60?17:k===1&&a===56?16:k===1&&a===29?9:0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),k+Math.ceil(5*red/19),l===3?3+Math.ceil(5*(a-9)/19):0,small,virtual);
    rec(o-v,b-B,s-u,q-l,c+1,score+f,B,A.concat([[v,B,u,l,n,m,a,f]]));
   }
  }
 }
 rec(O-t,3*t,R-q0,q0,0,0,t?2:0,[]);
 if(!count||minimum<21)throw Error(JSON.stringify([d,t,count,minimum]));
 return [d,t,count,minimum].join(" ");
}
for(let d=(O+R)%2;d<=Math.floor(R/3);d+=2)for(let t=Math.max(0,d-3);t<=d;t++)console.log(row(d,t));