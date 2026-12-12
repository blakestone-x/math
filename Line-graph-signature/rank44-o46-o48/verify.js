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
const B=pairs(75,(x,y)=>raw(x)+raw(y)<21);
const A=pairs(74,(x,y)=>raw(x)+raw(y)<21&&(raw(x+2)===raw(x)||raw(y+2)===raw(y)));
if(JSON.stringify(B)!=="[[3,72],[7,68],[11,64],[15,60],[18,57],[19,56],[22,53],[26,49],[30,45],[34,41],[37,38]]" || JSON.stringify(A)!=="[[17,57],[19,55],[36,38]]")throw Error("factor75 side rows");
const K=[];for(let n=26;n<=30;n++){const f=n-C[n][1+4*n-76-n];if(f<21)throw Error("factor75 kernel");K.push(f);}
console.log("factor75 bridge",JSON.stringify(B));
console.log("factor75 cut",JSON.stringify(A));
console.log("factor75 subcubic",K.join(" "));
function row(O,R,d,t){
 const q0=d-t; let count=0,minimum=Infinity;
 function rec(o,b,s,q,c,score,lower){
  if(o===0){if(b===0&&s===0&&q===0){count++;minimum=Math.min(minimum,score)}return}
  const cmax=t<=1?1:Math.floor(3*t/2); if(c>=cmax)return;
  for(let B=lower;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;if(tree&&t===2&&v<=2)continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[B]||6))continue;
   for(const l of q?[0,q]:[0])for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(t===3&&!l&&!tree&&v<=8)continue;
    if(u<[0,10,12,14][l]||l&&tree||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=l===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,38:11,49:14,53:15,57:16,60:17,64:18,68:19,71:20,72:20,75:21,76:21}[a]||0):0;
    const k=Math.min(l,2),red=a-3*k;
    
    const virtual=k===1&&red===72?21:k===2&&red===68?21:0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),k+Math.ceil(5*red/19),small,virtual);
    rec(o-v,b-B,s-u,q-l,c+1,score+f,B);
   }
  }
 }
 rec(O-t,3*t,R-q0,q0,0,0,t?2:0);
 if(!count||minimum<21)throw Error(JSON.stringify([O,R,d,t,count,minimum]));
 return [O,R,d,t,count,minimum].join(" ");
}
for(const [O,R] of [[46,20],[48,19]])for(let d=(O+R)%2;d<=Math.floor(R/3);d+=2)for(let t=Math.max(0,d-3);t<=d;t++)console.log(row(O,R,d,t));