# Calendário Eniac

Academic calendar web application built with Flask and MySQL during a vacation internship project at Centro Universitário ENIAC. It manages academic events with role-based visibility, an AI chat assistant that answers questions about the calendar, and Google Calendar import.

## Features

- Login with student, external and admin user types
- Event calendar with FullCalendar, filters and event details
- Admin event management: create, edit, delete, annual recurrence and image upload
- Visibility control per audience (student, external, admin)
- AI chat assistant (OpenAI) that extracts the period from a natural-language question, queries the database and answers with the matching events
- Google sign-in and import of events from Google Calendar
- Optional email invitations when an event is created

## Tech stack

- Python, Flask and Flask-CORS
- MySQL with PyMySQL
- HTML, CSS, JavaScript, Bootstrap and FullCalendar
- OpenAI API
- Google Calendar API and Google OAuth

## Running locally

1. Create the database with `database/schema.sql` in MySQL.
2. Copy `.env.example` to `.env` and fill in your database credentials. The OpenAI, Google and SMTP keys are optional and only enable their respective features.
3. Install dependencies and start the app:

```bash
pip install -r requirements.txt
python app.py
```

4. Open http://localhost:5000/calendario and sign in at http://localhost:5000/login with a demo user from the schema. Change the demo passwords before any real use.

## Project structure

```text
app.py              Flask application and API routes
templates/          Login, calendar and new-event pages
static/             CSS, JavaScript and images
database/schema.sql Sanitized database schema with fictional demo data
.env.example        Environment variables template (never commit .env)
```

## Notes

This is a sanitized portfolio version of a group academic project. Real credentials, user data and event data from the original project were removed and replaced with fictional demo data. ENIAC logos belong to the institution and are kept only to show the original academic context.

---

# Calendário Eniac (Português)

Aplicação web de calendário acadêmico feita com Flask e MySQL durante um projeto de estágio de férias no Centro Universitário ENIAC. Gerencia eventos acadêmicos com visibilidade por tipo de usuário, um assistente de chat com IA que responde perguntas sobre o calendário e importação de eventos do Google Agenda.

## Funcionalidades

- Login com tipos de usuário aluno, externo e admin
- Calendário de eventos com FullCalendar, filtros e detalhes do evento
- Gestão de eventos pelo admin: criar, editar, excluir, repetição anual e upload de imagem
- Controle de visibilidade por público (aluno, externo, admin)
- Chat com IA (OpenAI) que extrai o período da pergunta em linguagem natural, consulta o banco de dados e responde com os eventos encontrados
- Login com Google e importação de eventos do Google Agenda
- Convites por e-mail opcionais na criação de eventos

## Tecnologias

- Python, Flask e Flask-CORS
- MySQL com PyMySQL
- HTML, CSS, JavaScript, Bootstrap e FullCalendar
- API da OpenAI
- API do Google Agenda e OAuth do Google

## Como rodar localmente

1. Crie o banco com `database/schema.sql` no MySQL.
2. Copie `.env.example` para `.env` e preencha as credenciais do banco. As chaves da OpenAI, do Google e do SMTP são opcionais e só habilitam as respectivas funcionalidades.
3. Instale as dependências e inicie a aplicação:

```bash
pip install -r requirements.txt
python app.py
```

4. Abra http://localhost:5000/calendario e faça login em http://localhost:5000/login com um usuário demo do schema. Troque as senhas demo antes de qualquer uso real.

## Observações

Esta é uma versão de portfólio higienizada de um projeto acadêmico em grupo. Credenciais reais, dados de usuários e dados de eventos do projeto original foram removidos e substituídos por dados fictícios de demonstração. As logos da ENIAC pertencem à instituição e foram mantidas apenas para mostrar o contexto acadêmico original.
