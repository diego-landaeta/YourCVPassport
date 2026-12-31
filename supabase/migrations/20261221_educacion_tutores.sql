-- Educación de seis perfiles, como en los perfiles completos: títulos y másteres en «Educación»,
-- cursos en «Certificaciones». Años por curso académico, sacados de su trayectoria y de las fechas de emisión de LinkedIn.
begin;
insert into education (profile_id, institution_name, degree, field_of_study, start_date, end_date, is_current, sort_order)
select p.id, v.inst, v.deg, v.campo, v.ini::date, v.fin::date, v.act, v.ord from profiles p join (values
 ('aida-palma','Universidad de Extremadura','Grado','Educación Infantil, mención en Atención Temprana','2009-09-01','2013-06-30',false,2),
 ('aida-palma','Universidad de Extremadura','Máster','Antropología Social','2013-09-01','2014-06-30',false,1),
 ('susana-caravaca','Universitat Oberta de Catalunya (UOC)','Grado','Derecho','2019-09-01','2023-06-30',false,2),
 ('susana-caravaca','Universitat Oberta de Catalunya (UOC)','Máster Universitario','Acceso a la Abogacía','2023-09-01','2024-07-31',false,1),
 ('valeria-balzola','Università degli Studi di Genova','Estudios universitarios','Comunicación','2008-09-01','2012-06-30',false,4),
 ('valeria-balzola','Foment Formació (Barcelona)','Curso','Estilismo','2022-09-01','2023-06-30',false,3),
 ('valeria-balzola','Enrica Chicchio (Bolonia, Italia)','Curso','Visagismo','2022-09-01','2023-06-30',false,2),
 ('valeria-balzola','Arianna Gamberini Accademy (Carpi, Italia)','Curso','Personal shopping','2022-09-01','2023-06-30',false,1),
 ('cuca-miquel','Universidad Internacional de La Rioja (UNIR)','Máster','Dermofarmacia y Formulación Cosmética','2019-01-01','2020-01-31',false,2),
 ('cuca-miquel','TECH Global University','Experto Universitario','Fitoterapia Cosmética','2023-01-01','2024-02-29',false,1),
 ('maria-moran','Universidad de Salamanca','Licenciatura','Farmacia','1981-09-01','1986-06-30',false,1),
 ('juan-orcajada','Universidad Europea · Real Madrid','Máster','Fisioterapia Deportiva','2023-09-01','2024-06-30',false,1)
) v(slug,inst,deg,campo,ini,fin,act,ord) on v.slug=p.slug;
update education set sort_order=2 where degree='Grado' and field_of_study='Fisioterapia' and profile_id=(select id from profiles where slug='juan-orcajada');
-- Lo que ya está en Educación sale de Certificaciones
delete from portfolio_items where type='CERTIFICATION' and (
  (profile_id=(select id from profiles where slug='aida-palma') and title in ('Grado en Educación Infantil, especialidad en Atención Temprana','Máster en Antropología Social')) or
  (profile_id=(select id from profiles where slug='susana-caravaca') and title in ('Grado en Derecho','Máster de Acceso a la Abogacía')) or
  (profile_id=(select id from profiles where slug='valeria-balzola') and title in ('Estudios universitarios','Formación en visagismo','Formación en estilismo','Formación en personal shopping')) or
  (profile_id=(select id from profiles where slug='cuca-miquel') and title in ('Máster en Dermofarmacia y Formulación Cosmética','Experta Universitaria en Fitoterapia Cosmética')) or
  (profile_id=(select id from profiles where slug='maria-moran') and title='Licenciatura en Farmacia') or
  (profile_id=(select id from profiles where slug='juan-orcajada') and title='Máster en Fisioterapia Deportiva' and issuer='Universidad Europea - Real Madrid'));
-- Centros reales en las certificaciones de Cuca (de su LinkedIn)
update portfolio_items set issuer='TECH Global University' where type='CERTIFICATION' and title in ('Máster Propio en Tratamiento del Acné','Experta Universitaria en Microbiota de la Piel') and profile_id=(select id from profiles where slug='cuca-miquel');
update portfolio_items set issuer='UNED · Universidad Nacional de Educación a Distancia' where type='CERTIFICATION' and title='Experta Universitaria en Cosmética y Dermofarmacia' and profile_id=(select id from profiles where slug='cuca-miquel');
update portfolio_items set issuer='EFEM · Escuela de Formación Empresarial' where type='CERTIFICATION' and title='Máster Universitario en Dirección de Pymes' and profile_id=(select id from profiles where slug='cuca-miquel');
delete from profile_translations where profile_id in (select id from profiles where slug in ('aida-palma','susana-caravaca','valeria-balzola','cuca-miquel','maria-moran','juan-orcajada'));
commit;

begin;
with t(slug, inst, campo, titulo) as (values
 ('aida-palma','Universidad de Extremadura','Educación Infantil, mención en Atención Temprana','Grado en Educación Infantil, mención en Atención Temprana'),
 ('aida-palma','Universidad de Extremadura','Antropología Social','Máster en Antropología Social'),
 ('susana-caravaca','Universitat Oberta de Catalunya (UOC)','Derecho','Grado en Derecho'),
 ('susana-caravaca','Universitat Oberta de Catalunya (UOC)','Acceso a la Abogacía','Máster Universitario de Acceso a la Abogacía'),
 ('valeria-balzola','Foment Formació (Barcelona)','Estilismo','Formación en estilismo'),
 ('valeria-balzola','Enrica Chicchio (Bolonia, Italia)','Visagismo','Formación en visagismo'),
 ('valeria-balzola','Arianna Gamberini Accademy (Carpi, Italia)','Personal shopping','Formación en personal shopping'),
 ('valeria-balzola','Università degli Studi di Genova','Comunicación','Estudios universitarios'),
 ('cuca-miquel','Universidad Internacional de La Rioja (UNIR)','Dermofarmacia y Formulación Cosmética','Máster en Dermofarmacia y Formulación Cosmética'),
 ('cuca-miquel','TECH Global University','Fitoterapia Cosmética','Experta Universitaria en Fitoterapia Cosmética'),
 ('maria-moran','Universidad de Salamanca','Farmacia','Licenciatura en Farmacia'),
 ('juan-orcajada','Universidad Europea · Real Madrid','Fisioterapia Deportiva','Máster en Fisioterapia Deportiva'))
update education e set degree=t.titulo,
  field_of_study=case when t.slug='valeria-balzola' and t.inst like 'Universit%' then '' else e.field_of_study end,
  start_date=(date_trunc('month', e.start_date) + interval '14 days')::date,
  end_date=(date_trunc('month', e.end_date) + interval '14 days')::date
from t, profiles p where p.slug=t.slug and e.profile_id=p.id and e.institution_name=t.inst and e.field_of_study=t.campo;
delete from profile_translations where profile_id in (select id from profiles where slug in ('aida-palma','susana-caravaca','valeria-balzola','cuca-miquel','maria-moran','juan-orcajada'));
commit;
