-- ============================================================================
-- SEED: Directora ISEIE · Susana Caravaca López (Derecho para no Juristas)
-- Date: 2026-12-21 · Issue #27
-- Fuentes (consultadas el 21/12/2026):
--   · [LI] LinkedIn, consultado el 21/12/2026:
--     https://www.linkedin.com/in/susana-caravaca-l%C3%B3pez-4a73a81bb/ (titular, experiencia y
--     voluntariado con fechas, Universitat Oberta de Catalunya, Castellón de la Plana; publicación
--     en la que cuenta que terminó el Máster de Acceso a la Abogacía en la UOC). Manda en fechas y
--     nombres. No lista idiomas ni certificaciones.
--   · [FICHA] https://iseie.com/director/susana-caravaca-lopez/ y su ficha de directora en la
--     carpeta de directores de ISEIE (bio, formación complementaria y programa; sin fechas y sin
--     vídeo de presentación todavía)
--   · OJO: el CV en PDF que llegó a su nombre es de otra persona (otro segundo apellido y otra
--     profesión). No se ha usado nada de él.
--   · Fuera de LinkedIn no hay fuentes públicas utilizables (Google con todas las variantes del
--     nombre, Dialnet, BOE y listas oficiales, colegios de abogados, YouTube, ponencias y
--     congresos, Instagram).
-- NO se pasa: lo que cuenta en sus publicaciones sobre salud o situación personal. De LinkedIn se
-- omiten los trabajos ajenos al derecho (comercio, logística, hostelería y adiestramiento canino,
-- 2017-2023); la Real Sociedad Canina de España sí entra, por ser un puesto administrativo.
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15, el mes que da LinkedIn. ISEIE: noviembre de 2026 (ficha publicada en iseie.com).
-- Jóvenes Juristas: LinkedIn la pone como socia en experiencia (febrero de 2021 a diciembre de
-- 2023) y en voluntariado (septiembre de 2021 a enero de 2023); van en una sola entrada con las
-- fechas más amplias. Los voluntariados entran como experiencia, como en el resto de perfiles.
-- Titulaciones: sin año en ninguna fuente, CERTIFICATION sin fecha. Del Máster en Fiscalidad no
-- consta el centro.
-- Foto: recorte cuadrado 600x600 de https://iseie.com/wp-content/uploads/2026/11/WhatsApp-Image-2026-11-16-at-7.29.15-AM.jpeg,
-- subido a profile-assets/avatars/ el 21/12/2026.
--
-- ⚠️  PREREQUISITO: usuario en Auth; se localiza por email y aborta si no existe:
--       susana.caravaca@iseie.com
--
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'susana-caravaca';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Susana Caravaca López
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'susana.caravaca@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario susana.caravaca@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Susana Caravaca López',
  headline = 'Graduada en Derecho · Máster de Acceso a la Abogacía y en Fiscalidad · Asesora fiscal · Directora del Curso de Derecho para no Juristas de ISEIE',
  summary = 'Jurista y asesora fiscal. Graduada en Derecho y con el Máster de Acceso a la Abogacía por la Universitat Oberta de Catalunya, tiene además un Máster en Fiscalidad y formación en derecho tributario, cumplimiento normativo (Compliance Officer), contratación mercantil y derecho concursal. Desde 2024 es asesora fiscal en Declarando, asesoría online para autónomos; antes fue pasante en ALTOR, en Castellón de la Plana, y auxiliar administrativa en la Real Sociedad Canina de España. Fue socia de Jóvenes Juristas (2021-2023) y en 2025, consejera jurídica voluntaria de Jóvenes por España. Tiene formación del profesorado por la UNED, maneja Aranzadi y vLex y divulga sobre historia de la fiscalidad. En ISEIE dirige el Curso de Derecho para no Juristas.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Castellón de la Plana, Comunidad Valenciana, España', country_code = 'ES',
  slug = 'susana-caravaca', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Susana Caravaca · Derecho y asesoría fiscal · ISEIE',
  meta_description = 'Graduada en Derecho con el Máster de Acceso a la Abogacía (UOC) y un Máster en Fiscalidad. Asesora fiscal; dirige el Curso de Derecho para no Juristas.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/7f134b29-f5fb-4149-a10f-9e4846246992-1797870190729.jpg',
  linkedin_url = 'https://www.linkedin.com/in/susana-caravaca-l%C3%B3pez-4a73a81bb/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [FICHA]
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso de Derecho para no Juristas', '2026-11-15', NULL, true, 'En remoto', 'Dirige y tutoriza el curso: facilita la comprensión de conceptos jurídicos a personas sin formación previa en derecho y vincula los contenidos con situaciones cotidianas y profesionales (derechos, obligaciones y relaciones jurídicas).', 1),
  -- [LI] [FICHA]
  (p, 'Declarando', 'Asesora fiscal', '2024-10-15', NULL, true, NULL, 'Asesoría fiscal y tributaria a jornada completa en una asesoría online para autónomos.', 2),
  -- [LI] [FICHA]
  (p, 'ALTOR', 'Pasante', '2024-04-15', '2024-07-15', false, 'Castellón de la Plana', 'Prácticas presenciales como pasante, con tareas de asesoría jurídica.', 3),
  -- [LI] [FICHA]
  (p, 'Real Sociedad Canina de España (RSCE)', 'Auxiliar administrativa', '2023-09-15', '2024-02-15', false, 'Castellón', 'Tareas administrativas a media jornada.', 4),
  -- [LI] [FICHA]
  (p, 'Jóvenes Juristas', 'Socia', '2021-02-15', '2023-12-15', false, 'En remoto', 'Socia de la asociación de jóvenes juristas, a media jornada y en remoto: voluntariado en derechos civiles y acción social, con tareas administrativas.', 5),
  -- [LI]
  (p, 'Jóvenes por España', 'Consejera jurídica (voluntariado)', '2025-02-15', '2025-12-15', false, NULL, 'Voluntariado como consejera jurídica en el ámbito de los derechos civiles y la acción social.', 6);

-- STAGE 3: EDUCATION · sin fechas en la fuente: van en STAGE 7

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Asesoría fiscal y tributaria', 'ADVANCED', 1),
  (p, 'Fiscalidad de autónomos', 'ADVANCED', 2),
  (p, 'Asesoría jurídica', 'ADVANCED', 3),
  (p, 'Cumplimiento normativo (compliance)', 'ADVANCED', 4),
  (p, 'Contratación mercantil', 'ADVANCED', 5),
  (p, 'Derecho concursal', 'INTERMEDIATE', 6),
  (p, 'Gestión fiscal', 'ADVANCED', 7),
  (p, 'Búsqueda de jurisprudencia (Aranzadi y vLex)', 'ADVANCED', 8),
  (p, 'Divulgación jurídica para no juristas', 'ADVANCED', 9),
  (p, 'Historia del derecho y de la fiscalidad', 'INTERMEDIATE', 10),
  (p, 'Gestión administrativa', 'ADVANCED', 11),
  (p, 'Atención al cliente', 'ADVANCED', 12),
  (p, 'Dirección de empresas', 'INTERMEDIATE', 13),
  (p, 'Docencia y formación de adultos', 'ADVANCED', 14);

-- STAGE 6: PORTFOLIO · programa que dirige en ISEIE
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso de Derecho para no Juristas', 'Programa que dirige en ISEIE Innovation School: nociones esenciales de derecho civil, mercantil, laboral, administrativo y fiscal para personas sin formación jurídica, con lenguaje accesible y casos prácticos (leer contratos, conocer derechos y obligaciones, prevenir conflictos).', 'OTHER', 'https://iseie.com/cursos/curso-en-derecho-para-no-juristas/', 1);

-- STAGE 7: PORTFOLIO · titulaciones y formación [LI] [FICHA] (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Grado en Derecho', 'Universitat Oberta de Catalunya (UOC)', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster de Acceso a la Abogacía', 'Universitat Oberta de Catalunya (UOC)', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Máster en Fiscalidad', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Especialización en Derecho Tributario', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Especialización como Compliance Officer', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Formación del Profesorado', 'UNED · Universidad Nacional de Educación a Distancia', NULL, NULL, 'CERTIFICATION', 16);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'susana.caravaca@iseie.com');
