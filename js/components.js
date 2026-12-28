const BASE_PATH = '/MecaniQ';

function carregarFooter() {
    const css = document.createElement('link');
    css.rel = 'stylesheet';
    css.href = `${BASE_PATH}/css/footer.css`;
    document.head.appendChild(css);

    fetch(`${BASE_PATH}/components/footer.html`)
        .then(response => {
            if (!response.ok) throw new Error(`HTTP ${response.status}`);
            return response.text();
        })
        .then(data => {
            document.getElementById('footer').innerHTML = data;
        })
        .catch(error => console.error('Erro ao carregar footer:', error));
}

function carregarHeader() {
    const css = document.createElement('link');
    css.rel = 'stylesheet';
    css.href = `${BASE_PATH}/css/header.css`;
    document.head.appendChild(css);

    fetch(`${BASE_PATH}/components/header.html`)
        .then(response => {
            if (!response.ok) throw new Error(`HTTP ${response.status}`);
            return response.text();
        })
        .then(data => {
            document.getElementById('header').innerHTML = data;
        })
        .catch(error => console.error('Erro ao carregar header:', error));
}

function configurarBotoesHeader() {
  const pathname = window.location.pathname.toLowerCase();
  const naPaginaPerfil =
    pathname.includes('/account/login/perfil_oficina.html') ||
    pathname.includes('/account/login/perfil_oficina.php');

  const header = document.getElementById('header');
  const btnLogin = document.getElementById('account');
  const btnCriarConta = document.getElementById('account_conta');
  const btnLogout = document.getElementById('btn-logout');

  const btnInicio =
    document.getElementById('btn-inicio') ||
    (header
      ? Array.from(header.querySelectorAll('a, button')).find((el) => {
          const texto = el.textContent.trim().toLowerCase();
          return texto === 'início' || texto === 'inicio';
        })
      : null);

  if (!btnLogout) return;

  const alvoInicio = btnInicio?.closest('li') || btnInicio;

  if (naPaginaPerfil) {
    if (btnLogin) btnLogin.style.display = 'none';
    if (btnCriarConta) btnCriarConta.style.display = 'none';
    if (alvoInicio) alvoInicio.style.display = 'none';

    btnLogout.style.display = 'inline-flex';
    btnLogout.style.whiteSpace = 'nowrap';
    btnLogout.style.flexShrink = '0';
    btnLogout.style.width = 'auto';
    btnLogout.style.overflow = 'visible';

    if (!btnLogout.dataset.bound) {
      btnLogout.dataset.bound = '1';
      btnLogout.addEventListener('click', async () => {
        try {
          await fetch('/MecaniQ/api/logout.php', {
            method: 'POST',
            cache: 'no-store',
            credentials: 'same-origin'
          });
        } finally {
          window.location.replace('/MecaniQ/account/login/index.html');
        }
      });
    }
  } else {
    if (btnLogin) btnLogin.style.display = '';
    if (btnCriarConta) btnCriarConta.style.display = '';
    if (alvoInicio) alvoInicio.style.display = '';
    btnLogout.style.display = 'none';
  }
}

document.addEventListener('DOMContentLoaded', () => {
  configurarBotoesHeader();

  const headerContainer = document.getElementById('header');
  if (headerContainer) {
    const observer = new MutationObserver(() => {
      configurarBotoesHeader();
    });
    observer.observe(headerContainer, { childList: true, subtree: true });
  }
});

carregarFooter();
carregarHeader();
configurarBotoesHeader();