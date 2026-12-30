const inputs=[[3,1,[0]],[5,1,[0]],[7,1,[0]],[11,1,[0]],[13,1,[0]],[17,1,[0]],[19,1,[0]],[23,1,[0]],[29,1,[0]],[31,1,[0]],[37,1,[0]],[41,1,[0]],[43,1,[0]],[3,2,[2,0]],[5,2,[3,0]],[3,3,[1,1,0]],[7,2,[6,0]]];
function checks(p,e,mod){const q=p**e,N=2*(q+1),M=(q*q-1)/2,A=(q-1)/2,ap=(p-1)/2;
const m=x=>((x%p)+p)%p, digits=x=>Array.from({length:e},(_,i)=>Math.floor(x/p**i)%p), enc=x=>x.reduce((s,a,i)=>s+m(a)*p**i,0),add=(a,b)=>enc(digits(a).map((x,i)=>x+digits(b)[i]));
function mul(a,b){let da=digits(a),db=digits(b),c=Array(2*e-1).fill(0);for(let i=0;i<e;i++)for(let j=0;j<e;j++)c[i+j]=m(c[i+j]+da[i]*db[j]);for(let k=2*e-2;k>=e;k--)for(let j=0;j<e;j++)c[k-e+j]=m(c[k-e+j]+c[k]*mod[j]);return enc(c.slice(0,e));}
const sq=new Set(Array.from({length:q},(_,x)=>mul(x,x))),D=Array.from({length:q},(_,i)=>i).find(i=>!sq.has(i));if(sq.size!==(q+1)/2)throw ['F field square count',p,e,sq.size];
const kmul=(a,b)=>add(mul(a%q,b%q),mul(D,mul(Math.floor(a/q),Math.floor(b/q))))+q*add(mul(a%q,Math.floor(b/q)),mul(Math.floor(a/q),b%q));
const kadd=(a,b)=>add(a%q,b%q)+q*add(Math.floor(a/q),Math.floor(b/q));
const pow=(a,n)=>{let v=1;while(n){if(n%2)v=kmul(v,a);a=kmul(a,a);n=Math.floor(n/2)}return v};
let g;for(let x=2;x<q*q;x++){let a=1,order=0;do{a=kmul(a,x);order++;if(!a||order>q*q-1)break}while(a!==1);if(order===q*q-1&&a===1){g=x;break}}
if(!g)throw ['no primitive generator',p,e];const reps=Array.from({length:N},(_,j)=>pow(g,j)),C=g;
let f=reps.map(c=>(q+Array.from({length:q},(_,t)=>{let v=pow(kadd(c,kmul(C,mul(t,t))),M);if(v!==0&&v!==1&&v!==p-1)throw ['bad quadratic',p,e,v];return v===p-1?-1:v}).reduce((a,b)=>a+b,0))/2);
let coeff=[];for(let j=0;j<N;j++){let z=0;for(let k=0;k<N;k++)z=kadd(z,kmul(m(f[k]),pow(reps[k],(q*q-1-A*j%(q*q-1))%(q*q-1))));if(z)coeff.push(j);}
let ex=[0];for(let l=0;l<=A;l++)if(digits(l).every(t=>t<=ap))ex.push(2*l+1);
if(String(ex)!==String(coeff))throw ['Fourier',p,e,coeff,ex];let ncheck=0;for(let i=0;i<N;i++){let row=0;for(let j=0;j<N;j++)row+=f[(i+j)%N];if(row!==q*q+q+1)throw ['sum',p,e,row];for(let j=0;j<N;j++){let sum=0;for(let k=0;k<N;k++)sum+=f[(i+k)%N]*f[(k+j)%N];if(sum!==(i===j?q*q:0)+(q+1)*(q*q+1)/2)throw ['square',p,e,i,j,sum];ncheck++;}}return {p,e,q,N,nonzero:coeff.length,checks:ncheck};}
const result=inputs.map(x=>checks(...x)); console.log(JSON.stringify(result));
