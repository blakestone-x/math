const assert=(x,m)=>{if(!x)throw Error(JSON.stringify(m))},mod=(x,m)=>(x%m+m)%m;
function diag(r,m,c){let B=1<<r,N=4*m*B;
 const enc=(v,a,i)=>v+B*(mod(a,2*m)+2*m*i),dec=x=>[x%B,Math.floor(x/B)%(2*m),Math.floor(x/(B*2*m))];
 const mul=(x,y)=>{let[v,a,i]=dec(x),[w,b,j]=dec(y);return enc(v^w,a+(i?-1:1)*b+i*j*c,i^j)},inv=x=>{let[v,a,i]=dec(x);return enc(v,i?a-c:-a,i)};
 const z=enc(0,m,0),h=enc(1,0,0);const QN=N/2,pi=x=>{let[v,a,i]=dec(x);return v+B*(a%m+m*i)},S=q=>{let v=q%B,a=Math.floor(q/B)%m,i=Math.floor(q/(B*m));return enc(v,a,i)},qmul=(x,y)=>pi(mul(S(x),S(y))),qinv=q=>pi(inv(S(q))),hq=pi(h);return{N,QN,mul,inv,z,h,pi,S,qmul,qinv,hq}
}
function companion(d){let N=1<<d;for(let a=1;a<N;a++){let f=x=>((x<<1)&(N-1))^((x>>(d-1))?a:0);if(new Set(Array.from({length:N},(_,x)=>f(x))).size===N&&new Set(Array.from({length:N},(_,x)=>x^f(x))).size===N)return f}throw Error("companion")}
const fixtures=[];for(let r=1;r<=7;r++)for(let m of [1,2])for(let c of [0,m]){let E=diag(r,m,c),f=companion(r+1+(m===2?1:0));fixtures.push({E,f})}
for(let {k,f:arr} of [{"k":3,"f":[12,28,16,20,4,9,14,17,31,7,35,22,25,15,29,34,19,5,10,30,0,3,8,13,23,1,33,11,6,24,27,32,2,18,21,26]},{"k":9,"f":[52,39,42,45,85,88,91,11,4,62,12,5,18,13,24,27,65,68,44,37,40,43,46,51,0,94,97,9,101,104,107,56,22,25,67,70,73,76,79,82,48,86,89,3,6,100,103,106,55,58,61,64,30,33,34,53,2,96,99,17,16,15,57,1,26,29,50,74,38,41,36,84,71,90,93,7,10,102,14,31,59,23,63,66,32,35,75,78,81,49,87,92,95,98,8,19,105,54,20,60,28,21,69,72,77,80,83,47]}]){let m=3*k;for(let c of [0,m]){let E=diag(1,m,c),toOrd=x=>{let v=x%2,a=Math.floor(x/2)%m,i=Math.floor(x/(2*m));return a+m*((a%2)^v)+2*m*i},fromOrd=x=>{let a=x%(2*m),v=a%2,i=Math.floor(x/(2*m));return v+2*(a%m+m*i)};let f=x=>fromOrd(arr[toOrd(x)]);fixtures.push({E,f})}}
let cases=0,outs=0,basechecks=0;
for(let {E,f} of fixtures){let{N,QN,mul,inv,z,h,pi,S,qmul,qinv,hq}=E,F=new Int32Array(N).fill(-1),fi=Array(QN).fill(-1),sets=[new Set(),new Set(),new Set()];
for(let x=0;x<QN;x++){let y=f(x);assert(y>=0&&y<QN,"f range");fi[y]=x;[y,qmul(x,y),qmul(qinv(x),y)].forEach((a,i)=>{assert(!sets[i].has(a),[N,x,i]);sets[i].add(a);basechecks++});assert(S(qmul(hq,x))===mul(h,S(x)),"section equivariance")}
let t=x=>fi[qmul(hq,f(x))],b=x=>Number(x>t(x));for(let y=0;y<QN;y++)for(let j=0;j<2;j++){let x=mul(j?mul(z,h):0,S(y)),out=mul(b(y)?z:0,mul(j?h:0,S(f(y))));assert(F[x]===-1,"unique input");F[x]=out}
let C=[new Set(),new Set(),new Set()];for(let x=0;x<N;x++){let y=F[x];assert(y>=0,"missing");[y,mul(x,y),mul(inv(x),y)].forEach((a,i)=>{assert(!C[i].has(a),[N,x,i]);C[i].add(a);outs++})}cases++}
console.log({cases,basechecks,outs});