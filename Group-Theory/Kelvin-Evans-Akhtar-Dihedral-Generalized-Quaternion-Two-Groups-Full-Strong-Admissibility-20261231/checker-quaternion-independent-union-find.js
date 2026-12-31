"use strict";
const mod=(x,n)=>(x%n+n)%n;
function assert(z,m){if(!z)throw Error(m)}
function check(mapping,N){let M=2*N,m=N/2,P=[new Uint8Array(M),new Uint8Array(M),new Uint8Array(M)],par=Array.from({length:6},()=>new Uint8Array(N));for(let g=0;g<M;g++){let f=mapping[g];assert(f>=0&&f<M,"range");let j=g>=N?1:0,l=f>=N?1:0,x=g%N,y=f%N;let f1=mod(x+(j?-y:y)+m*j*l,N)+(j^l)*N,f2=mod((j?x-m:-x)+(j?-y:y)+m*j*l,N)+(j^l)*N;[f,f1,f2].forEach((v,i)=>{assert(P[i][v]===0,"collision "+g+" "+i);P[i][v]=1;});if(!j){par[l][mod(x+y,N)]++;par[2+l][mod(y-x,N)]++;} else par[4+l][mod(x-y,N)]++;}for(let a=0;a<6;a++)for(let r=0;r<N;r++)assert(par[a][r]===((r%2)===(a%2)?1:0),"parity");return 3*M;}
function run(m){
 const N=2*m,h=m/2,n=N,xx=new Int32Array(n),yy=new Int32Array(n),prod=new Int32Array(n),coset=new Uint8Array(n);
 for(let l=0;l<2;l++)for(let t=0;t<m;t++){let j=l*m+t,s=mod((2*(t+1))%(m+1)-1+l*h,m);xx[j]=mod(s-t,m);yy[j]=mod(2*t+l+xx[j],N);prod[j]=mod(2*t+l-(h-2+2*l),N);coset[j]=1-l;
 assert(mod(yy[j]+xx[j],N)===2*s+l,"v");}
 const swap=(a,b,c,d)=>{let i=a*m+b,j=c*m+d;[prod[i],prod[j]]=[prod[j],prod[i]];[coset[i],coset[j]]=[coset[j],coset[i]]};
 if(m%3===1){let a=(h+1)/3,A=(5*a-1)/2,B=A-1,C=A-2,D=h/2,E=(a-1)/2;
 swap(1,A,1,A+h);swap(0,B,0,B+h);swap(0,B+h,1,C);swap(1,D,1,D+h);swap(1,E,1,E+h);
 }else{let a=(h-1)/3,A=(a+1)/2,B=h/2,C=(5*a+1)/2,D=A-1,E=A-2;
 swap(1,A,1,A+h);swap(1,B,1,B+h);swap(1,C,1,C+h);swap(0,D,0,D+h);swap(0,D+h,1,E);}
 let parent=new Int32Array(n),size=new Int32Array(n),rel=new Uint8Array(n);
 for(let i=0;i<n;i++){parent[i]=i;size[i]=1}
 function find(i){let x=i,b=0;while(parent[x]!==x){b^=rel[x];x=parent[x]}return [x,b]}
 function eq(i,j,c){let [a,x]=find(i),[b,y]=find(j);if(a===b){assert((x^y)===c,"parity conflict");return;}if(size[a]<size[b]){[a,b]=[b,a];[x,y]=[y,x]}parent[b]=a;rel[b]=x^y^c;size[a]+=size[b]}
 function fibers(k){return {row:new Int32Array(k).fill(-1),bit:new Uint8Array(k),count:new Uint8Array(k)}}
 function add(f,k,row,high){assert(f.count[k]<2,"fiber overflow");if(f.count[k]++===0){f.row[k]=row;f.bit[k]=high}else eq(f.row[k],row,1^f.bit[k]^high);}
 const domains=fibers(m),images=fibers(2*m);
 for(let i=0;i<n;i++){let l=Math.floor(i/m),r=mod(-xx[i]-prod[i],N);
 add(domains,xx[i],i,0);add(images,l*m+yy[i]%m,i,Math.floor(yy[i]/m));add(images,(1-coset[i])*m+r%m,i,Math.floor(r/m));}
 for(let f of [domains,images])assert(f.count.every(c=>c===2),"fiber not paired");
 let roots=0;for(let i=0;i<n;i++)if(parent[i]===i)roots++;assert(roots===3,"wrong lifted components "+roots);
 let f=new Int32Array(4*m).fill(-1),z=new Uint8Array(n);
 for(let i=0;i<n;i++)z[i]=find(i)[1];
 for(let i=0;i<n;i++){let l=Math.floor(i/m),x=xx[i]+m*z[i],y=mod(yy[i]+m*z[i],N),refl=mod(-x,N)+N;
 assert(f[x]===-1&&f[refl]===-1,"domain");f[x]=y+l*N;f[refl]=mod(-x-prod[i],N)+(1-coset[i])*N;}
 return {m,components:roots,comparisons:check(f,N)};
}
const small=[14,24,21,28,25,16,6,11,2,26,23,13,8,3,29,7,0,5,12,15,10,20,4,9,31,1,19,22,17,30,27,18];
let reports=[{m:8,comparisons:check(small,16)}];for(let m=16;m<=65536;m*=2)reports.push(run(m));
console.log(JSON.stringify({reports,inputs:reports.reduce((s,r)=>s+4*r.m,0),comparisons:reports.reduce((s,r)=>s+r.comparisons,0),status:"PASS"}));
