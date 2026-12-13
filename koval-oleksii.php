<?php
/* Plugin Name: Коваль Олексій — РГР 14 */
defined('ABSPATH') || exit;

add_action('wp_install', function () {
    $id = wp_insert_post([
        'post_type' => 'page',
        'post_status' => 'publish',
        'post_title' => 'Коваль Олексій · ПП-23',
        'post_name' => 'koval-oleksii',
        'post_content' => '<h2>Операційні системи. Варіант 14</h2>
<p>Цю сторінку я створив для розрахунково-графічної роботи у Львівській політехніці.</p>
<h3>Як відкривається сторінка?</h3>
<p>Коли я вводжу в браузері http://oleksii-koval.local, Nginx переводить запит на HTTPS. WordPress отримує текст із MySQL і формує сторінку за допомогою PHP.</p>
<p>Після перезапуску контейнерів текст залишається в томі бази даних, а зображення й теми — у томі WordPress.</p>'
    ]);
    if ($id) {
        update_option('page_on_front', $id);
        update_option('show_on_front', 'page');
    }
});
