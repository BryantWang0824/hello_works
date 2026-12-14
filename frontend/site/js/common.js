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
  return {
    getFavorites,
    saveFavorites,
    isFavorite,
    toggleFavorite,
    formatYen,
    highlightNav,
  };
})();

document.addEventListener('DOMContentLoaded', () => {
  if (window.ShigotoLink) window.ShigotoLink.highlightNav();
});
