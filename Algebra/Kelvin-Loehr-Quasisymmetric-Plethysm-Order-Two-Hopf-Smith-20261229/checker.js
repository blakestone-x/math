const assert=require('assert/strict'),P=2521,mod=x=>(x%P+P)%P,pow=(x,n)=>{let a=1;for(;n;n>>=1,x=mod(x*x))if(n&1)a=mod(a*x);return a};
const C=[ [[]] ];for(let n=1;n<=7;n++)C[n]=Array.from({length:n},(_,i)=>C[n-i-1].map(a=>[i+1,...a])).flat();
const primitive=[0];for(let j=1;j<=7;j++){let s=2**j-1;for(let d=1;d<j;d++)if(j%d===0)s-=d*primitive[d];assert.equal(s%j,0);primitive[j]=s/j;}
let coeffTerms=0, ranks=0, dims=0, entries=0;
function direct(n){const D=C[n].length,idx=new Map(C[n].map((a,i)=>[a.join(','),i])),A=Array.from({length:n+1},()=>Array.from({length:D},()=>Array(D).fill(0)));
for(let j=0;j<D;j++){let a=C[n][j];function spl(l,left,right,w){if(l===a.length){function inv(t,b,sign){if(t<0){A[w][idx.get([...left,...b].join(','))][j]+=sign;coeffTerms++;return;}for(const c of C[right[t]])inv(t-1,[...b,...c],(c.length%2?-1:1)*sign);}inv(right.length-1,[],1);return;}
for(let i=0;i<=a[l];i++)spl(l+1,i?[...left,i]:left,a[l]-i?[...right,a[l]-i]:right,w+i);}
spl(0,[],[],0);}return A;}
function rank(A){let m=A.length,n=A[0].length,r=0;for(let j=0;j<n&&r<m;j++){let i=r;while(i<m&&!A[i][j])i++;if(i===m)continue;[A[i],A[r]]=[A[r],A[i]];let inv=pow(A[r][j],P-2);for(let k=j;k<n;k++)A[r][k]=mod(A[r][k]*inv);for(let i=r+1;i<m;i++)if(A[i][j]){let x=A[i][j];for(let k=j;k<n;k++)A[i][k]=mod(A[i][k]-x*A[r][k]);}r++;}return r;}
function spectrum(n,m){let a=Array.from({length:n+1},()=>Array(n+1).fill(0));a[0][0]=1;for(let j=1;j<=n;j++)for(let k=0;k<primitive[j];k++)for(let w=j;w<=n;w++)for(let e=0;e<=n;e++)a[w][e]+=(e>=+(j%m===0)?a[w-j][e-+(j%m===0)]:0);return a[n];}
function choose(n,k){let x=1;for(let i=1;i<=k;i++)x=x*(n-i+1)/i;return x;}
for(let n=1;n<=7;n++){let A=direct(n),D=C[n].length; if(n===3){const ord=[[3],[2,1],[1,2],[1,1,1]].map(x=>C[n].findIndex(a=>a.join()==x.join())); const src=[[[-1,0,0,1],[1,0,-1,0],[1,-1,0,0],[-1,1,0,0]],[[0,0,0,0],[0,0,-1,1],[1,-1,0,0],[-1,2,-1,0]],[[0,0,0,0],[1,0,-1,0],[0,-1,0,1],[-1,2,-1,0]],[[0,0,0,0],[0,0,0,0],[0,0,0,0],[-1,3,-3,1]]];for(let i=0;i<4;i++)for(let j=0;j<4;j++)for(let w=0;w<4;w++)assert.equal(A[w][ord[j]][ord[i]],src[i][j][w],'source matrix');}
for(let m=1;m<=n+1;m++){let z=pow(17,(P-1)/m);assert.equal(pow(z,m),1);for(let i=1;i<m;i++)assert.notEqual(pow(z,i),1);
let spec=spectrum(n,m);assert.equal(spec.reduce((a,b)=>a+b),D);let R=Math.floor(n/m)+1;let J=Array.from({length:R},(_,h)=>Array.from({length:D},(_,i)=>Array.from({length:D},(_,j)=>{let s=0;for(let w=h;w<=n;w++){s+=A[w][i][j]*choose(w,h)*pow(z,w-h);entries++;}return mod(s);})));
for(let r=1;r<=R;r++){let B=Array.from({length:r*D},(_,i)=>Array.from({length:r*D},(_,j)=>Math.floor(i/D)<Math.floor(j/D)?0:J[Math.floor(i/D)-Math.floor(j/D)][i%D][j%D]));let got=rank(B),ex=spec.reduce((a,c,e)=>a+c*Math.max(0,r-e),0);assert.equal(got,ex,'n='+n+' m='+m+' r='+r);ranks++;dims+=r*D;}
}}console.log({primitive,coeffTerms,ranks,dims,entries});
