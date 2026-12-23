(() => {
  const root = document.documentElement;
  const system = matchMedia('(prefers-color-scheme: dark)');
  let saved;
  try { saved = localStorage.getItem('kn-theme'); } catch {}
  function apply() {
    const dark = saved ? saved === 'dark' : system.matches;
    root.dataset.theme = dark ? 'dark' : 'light';
    document.querySelector('meta[name=theme-color]').content = dark ? '#080e14' : '#f5f7f9';
    const button = document.querySelector('#theme');
    if (button) {
      const vi = root.lang === 'vi';
      button.title = dark ? (vi ? 'Chế độ sáng' : 'Light mode') : (vi ? 'Chế độ tối' : 'Dark mode');
      button.setAttribute('aria-label', button.title);
      const swap = button.querySelector('.t-icon-swap');
      if (swap) swap.dataset.state = dark ? 'a' : 'b';
      button.hidden = false;
    }
    window.dispatchEvent(new Event('academy-theme'));
  }
  apply();
  system.onchange = apply;
  document.addEventListener('DOMContentLoaded', () => {
    apply();
    document.querySelector('#theme')?.addEventListener('click', () => {
      saved = root.dataset.theme === 'dark' ? 'light' : 'dark';
      try { localStorage.setItem('kn-theme', saved); } catch {}
      apply();
    });
  });
})();
