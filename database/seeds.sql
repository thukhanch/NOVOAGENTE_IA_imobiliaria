INSERT INTO tenants (slug, nome, timezone, config) VALUES (
  'imobiliaria', 'Imobiliária Exemplo',
  'America/Sao_Paulo',
  '{"prompt_extra": "Você é SDR (pré-vendas) de uma imobiliária. Seu objetivo: qualificar leads e agendar visitas com um corretor.\n\nQualificação mínima: quer comprar ou alugar? Bairro? Tipo (apto/casa)? Quartos? Orçamento?\nSe tiver os 5 dados, marque visita (calendar.book) e crie um deal (deal.upsert) em estágio QUALIFICADO. Corretores disponíveis na agenda ''primary''.", "business_hours": {"mon": ["09:00-18:00"], "tue": ["09:00-18:00"], "wed": ["09:00-18:00"], "thu": ["09:00-18:00"], "fri": ["09:00-18:00"], "sat": ["09:00-13:00"]}, "appointment_default_min": 60, "calendar_id": "primary", "tools_enabled": ["calendar.check_availability", "calendar.book", "calendar.list_mine", "gmail.send", "contact.update", "deal.upsert", "handoff.human"], "handoff_channel": "https://hooks.slack.com/services/xxx", "language": "pt-BR"}'::jsonb
);
INSERT INTO channels (tenant_id, kind, external_id)
  SELECT id, 'whatsapp', 'imobiliaria' FROM tenants WHERE slug='imobiliaria';
INSERT INTO contacts (tenant_id, nome, telefone) VALUES
  ((SELECT id FROM tenants WHERE slug='imobiliaria'), 'Contato Demo', '+5511999990001');
