// Common utilities for all pages
window.ShigotoLink = (function () {
  const FAV_KEY = 'shigoto_link_favorites_v1';

  function getFavorites() {
    try {
      return JSON.parse(localStorage.getItem(FAV_KEY)) || [];
    } catch (e) {
      return [];
    }
  }
  function saveFavorites(list) {
    localStorage.setItem(FAV_KEY, JSON.stringify(list));
  }
  function isFavorite(jobId) {
    return getFavorites().some((f) => f.id === jobId);
  }
  function toggleFavorite(jobId, meta) {
    const list = getFavorites();
    const idx = list.findIndex((f) => f.id === jobId);
    if (idx >= 0) {
      list.splice(idx, 1);
    } else {
      list.push({ id: jobId, meta: meta || null });
    }
    saveFavorites(list);
    return idx < 0;
  }
  function formatYen(n) {
    if (n == null) return '—';
    return '¥' + Number(n).toLocaleString('ja-JP');
  }
  function highlightNav() {
    const p = location.pathname;
    document.querySelectorAll('.site-header nav a').forEach((a) => {
      const href = a.getAttribute('href');
      if (href === p || (p === '/' && href === '/index.html')) a.classList.add('active');
    });
  }
  // ---- Session (demo-only; stored in localStorage) ----
  const SESSION_KEY = 'shigoto_link_session_v1';
  function getSession() {
    try { return JSON.parse(localStorage.getItem(SESSION_KEY)); }
    catch (e) { return null; }
  }
  function setSession(user) {
    localStorage.setItem(SESSION_KEY, JSON.stringify(user));
    try {
      if (window.DD_RUM && user && user.user_id) {
        window.DD_RUM.setUser({
          id: String(user.user_id),
          name: user.full_name || user.username,
          email: user.email || undefined,
        });
      }
    } catch (e) {}
  }
  function clearSession() {
    localStorage.removeItem(SESSION_KEY);
    try { if (window.DD_RUM) window.DD_RUM.clearUser(); } catch (e) {}
  }
  function renderAuthArea() {
    const target = document.getElementById('utility-right');
    if (!target) return;
    const s = getSession();
    if (s) {
      const name = s.full_name || s.username;
      target.innerHTML = `
        <span style="margin-right:12px;">👤 ${name} 様</span>
        <a href="#" id="logout-link">ログアウト</a>
      `;
      const link = document.getElementById('logout-link');
      if (link) link.addEventListener('click', (e) => {
        e.preventDefault(); clearSession(); location.href = '/';
      });
    } else {
      target.innerHTML = `
        <a href="#">English</a>
        <a href="/register.html">会員登録</a>
        <a href="/login.html">ログイン</a>
      `;
    }
  }

  return {
    getFavorites,
    saveFavorites,
    isFavorite,
    toggleFavorite,
    formatYen,
    highlightNav,
    getSession,
    setSession,
    clearSession,
    renderAuthArea,
  };
})();

document.addEventListener('DOMContentLoaded', () => {
  if (window.ShigotoLink) {
    window.ShigotoLink.highlightNav();
    window.ShigotoLink.renderAuthArea();
  }
});
