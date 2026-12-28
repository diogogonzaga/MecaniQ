<?php
require_once 'bd/conecao_db.php';

$distrito = isset($_GET['distrito']) ? trim($_GET['distrito']) : '';
$servico  = isset($_GET['servico']) ? trim($_GET['servico']) : '';

// Serviços disponíveis para preencher o <select>
$servicosDisponiveis = [];
try {
    $stmtServicos = $pdo->query("SELECT DISTINCT nome FROM servicos WHERE ativo = 1 ORDER BY nome ASC");
    $servicosDisponiveis = $stmtServicos->fetchAll(PDO::FETCH_COLUMN);
} catch (PDOException $e) {
    $servicosDisponiveis = [];
}

if ($distrito !== '' && $servico !== '') {
    $sql = "SELECT o.id, o.name, o.address, o.mail, o.telefone, o.dias_disponiveis, o.hora_abertura, o.hora_fecho,
                   s.id AS servico_id, s.nome AS servico_nome, s.preco, s.duracao_min
            FROM oficinas o
            LEFT JOIN servicos s ON s.oficina_id = o.id AND s.ativo = 1
            WHERE o.address LIKE :distrito
              AND EXISTS (
                  SELECT 1 FROM servicos s2
                  WHERE s2.oficina_id = o.id AND s2.ativo = 1 AND s2.nome = :servico
              )
            ORDER BY o.name ASC, s.preco ASC";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([
        ':distrito' => '%' . $distrito . '%',
        ':servico'  => $servico,
    ]);
} elseif ($distrito !== '') {
    $sql = "SELECT o.id, o.name, o.address, o.mail, o.telefone, o.dias_disponiveis, o.hora_abertura, o.hora_fecho,
                   s.id AS servico_id, s.nome AS servico_nome, s.preco, s.duracao_min
            FROM oficinas o
            LEFT JOIN servicos s ON s.oficina_id = o.id AND s.ativo = 1
            WHERE o.address LIKE :distrito
            ORDER BY o.name ASC, s.preco ASC";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([
        ':distrito' => '%' . $distrito . '%',
    ]);
} elseif ($servico !== '') {
    $sql = "SELECT o.id, o.name, o.address, o.mail, o.telefone, o.dias_disponiveis, o.hora_abertura, o.hora_fecho,
                   s.id AS servico_id, s.nome AS servico_nome, s.preco, s.duracao_min
            FROM oficinas o
            LEFT JOIN servicos s ON s.oficina_id = o.id AND s.ativo = 1
            WHERE EXISTS (
                SELECT 1 FROM servicos s2
                WHERE s2.oficina_id = o.id AND s2.ativo = 1 AND s2.nome = :servico
            )
            ORDER BY o.name ASC, s.preco ASC";
    $stmt = $pdo->prepare($sql);
    $stmt->execute([
        ':servico' => $servico,
    ]);
} else {
    $sql = "SELECT o.id, o.name, o.address, o.mail, o.telefone, o.dias_disponiveis, o.hora_abertura, o.hora_fecho,
                   s.id AS servico_id, s.nome AS servico_nome, s.preco, s.duracao_min
            FROM oficinas o
            LEFT JOIN servicos s ON s.oficina_id = o.id AND s.ativo = 1
            ORDER BY o.name ASC, s.preco ASC";
    $stmt = $pdo->query($sql);
}

$linhas = $stmt->fetchAll();

// Agrupa vários serviços dentro de um único card por oficina
$oficinasPorId = [];
foreach ($linhas as $linha) {
    $id = (int) $linha['id'];

    if (!isset($oficinasPorId[$id])) {
        $oficinasPorId[$id] = [
            'id'                => $id,
            'name'              => $linha['name'],
            'address'           => $linha['address'],
            'mail'              => $linha['mail'],
            'telefone'          => $linha['telefone'],
            'dias_disponiveis'  => $linha['dias_disponiveis'],
            'hora_abertura'     => $linha['hora_abertura'],
            'hora_fecho'        => $linha['hora_fecho'],
            'servicos'          => [],
            'preco_min'         => null,
            'preco_selecionado' => null,
        ];
    }

    if (!empty($linha['servico_nome'])) {
        $preco = $linha['preco'] !== null ? (float) $linha['preco'] : null;
        $oficinasPorId[$id]['servicos'][] = [
            'id'      => $linha['servico_id'],
            'nome'    => $linha['servico_nome'],
            'preco'   => $preco,
            'duracao' => $linha['duracao_min'],
        ];

        if ($preco !== null && ($oficinasPorId[$id]['preco_min'] === null || $preco < $oficinasPorId[$id]['preco_min'])) {
            $oficinasPorId[$id]['preco_min'] = $preco;
        }

        if ($servico !== '' && $linha['servico_nome'] === $servico) {
            $oficinasPorId[$id]['preco_selecionado'] = $preco;
        }
    }
}

$oficinas = array_values($oficinasPorId);
?>
<!DOCTYPE html>
<html lang="pt">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MecaniQ - Procurar Oficinas</title>
    <link rel="icon" type="image/png" href="images/logo_sem.png">
    <link rel="stylesheet" href="css/style.css">
    <link rel="stylesheet" href="css/oficinas.css">
    <style>
      .search-select {
        width: 100%;
        padding: 12px 38px 12px 14px;
        border: 1px solid #cbd5e1;
        border-radius: 10px;
        background-color: #ffffff;
        color: #0f172a;
        font-size: 0.95rem;
        cursor: pointer;
        appearance: none;
        -webkit-appearance: none;
        background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%23475569' viewBox='0 0 16 16'%3E%3Cpath d='M4.646 6.646a.5.5 0 0 1 .708 0L8 9.293l2.646-2.647a.5.5 0 0 1 .708.708l-3 3a.5.5 0 0 1-.708 0l-3-3a.5.5 0 0 1 0-.708z'/%3E%3C/svg%3E");
        background-repeat: no-repeat;
        background-position: right 12px center;
      }
      .search-select:focus {
        outline: none;
        border-color: #2563eb;
        box-shadow: 0 0 0 3px rgba(37, 99, 235, 0.15);
      }

      .workshops-list {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
    gap: 20px;
    align-items: stretch;
  }

  .workshop-card {
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    background: #ffffff;
    border: 1px solid #e2e8f0;
    border-radius: 16px;
    padding: 20px;
    box-shadow: 0 8px 24px rgba(15, 23, 42, 0.06);
    transition: transform 0.18s ease, box-shadow 0.18s ease, border-color 0.18s ease;
  }

  .workshop-card:hover {
    transform: translateY(-3px);
    border-color: #93c5fd;
    box-shadow: 0 14px 30px rgba(15, 23, 42, 0.1);
  }

  .workshop-name {
    margin: 0 0 6px;
    font-size: 1.15rem;
    line-height: 1.3;
    color: #0f172a;
  }

  .workshop-address,
  .workshop-days,
  .workshop-hours,
  .workshop-mail {
    margin: 4px 0;
    font-size: 0.9rem;
    color: #475569;
  }

  .workshop-price {
    display: inline-block;
    margin: 10px 0 6px;
    padding: 5px 10px;
    border-radius: 999px;
    background: #eff6ff;
    color: #1d4ed8;
    font-size: 0.9rem;
    font-weight: 700;
  }

  .workshop-options {
    margin-top: 14px;
    padding-top: 14px;
    border-top: 1px solid #e2e8f0;
  }

  .workshop-options ul {
    list-style: none;
    padding: 0;
    margin: 8px 0 0;
    display: flex;
    flex-direction: column;
    gap: 8px;
  }

  .workshop-options li {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 10px;
    padding: 9px 11px;
    border-radius: 10px;
    background: #f8fafc;
    border: 1px solid #eef2f6;
    font-size: 0.87rem;
  }

  .workshop-options li button {
    flex-shrink: 0;
    padding: 6px 12px;
    border: 0;
    border-radius: 8px;
    background: #2563eb;
    color: #ffffff;
    font-size: 0.82rem;
    font-weight: 600;
    cursor: pointer;
    white-space: nowrap;
  }

  .workshop-options li button:hover {
    background: #1d4ed8;
  }

  .workshop-contact {
    margin-top: 14px;
    padding-top: 12px;
    border-top: 1px solid #f1f5f9;
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 8px;
    font-size: 0.86rem;
    color: #64748b;
  }

  .workshop-contact a {
    color: #0f172a;
    font-weight: 600;
    text-decoration: none;
  }

  .workshop-contact a:hover {
    color: #2563eb;
    text-decoration: underline;
  }
    </style>
</head>
<body>

<header class="navbar-header">
  <nav class="navbar">
    <div class="logo">
      <a href="index.php">
        <img src="images/logo_title_sem.png" alt="MecaniQ Logotipo">
      </a><span>

      </span>
    </div>

    <button class="menu-toggle" aria-label="Abrir Menu">
      &#9776;
    </button>

    <div class="nav-links">
      <a href="index.php" class="nav-btn nav-btn-secondary">Início</a>
      <a href="account/login/index.php" class="nav-btn nav-btn-secondary" id="account" onclick="account(event)">Login</a>
      <a href="account/create/index.php" class="nav-btn nav-btn-primary" id="account-create" onclick="account_conta(event)">Criar Conta</a>
    </div>
  </nav>
</header>

<main>
  <section class="workshops-page">
    <div class="workshops-container">
      <div class="workshops-header">
        <h1>Encontrar Mecânico</h1>
        <p>Pesquise oficinas disponíveis e clique num card para recolher ou ver opções</p>
      </div>

      <div class="search-district-box">
        <form method="GET" action="oficinas.php" class="search-form">
          <div class="search-input-wrapper">
            <input 
              type="text" 
              name="distrito" 
              value="<?= htmlspecialchars($distrito, ENT_QUOTES, 'UTF-8') ?>"
              placeholder="Insira aqui o seu distrito:" 
              aria-label="Insira aqui o seu distrito"
            >
          </div>
          <div class="search-input-wrapper">
            <select name="servico" class="search-select" aria-label="Serviço disponível">
              <option value="">Todos os serviços disponíveis</option>
              <?php foreach ($servicosDisponiveis as $nomeServico): ?>
                <option value="<?= htmlspecialchars($nomeServico, ENT_QUOTES, 'UTF-8') ?>" <?= $servico === $nomeServico ? 'selected' : '' ?>>
                  <?= htmlspecialchars($nomeServico, ENT_QUOTES, 'UTF-8') ?>
                </option>
              <?php endforeach; ?>
            </select>
          </div>
          <button type="submit" class="search-btn">
            Pesquisar
          </button>
        </form>
      </div>
    </div>

    <div class="workshops-list">
      <?php if (count($oficinas) > 0): ?>
        <?php foreach ($oficinas as $oficina): ?>
          <?php
            $horaAbertura = !empty($oficina['hora_abertura']) ? substr($oficina['hora_abertura'], 0, 5) : '';
            $horaFecho = !empty($oficina['hora_fecho']) ? substr($oficina['hora_fecho'], 0, 5) : '';
            $telefoneLimpo = preg_replace('/\D/', '', (string) $oficina['telefone']);
            $precoDestaque = $oficina['preco_selecionado'] ?? $oficina['preco_min'];
          ?>
          <article class="workshop-card" onclick="toggleOpcoes(this, event)" style="cursor: pointer;">
            <div class="workshop-info">
              <h2 class="workshop-name">Nome oficina: <span><?= htmlspecialchars($oficina['name'], ENT_QUOTES, 'UTF-8') ?></span></h2>
              <p class="workshop-address">Morada: <span><?= htmlspecialchars($oficina['address'], ENT_QUOTES, 'UTF-8') ?></span></p>
              <?php if ($precoDestaque !== null): ?>
                <p class="workshop-price">
                  <?= $servico !== '' && $oficina['preco_selecionado'] !== null ? 'Preço (' . htmlspecialchars($servico, ENT_QUOTES, 'UTF-8') . '): ' : 'A partir de: ' ?>
                  <span><?= number_format($precoDestaque, 2, ',', '.') ?> €</span>
                </p>
              <?php endif; ?>
              <?php if (!empty($oficina['dias_disponiveis'])): ?>
                <p class="workshop-days">Dias disponíveis: <span><?= htmlspecialchars($oficina['dias_disponiveis'], ENT_QUOTES, 'UTF-8') ?></span></p>
              <?php endif; ?>
              <?php if ($horaAbertura !== '' && $horaFecho !== ''): ?>
                <p class="workshop-hours">Horário: <span><?= htmlspecialchars($horaAbertura . ' - ' . $horaFecho, ENT_QUOTES, 'UTF-8') ?></span></p>
              <?php endif; ?>

              <div class="workshop-options" style="display: block; margin-top: 12px; padding-top: 12px; border-top: 1px solid #e2e8f0;">
                <?php if (!empty($oficina['mail'])): ?>
                  <p class="workshop-mail">Email: <a href="mailto:<?= htmlspecialchars($oficina['mail'], ENT_QUOTES, 'UTF-8') ?>"><?= htmlspecialchars($oficina['mail'], ENT_QUOTES, 'UTF-8') ?></a></p>
                <?php endif; ?>

                <?php if (count($oficina['servicos']) > 0): ?>
                  <p><strong>Serviços e preços:</strong></p>
                  <ul>
                    <?php foreach ($oficina['servicos'] as $srv): ?>
                      <li>
                        <?= htmlspecialchars($srv['nome'], ENT_QUOTES, 'UTF-8') ?>
                        <?php if ($srv['preco'] !== null): ?>
                          — <strong><?= number_format($srv['preco'], 2, ',', '.') ?> €</strong>
                        <?php endif; ?>
                        <?php if (!empty($srv['duracao'])): ?>
                          (<?= (int) $srv['duracao'] ?> min)
                        <?php endif; ?>
                        <button
                          type="button"
                          onclick="marcarServico(<?= json_encode($oficina['name'], JSON_UNESCAPED_UNICODE) ?>, <?= json_encode($srv['nome'], JSON_UNESCAPED_UNICODE) ?>, <?= json_encode($srv['preco']) ?>)"
                        >
                          Marcar
                        </button>
                      </li>
                    <?php endforeach; ?>
                  </ul>
                <?php else: ?>
                  <p>Sem serviços registados para esta oficina.</p>
                <?php endif; ?>
              </div>
            </div>
            <div class="workshop-contact">
              Contacto: <a href="tel:<?= htmlspecialchars($telefoneLimpo, ENT_QUOTES, 'UTF-8') ?>"><?= htmlspecialchars((string) $oficina['telefone'], ENT_QUOTES, 'UTF-8') ?></a>
              <p><small>Clique no card para recolher/expandir</small></p>
            </div>
          </article>
        <?php endforeach; ?>
      <?php else: ?>
        <p class="no-workshops">
          <?php if ($distrito !== '' || $servico !== ''): ?>
            Não foram encontradas oficinas para essa pesquisa.
          <?php else: ?>
            Ainda não existem oficinas registadas.
          <?php endif; ?>
        </p>
      <?php endif; ?>
    </div>
  </section>
</main>

<footer class="footer">
    <div class="footer-container">
      <p>&copy; 2026 MecaniQ. Todos os direitos reservados.</p>
      <div class="policy">
        <a href="#" id="Privacidade" onclick="Privacidade()">Política de Privacidade</a>
        <a href="#" id="Termos" onclick="Termos()">Termos de Serviço</a>
      </div>
      <div class="footer-contacts">
        <a href="mailto:contato@mecaniq.com">Contato por email: contato@mecaniq.com</a>
        <a href="tel:+551112345678">Contato por telefone: (11) 1234-5678</a>
      </div>
    </div>
</footer>
<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
<script src="js/swalfire.js"></script>
<script src="js/script.js"></script>
<script>
function toggleOpcoes(card, event) {
  if (event.target.closest('a, button, select, input')) return;
  const opcoes = card.querySelector('.workshop-options');
  if (!opcoes) return;
  const estaOculto = window.getComputedStyle(opcoes).display === 'none';
  opcoes.style.display = estaOculto ? 'block' : 'none';
}

function marcarServico(oficina, servico, preco) {
  const precoTexto = preco !== null ? `${Number(preco).toFixed(2).replace('.', ',')} €` : 'Sob consulta';
  Swal.fire({
    icon: 'info',
    title: oficina,
    text: `Serviço: ${servico} (${precoTexto}). Marcação em pré-visualização.`
  });
}
</script>

</body>
</html>