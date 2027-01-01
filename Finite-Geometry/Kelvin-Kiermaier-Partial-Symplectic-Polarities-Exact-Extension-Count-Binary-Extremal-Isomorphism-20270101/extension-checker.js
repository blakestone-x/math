const text=x=>console.log(JSON.stringify(x));
let seed=0x519fe32f;function rnd(n){seed=(Math.imul(seed,1664525)+1013904223)>>>0;return Math.floor(seed*n/4294967296)}
function audit(q,n=4){const add=(a,b)=>q===4?a^b:(a+b)%q;const neg=a=>q===4?a:(q-a)%q;function mul(a,b){if(q!==4)return a*b%q;let z=0;while(b){if(b&1)z^=a;b>>=1;a<<=1;if(a&4)a^=7}return z}
 function inv(a){if(!a)throw Error("zero");for(let b=1;b<q;b++)if(mul(a,b)===1)return b;throw Error("inverse")}
 function dot(a,b){let z=0;for(let i=0;i<a.length;i++)z=add(z,mul(a[i],b[i]));return z}
 function rank(a){if(!a.length)return 0;let b=a.map(x=>x.slice()),r=0;for(let j=0;j<b[0].length&&r<b.length;j++){let i=r;while(i<b.length&&!b[i][j])i++;if(i===b.length)continue;[b[r],b[i]]=[b[i],b[r]];let f=inv(b[r][j]);for(let k=j;k<b[r].length;k++)b[r][k]=mul(b[r][k],f);for(let i=r+1;i<b.length;i++){let f=b[i][j];if(!f)continue;for(let k=j;k<b[i].length;k++)b[i][k]=add(b[i][k],neg(mul(f,b[r][k])))}r++}return r}
 function digits(s,n){return Array.from({length:n},()=>{let a=s%q;s=Math.floor(s/q);return a})}
 function norm(v){const a=v.find(x=>x);return a===undefined?null:v.map(x=>mul(x,inv(a)))}
 function eq(a,b){return a&&b&&a.every((v,i)=>v===b[i])}
 const pts=[];for(let s=1;s<q**n;s++){let a=digits(s,n);if(a.find(x=>x)===1)pts.push(a)}
 let forms=[];for(let a=1;a<q**(n*(n-1)/2);a++){let ds=digits(a,n*(n-1)/2);if(ds.find(x=>x)!==1)continue;let B=Array.from({length:n},()=>Array(n).fill(0));let j=0;for(let x=0;x<n;x++)for(let y=x+1;y<n;y++){let b=ds[j++];B[x][y]=b;B[y][x]=neg(b)}if(rank(B)===n)forms.push(B)}
 function pol(u,B){return norm(Array.from({length:n},(_,j)=>dot(u,B.map(x=>x[j]))))}
 function gl(d){let z=1n;for(let i=0;i<d;i++)z*=BigInt(q**d-q**i);return z}
 function sp(d){let z=1n;for(let i=1;i<=d/2;i++)z*=BigInt(q**(2*i-1))*BigInt(q**(2*i)-1);return z}
 let fx=0,non=0,yes=0,calcs=0,brute=0,graphTests=0,counts=new Map; function coords(u,B){for(let j=0;j<q**B.length;j++){let v=digits(j,B.length),s=Array(u.length).fill(0);for(let i=0;i<B.length;i++)for(let k=0;k<s.length;k++)s[k]=add(s[k],mul(v[i],B[i][k]));if(eq(s,u))return v}return null} function gains(us,ps,w){if(!us.length)return 1n;if(rank(ps)!==w)return 0n;let ids=[],ub=[],pb=[];for(let i=0;i<us.length;i++)if(rank(ub.concat([us[i]]))>ub.length){ids.push(i);ub.push(us[i]);pb.push(ps[i])}if(rank(pb)!==w)return 0n;let adj=us.map(()=>[]);function edge(i,j,r){adj[i].push([j,r]);adj[j].push([i,inv(r)])}for(let i=0;i<us.length;i++){let a=coords(us[i],ub),b=coords(ps[i],pb);if(!a||!b)throw Error('coordinates');for(let j=0;j<w;j++){if((a[j]===0)!==(b[j]===0))return 0n;if(a[j])edge(i,ids[j],mul(b[j],inv(a[j])))}}for(let i=0;i<us.length;i++)for(let j=i+1;j<us.length;j++){let a=dot(ps[i],us[j]),b=dot(ps[j],us[i]);if((a===0)!==(b===0))return 0n;if(a)edge(i,j,mul(neg(a),inv(b)))}let val=us.map(()=>0),k=0;for(let i=0;i<val.length;i++)if(!val[i]){k++;val[i]=1;let Q=[i];for(let v of Q)for(let [j,r] of adj[v]){let x=mul(val[v],r);if(!val[j]){val[j]=x;Q.push(j)}else if(val[j]!==x)return 0n}}return BigInt(q-1)**BigInt(k)}
 for(let j=0;j<120;j++){let us=[],ps=[],a=j%7;
  for(let s=0;s<a;s++){let u=pts[rnd(pts.length)];if(us.some(v=>eq(v,u))){s--;continue}let cand=pts.filter(p=>dot(p,u)===0&&!ps.some(t=>eq(t,p))&&us.every((v,i)=>(dot(p,v)===0)===(dot(ps[i],u)===0)));if(!cand.length)break;us.push(u);ps.push(cand[rnd(cand.length)])}
  if(j>=60){const B=forms[rnd(forms.length)];ps=us.map(u=>pol(u,B))}
  const w=rank(us),r=w-rank(ps.map(p=>us.map(u=>dot(p,u)))),c=n-w;let z=0n;
  if(rank(ps)===w&&r<=c){let cc=Array(us.length).fill(1);
   function rec(i){if(i===us.length){calcs++;for(let k=0;k<us.length;k++)for(let l=k+1;l<us.length;l++)if(add(mul(cc[k],dot(ps[k],us[l])),mul(cc[l],dot(ps[l],us[k]))))return;
    if(rank(us.map((u,k)=>u.concat(ps[k].map(x=>mul(cc[k],x)))))===w)z++;return}
    for(let t=1;t<q;t++){cc[i]=t;rec(i+1)}}
   rec(0);graphTests++;if(gains(us,ps,w)!==z)throw Error('gain count');if(z){const dd=c-r;if(dd%2)throw Error("parity");z*=BigInt(q)**BigInt(r*(r-1)/2+r*(c-r));z*=gl(dd)/sp(dd);if(z%BigInt(q-1)!==0n)throw Error("scalar");z/=BigInt(q-1)}}
  let got=0;for(let B of forms){brute++;if(us.every((u,i)=>eq(pol(u,B),ps[i])))got++}if(BigInt(got)!==z)throw Error(JSON.stringify({q,j,us,ps,w,r,c,got,z:z.toString()}));fx++;if(got)yes++;else non++;counts.set(got,(counts.get(got)||0)+1)
 }text({q,n,forms:forms.length,fixtures:fx,yes,non,calcs,brute,graphTests,hist:[...counts].sort((a,b)=>a[0]-b[0])})}
for(let q of [2,3,4,5])audit(q)