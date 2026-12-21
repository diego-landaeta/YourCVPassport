-- ============================================================================
-- SEED: Director ISEIE · Juan Orcajada Pérez (Fisioterapia · Dolor crónico e ictus)
-- Date: 2026-12-21 · Issue #27
-- Sources:
--   · https://iseie.com/director/juan-orcajada-perez/ (bio, cargo y programas)
--   · Sin LinkedIn en su ficha.
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor: headline ≤150, summary ≤800, descripciones ≤800. Fechas en
-- día 15, nada de términos de una palabra en position/degree. Lo que no tiene
-- fecha va en el resumen; las titulaciones sin fecha, como CERTIFICATION sin fecha.
--
-- Fecha de ISEIE: aproximada (diciembre de 2026, cuando se publicó su ficha en iseie.com).
-- Dynamics: «desde 2021» según la ficha (mes desconocido: enero, día 15).
-- Fútbol (cinco temporadas) y prácticas en el Real Madrid CF: sin fechas, van en el resumen.
-- Grado en Nutrición: «cursa el último año» (sin fecha de inicio): va en el resumen.
-- Foto: recorte cuadrado 600x600 de https://iseie.com/wp-content/uploads/2026/12/juan-orcajada-perez.jpg,
-- subido a profile-assets/avatars/ el 21/12/2026.
--
-- ⚠️  PREREQUISITO: usuario en Auth; se localiza por email y aborta si no existe:
--       juan.orcajada@iseie.com
--
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'juan-orcajada';
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Juan Orcajada Pérez
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'juan.orcajada@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario juan.orcajada@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Juan Orcajada Pérez',
  headline = 'Fisioterapeuta y readaptador deportivo · Director de Dynamics, Clínica de Fisioterapia (Murcia) · Director de programas en ISEIE',
  summary = 'Fisioterapeuta y readaptador deportivo con experiencia clínica, deportiva y de gestión. Desde 2021 dirige Dynamics, Clínica de Fisioterapia, en Murcia, donde compagina la gestión del centro con la práctica asistencial, la readaptación de lesiones y el ejercicio terapéutico. Ha trabajado cinco temporadas en el fútbol como fisioterapeuta y readaptador en equipos de 3ª RFEF y en el juvenil nacional del Real Murcia CF, e hizo prácticas como fisioterapeuta en el Real Madrid CF. Graduado en Fisioterapia, con dos másteres en Fisioterapia Deportiva, un posgrado en Ejercicio Terapéutico en Dolor Musculoesquelético y el FIFA Diploma in Football Medicine. Cursa el último año del Grado en Nutrición. En ISEIE dirige un diplomado sobre dolor crónico y un curso sobre ictus.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Murcia, Región de Murcia, España', country_code = 'ES',
  slug = 'juan-orcajada', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Juan Orcajada · Fisioterapeuta y readaptador · ISEIE',
  meta_description = 'Fisioterapeuta y readaptador deportivo, director de Dynamics (Murcia). Dirige en ISEIE un diplomado de dolor crónico y un curso de rehabilitación en ictus.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/7290eb89-4b5c-451d-87ef-f5429ff4b021-1797870188632.jpg'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, description, sort_order) VALUES
  (p, 'ISEIE Innovation School', 'Director y tutor · Diplomado en Terapia Manual y Ejercicio para el Dolor Crónico y Curso en Rehabilitación en Fisioterapia de Pacientes con Ictus', '2026-12-15', NULL, true, 'Dirige y tutoriza los dos programas (en remoto) desde su especialización en lesión musculoesquelética, readaptación y ejercicio terapéutico.', 1),
  (p, 'Dynamics, Clínica de Fisioterapia (Murcia)', 'Director de la clínica y fisioterapeuta', '2021-01-15', NULL, true, 'Gestión del centro junto con la práctica asistencial: fisioterapia, readaptación de lesiones y ejercicio terapéutico.', 2);

-- STAGE 3: EDUCATION · sin fechas en la fuente: van en STAGE 7

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Fisioterapia deportiva', 'EXPERT', 1),
  (p, 'Readaptación de lesiones', 'EXPERT', 2),
  (p, 'Ejercicio terapéutico', 'EXPERT', 3),
  (p, 'Dolor musculoesquelético y dolor crónico', 'EXPERT', 4),
  (p, 'Terapia manual', 'ADVANCED', 5),
  (p, 'Lesiones de LCA y tendinopatías', 'ADVANCED', 6),
  (p, 'Ecografía muscular', 'ADVANCED', 7),
  (p, 'Entrenamiento con restricción del flujo sanguíneo', 'ADVANCED', 8),
  (p, 'Ejercicio preventivo en patologías crónicas', 'ADVANCED', 9),
  (p, 'Medicina del fútbol', 'ADVANCED', 10),
  (p, 'Gestión de clínica de fisioterapia', 'ADVANCED', 11);

-- STAGE 6: PORTFOLIO · programas que dirige en ISEIE
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Diplomado en Terapia Manual y Ejercicio para el Dolor Crónico', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/diplomados/diplomado-en-terapia-manual-y-ejercicio-para-el-dolor-cronico/', 1),
  (p, 'Curso en Rehabilitación en Fisioterapia de Pacientes con Ictus', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/curso-en-rehabilitacion-en-fisioterapia-de-pacientes-con-ictus/', 2);

-- STAGE 7: PORTFOLIO · titulaciones y certificaciones (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Grado en Fisioterapia', 'Titulación universitaria', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster en Fisioterapia Deportiva (dos másteres)', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Posgrado en Ejercicio Terapéutico en Dolor Musculoesquelético', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Experto en Ejercicio Preventivo aplicado a Patologías Crónicas', 'Formación de posgrado', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'FIFA Diploma in Football Medicine', 'FIFA', NULL, NULL, 'CERTIFICATION', 15);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'juan.orcajada@iseie.com');
