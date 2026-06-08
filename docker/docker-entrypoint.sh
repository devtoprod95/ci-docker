#!/bin/sh
set -e

# if [ -f "composer.json" ]; then
#     composer install --no-interaction --prefer-dist --optimize-autoloader
# fi

# 2. CI3는 로그와 캐시 폴더에 쓰기 권한이 필수입니다.
# www-data 계정이 이 폴더들에 쓰기 가능하도록 권한을 줍니다.
chown -R www-data:www-data /var/www/html/application/logs /var/www/html/application/cache
chmod -R 775 /var/www/html/application/logs /var/www/html/application/cache

# 3. PHP-FPM 실행
exec php-fpm
