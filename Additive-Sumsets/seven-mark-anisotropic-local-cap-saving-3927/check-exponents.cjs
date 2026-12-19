// Analytic exponent guards for the anisotropic local four-free cap.
// Integer units 1/300000; does not test or prove the analytic counting.
const U = 300000, eps=300, k=3, loss=3;
const t=2*U/3+k, w=U/3+eps, v=2*U/3+eps+10*k;
const c=2*U/3+11*k, m=2*U/3-eps, K=4*U/3+k;
const below=(label,a,b)=>{if(!(a<b))throw Error(label+': '+a+' >= '+b);return [label,a/U,b/U]};
const two = [
 ['thin rank 2',U+2*(w+t-U)+2*(v+t-U)],
 ['thin rank 1, wide rank 2',w+t+2*(v+t-U)],
 ['both rank 1',t+w+2*v],
 ['thin vertical',4*t-2*(U-v)]
];
const three = [
 ['three thin rank 2',U+3*(w+t-U)],
 ['three thin rank 1',t+2*w],
 ['three thin vertical',3*(t-U+v)]
];
const out=[];
for (const [label,count] of two){
 out.push(below(label+' tuple count',count+loss,8*U/3));
 out.push(below(label+' weighted shell',count+4*c+2*k-4*U+loss,4*U/3));
}
for(const [label,count] of three){
 out.push(below(label+' tuple count',count+loss,2*U));
 out.push(below(label+' weighted 4+0',count+t+4*c+2*k-4*U+loss,4*U/3));
 out.push(below(label+' weighted 3+1',count+3*c+K+2*k-4*U+loss,4*U/3));
}
for(const g of [1,2])out.push(below('small multiplier g='+g,2*k+g*K+2*(4-g)*t-4*U-11*k+loss,4*U/3));
out.push(below('all large, cap success 2+2/4+0',4*t+3*c+m+2*k-4*U+loss,4*U/3));
out.push(below('all large, cap success 3+1',3*t+2*c+m+K+2*k-4*U+loss,4*U/3));
out.push(below('opposite-side scale diverges',0,U/3-eps-10*k));
console.log({checks:out.length, maxRelative:Math.max(...out.map(x=>x[1]-x[2])), outcomes:out});