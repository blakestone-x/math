const mod=(x,m)=>(x%m+m)%m;
let groups=0,inputs=0,checks=0;
for(let m=4;m<=2**16;m*=2){
 const N=2*m,n=2*N;
 const enc=(u,v,j)=>mod(u,2)*N+mod(v*m+j,N);
 const mul=(x,y)=>{const u=Math.floor(x/N),z=x%N,U=Math.floor(y/N),Z=y%N;return enc(u+U,0,z+Z+u*m*mod(Z,2));};
 const inv=x=>{const u=Math.floor(x/N),z=x%N;return enc(-u,0,-z+u*m*mod(z,2));};
 let a=1;while(mod(3*a,m)!==1)a++;
 const J=(i,j)=>mod(2*j+i,m),u=(i,j)=>mod(i+(j===1),2);
 const cp=(i,j)=>Math.floor((j+J(i,j))/m);
 const cm=(i,j)=>Math.floor((J(i,j)-j)/m);
 const rp=j=>{let l=mod(j-a,m);return mod(1+cp(0,j)+cp(1,l)+u(0,j)*(1+J(0,j))+u(1,l)*(1+J(1,l)),2);};
 const rm=j=>{let l=mod(j-1,m);return mod(1+cm(0,j)+cm(1,l)+(u(0,j)+u(1,l))*(1+j),2);};
 const g0=Array(m).fill(-1),g1=Array(m).fill(-1);
 for(let p=0;p<2;p++){let j=p;g0[j]=0;do{const next=mod(j-a+1,m),v=mod(g0[j]+rp(j)+rm(next),2);if(g0[next]!==-1&&g0[next]!==v)throw Error("cycle");g0[next]=v;j=next;}while(j!==p);}
 for(let j=0;j<m;j++)g1[mod(j-1,m)]=mod(g0[j]+rm(j),2);
 const seen=Array.from({length:3},()=>new Uint8Array(n));
 for(let j=0;j<m;j++)for(let i=0;i<2;i++)for(let h=0;h<2;h++){
 const beta=Math.floor(2*j/m),gamma=(i?g1:g0)[j],alpha=mod(gamma+beta,2);
 const x=enc(u(i,j),h,j),y=enc(h+alpha,beta,J(i,j));
 [y,mul(x,y),mul(inv(x),y)].forEach((z,q)=>{if(seen[q][z])throw Error("collision "+m+","+q+","+j);seen[q][z]=1;checks++;});inputs++;
 }groups++;
}
console.log({groups,inputs,checks});