"use strict";
function mod(a,p){return (a%p+p)%p}
function decode(a,m,q){let v=[];for(let i=0;i<m;i++){v.push(a%q);a=Math.floor(a/q)}return v}
function encode(a,q){let v=0;for(let i=a.length-1;i>=0;i--)v=v*q+mod(a[i],q);return v}
function matmul(A,B,n,q){let c=Array(n*n).fill(0);for(let i=0;i<n;i++)for(let j=0;j<n;j++)for(let k=0;k<n;k++)c[i*n+j]+=A[i*n+k]*B[k*n+j];return c.map(x=>x%q)}
function inv(a,q){for(let b=1;b<q;b++)if(a*b%q==1)return b;throw Error("nonunit")}
function invertible(A,n,q){let a=[...A];for(let i=0;i<n;i++){let j=i;while(j<n&&!a[j*n+i])j++;if(j==n)return false;for(let k=0;k<n;k++)[a[i*n+k],a[j*n+k]]=[a[j*n+k],a[i*n+k]];let p=inv(a[i*n+i],q);for(let j=i+1;j<n;j++){let c=a[j*n+i]*p;for(let k=i;k<n;k++)a[j*n+k]=mod(a[j*n+k]-c*a[i*n+k],q)}}return true}
function rem(a,b,q){a=[...a];let d=b.length-1;for(let i=a.length-1;i>=d;i--){let z=a[i];for(let j=0;j<=d;j++)a[i-d+j]=mod(a[i-d+j]-z*b[j],q)}return a.slice(0,d)}
function irreducible(q,n){if(n==1)return [0,1];for(let f=1;f<q**n;f++){let a=[...decode(f,n,q),1];if(!a[0])continue;let ok=true;for(let d=1;d<=n/2&&ok;d++)for(let g=0;g<q**d;g++){let b=[...decode(g,d,q),1];if(rem(a,b,q).every(x=>!x)){ok=false;break}}if(ok)return a}throw Error("no irreducible")}
function fieldmul(A,B,f,q){let d=f.length-1,c=Array(2*d-1).fill(0);for(let i=0;i<d;i++)for(let j=0;j<d;j++)c[i+j]=mod(c[i+j]+A[i]*B[j],q);return rem(c,f,q)}
const K=12;let checks=0,matrices=0,fieldchecks=0,zero=0,zeroNo=0;
for(let q of [2,3,5]){
 let maxN=q==2?4:q==3?3:2,fs=[null];
 for(let d=1;d<=maxN;d++){let f=irreducible(q,d),sets=Array.from({length:K+1},()=>new Set);for(let u=1;u<q**d;u++){let A=decode(u,d,q),P=A;for(let k=1;k<=K;k++){sets[k].add(encode(P,q));P=fieldmul(P,A,f,q)}}fs.push(sets)}
 for(let n=1;n<=maxN;n++){let sets=Array.from({length:K+1},()=>new Set),sz=q**(n*n);
 for(let m=1;m<sz;m++){let A=decode(m,n*n,q);if(!invertible(A,n,q))continue;matrices++;let P=A;for(let k=1;k<=K;k++){sets[k].add(encode(P,q));P=matmul(P,A,n,q)}}
 for(let k=1;k<=K;k++)for(let l=1;l<=K;l++)for(let a=0;a<q;a++)for(let u=1;u<q;u++)for(let v=1;v<q;v++){
 let possible=[true,...Array(n).fill(false)];for(let d=1;d<=n;d++){let vi=inv(v,q),yes=false;for(let x of fs[d][k]){let A=decode(x,d,q).map((z,i)=>mod(((i==0?a:0)-u*z)*vi,q));if(fs[d][l].has(encode(A,q))){yes=true;break}}if(yes)for(let j=d;j<=n;j++)if(possible[j-d])possible[j]=true;fieldchecks++}
 let yes=false,vi=inv(v,q);for(let x of sets[k]){let A=decode(x,n*n,q).map((z,i)=>mod(((i%(n+1)==0?a:0)-u*z)*vi,q));if(sets[l].has(encode(A,q))){yes=true;break}}
 if(possible[n]!=yes)throw Error("scalar mismatch q,n,k,l,a,u,v="+[q,n,k,l,a,u,v]);checks++;if(a==0){zero++;if(!yes)zeroNo++}
 }
 }
}
console.log(JSON.stringify({checks,matrices,fieldchecks,zero,zeroNo}));
