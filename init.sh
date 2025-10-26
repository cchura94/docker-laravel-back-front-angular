echo "Levantando CONTENEDORES DE DOCKER..."
cd back_laravel
docker compose up -d --build

docker compose exec -T back_laravel cp .env.example .env
docker compose exec -T back_laravel composer install
docker compose exec -T back_laravel php artisan key:generate
docker compose exec -T back_laravel php artisan optimize
docker compose exec -T back_laravel php artisan migrate:fresh
docker compose exec -T back_laravel php artisan db:seed

echo "Los COntenedores estan funcionando en http://localhost:80"
