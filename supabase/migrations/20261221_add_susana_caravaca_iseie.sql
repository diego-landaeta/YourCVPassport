-- ============================================================================
-- SEED: Directora ISEIE · Susana Caravaca López (Derecho para no Juristas)
-- Date: 2026-12-21 · Issue #27
-- Sources:
--   · https://iseie.com/director/susana-caravaca-lopez/ (bio, programa y LinkedIn)
--   · LinkedIn https://www.linkedin.com/in/susana-caravaca-lpez-4a73a81bb (21/12/2026: pide iniciar
--     sesión, no se pudo leer; solo se enlaza)
--   · Ficha de directora en la carpeta de directores de ISEIE (mismo texto que la web; sin fechas
--     y sin vídeo de presentación todavía)
--   · OJO: el CV en PDF que llegó a su nombre es de otra persona (otro segundo apellido y otra
--     profesión). No se ha usado nada de él.
--   · Búsqueda del 21/12/2026 sin resultados utilizables (fuera de LinkedIn, que no se consulta):
--     Google con todas las variantes del nombre, Dialnet, BOE y listas oficiales, colegios de
--     abogados, YouTube, ponencias y congresos, Instagram. Solo salen datos personales o de otras
--     personas con su nombre; nada profesional con fecha que no esté ya en la ficha.
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor: headline ≤150, summary ≤800, descripciones ≤800. Fechas en
-- día 15, nada de términos de una palabra en position/degree. Lo que no tiene
-- fecha va en el resumen; las titulaciones sin fecha, como CERTIFICATION sin fecha.
--
-- Fecha de ISEIE: aproximada (noviembre de 2026, cuando se publicó su ficha en iseie.com).
-- Puestos (Declarando, ALTOR, Jóvenes Juristas, Real Sociedad Canina de España): sin fechas,
-- van en el resumen.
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
  headline = 'Graduada en Derecho (UOC) · Asesoría fiscal y jurídica · Directora del Curso de Derecho para no Juristas de ISEIE',
  summary = 'Graduada en Derecho por la Universitat Oberta de Catalunya, con el Máster de Acceso a la Abogacía y formación complementaria en asesoría fiscal y tributaria, cumplimiento normativo (Compliance Officer), contratación mercantil y derecho concursal. Ha trabajado en asesoría fiscal en Declarando y como pasante y asesora jurídica en ALTOR, y ha desarrollado tareas administrativas en Jóvenes Juristas y en la Real Sociedad Canina de España. Tiene formación del profesorado por la UNED y preparación en gestión fiscal y dirección de empresas, y maneja Aranzadi y vLex para la búsqueda e interpretación de jurisprudencia. En ISEIE dirige y tutoriza el Curso de Derecho para no Juristas, centrado en acercar los conceptos jurídicos a personas sin formación previa en derecho.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'España', country_code = 'ES',
  slug = 'susana-caravaca', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Susana Caravaca · Derecho y asesoría fiscal · ISEIE',
  meta_description = 'Graduada en Derecho (UOC) con el Máster de Acceso a la Abogacía y experiencia en asesoría fiscal y jurídica. Dirige el Curso de Derecho para no Juristas.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/7f134b29-f5fb-4149-a10f-9e4846246992-1797870190729.jpg',
  linkedin_url = 'https://www.linkedin.com/in/susana-caravaca-lpez-4a73a81bb'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, description, sort_order) VALUES
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso de Derecho para no Juristas', '2026-11-15', NULL, true, 'Dirige y tutoriza el curso (en remoto): facilita la comprensión de conceptos jurídicos a personas sin formación previa en derecho y vincula los contenidos con situaciones cotidianas y profesionales (derechos, obligaciones y relaciones jurídicas).', 1);

-- STAGE 3: EDUCATION · sin fechas en la fuente: van en STAGE 7

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Asesoría fiscal y tributaria', 'ADVANCED', 1),
  (p, 'Asesoría jurídica', 'ADVANCED', 2),
  (p, 'Cumplimiento normativo (compliance)', 'ADVANCED', 3),
  (p, 'Contratación mercantil', 'ADVANCED', 4),
  (p, 'Derecho concursal', 'INTERMEDIATE', 5),
  (p, 'Gestión fiscal', 'ADVANCED', 6),
  (p, 'Búsqueda de jurisprudencia (Aranzadi y vLex)', 'ADVANCED', 7),
  (p, 'Divulgación jurídica para no juristas', 'ADVANCED', 8),
  (p, 'Gestión administrativa', 'ADVANCED', 9),
  (p, 'Atención al cliente', 'ADVANCED', 10),
  (p, 'Dirección de empresas', 'INTERMEDIATE', 11),
  (p, 'Docencia y formación de adultos', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programa que dirige en ISEIE
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso de Derecho para no Juristas', 'Programa que dirige en ISEIE Innovation School: nociones esenciales de derecho civil, mercantil, laboral, administrativo y fiscal para personas sin formación jurídica, con lenguaje accesible y casos prácticos (leer contratos, conocer derechos y obligaciones, prevenir conflictos).', 'OTHER', 'https://iseie.com/cursos/curso-en-derecho-para-no-juristas/', 1);

-- STAGE 7: PORTFOLIO · titulaciones y formación (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Grado en Derecho', 'Universitat Oberta de Catalunya (UOC)', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster de Acceso a la Abogacía', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Especialización en Derecho Tributario', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Especialización como Compliance Officer', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Formación del Profesorado', 'UNED · Universidad Nacional de Educación a Distancia', NULL, NULL, 'CERTIFICATION', 15);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'susana.caravaca@iseie.com');
