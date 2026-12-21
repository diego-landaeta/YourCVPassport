-- ============================================================================
-- SEED: Directora ISEIH · Lucía Pisano Martínez (Psicología)
-- Date: 2026-12-21 · Issue #27
-- Fuentes:
--   · [CV] CV que la propia directora entregó (diciembre de 2026): puestos con años y funciones,
--     formación académica y complementaria con años, idiomas y herramientas.
--   · [ISEIH] https://iseih.com/instructores/lucia-pisano-martinez/ (cargo y programa)
--   · LinkedIn https://www.linkedin.com/in/luciapisano (solo se enlaza)
-- Del CV NO se pasa: teléfono, correo personal ni el apartado de referencias (nombres, cargos
-- y correos de terceros; por eso tampoco figura el nombre de la entidad de Dublín, que solo
-- sale ahí).
-- Template: passport · Brand color: #6B46C1 (ISEIH, mismo criterio que 20260917_seed_iseih_instructores)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. El CV da solo años: lo académico (docencia y estudios) va de septiembre a
-- junio y el resto de enero a diciembre, por convención. ISEIH: diciembre de 2026, cuando se
-- publicó su ficha. La formación complementaria lleva los años en el emisor (sin mes en la fuente).
-- Foto: recorte 600x600 de https://iseih.com/wp-content/uploads/2026/12/lucia-pisano-martinez.jpg
--
-- ⚠️  PREREQUISITO: usuario en Auth (lucia.pisano@iseih.com); aborta si no existe.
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
  headline = 'Psicóloga y docente universitaria · Mindfulness, psicogerontología y recursos humanos · Directora de un diplomado en ISEIH',
  summary = 'Psicóloga y docente universitaria con trayectoria en educación online y presencial, especializada en psicología, psicogerontología, recursos humanos y mindfulness. Licenciada en Psicología por la Universidad de Málaga, con el Máster Universitario en Psicogerontología de la Universidad de Salamanca y un máster en Dirección de Recursos Humanos. Desde 2023 imparte, corrige y coordina Historia de la Psicología y Psicología Social en el Grado en Psicología de UNIR, y en 2024-2025 impartió Mindfulness y Psicoterapia en un máster universitario de la VIU. Diseña programas de mindfulness y gestión emocional para adultos y niños, y trabajó en Dublín en un programa de reinserción laboral. Es especialista en Hipnosis Ericksoniana y experta en Mindfulness y Mindfulness Infantil.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#6B46C1',
  location = 'Cantabria, España', country_code = 'ES',
  slug = 'lucia-pisano', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Lucía Pisano Martínez · Psicóloga y mindfulness · ISEIH',
  meta_description = 'Psicóloga, docente en UNIR y experta en mindfulness y gestión emocional. Dirige el Diplomado en Psicología Transpersonal y Crecimiento Interior de ISEIH.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/b4f3683a-4178-44ee-9b9c-c33e9d458ebf-1797870192733.jpg',
  linkedin_url = 'https://www.linkedin.com/in/luciapisano'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [ISEIH]
  (p, 'ISEIH - Instituto Superior de Estudios Innovadores Holísticos', 'Directora y tutora · Diplomado en Psicología Transpersonal y Crecimiento Interior', '2026-12-15', NULL, true, 'En remoto', 'Dirige y tutoriza el diplomado desde la psicología, el mindfulness y el acompañamiento emocional.', 1),
  -- [CV]
  (p, 'UNIR · Universidad Internacional de La Rioja', 'Docente universitaria online · Grado en Psicología', '2023-09-15', NULL, true, 'En remoto', 'Docente impartidora, correctora y coordinadora de las asignaturas Historia de la Psicología y Psicología Social del Grado en Psicología. Planificación y desarrollo de contenidos con enfoque por competencias, acompañamiento cercano al alumnado para impulsar su participación y autonomía, y coordinación de equipos docentes y seguimiento académico. Encuestas de satisfacción del alumnado: 9/10.', 2),
  (p, 'VIU · Universidad Internacional de Valencia', 'Docente universitaria online · Máster Universitario en Terapias Psicológicas de Tercera Generación', '2024-09-15', '2025-06-15', false, 'En remoto', 'Docente impartidora y correctora de la asignatura Mindfulness y Psicoterapia. Diseño de actividades y materiales didácticos alineados con competencias, evaluación y feedback individualizado, y fomento de la reflexión crítica y de la integración de la práctica en contextos reales.', 3),
  (p, 'Asociaciones y proyectos de bienestar emocional', 'Psicóloga · Programas de mindfulness y gestión emocional', '2017-01-15', NULL, true, NULL, 'Colaboraciones puntuales en asociaciones y proyectos de bienestar emocional. Programas presenciales de mindfulness y gestión emocional para adultos y niños, y diseño e impartición de programas online de meditación y movimiento para grupos privados por Zoom.', 4),
  (p, 'Programa de reinserción laboral para desempleados de larga duración', 'Psicóloga en el área de Recursos Humanos', '2015-01-15', '2017-12-15', false, 'Dublín, Irlanda', 'Atención psicológica individual y grupal, acompañamiento en la búsqueda activa de empleo y en el desarrollo de competencias, y evaluación y orientación profesional.', 5);

-- STAGE 3: EDUCATION [CV]
INSERT INTO education (profile_id, institution_name, degree, field_of_study, start_date, end_date, sort_order) VALUES
  (p, 'Universidad de Salamanca', 'Máster Universitario en Psicogerontología', 'Psicogerontología', '2012-09-15', '2013-06-15', 1),
  (p, 'EFEM Madrid', 'Máster en Dirección de Recursos Humanos', 'Dirección de Recursos Humanos', '2011-09-15', '2012-06-15', 2),
  (p, 'Universidad de Málaga', 'Licenciatura en Psicología', 'Psicología', '2006-09-15', '2011-06-15', 3);

-- STAGE 4: LANGUAGES [CV]
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1),
  (p, 'Inglés', 'C1', false, 2),
  (p, 'Italiano', 'C1', false, 3);

-- STAGE 5: SKILLS [CV]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Docencia universitaria online', 'EXPERT', 1),
  (p, 'Mindfulness y gestión emocional', 'EXPERT', 2),
  (p, 'Mindfulness infantil (Método Eline Snel)', 'ADVANCED', 3),
  (p, 'Hipnosis ericksoniana', 'ADVANCED', 4),
  (p, 'Psicogerontología', 'ADVANCED', 5),
  (p, 'Terapias psicológicas de tercera generación', 'ADVANCED', 6),
  (p, 'Diseño de contenidos por competencias', 'EXPERT', 7),
  (p, 'Coordinación de equipos docentes', 'ADVANCED', 8),
  (p, 'Evaluación y feedback al alumnado', 'EXPERT', 9),
  (p, 'Orientación profesional y reinserción laboral', 'ADVANCED', 10),
  (p, 'Dirección de recursos humanos', 'ADVANCED', 11),
  (p, 'Moodle, Blackboard y Google Workspace', 'ADVANCED', 12);

-- STAGE 6: PORTFOLIO · programa que dirige [ISEIH]
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Diplomado en Psicología Transpersonal y Crecimiento Interior', 'Programa que dirige en ISEIH.', 'OTHER', 'https://iseih.com/diplomados/diplomado-en-psicologia-transpersonal-y-crecimiento-interior/', 1),
  (p, 'Programas online de meditación y movimiento', 'Programas que diseña e imparte para grupos privados por Zoom.', 'OTHER', NULL, 2);

-- STAGE 7: PORTFOLIO · formación complementaria [CV]
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Especialista en Hipnosis Ericksoniana', 'Instituto Erickson Reus · 2023-2024', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Experta en Mindfulness', 'International Mindfulness and Meditation Alliance · 2022', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Experta en Mindfulness Infantil', 'Método Eline Snel · 2018', NULL, NULL, 'CERTIFICATION', 13);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'lucia.pisano@iseih.com');
