-- 20261231_casos_exito_sin_prueba.sql
-- Casos de éxito: oculta los que cargó el equipo hasta confirmar prueba y permiso. No se borran.
--
-- NO APLICAR sin confirmarlo antes. Si un caso tiene prueba y permiso, se deja fuera por su id.
-- Son los seis cargados el 17 y el 18/11/2025, sin usuario asociado.
-- Las historias que envían los usuarios desde su panel no se tocan.
--
-- Orden: esta migración y después el front (o al revés: el front no enseña historias sin aprobar).
-- Antes, comprobar que salen exactamente seis filas y guardar sus id:
--   SELECT id, created_at, approved FROM public.success_stories
--    WHERE approved AND user_id IS NULL AND created_at < '2025-11-19'
--      AND image_url LIKE 'https://images.unsplash.com/%';
-- Después: SELECT count(*) FROM public.success_stories WHERE approved;
--
-- VUELTA ATRÁS (con los id guardados):
--   UPDATE public.success_stories SET approved = true WHERE id IN (...);

BEGIN;

UPDATE public.success_stories
   SET approved = false
 WHERE approved
   AND user_id IS NULL
   AND created_at < '2025-11-19'
   AND image_url LIKE 'https://images.unsplash.com/%';

COMMIT;
