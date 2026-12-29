
const gcd=(a,b)=>b?gcd(b,a%b):(a<0n?-a:a);
class Q{constructor(n=0n,d=1n){n=BigInt(n);d=BigInt(d);if(!d)throw Error("zero");if(d<0n){n=-n;d=-d}let g=gcd(n,d);this.n=n/g;this.d=d/g} add(x){return new Q(this.n*x.d+x.n*this.d,this.d*x.d)} sub(x){return new Q(this.n*x.d-x.n*this.d,this.d*x.d)} mul(x){return new Q(this.n*x.n,this.d*x.d)} div(x){return new Q(this.n*x.d,this.d*x.n)} toString(){return this.d===1n?String(this.n):this.n+"/"+this.d}}
function parts(n,m=n){if(!n)return [[]];let a=[];for(let j=Math.min(m,n);j>=1;j--)for(let p of parts(n-j,j))a.push([j,...p]);return a}
const binom=(n,k)=>{let c=1n;for(let j=1;j<=k;j++)c=c*BigInt(n-j+1)/BigInt(j);return c};
function expansion(ell,L,ord,punctured=false){let P=[[]];for(let n=1;n<=L+ell;n++)P.push(...parts(n));let idx=new Map(P.map((p,i)=>[p.join(),i])),M=P.length,dst=(p)=>idx.get(p.sort((a,b)=>b-a).join()),J=P.findIndex(p=>p.reduce((a,b)=>a+b,0)>L);let Z=Array.from({length:M},()=>new Map());function edge(i,j,c0,c1){if(j===undefined||(punctured&&(i===0||j===0)))return;let v=Z[i].get(j)||[0n,0n];Z[i].set(j,[v[0]+BigInt(c0),v[1]+BigInt(c1)])}
for(let i=0;i<M;i++){let p=P[i],k=p.length;edge(i,dst([...p,1]),2,-2*k);for(let a of new Set(p)){let c=p.filter(x=>x===a).length,base=[...p];base.splice(base.indexOf(a),1);edge(i,dst(a===1?base:[...base,a-1]),0,c);edge(i,dst([...base,a+1]),0,c)}}
let pow=Array.from({length:M},(_,i)=>new Map([[i,[1n]]])),out=Array.from({length:J-1},()=>Array.from({length:J-1},()=>Array(ell+1).fill(0n)));
for(let j=0;j<=ell;j++){let factor=((j%2)?-1n:1n)*binom(ell,j)*2n**BigInt(ell-j);for(let i=1;i<J;i++){let s=BigInt(P[i].reduce((z,x)=>z+x*x,0))**BigInt(ell);for(let [k,a]of pow[i])if(k>=1&&k<J)for(let t=0;t<a.length;t++)out[i-1][k-1][t]+=s*factor*a[t];}if(j===ell)break;let next=Array.from({length:M},()=>new Map());for(let i=0;i<M;i++)for(let [k,a]of pow[i])for(let [h,b]of Z[k]){let c=next[i].get(h)||Array(j+2).fill(0n);for(let ai=0;ai<a.length;ai++)for(let bi=0;bi<2;bi++)c[ai+bi]+=a[ai]*b[bi];next[i].set(h,c)}pow=next}
let n=J-1,E=[new Q(2n**BigInt(ell))],V=[Array.from({length:n},(_,i)=>new Q(i===0?1:0))];
for(let k=1;k<=ord;k++){let rhs=Array.from({length:n},()=>new Q());for(let i=0;i<n;i++){for(let a=1;a<=Math.min(ell,k);a++)for(let j=0;j<n;j++)if(out[i][j][a])rhs[i]=rhs[i].sub(new Q(out[i][j][a]).mul(V[k-a][j]));for(let a=1;a<k;a++)rhs[i]=rhs[i].add(E[a].mul(V[k-a][i]))}
let v=Array.from({length:n},()=>new Q());for(let i=n-1;i>=1;i--){let x=rhs[i];for(let j=i+1;j<n;j++)if(out[i][j][0])x=x.sub(new Q(out[i][j][0]).mul(v[j]));for(let j=0;j<i;j++)if(out[i][j][0])throw Error("not triangular");v[i]=x.div(new Q(out[i][i][0]).sub(E[0]));}
let e=rhs[0];for(let j=1;j<n;j++)e=e.sub(new Q(out[0][j][0]).mul(v[j]));E.push(new Q(-e.n,e.d));V.push(v)
}
for(let k=0;k<=ord;k++)for(let i=0;i<n;i++){let r=new Q();for(let a=0;a<=Math.min(ell,k);a++)for(let j=0;j<n;j++)if(out[i][j][a])r=r.add(new Q(out[i][j][a]).mul(V[k-a][j]));for(let a=0;a<=k;a++)r=r.sub(E[a].mul(V[k-a][i]));if(r.n)throw Error("residual")}
return E.map(x=>x.toString());
}
let ans=[];for(let punctured of [false,true])for(let e=1;e<=3;e++){for(let L=3;L<=6;L++){ans.push({punctured,e,L,coeff:expansion(e,L,L-1,punctured)})}}
console.log(JSON.stringify(ans,null,2));