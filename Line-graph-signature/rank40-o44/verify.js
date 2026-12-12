// Exhaustive arithmetic on ordinary-shore parameter tuples for O44. No host graph search.
function row(d,t){
 const O=44, R=17, q0=d-t; let count=0,minimum=Infinity;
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
    const small=n===7&&m===12?5:n===9&&m===16?6:0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),l+Math.ceil(5*(a-3*l)/19),small);
    rec(o-v,b-B,s-u,q-l,c+1,score+f,B);
   }
  }
 }
 rec(O-t,3*t,R-q0,q0,0,0,t?2:0);
 if(!count||minimum<19)throw Error([d,t,count,minimum]);
 return [d,t,count,minimum].join(" ");
}
for(const pair of [[1,0],[1,1],[3,1],[3,2],[3,3],[5,3],[5,4],[5,5]])console.log(row(...pair));
