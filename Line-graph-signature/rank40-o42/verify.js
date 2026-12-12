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
for(const [a,target] of [[30,9],[34,10],[68,19]]){
 const res=[];
 for(let n=1;n<=30;n++){
  const m=4*n-a-1;
  if(m<n||2*m>3*n)continue;
  const r=1+m-n, f=n-C[n][r];
  if(C[n][r]<0||f<target)throw Error([a,n,m,r,f]);
  res.push(f);
 }
 console.log("kernel "+a+" "+res.join(" "));
}
// Exhaustive arithmetic on ordinary-shore parameter tuples for O42. No host graph search.
function row(d,t){
 const O=42, R=18, q0=d-t; let count=0,minimum=Infinity;
 function rec(o,b,s,q,c,score,lower){
  if(o===0){if(b===0&&s===0&&q===0){count++;minimum=Math.min(minimum,score)}return}
  const cmax=t<=1?1:Math.floor(3*t/2); if(c>=cmax)return;
  for(let B=lower;B<=b;B++)for(let v=Math.max(1,B-2);v<=o;v++){
   if((v-B)%2)continue;
   const tree=v===B-2;if(tree&&t===2&&v<=2)continue;
   if(!tree&&v<({2:14,3:13,4:12,5:11}[B]||6))continue;
   for(let l=0;l<=q;l++)for(let u=v%2;u<=Math.min(s,v);u+=2){
    if(u<[0,8,10][l]||l&&tree||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=l===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,53:15,57:16,68:19}[a]||0):0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),l+Math.ceil(5*(a-3*l)/19),small);
    rec(o-v,b-B,s-u,q-l,c+1,score+f,B);
   }
  }
 }
 rec(O-t,3*t,R-q0,q0,0,0,t?2:0);
 if(!count||minimum<19)throw Error([d,t,count,minimum]);
 return [d,t,count,minimum].join(" ");
}
for(const pair of [[0,0],[2,0],[2,1],[2,2],[4,2],[4,3],[4,4],[6,4],[6,5],[6,6]])console.log(row(...pair));
