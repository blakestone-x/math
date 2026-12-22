
const P=10n**16n;
const v=(n,d=1n)=>BigInt(n)*P/BigInt(d);
const mul=(x,y)=>x*y/P, div=(x,y)=>x*P/y;
const ceil=(n,d)=> (n+d-1n)/d;
const max=(...a)=>a.reduce((x,y)=>x>y?x:y),min=(...a)=>a.reduce((x,y)=>x<y?x:y);
const atanh2=z=>{let w=z,s=0n;for(let j=1n;j<=39n;j+=2n){s+=w/j;w=mul(mul(w,z),z);}return 2n*s;};
const LN2=atanh2(P/3n);
const ll=x=>{if(x<P)throw 'x<1';let k=0n;while(x>=2n*P){x/=2n;k++;}return k*LN2+atanh2(div(x-P,x+P));};
// for all inputs here (<=10^5), ln x is between ll(x) and ll(x)+10^-11; see rational error in prose
const err=100000n;
const positive=x=>{if(!x)return [0n,0n];const lo=ll(div(P,x));return [-mul(x,lo+err)-2n,-mul(x,lo)+2n];};
const H=(a,r)=>{const A=positive(a),R=positive(r),D=positive(a-r);return [A[0]-R[1]-D[1],A[1]-R[0]-D[0]];};
const lower=(t,X,E,q=P)=>{if(t<=0n)return 0n;const z=P+ceil(2n*E*q,t),zlo=P+2n*E*q/t;return (t*q/P)*ll(P+mul(X,zlo))/z;};
const M=v(478,1000), Q=2n*M, X=div(3n*M-P,P-2n*M), bound=v(725,10000);
const ck1=([l,L,d,D])=>{
 if(l+d>M)return true;
 const s=M-L, i=max(0n,M-L-D);
 return max(lower(s,X,v(3,2)-2n*l+2n*D),lower(l,P,v(3,2)-2n*(M-L)+L/2n+1n,Q),lower(l+d,P,v(3,2)-2n*i+L+2n*D,Q))>bound;
};
const total=H(P-M,M)[1];

const split=(initial,ck)=>{let stack=[initial],n=0;while(stack.length){const b=stack.pop();n++;if(ck(b))continue;
 let j=0; for(let k=2;k<b.length;k+=2)if(b[k+1]-b[k]>b[j+1]-b[j])j=k;
 if(b[j+1]-b[j]<P/10000000n)throw [b.map(String),n];
 const h=(b[j]+b[j+1])/2n,b1=[...b],b2=[...b];b1[j+1]=h;b2[j]=h;stack.push(b1,b2);
 }return n;};
const cut=v(5035,10000), b=P-cut;
const ck2=([a,A,f,F,t,T])=>{
 if(f>3n*(2n*A-P)||t>P-a)return true;
 const base=3n*(A-f),x=div(2n*M+a-P,P-2n*M);
 const uraw=max(0n,P-A-2n*F-T);
 const tests=[lower(t,x,base+2n*t)];
 for(const c of [v(23,100),v(25,100),v(27,100),v(29,100),v(31,100)]){
   const u=min(c,uraw),q=div(M-c,P-M-c);
   tests.push(lower(u,q,base+u/2n+1n));
 }
 return max(...tests)+H(a,M)[0]>total;
};
const ans1=split([0n,M,0n,M],ck1),ans2=split([cut,P-M,0n,3n*(P-2n*M),0n,b],ck2);
if(total-H(b,M)[0]>=bound||H(P-b,b)[1]>=bound)throw 'endpoint';
console.log({small_shore_boxes:ans1,large_shore_boxes:ans2});
