-- ============================================================================
-- SEED: Directora ISEIH · Lucía Pisano Martínez (Psicología · Mindfulness)
-- Date: 2026-12-21 · Issue #27
-- Sources:
--   · https://iseih.com/instructores/lucia-pisano-martinez/ (bio, cargo, universidad y LinkedIn)
--   · LinkedIn https://www.linkedin.com/in/luciapisano (21/12/2026: pide iniciar sesión, no se pudo
--     leer; solo se enlaza)
-- Template: passport · Brand color: #6B46C1 (ISEIH, mismo criterio que 20260917_seed_iseih_instructores)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor: headline ≤150, summary ≤800, descripciones ≤800. Fechas en
-- día 15, nada de términos de una palabra en position/degree. Lo que no tiene
-- fecha va en el resumen; las titulaciones sin fecha, como CERTIFICATION sin fecha.
--
-- Fecha de ISEIH: aproximada (diciembre de 2026, cuando se publicó su ficha en iseih.com).
-- UNIR: «desde 2023» (mes desconocido: septiembre, inicio de curso, día 15).
-- VIU: «curso 2024-2025» (octubre de 2024 a junio de 2025, día 15).
-- Dublín (programa de reinserción laboral): sin fecha, va en el resumen.
-- Foto: recorte cuadrado 600x600 de https://iseih.com/wp-content/uploads/2026/12/lucia-pisano-martinez.jpg,
-- subido a profile-assets/avatars/ el 21/12/2026.
--
-- ⚠️  PREREQUISITO: usuario en Auth; se localiza por email y aborta si no existe:
--       lucia.pisano@iseih.com
--
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'lucia-pisano';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Lucía Pisano Martínez
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'lucia.pisano@iseih.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario lucia.pisano@iseih.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Lucía Pisano Martínez',
  headline = 'Psicóloga · Mindfulness y gestión emocional · Docente en UNIR · Directora del Diplomado en Psicología Transpersonal de ISEIH',
  summary = 'Licenciada en Psicología por la Universidad de Málaga, con un máster en Psicogerontología por la Universidad de Salamanca y otro en Dirección de Recursos Humanos por EFEM Madrid. Su trayectoria combina la psicología, la docencia online y presencial y el acompañamiento emocional, con especial interés en el mindfulness y el desarrollo personal. Desde 2023 es docente en UNIR, donde imparte y coordina asignaturas del Grado en Psicología, y en el curso 2024-2025 impartió Mindfulness y Psicoterapia en un máster de terapias de tercera generación de la VIU. Diseña e imparte programas de mindfulness y gestión emocional para adultos y niños, y trabajó en Dublín en un programa de reinserción laboral. Es especialista en Hipnosis Ericksoniana y experta en Mindfulness y Mindfulness Infantil.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#6B46C1',
  location = 'España', country_code = 'ES',
  slug = 'lucia-pisano', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Lucía Pisano Martínez · Psicóloga y mindfulness · ISEIH',
  meta_description = 'Psicóloga, docente en UNIR y experta en mindfulness y gestión emocional. Dirige el Diplomado en Psicología Transpersonal y Crecimiento Interior de ISEIH.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/b4f3683a-4178-44ee-9b9c-c33e9d458ebf-1797870192733.jpg',
  linkedin_url = 'https://www.linkedin.com/in/luciapisano'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, description, sort_order) VALUES
  (p, 'ISEIH - Instituto Superior de Estudios Innovadores Holísticos', 'Directora y tutora · Diplomado en Psicología Transpersonal y Crecimiento Interior', '2026-12-15', NULL, true, 'Dirige y tutoriza el diplomado (en remoto) desde la psicología, el mindfulness y el acompañamiento emocional.', 1),
  (p, 'UNIR · Universidad Internacional de La Rioja', 'Docente y coordinadora de asignaturas · Grado en Psicología', '2023-09-15', NULL, true, 'Imparte y coordina asignaturas del Grado en Psicología.', 2),
  (p, 'VIU · Universidad Internacional de Valencia', 'Docente de Mindfulness y Psicoterapia · Máster en terapias psicológicas de tercera generación', '2024-10-15', '2025-06-15', false, 'Asignatura de Mindfulness y Psicoterapia en el curso 2024-2025.', 3);

-- STAGE 3: EDUCATION · sin fechas en la fuente: van en STAGE 7

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Mindfulness y gestión emocional', 'EXPERT', 1),
  (p, 'Mindfulness infantil (Método Eline Snel)', 'ADVANCED', 2),
  (p, 'Hipnosis ericksoniana', 'ADVANCED', 3),
  (p, 'Psicogerontología', 'ADVANCED', 4),
  (p, 'Terapias psicológicas de tercera generación', 'ADVANCED', 5),
  (p, 'Docencia universitaria online', 'EXPERT', 6),
  (p, 'Coordinación de asignaturas', 'ADVANCED', 7),
  (p, 'Acompañamiento emocional', 'ADVANCED', 8),
  (p, 'Diseño de programas para adultos y niños', 'ADVANCED', 9),
  (p, 'Dirección de recursos humanos', 'INTERMEDIATE', 10);

-- STAGE 6: PORTFOLIO · programa que dirige en ISEIH
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Diplomado en Psicología Transpersonal y Crecimiento Interior', 'Programa que dirige en ISEIH.', 'OTHER', 'https://iseih.com/diplomados/diplomado-en-psicologia-transpersonal-y-crecimiento-interior/', 1);

-- STAGE 7: PORTFOLIO · titulaciones y certificaciones (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Licenciatura en Psicología', 'Universidad de Málaga', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster en Psicogerontología', 'Universidad de Salamanca', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Máster en Dirección de Recursos Humanos', 'EFEM Madrid', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Especialista en Hipnosis Ericksoniana', 'Instituto Erickson Reus', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Experta en Mindfulness', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Experta en Mindfulness Infantil (Método Eline Snel)', 'Formación especializada', NULL, NULL, 'CERTIFICATION', 16);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'lucia.pisano@iseih.com');
