document.querySelectorAll('#copy, .copy-btn').forEach(btn => {
  btn.onclick = () => {
    const el = document.querySelector('#ca span, #ca-text') || document.getElementById('ca');
    const t = (el && el.textContent || '').trim();
    if (t.startsWith('0x')) { navigator.clipboard.writeText(t); btn.textContent = 'Copied'; setTimeout(()=>btn.textContent='Copy',1500); }
  };
});
document.querySelectorAll('nav .links a').forEach(a => {
  const p = location.pathname.split('/').pop() || 'index.html';
  if (a.getAttribute('href') === p) a.classList.add('active');
});
