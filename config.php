<?php
// Change this password before publishing. You can also set MAKEUP_PASSWORD
// in the hosting environment to avoid storing it in this file.
const DEFAULT_PASSWORD = 'makeup';
const DATA_FILE = __DIR__ . DIRECTORY_SEPARATOR . 'data' . DIRECTORY_SEPARATOR . 'library.json';
const UPLOAD_DIR = __DIR__ . DIRECTORY_SEPARATOR . 'uploads';
const MAX_UPLOAD_BYTES = 5242880;

function app_password(): string {
    $fromEnvironment = getenv('MAKEUP_PASSWORD');
    return ($fromEnvironment !== false && $fromEnvironment !== '') ? $fromEnvironment : DEFAULT_PASSWORD;
}
