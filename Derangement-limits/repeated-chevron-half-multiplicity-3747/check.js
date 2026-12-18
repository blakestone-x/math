function choose(n,k){if(k<0||k>n)return 0n;let x=1n;for(let i=1;i<=k;i++)x=x*BigInt(n-i+1)/BigInt(i);return x;}
function S(k,l){if(k===1)return 1n;let s=0n;for(let j=0;j<=l;j++)s+=choose(l,j)**2n*S(k-1,l-j);return s;}
function marked(k,n){let a=0n;for(let l=0;2*l<=n;l++)a+=BigInt(k)**BigInt(n-2*l)*choose(n+1,2*l+1)*S(k,l);return a;}
function* perms(n,p=[],M=0){if(p.length===n){yield p;return;}for(let x=1;x<=n;x++)if(!(M>>(x-1)&1))yield*perms(n,[...p,x],M|1<<(x-1));}
function piece(p,y,a,b){let up=0,down=p.length+1;for(let i=a;i<b;i++)if(p[i]<=y){if(p[i]<up)return false;up=p[i];}else{if(p[i]>down)return false;down=p[i];}return true;}
function marks(p,y,k,a=0){if(k===1)return +piece(p,y,a,p.length);let m=0;for(let b=a;b<=p.length;b++){if(!piece(p,y,a,b))break;m+=marks(p,y,k-1,b);}return m;}
for(let k=1;k<=4;k++)for(let n=0;n<=7;n++){let A=0n,U=0;for(const p of perms(n)){let g=0;for(let y=0;y<=n;y++)g+=marks(p,y,k);A+=BigInt(g);U+=+(g>0);}if(A!==marked(k,n))throw Error("marked identity "+k+" "+n);console.log(k,n,A.toString(),U);}
for(let k=1;k<=40;k++){
 const d=BigInt(2*k),den=d**BigInt(k),t=[den];for(let j=1;j<=k;j++){if(t[j-1]%d)throw Error("common denominator");t.push(t[j-1]/d*BigInt(k-j+1));}t.push(0n,0n);
 let w=0n,s=0n;for(let j=0;j<=k;j++){const x=t[j]-2n*t[j+1]+t[j+2];if(x<0n)throw Error("negative probability");w+=x;s+=BigInt(j+1)*x;}
 if(s!==den||2n*w!==den)throw Error("limit check "+k);
}
console.log("exact marked identity through n=7, k≤4; limiting probability and factor through k=40");
