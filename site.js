{
  const colors = { contoso: '#4b4fb5', fabrikam: '#1e7a4c', northwind: '#a63d2f' };
  const buttons = [...document.querySelectorAll('.switch button')];
  const pictures = [...document.querySelectorAll('.stage img')];
  const show = name => {
    document.documentElement.style.setProperty('--c', colors[name]);
    document.querySelector('meta[name=theme-color]').content = colors[name];
    for (const b of buttons) b.setAttribute('aria-pressed', b.value === name);
    for (const p of pictures) {
      const on = p.dataset.client === name;
      if (on) p.loading = 'eager';
      p.classList.toggle('on', on);
      p.setAttribute('aria-hidden', !on);
    }
  };
  for (const b of buttons) b.addEventListener('click', () => show(b.value));

  const find = document.getElementById('find'), count = document.getElementById('count');
  const groups = [...document.querySelectorAll('.group')];
  const filter = () => {
    const words = find.value.toLowerCase().split(/\s+/).filter(Boolean);
    let total = 0;
    for (const group of groups) {
      let shown = 0;
      for (const tool of group.querySelectorAll('li')) {
        const text = `${tool.textContent} ${tool.dataset.also} ${group.dataset.name}`.toLowerCase();
        tool.hidden = !words.every(word => text.includes(word));
        if (!tool.hidden) shown++;
      }
      group.querySelector('h3 span').textContent = shown;
      group.hidden = !shown;
      total += shown;
    }
    count.textContent = total ? `${total} ${total === 1 ? 'tool' : 'tools'}` : 'No tool matches. Try another word, such as DNS, password or certificate.';
  };
  find.addEventListener('input', filter);
  document.querySelector('.find').hidden = false;
  filter();
}
