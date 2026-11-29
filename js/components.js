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

carregarFooter();
carregarHeader();