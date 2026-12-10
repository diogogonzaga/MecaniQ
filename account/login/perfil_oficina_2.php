<?php
declare(strict_types=1);

session_start();
header('Cache-Control: no-store, no-cache, must-revalidate, max-age=0');
header('Pragma: no-cache');
header('Content-Type: application/json; charset=utf-8');

function responderJson(int $status, array $payload): void
{
    http_response_code($status);
    echo json_encode($payload, JSON_UNESCAPED_UNICODE);
    exit();
}

if (empty($_SESSION['id'])) {
    responderJson(401, [
        'ok' => false,
        'mensagem' => 'Sessão expirada ou não autenticada.'
    ]);
}

require_once __DIR__ . '/../../bd/conecao_db.php';

$idOficina = (int) $_SESSION['id'];
$metodo = $_SERVER['REQUEST_METHOD'] ?? 'GET';

if ($metodo === 'GET') {
    try {
        $stmt = $pdo->prepare(
            "SELECT id, name, address, mail, telefone, dias_disponiveis, hora_abertura, hora_fecho
             FROM oficinas
             WHERE id = :id
             LIMIT 1"
        );
        $stmt->execute([':id' => $idOficina]);
        $oficina = $stmt->fetch(PDO::FETCH_ASSOC);

        if (!$oficina) {
            session_destroy();
            responderJson(401, ['ok' => false, 'mensagem' => 'Oficina não encontrada.']);
        }

        responderJson(200, [
            'ok' => true,
            'oficina' => $oficina
        ]);
    } catch (PDOException $e) {
        error_log("Erro ao carregar dados da oficina: " . $e->getMessage());
        responderJson(500, ['ok' => false, 'mensagem' => 'Erro ao carregar os dados da conta.']);
    }
}

if ($metodo === 'POST') {
    $rawInput = file_get_contents('php://input');
    $input = json_decode($rawInput ?: '', true);
    if (!is_array($input) || empty($input)) {
        $input = $_POST;
    }

    $acao = $input['acao'] ?? '';

    if ($acao === 'apagar') {
        try {
            $stmtDelete = $pdo->prepare("DELETE FROM oficinas WHERE id = :id");
            $stmtDelete->execute([':id' => $idOficina]);

            $_SESSION = [];
            if (ini_get("session.use_cookies")) {
                $params = session_get_cookie_params();
                setcookie(
                    session_name(),
                    '',
                    time() - 42000,
                    $params["path"],
                    $params["domain"],
                    $params["secure"],
                    $params["httponly"]
                );
            }
            session_destroy();

            responderJson(200, [
                'ok' => true,
                'redirect' => '/MecaniQ/login/index.php?conta_apagada=1'
            ]);
        } catch (PDOException $e) {
            error_log("Erro ao apagar oficina: " . $e->getMessage());
            responderJson(500, ['ok' => false, 'mensagem' => 'Ocorreu um erro ao tentar apagar a conta.']);
        }
    }

    if ($acao === 'atualizar') {
        $name = trim((string) ($input['name'] ?? ''));
        $address = trim((string) ($input['address'] ?? ''));
        $mail = trim((string) ($input['mail'] ?? ''));
        $telefoneRaw = preg_replace('/\D/', '', (string) ($input['telefone'] ?? ''));
        $diasDisponiveis = trim((string) ($input['dias_disponiveis'] ?? ''));
        $horaAbertura = trim((string) ($input['hora_abertura'] ?? ''));
        $horaFecho = trim((string) ($input['hora_fecho'] ?? ''));
        $novaPass = (string) ($input['nova_pass'] ?? '');

        if ($name === '' || $mail === '' || $address === '' || $diasDisponiveis === '' || $horaAbertura === '' || $horaFecho === '') {
            responderJson(422, ['ok' => false, 'mensagem' => 'Por favor, preencha todos os campos obrigatórios.']);
        }

        if (!filter_var($mail, FILTER_VALIDATE_EMAIL)) {
            responderJson(422, ['ok' => false, 'mensagem' => 'Introduza um endereço de e-mail válido.']);
        }

        if (strlen($telefoneRaw) < 7 || strlen($telefoneRaw) > 9) {
            responderJson(422, ['ok' => false, 'mensagem' => 'O telefone deve ter até 9 dígitos.']);
        }

        if ($novaPass !== '' && strlen($novaPass) < 6) {
            responderJson(422, ['ok' => false, 'mensagem' => 'A nova password deve ter pelo menos 6 caracteres.']);
        }

        try {
            $stmtCheck = $pdo->prepare("SELECT id FROM oficinas WHERE mail = :mail AND id != :id LIMIT 1");
            $stmtCheck->execute([
                ':mail' => $mail,
                ':id'   => $idOficina,
            ]);

            if ($stmtCheck->fetch()) {
                responderJson(409, ['ok' => false, 'mensagem' => 'Este e-mail já está associado a outra oficina.']);
            }

            $telefone = (int) $telefoneRaw;

            if ($novaPass !== '') {
                $hashPass = password_hash($novaPass, PASSWORD_DEFAULT);
                $sqlUpdate = "UPDATE oficinas
                              SET name = :name,
                                  address = :address,
                                  mail = :mail,
                                  telefone = :telefone,
                                  dias_disponiveis = :dias_disponiveis,
                                  hora_abertura = :hora_abertura,
                                  hora_fecho = :hora_fecho,
                                  pass = :pass
                              WHERE id = :id";
                $params = [
                    ':name'             => $name,
                    ':address'          => $address,
                    ':mail'             => $mail,
                    ':telefone'         => $telefone,
                    ':dias_disponiveis' => $diasDisponiveis,
                    ':hora_abertura'    => $horaAbertura,
                    ':hora_fecho'       => $horaFecho,
                    ':pass'             => $hashPass,
                    ':id'               => $idOficina,
                ];
            } else {
                $sqlUpdate = "UPDATE oficinas
                              SET name = :name,
                                  address = :address,
                                  mail = :mail,
                                  telefone = :telefone,
                                  dias_disponiveis = :dias_disponiveis,
                                  hora_abertura = :hora_abertura,
                                  hora_fecho = :hora_fecho
                              WHERE id = :id";
                $params = [
                    ':name'             => $name,
                    ':address'          => $address,
                    ':mail'             => $mail,
                    ':telefone'         => $telefone,
                    ':dias_disponiveis' => $diasDisponiveis,
                    ':hora_abertura'    => $horaAbertura,
                    ':hora_fecho'       => $horaFecho,
                    ':id'               => $idOficina,
                ];
            }

            $stmtUpdate = $pdo->prepare($sqlUpdate);
            $stmtUpdate->execute($params);

            $_SESSION['name'] = $name;
            $_SESSION['mail'] = $mail;

            responderJson(200, [
                'ok' => true,
                'mensagem' => 'Dados da oficina atualizados com sucesso!'
            ]);
        } catch (PDOException $e) {
            error_log("Erro ao atualizar oficina: " . $e->getMessage());
            responderJson(500, ['ok' => false, 'mensagem' => 'Ocorreu um erro ao guardar as alterações.']);
        }
    }

    responderJson(400, ['ok' => false, 'mensagem' => 'Ação inválida.']);
}

responderJson(405, ['ok' => false, 'mensagem' => 'Método não permitido.']);