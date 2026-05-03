-- Seed data for test/dev environment
-- Activate with: spring.profiles.active=test
-- OR: spring.sql.init.mode=always + spring.jpa.defer-datasource-initialization=true

-- Mock Users (varying active/inactive)
INSERT INTO users (id, email, password, full_name, company, role, active, created_at) VALUES
('11111111-1111-1111-1111-111111111111', 'alice@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Alice Johnson', 'Acme Corp', 'USER', true, NOW()),
('22222222-2222-2222-2222-222222222222', 'bob@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Bob Smith', 'Beta Inc', 'USER', true, NOW()),
('33333333-3333-3333-3333-333333333333', 'charlie@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Charlie Brown', 'Gamma LLC', 'USER', false, NOW()),
('44444444-4444-4444-4444-444444444444', 'diana@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Diana Prince', 'Delta Co', 'USER', true, NOW()),
('55555555-5555-5555-5555-555555555555', 'eve@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Eve Wilson', 'Epsilon Ltd', 'USER', true, NOW()),
('66666666-6666-6666-6666-666666666666', 'frank@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Frank Miller', 'Zeta Group', 'USER', false, NOW()),
('77777777-7777-7777-7777-777777777777', 'grace@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Grace Lee', 'Eta Partners', 'USER', true, NOW()),
('88888888-8888-8888-8888-888888888888', 'henry@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Henry Davis', 'Theta Solutions', 'USER', true, NOW()),
('99999999-9999-9999-9999-999999999999', 'iris@example.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'Iris Chen', 'Iota Ventures', 'USER', true, NOW()),
('aaaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'admin@cardlink.com', '$2a$10$N9qo8uLOickgx2ZMRZoMye0YqVAGM0YqVAGM0YqVAGM0YqVAGM0Y', 'System Admin', 'CardLink Inc', 'ADMIN', true, NOW());

-- Mock Cards (owned by users above)
INSERT INTO cards (id, owner_id, full_name, job_title, company, email, phone, website, address, is_public, created_at, updated_at) VALUES
('c1111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111111', 'Alice Johnson', 'Senior Engineer', 'Acme Corp', 'alice@example.com', '+1-555-0101', 'https://alice.dev', '123 Main St', true, NOW(), NOW()),
('c2222222-2222-2222-2222-222222222222', '22222222-2222-2222-2222-222222222222', 'Bob Smith', 'Product Manager', 'Beta Inc', 'bob@example.com', '+1-555-0102', 'https://bob.io', '456 Oak Ave', true, NOW(), NOW()),
('c3333333-3333-3333-3333-333333333333', '33333333-3333-3333-3333-333333333333', 'Charlie Brown', 'Designer', 'Gamma LLC', 'charlie@example.com', '+1-555-0103', 'https://charlie.design', '789 Pine Rd', false, NOW(), NOW()),
('c4444444-4444-4444-4444-444444444444', '44444444-4444-4444-4444-444444444444', 'Diana Prince', 'CTO', 'Delta Co', 'diana@example.com', '+1-555-0104', 'https://diana.tech', '321 Elm Blvd', true, NOW(), NOW()),
('c5555555-5555-5555-5555-555555555555', '55555555-5555-5555-5555-555555555555', 'Eve Wilson', 'Data Scientist', 'Epsilon Ltd', 'eve@example.com', '+1-555-0105', 'https://eve.ai', '654 Maple Dr', true, NOW(), NOW());

-- Mock Errors (varying severity and status)
INSERT INTO errors (id, trace_id, message, severity, status, endpoint, http_method, stack_trace, first_seen_at, last_seen_at, created_at, updated_at) VALUES
('CV-E2026-05-03-1', 'trc_aBcDeFgHiJkL', 'NullPointerException in CardService.getCard', 'HIGH', 'OPEN', '/api/cards/123', 'GET', 'java.lang.NullPointerException\n  at com.cardlink.service.CardService.getCard(CardService.java:45)', NOW(), NOW(), NOW(), NOW()),
('CV-E2026-05-03-2', 'trc_MnOpQrStUvWx', 'Database connection timeout', 'HIGH', 'IN_PROGRESS', '/api/cards/search', 'POST', 'com.mysql.cj.jdbc.exceptions.CommunicationsException: Communications link failure', NOW(), NOW(), NOW(), NOW()),
('CV-E2026-05-03-3', 'trc_Yz0123456789', 'Invalid JWT token format', 'MED', 'OPEN', '/api/auth/refresh', 'POST', 'java.lang.IllegalArgumentException: JWT String argument cannot be null or empty', NOW(), NOW(), NOW(), NOW()),
('CV-E2026-05-02-1', 'trc_AbCdEfGhIjKl', 'Card image upload failed', 'MED', 'RESOLVED', '/api/cards/upload', 'POST', 'java.io.IOException: No space left on device', NOW(), NOW(), NOW(), NOW()),
('CV-E2026-05-01-1', 'trc_MnOpQrStUvWx', 'Rate limit exceeded', 'LOW', 'RESOLVED', '/api/cards/scanCards', 'GET', 'Rate limit exceeded for IP 192.168.1.100', NOW(), NOW(), NOW(), NOW());

-- Mock Audit Logs
INSERT INTO audit_logs (id, action, entity_type, entity_id, details, user_email, http_method, request_uri, created_at) VALUES
('a1111111-1111-1111-1111-111111111111', 'USER_REGISTERED', 'user', '11111111-1111-1111-1111-111111111111', 'New user registration', 'alice@example.com', 'POST', '/api/auth/register', NOW()),
('a2222222-2222-2222-2222-222222222222', 'USER_REGISTERED', 'user', '22222222-2222-2222-2222-222222222222', 'New user registration', 'bob@example.com', 'POST', '/api/auth/register', NOW()),
('a3333333-3333-3333-3333-333333333333', 'CARD_CREATED', 'card', 'c1111111-1111-1111-1111-111111111111', 'Card created', 'alice@example.com', 'POST', '/api/cards', NOW()),
('a4444444-4444-4444-4444-444444444444', 'CARD_UPDATED', 'card', 'c2222222-2222-2222-2222-222222222222', 'Card updated', 'bob@example.com', 'PUT', '/api/cards/c2222222', NOW()),
('a5555555-5555-5555-5555-555555555555', 'USER_SUSPENDED', 'user', '33333333-3333-3333-3333-333333333333', 'Suspended for policy violation', 'admin@cardlink.com', 'POST', '/api/admin/users/33333333/suspend', NOW()),
('a6666666-6666-6666-6666-666666666666', 'CARD_DELETED', 'card', 'c3333333-3333-3333-3333-333333333333', 'Card deleted by user', 'charlie@example.com', 'DELETE', '/api/cards/c3333333', NOW()),
('a7777777-7777-7777-7777-777777777777', 'ERROR_STATUS_CHANGED', 'error', 'CV-E2026-05-03-1', 'Status changed from OPEN to IN_PROGRESS', 'admin@cardlink.com', 'PATCH', '/api/admin/errors/CV-E2026-05-03-1/status', NOW()),
('a8888888-8888-8888-8888-888888888888', 'USER_SUSPENDED', 'user', '66666666-6666-6666-6666-666666666666', 'Suspended for spam', 'admin@cardlink.com', 'POST', '/api/admin/users/66666666/suspend', NOW()),
('a9999999-9999-9999-9999-999999999999', 'CARD_CREATED', 'card', 'c4444444-4444-4444-4444-444444444444', 'Card created', 'diana@example.com', 'POST', '/api/cards', NOW()),
('abaaaaaa-aaaa-aaaa-aaaa-aaaaaaaaaaaa', 'CARD_CREATED', 'card', 'c5555555-5555-5555-5555-555555555555', 'Card created', 'eve@example.com', 'POST', '/api/cards', NOW());
