const O=42,R=22;function row(d,t){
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
    if(u<(l===2?12:[0,10,12,14,15][l])||l&&tree||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=l===0?({15:5,18:6,19:6,22:7,26:8,30:9,34:10,53:15,57:16,38:11,49:14,60:17,64:18,68:19,72:20,71:20,76:21,75:21,33:10,37:11,41:12,45:13,56:16}[a]||0):0;
    const k=Math.min(l,2),red=a-3*k;
    const V1={26:8,30:9,34:10,38:11,49:14,53:15,57:16,68:19,71:20,72:20};
    const V2={34:10,38:11,53:15,57:16,64:18,67:19,68:19};
    const virtual=k===1&&V1[red]?1+V1[red]:k===2&&V2[red]?2+V2[red]:l===4&&a-12===60?21:0;
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),k+Math.ceil(5*red/19),l===3?3+Math.ceil(5*(a-9)/19):l===4?4+Math.ceil(5*(a-12)/19):0,small,virtual);
    rec(o-v,b-B,s-u,q-l,c+1,score+f,B,A.concat([[v,B,u,l,n,m,a,f]]));
   }
  }
 }
 rec(O-t,3*t,R-q0,q0,0,0,t?2:0,[]);
 if(!count||minimum<21)throw Error(JSON.stringify([d,t,count,minimum]));
 return [d,t,count,minimum].join(" ");
}
for(let d=2;d<=Math.floor(R/3);d+=2)for(let t=Math.max(0,d-4);t<=d;t++)console.log(row(d,t));