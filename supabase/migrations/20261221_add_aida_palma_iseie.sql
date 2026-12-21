-- ============================================================================
-- SEED: Directora ISEIE · Aida María Palma López (Educación · Montessori e Infantil)
-- Date: 2026-12-21 · Issue #27
-- Sources:
--   · https://iseie.com/director/aida-maria-palma-lopez/ (bio, cargo y programas)
--   · Ficha de directora en la carpeta de directores de ISEIE (mismo texto; dos fichas, Montessori
--     e Infantil; sin vídeo de presentación todavía)
--   · Web del CEIP Santísimo Cristo del Risco (Google Sites de educarex.es): página con su nombre
--     dentro del curso 2024/2025 → maestra en ese colegio público ese curso
--   · Sin LinkedIn ni web propia enlazados en su ficha.
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites del editor (schemas/profileSchemas.ts): headline ≤150, summary ≤800,
-- descripciones ≤800. Criterios de montaje: fechas en día 15, nada de términos
-- de una palabra en position/degree y el campo de estudio dentro del título.
-- La ficha no fecha estudios ni puestos: lo que no tiene fecha va en el resumen
-- y las titulaciones como CERTIFICATION sin fecha (education exige start_date).
--
-- CEIP: curso 2024/2025 (septiembre-junio por convención).
-- Fecha de ISEIE: aproximada (noviembre de 2026, cuando se publicó su ficha en iseie.com).
-- Foto: recorte cuadrado 600x600 de https://iseie.com/wp-content/uploads/2026/11/foto-Aida-Palma.png,
-- subido a profile-assets/avatars/ el 21/12/2026.
--
-- ⚠️  PREREQUISITO: usuario en Auth (lo crea la Admin API; el trigger genera la
--     fila de profiles). Se localiza por email y aborta si no existe:
--       aida.palma@iseie.com
--
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'aida-palma';
-- (ocultar, no borrar, como en 20261007_ocultar_antonio_ucles)
-- ============================================================================

DO $$
DECLARE
  p UUID;  -- Aida María Palma López
BEGIN

SELECT id INTO p FROM auth.users WHERE email = 'aida.palma@iseie.com';
IF p IS NULL THEN
  RAISE EXCEPTION 'Falta el usuario aida.palma@iseie.com en auth.users. Crearlo antes de ejecutar.';
END IF;

-- STAGE 0: CLEANUP (idempotente)
DELETE FROM portfolio_items WHERE profile_id = p;
DELETE FROM skills          WHERE profile_id = p;
DELETE FROM languages       WHERE profile_id = p;
DELETE FROM education       WHERE profile_id = p;
DELETE FROM experiences     WHERE profile_id = p;

-- STAGE 1: PROFILE
UPDATE profiles SET
  full_name = 'Aida María Palma López',
  headline = 'Maestra de Educación Infantil y especialista en Atención Temprana · Directora del Curso en Educación Montessori de ISEIE',
  summary = 'Graduada en Educación Infantil con especialidad en Atención Temprana y Máster en Antropología Social por la Universidad de Extremadura. Ha sido maestra en centros públicos de Extremadura y técnica de Educación Infantil, y ha trabajado en intervención en la Asociación Síndrome de Down de Cáceres y en el centro de Atención Temprana Divertea. En la Universidad de Extremadura fue profesora colaboradora de Atención a la Diversidad y tutora de cursos sobre atención temprana, TDAH y trastornos de conducta. Imparte formación en desarrollo infantil, psicomotricidad, gestión de escuelas infantiles y resolución de conflictos. En ISEIE dirige y tutoriza el Curso en Educación Montessori y el Curso de Educación Infantil.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Extremadura, España', country_code = 'ES',
  slug = 'aida-palma', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Aida María Palma · Educación Infantil y Montessori · ISEIE',
  meta_description = 'Maestra de Educación Infantil, especialista en Atención Temprana y máster en Antropología Social. Directora del Curso en Educación Montessori de ISEIE.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/82ec81bb-62a5-4bb6-909b-e070be8385a8-1797870186402.jpg'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, description, sort_order) VALUES
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso en Educación Montessori y Curso de Educación Infantil', '2026-11-15', NULL, true, 'Dirige y tutoriza los dos cursos (en remoto) desde la educación infantil, la atención temprana y la atención a la diversidad: observación, acompañamiento del desarrollo, autonomía y respeto por los ritmos individuales de cada niño, con los contenidos llevados a situaciones educativas reales.', 1),
  (p, 'CEIP Santísimo Cristo del Risco', 'Maestra en colegio público de Educación Infantil y Primaria', '2024-09-15', '2025-06-15', false, 'Maestra en uno de los centros públicos de Extremadura en los que ha trabajado, durante el curso 2024/2025.', 2);

-- STAGE 3: EDUCATION · sin fechas en la fuente (ver cabecera): van en STAGE 7

-- STAGE 4: LANGUAGES
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1);

-- STAGE 5: SKILLS
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Educación infantil', 'EXPERT', 1),
  (p, 'Atención temprana', 'EXPERT', 2),
  (p, 'Atención a la diversidad', 'EXPERT', 3),
  (p, 'Pedagogía Montessori', 'ADVANCED', 4),
  (p, 'Desarrollo infantil y psicomotricidad', 'ADVANCED', 5),
  (p, 'Intervención con alumnado con TDAH y trastornos de conducta', 'ADVANCED', 6),
  (p, 'Integración sensorial', 'ADVANCED', 7),
  (p, 'Intervención socioeducativa', 'ADVANCED', 8),
  (p, 'Gestión de escuelas infantiles', 'ADVANCED', 9),
  (p, 'Resolución de conflictos en el aula', 'ADVANCED', 10),
  (p, 'Formación de profesionales de la educación', 'ADVANCED', 11),
  (p, 'Logopedia escolar y pedagogía terapéutica', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programas que dirige en ISEIE
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso en Educación Montessori', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/curso-montessori/', 1),
  (p, 'Curso de Educación Infantil', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/educacion-infantil/', 2);

-- STAGE 7: PORTFOLIO · titulaciones y certificaciones (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Máster en Antropología Social', 'Universidad de Extremadura', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Grado en Educación Infantil, especialidad en Atención Temprana', 'Titulación universitaria', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Certificación universitaria en Logopedia Escolar', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Certificación universitaria en Pedagogía Terapéutica', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Formación en Integración Sensorial', 'Formación complementaria', NULL, NULL, 'CERTIFICATION', 15);

END $$;

-- La caché de traducciones se invalida al aplicar (criterios de montaje).
DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'aida.palma@iseie.com');
