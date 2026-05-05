<?php
// ============================================================
// API REST - bdescolar / professores
// Arquivo: api_professores.php
// ============================================================
 
header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, POST, PUT, DELETE, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type, Accept");
header("Content-Type: application/json; charset=utf-8");
 
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') { http_response_code(200); exit; }
 
$dsn = "mysql:host=localhost;dbname=bdescolar;charset=utf8mb4";
try {
    $pdo = new PDO($dsn, "root", "", [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
} catch (PDOException $e) {
    http_response_code(500); echo json_encode(["erro" => $e->getMessage()]); exit;
}
 
$method = $_SERVER['REQUEST_METHOD'];
$id     = isset($_GET['id']) ? (int)$_GET['id'] : null;
 
switch ($method) {
    case 'GET':
        if ($id) {
            $stmt = $pdo->prepare("SELECT * FROM professores WHERE id = ?");
            $stmt->execute([$id]);
            $prof = $stmt->fetch();
            echo $prof ? json_encode($prof) : json_encode(["erro" => "Não encontrado"]);
        } else {
            $stmt = $pdo->query("SELECT * FROM professores ORDER BY nome_professor");
            echo json_encode($stmt->fetchAll());
        }
        break;
 
    case 'POST':
        $dados = json_decode(file_get_contents("php://input"), true);
        if (empty($dados['nome_professor'])) {
            http_response_code(400); echo json_encode(["erro" => "Nome obrigatório"]); break;
        }
        $stmt = $pdo->prepare("INSERT INTO professores (nome_professor, tel_professor) VALUES (?, ?)");
        $stmt->execute([$dados['nome_professor'], $dados['tel_professor'] ?? null]);
        http_response_code(201);
        echo json_encode(["mensagem" => "Professor inserido", "id" => $pdo->lastInsertId()]);
        break;
 
    case 'PUT':
        if (!$id) { http_response_code(400);
            echo json_encode(["erro" => "ID necessário"]); break; }
        $dados = json_decode(file_get_contents("php://input"), true);
        $stmt = $pdo->prepare("UPDATE professores SET nome_professor=?, tel_professor=? WHERE id=?");
        $stmt->execute([$dados['nome_professor'] ?? null, $dados['tel_professor'] ?? null, $id]);
        echo json_encode(["mensagem" => "Professor atualizado"]);
        break;
 
    case 'DELETE':
        if (!$id) { http_response_code(400);
            echo json_encode(["erro" => "ID necessário"]); break; }
        $stmt = $pdo->prepare("DELETE FROM professores WHERE id = ?");
        $stmt->execute([$id]);
        echo json_encode(["mensagem" => "Professor excluído"]);
        break;
 
    default:
        http_response_code(405);
        echo json_encode(["erro" => "Método não permitido"]);
}
