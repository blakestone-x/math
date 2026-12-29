const p=1009,mod=x=>((x%p)+p)%p;let I=1;while(mod(I*I+1)!==0)I++;
const pow=(a,e)=>{let r=1;if(e<0){a=pow(a,p-2);e=-e}while(e){if(e%2)r=mod(r*a);a=mod(a*a);e=Math.floor(e/2)}return r};
let seed=5311627;const rnd=n=>{seed=(Math.imul(seed,1664525)+1013904223)>>>0;return seed%n};
const assert=x=>{if(!x)throw Error("failure")};const gcd=(a,b)=>b?gcd(b,a%b):a;
const mat=d=>Array.from({length:d},()=>Array(d).fill(0));
function commRank(Ms,d){let rows=[];for(let M of Ms)for(let i=0;i<d;i++)for(let j=0;j<d;j++){let v=Array(d*d).fill(0);for(let k=0;k<d;k++){v[i*d+k]=mod(v[i*d+k]+M[k][j]);v[k*d+j]=mod(v[k*d+j]-M[i][k])}rows.push(v)}let r=0;for(let c=0;c<d*d;c++){let rr=rows.findIndex((x,i)=>i>=r&&x[c]);if(rr<0)continue;[rows[r],rows[rr]]=[rows[rr],rows[r]];let inv=pow(rows[r][c],p-2);for(let k=c;k<d*d;k++)rows[r][k]=mod(rows[r][k]*inv);for(let j=r+1;j<rows.length;j++){let t=rows[j][c];if(t)for(let k=c;k<d*d;k++)rows[j][k]=mod(rows[j][k]-t*rows[r][k])}r++}return r}
let count=0,bloch=0,gram=0,rankPass=0,reducible=0;
for(let d=1;d<=9;d++)for(let t=0;t<36;t++){
 let aa=Array(d+1).fill(0),bb=Array(d+1).fill(0),g0=1+rnd(d);while(d%g0)g0--;
 let supp=[];for(let k=1;k<=d;k++)if(k%g0===0&&(k===d||rnd(3)>0)){let a=rnd(13)-6,b=rnd(13)-6;if(!a&&!b)a=1;aa[k]=mod(a+b*I);bb[k]=mod(a-b*I);supp.push(k)}
 if(!aa[d]||!bb[d]){aa[d]=bb[d]=1}
 aa[0]=bb[0]=rnd(11);let g=supp.reduce(gcd,0);if(g>1)reducible++;
 const c=k=>Math.abs(k)>d?0:k>=0?aa[k]:bb[-k];
 let C=mat(d),R=mat(d),Rs=mat(d),D=mat(d);
 for(let i=0;i<d;i++)for(let j=0;j<d;j++){C[i][j]=c(i-j);R[i][j]=c(d+i-j);Rs[i][j]=c(-d+i-j)}
 // Hankel Gram against negative-tail multiplication.
 for(let i=0;i<d;i++)for(let j=0;j<d;j++){let x=0,y=0;for(let k=0;k<d;k++){x=mod(x+R[i][k]*Rs[k][j]);y=mod(y+c(i+d-k)*c(k-d-j))}assert(x===y);gram++}
 for(let z of [2,3,5,7,11]){let w=pow(z,d),rho=0;for(let k=-d;k<=d;k++)rho=mod(rho+c(k)*pow(z,k));for(let i=0;i<d;i++){let u=0;for(let j=0;j<d;j++)u=mod(u+mod(C[i][j]+w*R[i][j]+pow(w,-1)*Rs[i][j])*pow(z,-j));assert(u===mod(rho*pow(z,-i)));bloch++}}
 let rank=commRank([C,R,Rs],d);assert(d*d-rank===g*g);rankPass++;count++;
}console.log({count,bloch,gram,rankPass,reducible,p,I});
