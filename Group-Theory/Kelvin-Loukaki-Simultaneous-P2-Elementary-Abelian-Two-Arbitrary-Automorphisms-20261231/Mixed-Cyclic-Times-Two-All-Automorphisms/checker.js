const mod=(x,m)=>(x%m+m)%m,gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
let cases=0,inputs=0,checks=0;
for(let m=2;m<=256;m*=2){const N=2*m;
 for(let r=1;r<N;r+=2)for(let s=0;s<2;s++)for(let t=0;t<2;t++){
 const seen=Array.from({length:3},()=>new Uint8Array(2*N));
 const check=(x,e,v)=>{let i=x%N,b=Math.floor(x/N),y=v*N+mod(e,N),z=(v^b)*N+mod(e-i,N),w=(v^b^(t*(e&1)))*N+mod(i+r*e+s*m*v,N);[y,z,w].forEach((q,j)=>{if(seen[j][q])throw Error("collision "+m+","+r+","+s+","+t+" "+j);seen[j][q]=1;checks++});inputs++;};
 if(s===0&&t===0){for(let i=1;i<=N;i++)for(let b=0;b<2;b++)check(b*N+mod(i,N),i<=m?2*i-1+b:2*i-b,i<=m?0:1);}
 else if(s===1){
 const J=(i,j)=>mod(2*j+i,m);
 let a=0;while(mod((1+2*r)*a-r,m)!==0)a++;
 const g=gcd(m,1-a);
 const cp=(i,j)=>Math.floor((j+r*J(i,j))/m),cm=(i,j)=>Math.floor((J(i,j)-j)/m);
 const rp=j=>mod(1+cp(0,j)+cp(1,mod(j-a,m)),2);
 const f=Array(m).fill(0),rm=j=>mod(cm(0,j)+cm(1,mod(j-1,m))+f[j]+f[mod(j-1,m)],2);
 const delta=Array(g).fill(0);for(let j=0;j<m;j++)delta[j%g]^=rp(j)^rm(j);
 for(let p=0;p<g-1;p++)f[p]=delta[p]^f[mod(p-1,g)];
 const g0=Array(m).fill(-1),g1=Array(m).fill(-1);
 for(let p=0;p<g;p++){let j=p;g0[j]=0;do{let z=mod(j-a+1,m),v=g0[j]^rp(j)^rm(z);if(g0[z]!==-1&&g0[z]!==v)throw Error("cycle mismatch");g0[z]=v;j=z}while(j!==p)}
 for(let j=0;j<m;j++)g1[mod(j-1,m)]=g0[j]^rm(j);
 for(let j=0;j<m;j++)for(let i=0;i<2;i++)for(let h=0;h<2;h++){const b=i^f[j],v=Math.floor(2*j/m),alpha=(i?g1:g0)[j]^v;check(b*N+j+m*h,J(i,j)+m*v,h^alpha)}
 }
 else if(mod(r+1,m)!==0){
 const J=(i,j)=>mod(2*j+i,m);let a=0;while(mod((1+2*r)*a-r,m)!==0)a++;
 const g=gcd(m,1-a),g0=Array(m).fill(-1),g1=Array(m).fill(-1);
 for(let p=0;p<g;p++){let j=p;g0[j]=0;do{let z=mod(j-a+1,m),v=g0[j]^1;if(g0[z]!==-1&&g0[z]!==v)throw Error("cycle mismatch");g0[z]=v;j=z}while(j!==p)}
 for(let j=0;j<m;j++)g1[mod(j-1,m)]=g0[j]^1;
 for(let j=0;j<m;j++)for(let i=0;i<2;i++)for(let h=0;h<2;h++){const b=h,beta=Math.floor(2*j/m),gamma=(i?g1:g0)[j],U=h^gamma,V=U^beta;check(b*N+j+m*i,J(i,j)+m*V,U)}
 }
 else{
 const J=(i,j)=>mod(2*j+i,m),e=mod((r+1)/m,2),g0=Array(m).fill(0),g1=Array(m).fill(-1);
 const cm=(i,j)=>Math.floor((J(i,j)-j)/m);
 for(let j=0;j<m;j++)g1[mod(j-1,m)]=mod(1+e+cm(0,j)+cm(1,mod(j-1,m)),2);
 for(let j=0;j<m;j++)for(let i=0;i<2;i++)for(let h=0;h<2;h++){let beta=Math.floor(2*j/m),alpha=(i?g1:g0)[j]^beta,U=h^alpha,V=(1^e)*U^beta;check(i*N+j+m*h,J(i,j)+m*V,U)}
 }
 cases++}
}
console.log({cases,inputs,checks});