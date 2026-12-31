-- ============================================================================
-- SEED: Directora ISEIE · Aida María Palma López (Educación · Montessori e Infantil)
-- Date: 2026-12-21 · Issue #27
-- Fuentes (consultadas el 21/12/2026):
--   · [LI] LinkedIn, consultado el 21/12/2026:
--     https://www.linkedin.com/in/aida-palma-l%C3%B3pez-141b6560/ (experiencia con fechas,
--     Universidad de Extremadura e idiomas). Es la fuente que manda en fechas y nombres.
--   · [FICHA] https://iseie.com/director/aida-maria-palma-lopez/ y su ficha de directora en la
--     carpeta de directores de ISEIE (formación, Síndrome de Down Cáceres, Divertea, Universidad de
--     Extremadura, programas). Sin vídeo de presentación todavía.
--   · [JUNTA] Adjudicaciones de maestros de la Junta de Extremadura (listados públicos, copia en
--     sindicatopide.org): 07/11/2023 CEIP El Brocense (Brozas); 10/09/2024 CEIP Stmo. Cristo del
--     Risco (Sierra de Fuentes), media jornada, hasta el 31/12/2024; 04/09/2026 CEIP Castra Caecilia
--     (Cáceres). Todas en la especialidad de Educación Infantil.
--   · [CEIP] Web del CEIP Stmo. Cristo del Risco (sites.google.com/educarex.es): página con su nombre
--     en el curso 2024/2025.
--   · [PRENSA] Europa Press (12/11/2024) y El Periódico Extremadura (08/12/2024): promotora del
--     proyecto solidario «Maestros por Valencia» tras la DANA, desde el CEIP Cristo del Risco.
--   · [IG] Su cuenta pública @_aidapalma (Instagram) y su página de Facebook: sus cursos online de la
--     Universidad Popular Felipe Trigo (publicaciones de noviembre y diciembre de 2026); formación en
--     Psicopedagogía y Neurodivergencias; divulgación sobre TDAH y altas capacidades; cuentos
--     personalizados (16/12/2026).
--   · [ESC] Escavador (resultado de Google): monografía «Análisis del tratamiento del espectro autista
--     desde la terapia ABA», Universidad de Extremadura, 2013.
-- NO se pasa: correo ni teléfono que aparecen en sus redes, el DNI de los listados oficiales ni
-- datos de salud que ella cuenta en sus redes. De LinkedIn se omiten los trabajos ajenos a la
-- educación (promotora y auxiliar administrativa, 2011-2012).
-- Template: passport · Brand color: #1E40AF (el del resto de directores ISEIE)
-- Safe to re-run: cleanup DELETEs make INSERTs idempotent
--
-- Límites: headline ≤150, summary ≤800, meta_title 50-60, meta_description 120-155.
-- Fechas en día 15. ISEIE: noviembre de 2026 (ficha). El resto, el mes que da LinkedIn.
-- Junta de Extremadura: LinkedIn la da como maestra desde septiembre de 2020; los destinos con
-- fecha de los listados públicos van en la descripción de esa entrada (no como entradas aparte,
-- para no duplicar el mismo puesto). Universidad Popular Felipe Trigo: LinkedIn dice febrero de
-- 2014 (Instagram decía «desde 2012»; manda LinkedIn). Universidad de Extremadura: las dos
-- entradas de LinkedIn (octubre de 2013 a mayo de 2015 y marzo de 2014 a junio de 2015) van en una.
-- Los estudios no tienen año en ninguna fuente: CERTIFICATION sin fecha.
-- Idiomas [LI]: español nativo; inglés «Full professional» → C1; portugués «Professional
-- working» → B2.
-- Foto: recorte 600x600 de https://iseie.com/wp-content/uploads/2026/11/foto-Aida-Palma.png
--
-- ⚠️  PREREQUISITO: usuario en Auth (aida.palma@iseie.com); aborta si no existe.
-- Vuelta atrás: UPDATE profiles SET is_active = false WHERE slug = 'aida-palma';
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
  headline = 'Maestra de la Junta de Extremadura y especialista en Atención Temprana y neurodiversidad · Directora del Curso en Educación Montessori de ISEIE',
  summary = 'Maestra en la escuela pública de Extremadura desde 2020 y especialista en atención temprana y neurodiversidad. Graduada en Educación Infantil con especialidad en Atención Temprana y Máster en Antropología Social por la Universidad de Extremadura, donde fue profesora colaboradora de Psicología y Atención a la Diversidad. Fue terapeuta de atención temprana en el centro Divertea, con metodología ABA para niños con TEA, y durante seis años en la Fundación Down Cáceres. Desde 2014 es tutora de cursos online en la Universidad Popular Felipe Trigo sobre TDAH, altas capacidades, atención temprana, psicomotricidad y psicología infantil. En 2024, tras la DANA, impulsó «Maestros por Valencia», con más de 600 docentes. En ISEIE dirige los cursos de Educación Montessori y de Educación Infantil.',
  role = 'professional', plan = 'pro',
  template = 'passport', template_color = '#1E40AF',
  location = 'Cáceres, Extremadura, España', country_code = 'ES',
  slug = 'aida-palma', is_active = true,
  job_seeking_status = 'NOT_LOOKING', is_open_to_messages = false,
  wizard_completed = true, first_login_completed = true, dashboard_tour_completed = true,
  meta_title = 'Aida María Palma · Educación Infantil y Montessori · ISEIE',
  meta_description = 'Maestra de la Junta de Extremadura y especialista en Atención Temprana, con seis años en la Fundación Down Cáceres. Dirige el Curso Montessori de ISEIE.',
  avatar_url = 'https://djehzlzombqrzzuchcef.supabase.co/storage/v1/object/public/profile-assets/avatars/82ec81bb-62a5-4bb6-909b-e070be8385a8-1797870186402.jpg',
  linkedin_url = 'https://www.linkedin.com/in/aida-palma-l%C3%B3pez-141b6560/',
  instagram_url = 'https://www.instagram.com/_aidapalma/'
WHERE id = p;

-- STAGE 2: EXPERIENCES
INSERT INTO experiences (profile_id, company_name, position, start_date, end_date, is_current, location, description, sort_order) VALUES
  -- [FICHA]
  (p, 'ISEIE Innovation School', 'Directora y tutora · Curso en Educación Montessori y Curso de Educación Infantil', '2026-11-15', NULL, true, 'En remoto', 'Dirige y tutoriza los dos cursos desde la educación infantil, la atención temprana y la atención a la diversidad: observación, acompañamiento del desarrollo, autonomía y respeto por los ritmos individuales de cada niño, con los contenidos llevados a situaciones educativas reales.', 1),
  -- [LI] [JUNTA] [CEIP] [PRENSA]
  (p, 'Junta de Extremadura · Consejería de Educación', 'Maestra de Educación Infantil y Primaria', '2020-09-15', NULL, true, 'Provincia de Cáceres', 'Maestra en colegios públicos de Extremadura. Entre sus destinos, en la especialidad de Educación Infantil: CEIP El Brocense (Brozas, curso 2023/2024), CEIP Santísimo Cristo del Risco (Sierra de Fuentes, de septiembre a diciembre de 2024, a media jornada) y CEIP Castra Caecilia (Cáceres), desde septiembre de 2026. Desde el Cristo del Risco puso en marcha en noviembre de 2024 «Maestros por Valencia», un proyecto solidario de clases virtuales, apoyo emocional y cuentos dramatizados para los niños afectados por la DANA, al que se unieron más de 600 docentes de toda España.', 2),
  -- [LI] [IG]
  (p, 'Universidad Popular Felipe Trigo', 'Tutora de cursos online y semipresenciales', '2014-02-15', NULL, true, 'Villanueva de la Serena (Badajoz) · En remoto', 'Profesora de cursos dirigidos a docentes, educadores, profesionales y familias: Respuesta a las altas capacidades en el ámbito educativo (400 h), Psicología infantil y juvenil (400 h), Dirección y gestión de escuelas infantiles (400 h), Experto en Atención Temprana y Desarrollo Infantil (220 h), Experto en Psicomotricidad y Desarrollo Infantil (220 h), Experto en técnicas de atención al alumnado con trastornos del comportamiento (220 h), Resolución de conflictos en el aula (220 h), Técnico y Monitor de Jardín de Infancia (220 h), Animación infantil para familiares y educadores (220 h) y TDAH.', 3),
  -- [LI] [FICHA]
  (p, 'Fundación Down Cáceres', 'Terapeuta de Atención Temprana', '2014-06-15', '2020-07-15', false, 'Cáceres', 'Terapeuta de atención temprana a jornada completa durante seis años en la fundación cacereña para personas con síndrome de Down.', 4),
  -- [LI] [FICHA]
  (p, 'Universidad de Extremadura · Facultad de Formación del Profesorado', 'Profesora colaboradora de Psicología y Atención a la Diversidad', '2013-10-15', '2015-06-15', false, 'Cáceres', 'Profesora colaboradora en distintas asignaturas de Psicología y en Atención a la Diversidad de los grados de Educación Infantil y de Educación Primaria. Tutora de los cursos de perfeccionamiento en TDAH y trastornos de conducta (noviembre de 2014 a febrero de 2015) y en Atención Temprana (febrero a mayo de 2015), y de los cursos universitarios Educador/a Experto/a en TDAH y Educador/a Experto/a en Atención Temprana.', 5),
  -- [LI] [FICHA]
  (p, 'Centro de Atención Temprana Divertea', 'Terapeuta de Atención Temprana', '2012-09-15', '2014-06-15', false, 'Cáceres', 'Terapeuta de atención temprana con metodología ABA (análisis aplicado de la conducta) para niños con trastorno del espectro autista.', 6),
  -- [LI]
  (p, 'Colegio Castra Caecilia', 'Maestra en prácticas', '2012-10-15', '2013-03-15', false, 'Cáceres', 'Prácticas de maestra en un colegio de Cáceres.', 7);

-- STAGE 4: LANGUAGES [LI]
INSERT INTO languages (profile_id, name, level, is_native, sort_order) VALUES
  (p, 'Español', 'Native', true, 1),
  (p, 'Inglés', 'C1', false, 2),
  (p, 'Portugués', 'B2', false, 3);

-- STAGE 5: SKILLS [FICHA] [IG] [LI]
INSERT INTO skills (profile_id, name, level, sort_order) VALUES
  (p, 'Educación infantil', 'EXPERT', 1),
  (p, 'Atención temprana', 'EXPERT', 2),
  (p, 'Atención a la diversidad', 'EXPERT', 3),
  (p, 'TDAH y altas capacidades', 'EXPERT', 4),
  (p, 'Pedagogía Montessori', 'ADVANCED', 5),
  (p, 'Psicomotricidad y desarrollo infantil', 'EXPERT', 6),
  (p, 'Intervención en trastornos del comportamiento', 'ADVANCED', 7),
  (p, 'Psicología infantil y juvenil', 'ADVANCED', 8),
  (p, 'Metodología ABA en el trastorno del espectro autista', 'ADVANCED', 9),
  (p, 'Integración sensorial', 'ADVANCED', 10),
  (p, 'Docencia universitaria', 'ADVANCED', 11),
  (p, 'Formación online de docentes y familias', 'EXPERT', 12),
  (p, 'Divulgación sobre neurodiversidad', 'EXPERT', 13),
  (p, 'Logopedia escolar y pedagogía terapéutica', 'ADVANCED', 14);

-- STAGE 6: PORTFOLIO · programas que dirige, cursos que imparte y proyectos
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Curso en Educación Montessori', 'Programa que dirige en ISEIE Innovation School: fundamentos del método, preparación del ambiente, materiales, etapas del desarrollo y observación.', 'OTHER', 'https://iseie.com/cursos/curso-montessori/', 1),
  (p, 'Curso de Educación Infantil', 'Programa que dirige en ISEIE Innovation School.', 'OTHER', 'https://iseie.com/cursos/educacion-infantil/', 2),
  (p, 'Curso de Atención Temprana y Desarrollo Infantil', 'Curso online de 220 horas que imparte en la Universidad Popular Felipe Trigo: fundamentos, áreas del desarrollo, detección, intervención, juego y acompañamiento familiar.', 'OTHER', 'https://www.instagram.com/p/DghrawfiHBz/', 3),
  (p, 'Curso avanzado en Psicomotricidad y Desarrollo Infantil', 'Curso online de 220 horas que imparte en la Universidad Popular Felipe Trigo.', 'OTHER', 'https://www.instagram.com/p/Dgh8zAuiCyq/', 4),
  (p, 'Experto en Técnicas de Atención al Alumnado con Trastornos del Comportamiento', 'Curso online de 220 horas que imparte en la Universidad Popular Felipe Trigo.', 'OTHER', 'https://www.instagram.com/p/DgiYa_oiO_T/', 5),
  (p, 'Curso de Psicología Infantil y Juvenil', 'Curso online de 400 horas que imparte en la Universidad Popular Felipe Trigo: psicología evolutiva y educativa, aprendizaje, lenguaje, Piaget y bienestar emocional.', 'OTHER', 'https://www.instagram.com/p/DgibOBrCNB1/', 6),
  (p, 'Maestros por Valencia', 'Proyecto solidario que promovió en noviembre de 2024: más de 600 docentes ofrecieron clases virtuales y apoyo emocional a niños afectados por la DANA.', 'OTHER', 'https://www.europapress.es/extremadura/noticia-mas-600-docentes-unen-proyecto-solidario-sierra-fuentes-dar-clases-virtuales-dana-20241112163430.html', 7),
  (p, 'Cuentos personalizados con intención educativa', 'Proyecto propio (diciembre de 2026): cuentos escritos para cada niño sobre autoestima, emociones, miedos y otros temas.', 'OTHER', 'https://www.instagram.com/p/DhBjKhqMJYG/', 8);

-- STAGE 6c: PORTFOLIO · publicaciones y prensa
INSERT INTO portfolio_items (profile_id, title, description, type, url, sort_order) VALUES
  (p, 'Análisis del tratamiento del espectro autista desde la terapia ABA', 'Monografía, Universidad de Extremadura, 2013.', 'WRITING', NULL, 21),
  (p, 'Maestros de Cáceres por Valencia: «El objetivo es que los niños afectados por la Dana no pierdan el curso»', 'Reportaje sobre su proyecto en El Periódico Extremadura, 8 de diciembre de 2024.', 'WRITING', 'https://www.elperiodicoextremadura.com/caceres-local/2024/12/08/maestros-caceres-valencia-objetivo-ninos-111921845.html', 22);

-- STAGE 7: PORTFOLIO · titulaciones y certificaciones [FICHA] [LI] [IG] (sin fecha en la fuente)
INSERT INTO portfolio_items (profile_id, title, issuer, issue_date, expiry_date, type, sort_order) VALUES
  (p, 'Grado en Educación Infantil, especialidad en Atención Temprana', 'Universidad de Extremadura', NULL, NULL, 'CERTIFICATION', 11),
  (p, 'Máster en Antropología Social', 'Universidad de Extremadura', NULL, NULL, 'CERTIFICATION', 12),
  (p, 'Certificación universitaria en Logopedia Escolar', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 13),
  (p, 'Certificación universitaria en Pedagogía Terapéutica', 'Formación universitaria', NULL, NULL, 'CERTIFICATION', 14),
  (p, 'Formación en Integración Sensorial', 'Formación complementaria', NULL, NULL, 'CERTIFICATION', 15),
  (p, 'Formación en Psicopedagogía y Neurodivergencias', 'Formación complementaria', NULL, NULL, 'CERTIFICATION', 16);

END $$;

DELETE FROM profile_translations WHERE profile_id = (SELECT id FROM auth.users WHERE email = 'aida.palma@iseie.com');
