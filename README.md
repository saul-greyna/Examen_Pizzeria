# Examen Pizzeria

Sistema de pedidos y ventas de pizzeria con backend Flask + MySQL y frontend Angular (IEVN-1001).

## Desarrollo con Docker

```bash
cp .env.example .env
docker compose up -d --build

# Frontend Angular: http://localhost:4200
# API Flask:        http://localhost:5000/api/pedidos
# phpMyAdmin:       http://localhost:8080
```

La base `pizzeria` se crea y se llena automáticamente con `pizzeria.sql` la primera vez que arranca el volumen de MySQL.

```bash
docker compose logs -f api web   # logs
docker compose down              # detener
```

## Estructura

- `Examen_Pizzeria_Flask/`: API Flask (`/api/pedidos`, `/api/ventas`).
- `Examen_Pizzeria_Angular/`: interfaz Angular 22.
- `pizzeria.sql`: esquema y datos iniciales.

## Desarrollo sin Docker

```bash
# Backend
cd Examen_Pizzeria_Flask
python -m venv venv
venv/Scripts/pip install -r requirements.txt
python src/app.py

# Frontend
cd Examen_Pizzeria_Angular
npm install
npm start
```
