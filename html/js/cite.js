// Zitiervorschlag: Abrufdatum eintragen und Kopieren-Schaltfläche
(function () {
  const today = new Date();
  document.querySelectorAll('.cite-date').forEach((el) => {
    el.textContent = today.toLocaleDateString(el.dataset.locale || 'de-DE', {
      day: 'numeric', month: 'long', year: 'numeric'
    });
    el.closest('.cite-accessed')?.classList.add('ready');
  });

  // Fallback für Umgebungen ohne Clipboard-API (oder ohne Berechtigung)
  const legacyCopy = (text) => {
    const ta = document.createElement('textarea');
    ta.value = text;
    ta.setAttribute('readonly', '');
    ta.style.position = 'fixed';
    ta.style.opacity = '0';
    document.body.appendChild(ta);
    ta.select();
    const ok = document.execCommand('copy');
    ta.remove();
    return ok ? Promise.resolve() : Promise.reject(new Error('copy failed'));
  };
  const copy = (text) => navigator.clipboard
    ? navigator.clipboard.writeText(text).catch(() => legacyCopy(text))
    : legacyCopy(text);

  document.querySelectorAll('.cite-box').forEach((box) => {
    const btn = box.querySelector('.cite-copy');
    if (!btn) return;
    btn.addEventListener('click', () => {
      const lang = document.documentElement.dataset.lang === 'en' ? 'en' : 'de';
      const p = box.querySelector('blockquote .lang-' + lang);
      const text = p.textContent.replace(/\s+/g, ' ').trim();
      copy(text).then(() => {
        const icon = btn.querySelector('.bi');
        icon.classList.replace('bi-clipboard', 'bi-clipboard-check');
        btn.classList.add('copied');
        setTimeout(() => {
          icon.classList.replace('bi-clipboard-check', 'bi-clipboard');
          btn.classList.remove('copied');
        }, 2000);
      });
    });
  });
})();
