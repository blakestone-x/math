let seed=991822;function rand(){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed;}
let fixtures=0,quad=0,trans=0,nontrans=0,planeChecks=0;
for(let p of [3,5,7,11]){const mod=x=>(x%p+p)%p,inv=x=>{for(let a=1;a<p;a++)if(mod(a*x)===1)return a;throw Error("inv")};const id=(x,y)=>mod(x)*p+mod(y);const arr=Array.from({length:p*p},(_,x)=>[x/p|0,x%p]);
 for(let rep=0;rep<12;rep++){
 let W=p+(rep%(p+1));function pick(){let X=arr.slice();for(let i=X.length-1;i>0;i--){let j=rand()%(i+1);[X[i],X[j]]=[X[j],X[i]];}return X.slice(0,W)}let A=pick(),B=rep%4===0?A:pick();
 let L=new Map();for(let [X,Y] of [[A,B],[B,A]])for(let a of X)for(let b of Y){let key=[...a,...b].join(",");L.set(key,[a,b]);}
 const counts=new Map();for(let [a,b] of L.values())for(let s=2;s<p;s++){let u=mod((1-s)*a[0]+s*b[1]),v=mod(s*a[1]+(1-s)*b[0]);let key=[u,v,s].join(",");counts.set(key,(counts.get(key)||0)+1)}
 let energy=0,te=0,ne=0,seen=new Set();
 for(let a of A)for(let b of B){let d=mod((a[0]-b[0])*(a[1]-b[1]));if(!d)continue;for(let aa of A)for(let bb of B){if(mod((aa[0]-bb[0])*(aa[1]-bb[1]))!==d)continue;energy++;quad++;
 let r=mod((aa[1]-bb[1])*inv(mod(b[0]-a[0]))),w0=mod(bb[1]-r*a[0]),w1=mod(bb[0]-inv(r)*a[1]);
 if(mod(r*b[0]+w0)!==aa[1]||mod(inv(r)*b[1]+w1)!==aa[0])throw Error("wrong isometry");
 if(r===1){te++;trans++;continue;}
 let s=inv(mod(1-r)),u=mod(s*w0),v=mod((1-s)*w1);if(s===0||s===1)throw Error("bad s");
 let k1=[...a,...bb].join(","),k2=[...b,...aa].join(",");if(k1===k2||!L.has(k1)||!L.has(k2))throw Error("line duplicate");
 let point=[u,v,s].join(",");
 for(let [x,y] of [[a,bb],[b,aa]])if(mod((1-s)*x[0]+s*y[1])!==u||mod(s*x[1]+(1-s)*y[0])!==v)throw Error("not on line");
 let pair=point+":"+k1+":"+k2;if(seen.has(pair))throw Error("noninjective");seen.add(pair);ne++;nontrans++;
 }}
 if(te>W**3||ne>[...counts.values()].reduce((t,r)=>t+r*(r-1),0)||energy!==te+ne)throw Error("bound");
 if(p<=5){let P=Array.from({length:2},(_,j)=>Math.max(...Array.from({length:p},(_,x)=>A.filter(a=>a[j]===x).length)));let Q=Array.from({length:2},(_,j)=>Math.max(...Array.from({length:p},(_,x)=>B.filter(a=>a[j]===x).length)));let cap=2*Math.max(W,P[0]*Q[1],P[1]*Q[0]);for(let q1=0;q1<p;q1++)for(let q2=0;q2<p;q2++)for(let q3=0;q3<p;q3++){if(!q1&&!q2&&!q3)continue;for(let q0=0;q0<p;q0++){planeChecks++;let c=0;for(let [a,b] of L.values())if(!mod(q1*a[0]+q2*b[0]+q0)&&!mod(q1*b[1]+q2*a[1]+q3+q0))c++;if(c>cap)throw Error("plane cap");}}}
 fixtures++;
 }
}
console.log({fixtures,quad,trans,nontrans,planeChecks});