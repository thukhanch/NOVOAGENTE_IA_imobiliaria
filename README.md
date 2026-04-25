# NOVOAGENTE_IA — Imobiliária

Base universal e multi-tenant de agente IA em n8n, **especializada em imobiliária**.

Este repo é especializado para **imobiliárias e corretoras**. Onboarda automaticamente com framework SDR de qualificação, agendamento de visitas com corretores e CRM via deal.upsert.

## Estrutura

A estrutura é idêntica à base universal. As diferenças estão em:
- `database/seeds.sql` — tenant pré-configurado
- `prompts/system-prompt.md` — comportamento especializado
- `prompts/tools-spec.md` — tools habilitadas por perfil

## Quick start

```bash
cp .env.example .env
docker compose up -d postgres
docker compose up -d n8n
docker compose up -d baileys
```

Consulte `docs/tenants.md` para customização completa.

## Stack

WhatsApp (Baileys) + n8n + OpenAI (tool-calling) + PostgreSQL + Google Calendar
