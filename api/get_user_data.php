<?php
header('Content-Type: application/json');
header('Access-Control-Allow-Origin: *');
require_once 'config.php';

$username = 'likallk';

try {
    // Получаем основную информацию о пользователе
    $stmt = $pdo->prepare("SELECT * FROM users WHERE username = ?");
    $stmt->execute([$username]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);
    
    // Получаем фотографии
    $stmt = $pdo->prepare("SELECT filename, caption, display_order FROM photos WHERE user_id = ? AND is_active = TRUE ORDER BY display_order");
    $stmt->execute([$user['id']]);
    $photos = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Получаем увлечения
    $stmt = $pdo->prepare("SELECT hobby_name, display_order FROM hobbies WHERE user_id = ? AND is_active = TRUE ORDER BY display_order");
    $stmt->execute([$user['id']]);
    $hobbies = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Получаем социальные сети
    $stmt = $pdo->prepare("SELECT platform, url, icon_class FROM social_links WHERE user_id = ? AND is_active = TRUE ORDER BY display_order");
    $stmt->execute([$user['id']]);
    $social_links = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Получаем разделы "Обо мне"
    $stmt = $pdo->prepare("SELECT section_text FROM about_sections WHERE user_id = ? AND is_active = TRUE ORDER BY display_order");
    $stmt->execute([$user['id']]);
    $about_sections = $stmt->fetchAll(PDO::FETCH_ASSOC);
    
    // Получаем цитату
    $stmt = $pdo->prepare("SELECT quote_text, author FROM quotes WHERE user_id = ? AND is_active = TRUE ORDER BY display_order LIMIT 1");
    $stmt->execute([$user['id']]);
    $quote = $stmt->fetch(PDO::FETCH_ASSOC);
    
    echo json_encode([
        'user' => $user,
        'photos' => $photos,
        'hobbies' => $hobbies,
        'social_links' => $social_links,
        'about_sections' => $about_sections,
        'quote' => $quote
    ]);
    
} catch(PDOException $e) {
    echo json_encode(['error' => $e->getMessage()]);
}
?>