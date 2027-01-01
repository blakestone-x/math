function parts(n,min=1){if(!n)return [[]];let out=[];for(let x=min;x<=n;x++)for(const p of parts(n-x,x))out.push([x,...p]);return out}
function makeOpts(A,B,l){let g=[A.filter(x=>x===l).length,B.filter(x=>x===l).length], lists=[];
for(let s=0;s<2;s++){let ar=[];const types=l?[[1,1],[1,-1],[-1,1],[-1,-1]]:[[1,0],[-1,0]];function rec(i,n,c){if(i===types.length-1){let t=[0,0,0,0,0,0];for(let j=0;j<types.length;j++){let z=(j===i?n:c[j]),[q,e]=types[j];t[0]+=z*q;t[1]+=z*l*(e===1);if(!l||q===e)t[q>0?2:3]+=z;else if(l>=2)t[e>0?4:5]+=z;}ar.push(t);return;}for(let k=0;k<=n;k++)rec(i+1,n-k,[...c,k]);}rec(0,g[s],[]);lists.push(ar)}
let res=[];for(const x of lists[0])for(const y of lists[1])res.push([x[0],y[0],x[1]+y[1],x[2]+y[2],x[3]+y[3],x[4]+y[4],x[5]+y[5]]);return res}
function dp(A,B){let n=2+A.reduce((s,x)=>s+x+1,0)+B.reduce((s,x)=>s+x+1,0),L=n-2-A.length-B.length;
let options=Array.from({length:n-1},(_,l)=>makeOpts(A,B,l));let best=-1, transitions=0;
// central edge may WLOG fixed +1/-1 by global orientation reversal
for(let ca=-A.length;ca<=A.length;ca+=2)for(let cb=-B.length;cb<=B.length;cb+=2)for(let neg=0;neg<=L;neg++){
let W=[1-ca,-1-cb],D=new Map([["0,0,0,0,0,0,0,0,0",0]]);
for(let r=n-1;r>=1;r--){let E=new Map();let cp=W.filter(x=>x===r).length+(r===1?L-neg:0),cn=W.filter(x=>x===-r).length+(r===1?neg:0);
for(const [key,val] of D){let [P,N,d0p,d0n,d1p,d1n,c1,c2,used]=key.split(",").map(Number);
for(const [q1,q2,ni,lp,ln,sp,sn] of options[r-1]){transitions++;let U=used+ni;if(U>neg)continue;let X=P+d0p+lp+cp,Y=N+d0n+ln+cn;if(X+Y>n)continue;let arr=[X,Y,d1p,d1n,r>2?sp:0,r>2?sn:0,c1+q1,c2+q2,U];let K=arr.join(","),V=val+X*(n-X)+Y*(n-Y);if(V>(E.get(K)??-1))E.set(K,V)}}D=E}
for(const [key,val] of D){let [P,N,d0p,d0n,d1p,d1n,c1,c2,used]=key.split(",").map(Number);if(!d0p&&!d0n&&!d1p&&!d1n&&c1===ca&&c2===cb&&used===neg)best=Math.max(best,val);}}
return {best,transitions}}
let trees=0,total=0,transitions=0;for(let n=2;n<=9;n++)for(let a=0;a<=n-2;a++)for(const A0 of parts(a))for(const B0 of parts(n-2-a)){let A=A0.map(x=>x-1),B=B0.map(x=>x-1);if(JSON.stringify(A)>JSON.stringify(B))continue;let edges=[[0,1]],v=2;for(let s=0;s<2;s++)for(let l of [A,B][s]){let h=v++;edges.push([s,h]);for(let j=0;j<l;j++)edges.push([h,v++])}let best=-1;for(let m=0;m<(1<<edges.length);m++){let w=Array(n).fill(0);for(let e=0;e<edges.length;e++){let [x,y]=edges[e];let b=(m>>e)&1;w[x]+=b?1:-1;w[y]+=b?-1:1}let J=0;for(let x=0;x<n;x++)for(let y=x+1;y<n;y++)J+=Math.abs(w[x]-w[y]);best=Math.max(best,J);total++}let c=dp(A,B);if(c.best!==best)throw Error(JSON.stringify({n,A,B,best,C:c.best}));transitions+=c.transitions;trees++}
const result={trees,orientations:total,transitions};
if(typeof text==="function")text(result); else console.log(JSON.stringify(result));
