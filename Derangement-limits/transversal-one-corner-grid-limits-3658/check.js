// [n, ungridded total, ungridded deranged, gridded total, gridded deranged].
function words(counts, f, p=[]) {if(counts.every(c=>c===0)){f(p);return}for(let i=0;i<counts.length;i++)if(counts[i]>0){counts[i]--;p.push(i);words(counts,f,p);p.pop();counts[i]++}}
function count(n,hInc){const set=new Set(), fixedset=new Set();let g=0, gd=0;
for(let b=0;b<=n;b++)for(let m=0;m<=n-b;m++)for(let t=0;t<=n-b-m;t++){
const h=n-b-m-t;
words([m,h], row=>{const cy=[], hy=[];row.forEach((v,i)=>(v===0?cy:hy).push(b+i+1));
words([b,m,t], col=>{let ib=0,ic=0,it=0;const a=col.map(v=>v===0?b-ib++:v===1?cy[ic++]:b+m+h+(++it)).concat(hInc?hy:[...hy].reverse());const key=a.map(x=>String.fromCharCode(32+x)).join("");set.add(key);g++;if(a.every((v,i)=>v!==i+1)) {fixedset.add(key);gd++;}})})
}
return [n,set.size,fixedset.size,g,gd];}

for(let n=3;n<=11;n++) console.log(JSON.stringify([count(n,true),count(n,false)]));
