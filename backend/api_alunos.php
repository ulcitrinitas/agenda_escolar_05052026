<?php
// ============================================================
// API REST - bdescolar / alunos
// Arquivo: api_alunos.php
// ============================================================
 
// ---------- CORS ----------
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Accept");
header("Content-Type: application/json; charset=utf-8");
 
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(200);
    exit;
}
 
// ---------- Configuração do banco ----------
$host    = "localhost";
$db      = "bdescolar";
$user    = "root";
$pass    = "";
$charset = "utf8mb4";
$dsn = "mysql:host=$host;dbname=$db;charset=$charset";
 
try {
    $pdo = new PDO($dsn, $user, $pass, [
        PDO::ATTR_ERRMODE            => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
} catch (PDOException $e) {
    http_response_code(500);
    echo json_encode(["erro" => "Falha na conexão: " . $e->getMessage()]);
    exit;
}
 
// ---------- Roteamento ----------
$method = $_SERVER['REQUEST_METHOD'];
$id     = isset($_GET['rm']) ? (int)$_GET['rm'] : null;
 
switch ($method) {
 
    case 'GET':
        if ($id) {
            $stmt = $pdo->prepare("SELECT * FROM alunos WHERE rm = ?");
            $stmt->execute([$id]);
            $aluno = $stmt->fetch();
            echo $aluno
                ? json_encode($aluno)
                : json_encode(["erro" => "Aluno não encontrado"]);
        } else {
            $stmt = $pdo->query("SELECT * FROM alunos ORDER BY nome_aluno");
            echo json_encode($stmt->fetchAll());
        }
        break;
 
    case 'POST':
        $dados = json_decode(file_get_contents("php://input"), true);
        if (empty($dados['nome_aluno'])) {
            http_response_code(400);
            echo json_encode(["erro" => "Nome é obrigatório"]);
            break;
        }
        $stmt = $pdo->prepare(
            "INSERT INTO alunos (nome_aluno, tel_aluno, email_aluno,
             end_aluno, bairro_aluno, cidade_aluno, estado_aluno)
             VALUES (?, ?, ?, ?, ?, ?, ?)"
        );
        $stmt->execute([
            $dados['nome_aluno'],
            $dados['tel_aluno']    ?? null,
            $dados['email_aluno']  ?? null,
            $dados['end_aluno']    ?? null,
            $dados['bairro_aluno'] ?? null,
            $dados['cidade_aluno'] ?? null,
            $dados['estado_aluno'] ?? null,
        ]);
        http_response_code(201);
        echo json_encode(["mensagem" => "Aluno inserido", "rm" => $pdo->lastInsertId()]);
        break;
 
    case 'PUT':
        if (!$id) { http_response_code(400);
            echo json_encode(["erro" => "RM necessário"]); break; }
        $dados = json_decode(file_get_contents("php://input"), true);
        $stmt = $pdo->prepare(
            "UPDATE alunos SET nome_aluno=?, tel_aluno=?, email_aluno=?,
             end_aluno=?, bairro_aluno=?, cidade_aluno=?, estado_aluno=?
             WHERE rm=?"
        );
        $stmt->execute([
            $dados['nome_aluno']    ?? null,
            $dados['tel_aluno']     ?? null,
            $dados['email_aluno']   ?? null,
            $dados['end_aluno']     ?? null,
            $dados['bairro_aluno']  ?? null,
            $dados['cidade_aluno']  ?? null,
            $dados['estado_aluno']  ?? null,
            $id,
        ]);
        echo json_encode(["mensagem" => "Aluno atualizado"]);
        break;
 
    case 'DELETE':
        if (!$id) { http_response_code(400);
            echo json_encode(["erro" => "RM necessário"]); break; }
        $stmt = $pdo->prepare("DELETE FROM alunos WHERE rm = ?");
        $stmt->execute([$id]);
        echo json_encode(["mensagem" => "Aluno excluído"]);
        break;
 
    default:
        http_response_code(405);
        echo json_encode(["erro" => "Método não permitido"]);
}
