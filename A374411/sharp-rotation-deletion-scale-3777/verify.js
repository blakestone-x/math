// Exact bounded verification over Q(sqrt(d)); node verify.js.
const need=(ok,msg)=>{if(!ok)throw Error(JSON.stringify(msg));};
function sign(a,b,D){if(!a)return Math.sign(b);if(!b||Math.sign(a)===Math.sign(b))return Math.sign(a);need(Number.isSafeInteger(a*a)&&Number.isSafeInteger(D*b*b),[a,b,D]);return Math.sign(a)*Math.sign(a*a-D*b*b)}
function make(D,P,Q,H){const one=[H,0], compare=(u,v)=>sign(u[0]-v[0],u[1]-v[1],D), add=(u,v)=>[u[0]+v[0],u[1]+v[1]],sub=(u,v)=>[u[0]-v[0],u[1]-v[1]];
 function f(j){const a=j*P,b=j*Q;let l=-10*j-1,r=10*j+1;while(r-l>1){const m=Math.floor((l+r)/2);if(sign(a-H*m,b,D)>=0)l=m;else r=m;}need(sign(a-H*l,b,D)>=0&&sign(a-H*(l+1),b,D)<0,['frac',j]);return[a-H*l,b];}
 const len=(u,v)=>{let d=sub(v,u);if(compare(d,[0,0])<0)d=add(d,one);return d};
 return {one,compare,f,len};
}
function check(D,P,Q,H,q,Qnext,k,n){
 const {one,compare,f,len}=make(D,P,Q,H);
 const X=Array.from({length:Math.max(n,q+Qnext)+1},(_,i)=>f(i)),sorted=ids=>ids.sort((i,j)=>compare(X[i],X[j]));
 const fwd=len(X[2],X[q+2]),rev=len(X[q+2],X[2]);
 const L=compare(fwd,rev)<0?fwd:rev,[u,v]=compare(fwd,rev)<0?[2,q+2]:[q+2,2], inward=z=>z!==u&&z!==v&&compare(len(X[u],X[z]),L)<0;
 const common=new Set(Array.from({length:q-1},(_,j)=>j+3));let hits=0;
 for(let j=1;j<=n;j++)if(inward(j)){common.add(j);hits++}
 const c=common.size+1;
 need(!common.has(1)&&c<=k,['cost',k,n,q,hits,c]);
 for(let j=2;common.size<k-1&&j<=n;j++)if(j!==2&&j!==q+2)common.add(j);
 function key(extra){const ids=[];for(let j=1;j<=n;j++)if(j!==extra&&!common.has(j))ids.push(j);
  need(ids.length===n-k&&ids[0]===1,['size or minimum',ids.length]);
  const ranks=new Map(ids.map((j,i)=>[j,i]));const order=sorted(ids.slice()),pos=order.indexOf(1);
  return order.slice(pos).concat(order.slice(0,pos)).map(j=>ranks.get(j)).join(',');}
 need(key(2)===key(q+2),['collision',q,k,n]);
 const order=sorted(Array.from({length:q+Qnext},(_,i)=>i));let biggest=[0,0];for(let i=0;i<order.length;i++){const d=len(X[order[i]],X[order[(i+1)%order.length]]);if(compare(d,biggest)>0)biggest=d}
 need(compare(biggest,L)===0,['exact mesh',q,Qnext,biggest,L]);
 return {D,q,Qnext,k,n,hits,c,biggest};
}
console.log(JSON.stringify([
 check(5,3,-1,2,21,34,50,1225),check(5,3,-1,2,55,89,100,4900),check(5,3,-1,2,89,144,150,11025), 
 check(2,0,1,1,29,70,58,2030),check(2,0,1,1,70,169,140,11830)]));