(() => {
  const toggle = document.getElementById('menuToggle');
  const sidebar = document.getElementById('sidebar');
  if (toggle && sidebar) toggle.addEventListener('click', () => sidebar.classList.toggle('sidebar-open'));
  document.addEventListener('click', (event) => {
    if (sidebar && sidebar.classList.contains('sidebar-open') && !sidebar.contains(event.target) && !event.target.closest('#menuToggle')) sidebar.classList.remove('sidebar-open');
  });
  document.querySelectorAll('form').forEach((form) => {
    form.addEventListener('submit', () => {
      const button = form.querySelector('button[type="submit"],button:not([type])');
      if (button && !button.dataset.noLoading) { button.dataset.original = button.innerHTML; button.disabled = true; button.innerHTML = 'Memproses…'; }
    });
  });
  document.querySelectorAll('.toast').forEach((toast) => setTimeout(() => toast.classList.add('toast-hide'), 4200));
})();
