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
    if(u<[0,10,12,14][l]||l&&tree||u+l>(3*v+B)/2)continue;
    const n=(v+u)/2,m=(2*v+u-B)/2-l,a=4*n-m-1;
    if(m<n-1||m>Math.min(2*n,Math.floor(n*n/4)))continue;
    const small=l===0?({15:5,19:6,30:9,34:10,38:11,49:14,53:15,57:16,68:19,72:20,76:21}[a]||0):0;
    const k=Math.min(l,2),red=a-3*k;
    
    const f=Math.max(tree?n:0,Math.ceil((a+1)/4),k+Math.ceil(5*red/19),small);
    rec(o-v,b-B,s-u,q-l,c+1,score+f,B);
   }
  }
 }
 rec(O-t,3*t,R-q0,q0,0,0,t?2:0);
 if(!count||minimum<21)throw Error(JSON.stringify([O,R,d,t,count,minimum]));
 return [O,R,d,t,count,minimum].join(" ");
}
for(const [O,R] of [[50,18],[52,17]])for(let d=(O+R)%2;d<=Math.floor(R/3);d+=2)for(let t=Math.max(0,d-3);t<=d;t++)console.log(row(O,R,d,t));