# mi_api_tareas

API RESTful para la gestión de tareas.  
Este proyecto es el backend de una aplicación de tareas, desarrollado en Ruby on Rails.

## 🚀 Características

- Crear, listar, editar y eliminar tareas
- Marcar tareas como completadas o pendientes
- Validación para evitar tareas duplicadas
- Registro de fecha y hora de creación de cada tarea
- API lista para ser consumida por cualquier frontend

## 📦 Instalación

1. Clona el repositorio:
git clone https://github.com/Wladyes/mi_api_tareas.git cd mi_api_tareas
text


2. Instala las dependencias:
bundle install
text


3. Configura la base de datos:
rails db:create db:migrate
text


4. Inicia el servidor:
rails server
text



## 🔗 Integración con el frontend

Este backend está diseñado para ser consumido por el frontend React disponible en:  
[https://github.com/Wladyes/mi_frontend_tareas](https://github.com/Wladyes/mi_frontend_tareas)

Asegúrate de configurar correctamente CORS para permitir peticiones desde el dominio donde se despliegue el frontend.

## 🛠️ Endpoints principales

- `GET /tareas` — Listar todas las tareas
- `POST /tareas` — Crear una nueva tarea
- `PATCH/PUT /tareas/:id` — Editar una tarea existente
- `DELETE /tareas/:id` — Eliminar una tarea
- `PATCH /tareas/:id` — Marcar como completada o pendiente

## 📝 Notas

- Este proyecto requiere Ruby 3.x y Rails 8.x.
- La base de datos recomendada para producción es PostgreSQL.

---

## 📄 Licencia

MIT
