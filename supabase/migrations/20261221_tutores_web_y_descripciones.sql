-- Web propia (o ficha de ISEIE/ISEIH), LinkedIn de Juan Orcajada y descripción de tres experiencias de María Morán.
begin;
update profiles set linkedin_url='https://www.linkedin.com/in/juan-orcajada-p%C3%A9rez-4a2782151/' where slug='juan-orcajada';
update profiles set portfolio_url='https://www.todoenbelleza.es/' where slug='cuca-miquel';
update profiles set portfolio_url='https://iseie.com/director/aida-maria-palma-lopez/' where slug='aida-palma';
update profiles set portfolio_url='https://iseie.com/director/susana-caravaca-lopez/' where slug='susana-caravaca';
update profiles set portfolio_url='https://iseie.com/director/juan-orcajada-perez/' where slug='juan-orcajada';
update profiles set portfolio_url='https://iseie.com/director/maria-adoracion-moran-gonzalez/' where slug='maria-moran';
update profiles set portfolio_url='https://iseih.com/instructores/lucia-pisano-martinez/' where slug='lucia-pisano';
update experiences set description='Farmacéutica adjunta en oficina de farmacia en Asturias: dispensación, atención al paciente y gestión diaria de la farmacia, antes de ser titular.', location='Asturias' where id='853d8619-47f8-46ac-af94-b74c82c4d003';
update experiences set description='Delegada comercial de zona de Johnson & Johnson: visita y relación con las farmacias y presentación de producto.' where id='8cf2a436-6f20-4438-80fb-4df9485a7df8';
update experiences set description='Adjunta a la dirección técnica farmacéutica: apoyo en la supervisión técnica y el cumplimiento de la normativa sanitaria.' where id='94835b6d-d4d4-40eb-aa9c-96606b12ae17';
delete from profile_translations where profile_id in (select id from profiles where slug in ('aida-palma','susana-caravaca','cuca-miquel','juan-orcajada','maria-moran','lucia-pisano'));
commit;
