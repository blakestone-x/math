const mod=(x,m)=>(x%m+m)%m,gcd=(a,b)=>b?gcd(b,a%b):Math.abs(a);
function local(N,r,s){
 const m=N/2,table=new Int32Array(2*N).fill(-1);
 if(s===0){for(let i=1;i<=N;i++)for(let b=0;b<2;b++)table[b*N+i%N]=(i<=m?0:N)+mod(i<=m?2*i-1+b:2*i-b,N);return table;}
 const J=(i,j)=>mod(2*j+i,m);let a=0;while(mod((1+2*r)*a-r,m)!==0)a++;
 const g=gcd(m,1-a), f=Array(m).fill(0),cp=(i,j)=>Math.floor((j+r*J(i,j))/m),cm=(i,j)=>Math.floor((J(i,j)-j)/m);
 const rp=j=>mod(1+cp(0,j)+cp(1,mod(j-a,m)),2),rm=j=>mod(cm(0,j)+cm(1,mod(j-1,m))+f[j]+f[mod(j-1,m)],2);
 const D=Array(g).fill(0);for(let j=0;j<m;j++)D[j%g]^=rp(j)^rm(j);
 for(let p=0;p<g-1;p++)f[p]=D[p]^f[mod(p-1,g)];
 const g0=Array(m).fill(-1),g1=Array(m).fill(-1);
 for(let p=0;p<g;p++){let j=p;g0[j]=0;do{let z=mod(j-a+1,m),v=g0[j]^rp(j)^rm(z);if(g0[z]!==-1&&g0[z]!==v)throw Error("local cycle");g0[z]=v;j=z}while(j!==p)}
 for(let j=0;j<m;j++)g1[mod(j-1,m)]=g0[j]^rm(j);
 for(let j=0;j<m;j++)for(let i=0;i<2;i++)for(let h=0;h<2;h++){const b=i^f[j],v=Math.floor(2*j/m),alpha=(i?g1:g0)[j]^v;table[b*N+j+m*h]=(h^alpha)*N+J(i,j)+m*v;}
 return table;
}
let cases=0,inputs=0,checks=0,nonabelian=0;
for(let k=3;k<=10;k++){
 const M=2**k,N=M/2,order=4*M;
 for(let r=1;r<M;r+=2){const pow=[1,r,mod(r*r,M),mod(r*r*r,M)];if(mod(pow[3]*r,M)!==1)continue;
 for(let ell=0;ell<M;ell+=4){if(mod((r-1)*ell,M)!==0)continue;
 const enc=(x,u)=>u*M+mod(x,M), mul=(x,y)=>{const u=Math.floor(x/M),v=Math.floor(y/M);return enc(x%M+pow[u]*(y%M)+Math.floor((u+v)/4)*ell,mod(u+v,4));};
 const inv=x=>{let u=Math.floor(x/M),v=mod(-u,4);return enc(-pow[v]*((x%M)+Math.floor((u+v)/4)*ell),v);};
 const fromN=z=>{const b=Math.floor(z/N);return enc(2*(z%N)-ell/2*b,2*b);};
 const toN=z=>{let u=Math.floor(z/M),b=u/2,x=mod(z%M+ell/2*b,M);if(u%2||x%2)throw Error("not N");return b*N+x/2;};
 let tables=[], reps=[], beta=[];
 for(let q=0;q<4;q++){const q1=q&1,q2=q>>1,t=enc(q1,q2);reps[q]=t;beta[q]=q2+2*(q1^q2);
 const T=a=>toN(mul(mul(t,fromN(a)),inv(t))),r0=T(1),s=T(N)%N/(N/2);
 if(r0>=N||!Number.isInteger(s)||Math.floor(T(N)/N)!==1)throw Error("T form");
 tables[q]=local(N,r0,s);}
 const sets=Array.from({length:3},()=>new Uint8Array(order));
 for(let x=0;x<order;x++){let q=(x%M&1)+2*(Math.floor(x/M)&1),n=toN(mul(x,inv(reps[q]))),y=mul(fromN(tables[q][n]),reps[beta[q]]);
 for(let [j,z] of [y,mul(x,y),mul(inv(x),y)].entries()){if(sets[j][z])throw Error("global collision "+k+","+r+","+ell+","+q);sets[j][z]=1;checks++}inputs++;}
 cases++;if(r!==1)nonabelian++;
 }
 }
}
console.log({cases,nonabelian,inputs,checks});