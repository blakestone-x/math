const mod=(a,m)=>(a%m+m)%m,assert=(v,m)=>{if(!v)throw Error(JSON.stringify(m))};function egcd(a,b){if(!b)return[a,1,0];let[g,x,y]=egcd(b,a%b);return[g,y,x-Math.floor(a/b)*y]}function inv(a,m){let[g,x]=egcd(a,m);assert(g===1,"unit");return mod(x,m)}
let cases=0,inputs=0,out=0,third=0;
for(let n=1;n<=11;n++){let M=3**n,m=M/3,A=(M-1)/2,V=Array.from({length:5},()=>new Uint8Array(3*M)),I5=inv(5,M),I7=inv(7,M),g=x=>Math.floor(mod(x,M)/m);
for(let x=0;x<M;x++){assert(new Set([g(x),g(A*x-1),g(A*x+A)]).size===3,{n,x});third++}
for(let i=0;i<3;i++)for(let t=0;t<M;t++){let b=mod(i===0?I7*t:i===1?-I5*(t+1):I5*(A-t),M),f=g(b+t);let vv=[[f,b],[f+i,b+t],[f+i,b-t],[f-i,b+t],[f-i,b-t]];vv.forEach(([a,b],j)=>{let key=mod(a,3)*M+mod(b,M);assert(!V[j][key],[n,i,t,j,key]);V[j][key]=1;out++});inputs++}cases++}
function det(A){if(A.length===1)return A[0][0];return A[0].reduce((s,x,i)=>s+(-1)**i*x*det(A.slice(1).map(row=>row.filter((_,j)=>j!==i))),0)}
let dc=0;for(let B of [[[-1,1],[1,1]],[[0,-1,1],[0,1,1],[1,0,0]]]){assert(det(B)%3!==0,B);dc++;let d=B.length;for(let s=0;s<2**d;s++){let M=B.map((r,i)=>r.map((x,j)=>x+(i===j?((s>>i&1)?1:-1):0)));assert(det(M)%3!==0,[B,s]);dc++}}
console.log({cases,inputs,out,third,detChecks:dc});