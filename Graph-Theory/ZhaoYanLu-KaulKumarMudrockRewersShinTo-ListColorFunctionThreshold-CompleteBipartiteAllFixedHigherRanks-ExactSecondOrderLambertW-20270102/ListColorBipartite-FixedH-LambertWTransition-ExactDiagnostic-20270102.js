// Exact integer cross-check of the balanced missing-color construction,
// followed by floating-point diagnostic of its limiting transition.
// No numerical check is needed for the arbitrary-list upper proof.
const pop=x=>{let n=0;for(;x;x&=x-1)n++;return n};
function choose(n,k){if(k<0||k>n)return 0n;let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x}
function tuples(h,j,p){
 let z=0n;const S=(1<<p)-1;
 for(let T=S;;T=(T-1)&S){let m=pop(T);for(let r=0;r<=j;r++){let z0=choose(j,r)*BigInt(r+m-1)**BigInt(m)*BigInt(r+m)**BigInt(h-m);
 z+=((p+j-m-r)%2?-z0:z0)}if(T===0)break}
 return z
}
function termData(h,q,t){
 let C=q-h+1,A=[];
 for(let S=0;S<(1<<h);S++){let p=pop(S);for(let j=0;j<=Math.min(C,h-p);j++){
 let n=choose(C,j)*tuples(h,j,p);if(n===0n)continue;
 let parts=Array.from({length:h},(_,i)=>[q-j-p+((S>>i)&1),Math.floor(t/h)+(i<t%h?1:0)]);
 A.push([n,parts])}}
 return A
}
function exact(h,q,t){let v=0n;for(let[n,parts]of termData(h,q,t)){for(let[b,k]of parts)n*=BigInt(b)**BigInt(k);v+=n}return v}
function brute(h,q,t){let C=q-h+1,L=Array.from({length:h},(_,i)=>Array.from({length:q+1},(_,c)=>c).filter(c=>c!==C+i)),total=0n;
 function dfs(i,A){if(i===h){let d=new Set(A),w=1n;for(let k=0;k<h;k++){let n=0;for(let c of d)if(c!==C+k)n++;w*=BigInt(q-n)**BigInt(Math.floor(t/h)+(k<t%h?1:0))}total+=w;return}
 for(let c of L[i])dfs(i+1,[...A,c])}dfs(0,[]);return total}
let n=0;for(let h=3;h<=5;h++)for(let q=h;q<=h+3;q++)for(let t=1;t<=2*h+1;t++){if(exact(h,q,t)!==brute(h,q,t))throw Error("integer mismatch");n++}
console.log("Exact balanced enumeration comparisons PASS",n);
function delta(h,q,t){let C=q-h+1,a=(h-1)/h,z=0;
 for(let S=1;S<(1<<h);S++){let p=pop(S);for(let j=0;j<=Math.min(C,h-p);j++){
 let n=Number(choose(C,j)*tuples(h,j,p));if(n===0)continue;let L=0;
 for(let i=0;i<h;i++){let b=q-j-p+((S>>i)&1);L+=(Math.floor(t/h)+(i<t%h?1:0))*Math.log1p((b-q+1)/(q-1))}
 z+=n*Math.exp(L)}}
 // Count distinct common-color choices with exactly j distinct labels.
 for(let j=1;j<=h;j++)z-=(Number(choose(q,j)-choose(C,j))*Number(tuples(h,j,0)))*Math.exp(t*Math.log1p((1-j)/(q-1)));
 return [z,-(h-1)+h*(2**(h-1)-1)*q*Math.exp(-a*t/q)]
}
for(let h=3;h<=7;h++){
 let q=10000000,a=(h-1)/h,w=2**(h-1)-1;
 for(let mul of [.8,1.2]){let k=a/w*mul,t=Math.round(q/a*Math.log(q/k));let [d,p]=delta(h,q,t);if(d*p<=0)throw Error("transition sign");console.log(h,mul,d,p)}
}
