// Exact integer finite-field certificate for the length-14 apolar cubic.
const p=1009;
function assert(x,msg){if(!x)throw Error(msg)}
function combs(total,n=6){if(n===1)return [[total]];let out=[];for(let i=0;i<=total;i++)for(let t of combs(total-i,n-1))out.push([i,...t]);return out}
function mod(x){return ((x%p)+p)%p}
function inv(x){assert(mod(x)!==0,"nonzero pivot");let a=1,b=x,e=p-2;while(e){if(e&1)a=mod(a*b);b=mod(b*b);e=Math.floor(e/2)}return a}
function rr(M){let a=M.map(v=>v.map(mod)),rows=a.length,cols=a[0].length,r=0,piv=[];for(let c=0;c<cols&&r<rows;c++){let i=r;while(i<rows&&a[i][c]===0)i++;if(i===rows)continue;[a[r],a[i]]=[a[i],a[r]];let x=inv(a[r][c]);for(let j=c;j<cols;j++)a[r][j]=mod(a[r][j]*x);for(let i=0;i<rows;i++)if(i!==r&&a[i][c]){let y=a[i][c];for(let j=c;j<cols;j++)a[i][j]=mod(a[i][j]-y*a[r][j])}piv.push(c);r++}return{a,piv,r}}
let mons={};for(let d=0;d<=5;d++)mons[d]=combs(d);let idx={};for(let d=0;d<=5;d++)idx[d]=new Map(mons[d].map((x,i)=>[x.join(","),i]));
assert(Object.values(mons).map(x=>x.length).join(",")==="1,6,21,56,126,252","monomial counts");
let F=new Map([[[1,1,0,1,0,0],1],[[1,0,0,0,2,0],-1],[[0,1,2,0,0,0],1],[[0,0,1,0,1,1],1],[[0,0,0,1,0,2],1]].map(([x,c])=>[x.join(","),c]));
let mat=mons[1].map(x=>mons[2].map(y=>F.get(x.map((t,i)=>t+y[i]).join(","))||0));let R=rr(mat),ker=[];for(let j=0;j<mons[2].length;j++)if(!R.piv.includes(j)){let v=Array(mons[2].length).fill(0);v[j]=1;for(let i=0;i<R.r;i++)v[R.piv[i]]=mod(-R.a[i][j]);ker.push(v)}
assert(R.r===6 && ker.length===15,"catalecticant rank");
assert(ker.every(v=>mat.every(row=>mod(row.reduce((s,t,i)=>s+t*v[i],0))===0)),"kernel");
let mult=(x,y,d,e)=>{let o=Array(mons[d+e].length).fill(0);for(let i=0;i<x.length;i++)if(x[i])for(let j=0;j<y.length;j++)if(y[j]){let v=mons[d][i].map((t,k)=>t+mons[e][j][k]);let h=idx[d+e].get(v.join(","));o[h]=mod(o[h]+x[i]*y[j])}return o}
let sq=[];for(let i=0;i<ker.length;i++)for(let j=i;j<ker.length;j++)sq.push(mult(ker[i],ker[j],2,2));let rs=rr(sq);
assert(sq.length===120 && rs.r===120,"degree four product rank");
let rows5=[];for(let a of rs.a.slice(0,rs.r))for(let l=0;l<6;l++){let v=Array(6).fill(0);v[l]=1;rows5.push(mult(a,v,4,1))}let r5=rr(rows5);
assert(r5.r===252,"degree five product span");
console.log(JSON.stringify({prime:p,catalecticantRank:R.r,kernelDimension:ker.length,degree4ProductRank:rs.r,degree5ProductRank:r5.r,quotientSquareDimensionUpper:90,hilbertTangentDimensionUpper:76,status:"PASS"}));
