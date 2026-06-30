

% ─── CAREER FACTS ────────────────────────────────────────────────────────────

% Technology Domain
career(data_scientist).
career(software_engineer).
career(cybersecurity_analyst).
career(cloud_architect).
career(ai_engineer).
career(devops_engineer).
career(data_analyst).
career(product_manager).
career(ux_designer).
career(quality_assurance_engineer).

% Medical Domain
career(doctor).
career(dentist).
career(pharmacist).
career(physical_therapist).
career(clinical_psychologist).
career(veterinarian).
career(nutritionist).
career(fitness_trainer).
career(radiologist).
career(nurse).

% Business Domain
career(accountant).
career(marketing_manager).
career(hr_manager).
career(financial_analyst).
career(business_developer).
career(economist).
career(real_estate_agent).
career(event_planner).

% Engineering Domain
career(civil_engineer).
career(mechanical_engineer).
career(electrical_engineer).
career(chemical_engineer).
career(aerospace_engineer).
career(biomedical_engineer).
career(industrial_engineer).

% Arts / Education / Media / Law Domain
career(graphic_designer).
career(teacher).
career(journalist).
career(architect).
career(lawyer).
career(animator).
career(photographer).
career(musician).
career(actor).

% Social Sciences Domain
career(psychologist).
career(social_worker).
career(forensic_scientist).
career(criminologist).

% Transportation Domain
career(pilot).
career(logistics_manager).

% Science / Research Domain
career(biotechnologist).
career(marine_biologist).
career(environmental_scientist).
career(microbiologist).
career(geneticist).
career(astrophysicist).
career(geologist).
career(meteorologist).
career(chemist).
career(physicist).

% ─── INDUSTRY MAPPING ────────────────────────────────────────────────────────

career_industry(data_scientist,          technology).
career_industry(software_engineer,       technology).
career_industry(cybersecurity_analyst,   technology).
career_industry(cloud_architect,         technology).
career_industry(ai_engineer,             technology).
career_industry(devops_engineer,         technology).
career_industry(data_analyst,            technology).
career_industry(product_manager,         technology).
career_industry(ux_designer,             technology).
career_industry(quality_assurance_engineer, technology).

career_industry(doctor,                  medical).
career_industry(dentist,                 medical).
career_industry(pharmacist,              medical).
career_industry(physical_therapist,      medical).
career_industry(clinical_psychologist,   medical).
career_industry(veterinarian,            medical).
career_industry(nutritionist,            medical).
career_industry(fitness_trainer,         medical).
career_industry(radiologist,             medical).
career_industry(nurse,                   medical).

career_industry(accountant,              business).
career_industry(marketing_manager,       business).
career_industry(hr_manager,              business).
career_industry(financial_analyst,       business).
career_industry(business_developer,      business).
career_industry(economist,               business).
career_industry(real_estate_agent,       business).
career_industry(event_planner,           business).

career_industry(civil_engineer,          engineering).
career_industry(mechanical_engineer,     engineering).
career_industry(electrical_engineer,     engineering).
career_industry(chemical_engineer,       engineering).
career_industry(aerospace_engineer,      engineering).
career_industry(biomedical_engineer,     engineering).
career_industry(industrial_engineer,     engineering).

career_industry(graphic_designer,        arts).
career_industry(animator,                arts).
career_industry(photographer,            arts).
career_industry(musician,                arts).
career_industry(actor,                   entertainment).
career_industry(ux_designer,             arts).

career_industry(teacher,                 education).
career_industry(journalist,              arts).
career_industry(architect,               engineering).

career_industry(lawyer,                  legal).

career_industry(psychologist,            social_sciences).
career_industry(social_worker,           social_sciences).
career_industry(forensic_scientist,      social_sciences).
career_industry(criminologist,           social_sciences).

career_industry(pilot,                   transportation).
career_industry(logistics_manager,       transportation).

career_industry(biotechnologist,         science).
career_industry(marine_biologist,        science).
career_industry(environmental_scientist, science).
career_industry(microbiologist,          science).
career_industry(geneticist,              science).
career_industry(astrophysicist,          science).
career_industry(geologist,               science).
career_industry(meteorologist,           science).
career_industry(chemist,                 science).
career_industry(physicist,               science).

% ─── SKILL REQUIREMENTS ──────────────────────────────────────────────────────

% Technology
requires_skill(data_scientist, python).
requires_skill(data_scientist, sql).
requires_skill(data_scientist, statistics).
requires_skill(data_scientist, machine_learning).
requires_skill(data_scientist, data_visualization).

requires_skill(software_engineer, python).
requires_skill(software_engineer, java).
requires_skill(software_engineer, javascript).
requires_skill(software_engineer, coding).
requires_skill(software_engineer, problem_solving).

requires_skill(cybersecurity_analyst, networking).
requires_skill(cybersecurity_analyst, ethical_hacking).
requires_skill(cybersecurity_analyst, security_analysis).
requires_skill(cybersecurity_analyst, python).

requires_skill(cloud_architect, cloud_computing).
requires_skill(cloud_architect, cloud_platforms).
requires_skill(cloud_architect, devops).
requires_skill(cloud_architect, docker).
requires_skill(cloud_architect, networking).

requires_skill(ai_engineer, python).
requires_skill(ai_engineer, machine_learning).
requires_skill(ai_engineer, deep_learning).
requires_skill(ai_engineer, mathematics).
requires_skill(ai_engineer, statistics).

requires_skill(devops_engineer, devops).
requires_skill(devops_engineer, docker).
requires_skill(devops_engineer, kubernetes).
requires_skill(devops_engineer, ci_cd).
requires_skill(devops_engineer, linux).

requires_skill(data_analyst, sql).
requires_skill(data_analyst, data_analysis).
requires_skill(data_analyst, data_visualization).
requires_skill(data_analyst, statistics).
requires_skill(data_analyst, python).

requires_skill(product_manager, project_management).
requires_skill(product_manager, agile).
requires_skill(product_manager, communication).
requires_skill(product_manager, market_research).
requires_skill(product_manager, strategic_planning).

requires_skill(ux_designer, ui_design).
requires_skill(ux_designer, ux_research).
requires_skill(ux_designer, figma).
requires_skill(ux_designer, prototyping).
requires_skill(ux_designer, creativity).

requires_skill(quality_assurance_engineer, coding).
requires_skill(quality_assurance_engineer, quality_control).
requires_skill(quality_assurance_engineer, python).
requires_skill(quality_assurance_engineer, problem_solving).

% Medical
requires_skill(doctor, biology).
requires_skill(doctor, chemistry).
requires_skill(doctor, anatomy).
requires_skill(doctor, patient_care).
requires_skill(doctor, diagnosis).

requires_skill(dentist, biology).
requires_skill(dentist, anatomy).
requires_skill(dentist, manual_dexterity).
requires_skill(dentist, patient_care).

requires_skill(pharmacist, chemistry).
requires_skill(pharmacist, biology).
requires_skill(pharmacist, pharmacology).
requires_skill(pharmacist, medical_terminology).

requires_skill(physical_therapist, anatomy).
requires_skill(physical_therapist, physiology).
requires_skill(physical_therapist, patient_care).
requires_skill(physical_therapist, communication).

requires_skill(clinical_psychologist, psychology).
requires_skill(clinical_psychologist, empathy).
requires_skill(clinical_psychologist, communication).
requires_skill(clinical_psychologist, active_listening).
requires_skill(clinical_psychologist, counseling).

requires_skill(veterinarian, animal_care).
requires_skill(veterinarian, animal_anatomy).
requires_skill(veterinarian, diagnosis).

requires_skill(nutritionist, nutrition).
requires_skill(nutritionist, diet_planning).
requires_skill(nutritionist, biology).
requires_skill(nutritionist, communication).

requires_skill(fitness_trainer, exercise_science).
requires_skill(fitness_trainer, anatomy).
requires_skill(fitness_trainer, physiology).
requires_skill(fitness_trainer, customer_service).
requires_skill(fitness_trainer, communication).

requires_skill(radiologist, medical_imaging).
requires_skill(radiologist, radiology_equipment).
requires_skill(radiologist, anatomy).
requires_skill(radiologist, diagnosis).

requires_skill(nurse, patient_care).
requires_skill(nurse, first_aid).
requires_skill(nurse, anatomy).
requires_skill(nurse, medical_terminology).
requires_skill(nurse, communication).

% Business
requires_skill(accountant, accounting).
requires_skill(accountant, mathematics).
requires_skill(accountant, financial_analysis).

requires_skill(marketing_manager, marketing).
requires_skill(marketing_manager, digital_marketing).
requires_skill(marketing_manager, communication).
requires_skill(marketing_manager, creativity).

requires_skill(hr_manager, interpersonal_skills).
requires_skill(hr_manager, communication).
requires_skill(hr_manager, organization).
requires_skill(hr_manager, conflict_resolution).

requires_skill(financial_analyst, financial_analysis).
requires_skill(financial_analyst, mathematics).
requires_skill(financial_analyst, analytical).
requires_skill(financial_analyst, data_analysis).

requires_skill(business_developer, sales).
requires_skill(business_developer, negotiation).
requires_skill(business_developer, communication).
requires_skill(business_developer, strategic_planning).

requires_skill(economist, economics).
requires_skill(economist, statistics).
requires_skill(economist, mathematics).
requires_skill(economist, research).
requires_skill(economist, analytical).

requires_skill(real_estate_agent, sales).
requires_skill(real_estate_agent, negotiation).
requires_skill(real_estate_agent, communication).
requires_skill(real_estate_agent, market_knowledge).

requires_skill(event_planner, organization).
requires_skill(event_planner, project_management).
requires_skill(event_planner, communication).
requires_skill(event_planner, budget_management).
requires_skill(event_planner, creativity).

% Engineering
requires_skill(civil_engineer, mathematics).
requires_skill(civil_engineer, physics).
requires_skill(civil_engineer, cad).
requires_skill(civil_engineer, project_management).

requires_skill(mechanical_engineer, physics).
requires_skill(mechanical_engineer, mathematics).
requires_skill(mechanical_engineer, cad).
requires_skill(mechanical_engineer, solidworks).

requires_skill(electrical_engineer, circuits).
requires_skill(electrical_engineer, physics).
requires_skill(electrical_engineer, mathematics).
requires_skill(electrical_engineer, problem_solving).

requires_skill(chemical_engineer, chemistry).
requires_skill(chemical_engineer, physics).
requires_skill(chemical_engineer, process_design).
requires_skill(chemical_engineer, quality_control).

requires_skill(aerospace_engineer, physics).
requires_skill(aerospace_engineer, mathematics).
requires_skill(aerospace_engineer, aerodynamics).
requires_skill(aerospace_engineer, cad).

requires_skill(biomedical_engineer, biology).
requires_skill(biomedical_engineer, chemistry).
requires_skill(biomedical_engineer, medical_devices).
requires_skill(biomedical_engineer, mathematics).

requires_skill(industrial_engineer, mathematics).
requires_skill(industrial_engineer, process_optimization).
requires_skill(industrial_engineer, supply_chain).
requires_skill(industrial_engineer, quality_control).

% Arts / Education / Media / Law
requires_skill(graphic_designer, creativity).
requires_skill(graphic_designer, design_software).
requires_skill(graphic_designer, photoshop).
requires_skill(graphic_designer, illustrator).

requires_skill(teacher, teaching).
requires_skill(teacher, communication).
requires_skill(teacher, curriculum_development).
requires_skill(teacher, mentoring).

requires_skill(journalist, writing).
requires_skill(journalist, research).
requires_skill(journalist, communication).
requires_skill(journalist, interviewing).
requires_skill(journalist, storytelling).

requires_skill(architect, cad).
requires_skill(architect, autocad).
requires_skill(architect, mathematics).
requires_skill(architect, creativity).

requires_skill(lawyer, critical_thinking).
requires_skill(lawyer, argumentation).
requires_skill(lawyer, legal_research).
requires_skill(lawyer, communication).

requires_skill(animator, animation).
requires_skill(animator, creativity).
requires_skill(animator, design_software).
requires_skill(animator, storytelling).

requires_skill(photographer, photography).
requires_skill(photographer, photo_editing).
requires_skill(photographer, creativity).
requires_skill(photographer, photoshop).

requires_skill(musician, musical_instrument).
requires_skill(musician, music_theory).
requires_skill(musician, performance).
requires_skill(musician, practice_discipline).

requires_skill(actor, acting).
requires_skill(actor, emotional_expression).
requires_skill(actor, memorization).
requires_skill(actor, performance).

% Social Sciences
requires_skill(psychologist, psychology).
requires_skill(psychologist, counseling).
requires_skill(psychologist, communication).
requires_skill(psychologist, active_listening).
requires_skill(psychologist, empathy).

requires_skill(social_worker, counseling).
requires_skill(social_worker, communication).
requires_skill(social_worker, empathy).
requires_skill(social_worker, case_management).
requires_skill(social_worker, active_listening).

requires_skill(forensic_scientist, forensic_science).
requires_skill(forensic_scientist, biology).
requires_skill(forensic_scientist, chemistry).
requires_skill(forensic_scientist, research).
requires_skill(forensic_scientist, lab_techniques).

requires_skill(criminologist, criminology).
requires_skill(criminologist, psychology).
requires_skill(criminologist, research).
requires_skill(criminologist, communication).

% Transportation
requires_skill(pilot, aviation).
requires_skill(pilot, decision_making).
requires_skill(pilot, mathematics).
requires_skill(pilot, communication).

requires_skill(logistics_manager, supply_chain).
requires_skill(logistics_manager, inventory_management).
requires_skill(logistics_manager, organization).
requires_skill(logistics_manager, project_management).
requires_skill(logistics_manager, analytical).

% Science / Research
requires_skill(biotechnologist, biology).
requires_skill(biotechnologist, biochemistry).
requires_skill(biotechnologist, lab_techniques).
requires_skill(biotechnologist, molecular_biology).
requires_skill(biotechnologist, research).

requires_skill(marine_biologist, biology).
requires_skill(marine_biologist, marine_biology).
requires_skill(marine_biologist, ecology).
requires_skill(marine_biologist, research).
requires_skill(marine_biologist, field_work).

requires_skill(environmental_scientist, ecology).
requires_skill(environmental_scientist, biology).
requires_skill(environmental_scientist, chemistry).
requires_skill(environmental_scientist, research).
requires_skill(environmental_scientist, field_work).

requires_skill(microbiologist, microbiology).
requires_skill(microbiologist, biology).
requires_skill(microbiologist, lab_techniques).
requires_skill(microbiologist, biochemistry).
requires_skill(microbiologist, research).

requires_skill(geneticist, genetics).
requires_skill(geneticist, molecular_biology).
requires_skill(geneticist, biology).
requires_skill(geneticist, lab_techniques).
requires_skill(geneticist, bioinformatics).

requires_skill(astrophysicist, physics).
requires_skill(astrophysicist, mathematics).
requires_skill(astrophysicist, astronomy).
requires_skill(astrophysicist, computer_modeling).
requires_skill(astrophysicist, research).

requires_skill(geologist, geology).
requires_skill(geologist, chemistry).
requires_skill(geologist, field_work).
requires_skill(geologist, research).
requires_skill(geologist, computer_modeling).

requires_skill(meteorologist, atmospheric_science).
requires_skill(meteorologist, mathematics).
requires_skill(meteorologist, computer_modeling).
requires_skill(meteorologist, research).
requires_skill(meteorologist, statistics).

requires_skill(chemist, chemistry).
requires_skill(chemist, lab_techniques).
requires_skill(chemist, mathematics).
requires_skill(chemist, research).
requires_skill(chemist, biochemistry).

requires_skill(physicist, physics).
requires_skill(physicist, mathematics).
requires_skill(physicist, computer_modeling).
requires_skill(physicist, research).
requires_skill(physicist, statistics).

% ─── PRIMARY / SIGNATURE SKILLS ──────────────────────────────────────────────
% These are the defining skills that STRONGLY identify a specific career.
% A user having a career's primary skill gives a large bonus.
% This prevents science careers from all scoring equally.
career_primary_skill(physicist,              physics).
career_primary_skill(astrophysicist,         astronomy).
career_primary_skill(geologist,              geology).
career_primary_skill(meteorologist,          atmospheric_science).
career_primary_skill(chemist,                chemistry).
career_primary_skill(microbiologist,         microbiology).
career_primary_skill(marine_biologist,       marine_biology).
career_primary_skill(geneticist,             genetics).
career_primary_skill(biotechnologist,        biochemistry).
career_primary_skill(environmental_scientist, ecology).
career_primary_skill(veterinarian,           animal_care).
career_primary_skill(veterinarian,           animal_anatomy).
career_primary_skill(doctor,                 diagnosis).
career_primary_skill(dentist,                manual_dexterity).
career_primary_skill(pharmacist,             pharmacology).
career_primary_skill(radiologist,            medical_imaging).
career_primary_skill(data_scientist,         machine_learning).
career_primary_skill(ai_engineer,            deep_learning).
career_primary_skill(cybersecurity_analyst,  ethical_hacking).
career_primary_skill(cloud_architect,        cloud_computing).
career_primary_skill(devops_engineer,        devops).
career_primary_skill(civil_engineer,         autocad).
career_primary_skill(mechanical_engineer,    cad).
career_primary_skill(electrical_engineer,    circuits).
career_primary_skill(chemical_engineer,      process_design).
career_primary_skill(aerospace_engineer,     aerodynamics).
career_primary_skill(biomedical_engineer,    medical_devices).
career_primary_skill(pilot,                  aviation).
career_primary_skill(lawyer,                 argumentation).
career_primary_skill(architect,              autocad).
career_primary_skill(animator,               animation).
career_primary_skill(photographer,           photography).
career_primary_skill(musician,               musical_instrument).
career_primary_skill(actor,                  acting).
career_primary_skill(forensic_scientist,     forensic_science).
career_primary_skill(criminologist,          criminology).

% ─── TRAIT REQUIREMENTS ──────────────────────────────────────────────────────

requires_trait(data_scientist, analytical).
requires_trait(data_scientist, detail_oriented).
requires_trait(data_scientist, curious).
requires_trait(software_engineer, problem_solving).
requires_trait(software_engineer, logical).
requires_trait(software_engineer, team_player).
requires_trait(cybersecurity_analyst, detail_oriented).
requires_trait(cybersecurity_analyst, analytical).
requires_trait(cloud_architect, analytical).
requires_trait(cloud_architect, strategic).
requires_trait(ai_engineer, analytical).
requires_trait(ai_engineer, curious).
requires_trait(ai_engineer, innovative).
requires_trait(devops_engineer, problem_solving).
requires_trait(devops_engineer, systematic).
requires_trait(devops_engineer, reliable).
requires_trait(data_analyst, analytical).
requires_trait(data_analyst, detail_oriented).
requires_trait(product_manager, leadership).
requires_trait(product_manager, strategic).
requires_trait(product_manager, decisive).
requires_trait(ux_designer, creative).
requires_trait(ux_designer, empathetic).
requires_trait(quality_assurance_engineer, detail_oriented).
requires_trait(quality_assurance_engineer, methodical).

requires_trait(doctor, empathetic).
requires_trait(doctor, patient).
requires_trait(doctor, responsible).
requires_trait(dentist, detail_oriented).
requires_trait(dentist, patient).
requires_trait(pharmacist, detail_oriented).
requires_trait(pharmacist, responsible).
requires_trait(physical_therapist, empathetic).
requires_trait(physical_therapist, patient).
requires_trait(clinical_psychologist, empathetic).
requires_trait(clinical_psychologist, active_listener).
requires_trait(veterinarian, empathetic).
requires_trait(veterinarian, patient).
requires_trait(nutritionist, empathetic).
requires_trait(nutritionist, persuasive).
requires_trait(fitness_trainer, motivational).
requires_trait(fitness_trainer, energetic).
requires_trait(radiologist, detail_oriented).
requires_trait(radiologist, analytical).
requires_trait(nurse, empathetic).
requires_trait(nurse, patient).
requires_trait(nurse, responsible).

requires_trait(accountant, detail_oriented).
requires_trait(accountant, organized).
requires_trait(accountant, methodical).
requires_trait(marketing_manager, creative).
requires_trait(marketing_manager, persuasive).
requires_trait(hr_manager, social).
requires_trait(hr_manager, empathetic).
requires_trait(hr_manager, diplomatic).
requires_trait(financial_analyst, analytical).
requires_trait(financial_analyst, detail_oriented).
requires_trait(business_developer, leadership).
requires_trait(business_developer, persuasive).
requires_trait(business_developer, charismatic).
requires_trait(economist, analytical).
requires_trait(economist, research_oriented).
requires_trait(real_estate_agent, persuasive).
requires_trait(real_estate_agent, charismatic).
requires_trait(event_planner, organized).
requires_trait(event_planner, creative).

requires_trait(civil_engineer, problem_solving).
requires_trait(civil_engineer, detail_oriented).
requires_trait(mechanical_engineer, problem_solving).
requires_trait(mechanical_engineer, analytical).
requires_trait(electrical_engineer, analytical).
requires_trait(electrical_engineer, problem_solving).
requires_trait(chemical_engineer, analytical).
requires_trait(chemical_engineer, problem_solving).
requires_trait(aerospace_engineer, analytical).
requires_trait(aerospace_engineer, innovative).
requires_trait(biomedical_engineer, analytical).
requires_trait(biomedical_engineer, innovative).
requires_trait(industrial_engineer, analytical).
requires_trait(industrial_engineer, systematic).

requires_trait(graphic_designer, creative).
requires_trait(graphic_designer, artistic).
requires_trait(graphic_designer, visionary).
requires_trait(teacher, patient).
requires_trait(teacher, social).
requires_trait(teacher, empathetic).
requires_trait(journalist, creative).
requires_trait(journalist, curious).
requires_trait(journalist, persistent).
requires_trait(architect, creative).
requires_trait(architect, detail_oriented).
requires_trait(lawyer, analytical).
requires_trait(lawyer, argumentative).
requires_trait(lawyer, persistent).
requires_trait(animator, creative).
requires_trait(animator, artistic).
requires_trait(photographer, creative).
requires_trait(photographer, artistic).
requires_trait(musician, passionate).
requires_trait(musician, persistent).
requires_trait(actor, expressive).
requires_trait(actor, confident).

requires_trait(psychologist, empathetic).
requires_trait(psychologist, active_listener).
requires_trait(psychologist, calm).
requires_trait(social_worker, empathetic).
requires_trait(social_worker, compassionate).
requires_trait(social_worker, resilient).
requires_trait(forensic_scientist, analytical).
requires_trait(forensic_scientist, detail_oriented).
requires_trait(criminologist, analytical).
requires_trait(criminologist, curious).

requires_trait(pilot, calm).
requires_trait(pilot, decisive).
requires_trait(pilot, responsible).
requires_trait(logistics_manager, organized).
requires_trait(logistics_manager, strategic).

requires_trait(biotechnologist, analytical).
requires_trait(biotechnologist, research_oriented).
requires_trait(marine_biologist, curious).
requires_trait(marine_biologist, research_oriented).
requires_trait(environmental_scientist, research_oriented).
requires_trait(environmental_scientist, analytical).
requires_trait(microbiologist, analytical).
requires_trait(microbiologist, methodical).
requires_trait(geneticist, analytical).
requires_trait(geneticist, curious).
requires_trait(astrophysicist, analytical).
requires_trait(astrophysicist, curious).
requires_trait(geologist, research_oriented).
requires_trait(geologist, diligent).
requires_trait(meteorologist, analytical).
requires_trait(meteorologist, detail_oriented).
requires_trait(chemist, analytical).
requires_trait(chemist, methodical).
requires_trait(physicist, analytical).
requires_trait(physicist, curious).

% ─── BUDGET FIT ───────────────────────────────────────────────────────────────

fits_budget(data_scientist,          medium).
fits_budget(data_scientist,          high).
fits_budget(software_engineer,       low).
fits_budget(software_engineer,       medium).
fits_budget(cybersecurity_analyst,   medium).
fits_budget(cybersecurity_analyst,   high).
fits_budget(cloud_architect,         high).
fits_budget(cloud_architect,         very_high).
fits_budget(ai_engineer,             high).
fits_budget(ai_engineer,             very_high).
fits_budget(devops_engineer,         medium).
fits_budget(devops_engineer,         high).
fits_budget(data_analyst,            low).
fits_budget(data_analyst,            medium).
fits_budget(product_manager,         medium).
fits_budget(product_manager,         high).
fits_budget(ux_designer,             low).
fits_budget(ux_designer,             medium).
fits_budget(quality_assurance_engineer, low).
fits_budget(quality_assurance_engineer, medium).

fits_budget(doctor,                  high).
fits_budget(doctor,                  very_high).
fits_budget(dentist,                 high).
fits_budget(dentist,                 very_high).
fits_budget(pharmacist,              medium).
fits_budget(pharmacist,              high).
fits_budget(physical_therapist,      medium).
fits_budget(clinical_psychologist,   medium).
fits_budget(veterinarian,            high).
fits_budget(veterinarian,            very_high).
fits_budget(nutritionist,            low).
fits_budget(nutritionist,            medium).
fits_budget(fitness_trainer,         low).
fits_budget(fitness_trainer,         medium).
fits_budget(radiologist,             high).
fits_budget(radiologist,             very_high).
fits_budget(nurse,                   low).
fits_budget(nurse,                   medium).

fits_budget(accountant,              low).
fits_budget(accountant,              medium).
fits_budget(marketing_manager,       medium).
fits_budget(hr_manager,              low).
fits_budget(hr_manager,              medium).
fits_budget(financial_analyst,       medium).
fits_budget(business_developer,      medium).
fits_budget(business_developer,      high).
fits_budget(economist,               medium).
fits_budget(economist,               high).
fits_budget(real_estate_agent,       low).
fits_budget(real_estate_agent,       medium).
fits_budget(event_planner,           low).
fits_budget(event_planner,           medium).

fits_budget(civil_engineer,          medium).
fits_budget(mechanical_engineer,     medium).
fits_budget(electrical_engineer,     medium).
fits_budget(chemical_engineer,       high).
fits_budget(aerospace_engineer,      high).
fits_budget(aerospace_engineer,      very_high).
fits_budget(biomedical_engineer,     high).
fits_budget(industrial_engineer,     medium).

fits_budget(graphic_designer,        low).
fits_budget(graphic_designer,        medium).
fits_budget(teacher,                 low).
fits_budget(journalist,              low).
fits_budget(journalist,              medium).
fits_budget(architect,               high).
fits_budget(lawyer,                  high).
fits_budget(lawyer,                  very_high).
fits_budget(animator,                low).
fits_budget(animator,                medium).
fits_budget(photographer,            low).
fits_budget(musician,                low).
fits_budget(actor,                   low).

fits_budget(psychologist,            medium).
fits_budget(social_worker,           low).
fits_budget(social_worker,           medium).
fits_budget(forensic_scientist,      medium).
fits_budget(criminologist,           medium).

fits_budget(pilot,                   high).
fits_budget(pilot,                   very_high).
fits_budget(logistics_manager,       medium).

fits_budget(biotechnologist,         high).
fits_budget(marine_biologist,        medium).
fits_budget(environmental_scientist, medium).
fits_budget(microbiologist,          medium).
fits_budget(geneticist,              high).
fits_budget(astrophysicist,          high).
fits_budget(geologist,               medium).
fits_budget(meteorologist,           medium).
fits_budget(chemist,                 medium).
fits_budget(physicist,               high).

% ─── DEGREE REQUIREMENTS (atoms matching Python DEGREE_NAMES keys) ────────────

requires_degree(data_scientist,          bs_computer_science).
requires_degree(software_engineer,       bs_software_engineering).
requires_degree(cybersecurity_analyst,   bs_cybersecurity).
requires_degree(cloud_architect,         bs_computer_science).
requires_degree(ai_engineer,             bs_ai).
requires_degree(devops_engineer,         bs_computer_science).
requires_degree(data_analyst,            bs_computer_science).
requires_degree(product_manager,         bba).
requires_degree(ux_designer,             bs_hci).
requires_degree(quality_assurance_engineer, bs_computer_science).

requires_degree(doctor,                  mbbs).
requires_degree(dentist,                 bds).
requires_degree(pharmacist,              pharm_d).
requires_degree(physical_therapist,      dpt).
requires_degree(clinical_psychologist,   bs_clinical_psychology).
requires_degree(veterinarian,            dvm).
requires_degree(nutritionist,            bs_nutrition).
requires_degree(fitness_trainer,         bs_exercise_science).
requires_degree(radiologist,             md_radiology).
requires_degree(nurse,                   bsn).

requires_degree(accountant,              bs_accounting_finance).
requires_degree(marketing_manager,       bba).
requires_degree(hr_manager,              bba).
requires_degree(financial_analyst,       bs_accounting_finance).
requires_degree(business_developer,      mba).
requires_degree(economist,               bs_economics).
requires_degree(real_estate_agent,       bs_real_estate).
requires_degree(event_planner,           bs_event_management).

requires_degree(civil_engineer,          bs_civil_engineering).
requires_degree(mechanical_engineer,     bs_mechanical_engineering).
requires_degree(electrical_engineer,     bs_electrical_engineering).
requires_degree(chemical_engineer,       bs_chemical_engineering).
requires_degree(aerospace_engineer,      bs_aerospace_engineering).
requires_degree(biomedical_engineer,     bs_biomedical_engineering).
requires_degree(industrial_engineer,     bs_industrial_engineering).

requires_degree(graphic_designer,        bs_graphic_design).
requires_degree(teacher,                 bed).
requires_degree(journalist,              bs_mass_communication).
requires_degree(architect,               b_arch).
requires_degree(lawyer,                  llb).
requires_degree(animator,                bs_animation).
requires_degree(photographer,            bs_photography).
requires_degree(musician,                bs_music).
requires_degree(actor,                   bs_theatre).

requires_degree(psychologist,            bs_psychology).
requires_degree(social_worker,           bsw).
requires_degree(forensic_scientist,      bs_forensic_science).
requires_degree(criminologist,           bs_criminology).

requires_degree(pilot,                   bs_aviation).
requires_degree(logistics_manager,       bs_logistics).

requires_degree(biotechnologist,         bs_biotechnology).
requires_degree(marine_biologist,        bs_marine_biology).
requires_degree(environmental_scientist, bs_environmental_science).
requires_degree(microbiologist,          bs_microbiology).
requires_degree(geneticist,              bs_genetics).
requires_degree(astrophysicist,          ms_astrophysics).
requires_degree(geologist,               bs_geology).
requires_degree(meteorologist,           bs_meteorology).
requires_degree(chemist,                 bs_chemistry).
requires_degree(physicist,               bs_physics).

% ─── CERTIFICATION REQUIREMENTS ──────────────────────────────────────────────

requires_cert(data_scientist,          python_cert).
requires_cert(data_scientist,          sql_cert).
requires_cert(data_scientist,          tableau_cert).
requires_cert(software_engineer,       java_cert).
requires_cert(software_engineer,       aws_developer).
requires_cert(cybersecurity_analyst,   security_plus).
requires_cert(cybersecurity_analyst,   ceh).
requires_cert(cloud_architect,         aws_solutions_architect).
requires_cert(cloud_architect,         gcp_cert).
requires_cert(ai_engineer,             tensorflow_cert).
requires_cert(ai_engineer,             pytorch_cert).
requires_cert(devops_engineer,         aws_devops).
requires_cert(devops_engineer,         docker_cert).
requires_cert(data_analyst,            google_data_analytics).
requires_cert(data_analyst,            sql_cert).
requires_cert(product_manager,         pmp).
requires_cert(product_manager,         agile_scrum).
requires_cert(ux_designer,             google_ux_cert).
requires_cert(quality_assurance_engineer, istqb).

requires_cert(doctor,                  pmdc_license).
requires_cert(dentist,                 pmdc_dental).
requires_cert(pharmacist,              pharmacy_council_license).
requires_cert(physical_therapist,      dpt_registration).
requires_cert(clinical_psychologist,   psychology_license).
requires_cert(veterinarian,            pvmc_license).
requires_cert(radiologist,             pmdc_license).
requires_cert(nurse,                   pakistan_nursing_council).

requires_cert(accountant,              quickbooks_cert).
requires_cert(accountant,              acca).
requires_cert(marketing_manager,       digital_marketing_cert).
requires_cert(marketing_manager,       google_ads_cert).
requires_cert(financial_analyst,       cfa).
requires_cert(business_developer,      sales_cert).
requires_cert(economist,               cfa).

requires_cert(civil_engineer,          pec_registration).
requires_cert(mechanical_engineer,     pec_registration).
requires_cert(electrical_engineer,     pec_registration).
requires_cert(chemical_engineer,       pec_registration).
requires_cert(aerospace_engineer,      pec_registration).
requires_cert(industrial_engineer,     pec_registration).
requires_cert(architect,               pcar_registration).

requires_cert(teacher,                 teaching_license).
requires_cert(lawyer,                  bar_council).
requires_cert(journalist,              press_id).
requires_cert(photographer,            photography_cert).

requires_cert(pilot,                   atpl_license).
requires_cert(logistics_manager,       supply_chain_cert).

requires_cert(biotechnologist,         biosafety_cert).
requires_cert(forensic_scientist,      forensic_cert).
requires_cert(geneticist,              genetics_research_cert).

% ─── CERTIFICATION DISPLAY NAMES & DURATIONS ──────────────────────────────────

cert_info(python_cert,              'Python Certification',              '2 months').
cert_info(sql_cert,                 'SQL / Database Certification',      '1 month').
cert_info(tableau_cert,             'Tableau / Power BI Certification',  '1 month').
cert_info(java_cert,                'Java Certification',                '3 months').
cert_info(aws_developer,            'AWS Developer Certification',       '3 months').
cert_info(security_plus,            'CompTIA Security+',                 '4 months').
cert_info(ceh,                      'Certified Ethical Hacker (CEH)',    '3 months').
cert_info(aws_solutions_architect,  'AWS Solutions Architect',           '4 months').
cert_info(gcp_cert,                 'Google Cloud Professional',         '3 months').
cert_info(tensorflow_cert,          'TensorFlow Developer Certificate',  '2 months').
cert_info(pytorch_cert,             'PyTorch / Deep Learning Cert',      '2 months').
cert_info(aws_devops,               'AWS DevOps Certification',          '3 months').
cert_info(docker_cert,              'Docker & Kubernetes Certification', '2 months').
cert_info(google_data_analytics,    'Google Data Analytics Certificate', '6 months').
cert_info(pmp,                      'PMP (Project Management Prof.)',     '4 months').
cert_info(agile_scrum,              'Agile & Scrum Master',              '2 months').
cert_info(google_ux_cert,           'Google UX Design Certificate',      '6 months').
cert_info(istqb,                    'ISTQB Software Testing',            '2 months').
cert_info(pmdc_license,             'PMDC / Pakistan Medical License',   '12 months').
cert_info(pmdc_dental,              'PMDC Dental License',               '12 months').
cert_info(pharmacy_council_license, 'Pakistan Pharmacy Council License', '6 months').
cert_info(dpt_registration,         'DPT Registration',                  '3 months').
cert_info(psychology_license,       'Psychology Practice License',       '6 months').
cert_info(pvmc_license,             'PVMC Veterinary License',           '6 months').
cert_info(pakistan_nursing_council, 'Pakistan Nursing Council Cert',     '3 months').
cert_info(quickbooks_cert,          'QuickBooks Certification',          '1 month').
cert_info(acca,                     'ACCA (Accounting)',                  '24 months').
cert_info(digital_marketing_cert,   'Digital Marketing Certification',   '2 months').
cert_info(google_ads_cert,          'Google Ads Certification',          '1 month').
cert_info(cfa,                      'CFA (Chartered Financial Analyst)',  '18 months').
cert_info(sales_cert,               'Sales Professional Certification',  '2 months').
cert_info(pec_registration,         'PEC Engineering Registration',      '3 months').
cert_info(pcar_registration,        'PCAR Architecture Registration',    '6 months').
cert_info(teaching_license,         'Teaching License',                  '6 months').
cert_info(bar_council,              'Bar Council Exam',                  '12 months').
cert_info(press_id,                 'Press ID / Journalism Card',        '1 month').
cert_info(photography_cert,         'Photography & Editing Cert',        '2 months').
cert_info(atpl_license,             'ATPL (Airline Transport Pilot)',    '24 months').
cert_info(supply_chain_cert,        'CPIM Supply Chain Certification',   '6 months').
cert_info(biosafety_cert,           'Biosafety Level Certification',     '2 months').
cert_info(forensic_cert,            'Forensic Science Certification',    '3 months').
cert_info(genetics_research_cert,   'Genetics Research Certification',   '3 months').

% ─── SALARY FACTS (PKR/month) ─────────────────────────────────────────────────

salary(data_scientist,          entry, 150000). salary(data_scientist,          mid, 300000). salary(data_scientist,          senior, 500000). salary(data_scientist,          lead, 800000).
salary(software_engineer,       entry, 120000). salary(software_engineer,       mid, 250000). salary(software_engineer,       senior, 400000). salary(software_engineer,       lead, 650000).
salary(cybersecurity_analyst,   entry, 130000). salary(cybersecurity_analyst,   mid, 280000). salary(cybersecurity_analyst,   senior, 450000). salary(cybersecurity_analyst,   lead, 700000).
salary(cloud_architect,         entry, 180000). salary(cloud_architect,         mid, 350000). salary(cloud_architect,         senior, 600000). salary(cloud_architect,         lead, 950000).
salary(ai_engineer,             entry, 160000). salary(ai_engineer,             mid, 320000). salary(ai_engineer,             senior, 550000). salary(ai_engineer,             lead, 900000).
salary(devops_engineer,         entry, 130000). salary(devops_engineer,         mid, 270000). salary(devops_engineer,         senior, 450000). salary(devops_engineer,         lead, 700000).
salary(data_analyst,            entry, 90000).  salary(data_analyst,            mid, 180000). salary(data_analyst,            senior, 300000). salary(data_analyst,            lead, 500000).
salary(product_manager,         entry, 120000). salary(product_manager,         mid, 280000). salary(product_manager,         senior, 500000). salary(product_manager,         lead, 800000).
salary(ux_designer,             entry, 80000).  salary(ux_designer,             mid, 160000). salary(ux_designer,             senior, 280000). salary(ux_designer,             lead, 450000).
salary(quality_assurance_engineer, entry, 80000). salary(quality_assurance_engineer, mid, 160000). salary(quality_assurance_engineer, senior, 270000). salary(quality_assurance_engineer, lead, 420000).

salary(doctor,                  entry, 200000). salary(doctor,                  mid, 400000). salary(doctor,                  senior, 700000). salary(doctor,                  lead, 1200000).
salary(dentist,                 entry, 150000). salary(dentist,                 mid, 300000). salary(dentist,                 senior, 550000). salary(dentist,                 lead, 900000).
salary(pharmacist,              entry, 80000).  salary(pharmacist,              mid, 150000). salary(pharmacist,              senior, 250000). salary(pharmacist,              lead, 400000).
salary(physical_therapist,      entry, 70000).  salary(physical_therapist,      mid, 130000). salary(physical_therapist,      senior, 220000). salary(physical_therapist,      lead, 350000).
salary(clinical_psychologist,   entry, 60000).  salary(clinical_psychologist,   mid, 120000). salary(clinical_psychologist,   senior, 200000). salary(clinical_psychologist,   lead, 320000).
salary(veterinarian,            entry, 100000). salary(veterinarian,            mid, 200000). salary(veterinarian,            senior, 350000). salary(veterinarian,            lead, 600000).
salary(nutritionist,            entry, 50000).  salary(nutritionist,            mid, 90000).  salary(nutritionist,            senior, 150000). salary(nutritionist,            lead, 250000).
salary(fitness_trainer,         entry, 40000).  salary(fitness_trainer,         mid, 80000).  salary(fitness_trainer,         senior, 150000). salary(fitness_trainer,         lead, 250000).
salary(radiologist,             entry, 250000). salary(radiologist,             mid, 450000). salary(radiologist,             senior, 750000). salary(radiologist,             lead, 1200000).
salary(nurse,                   entry, 50000).  salary(nurse,                   mid, 90000).  salary(nurse,                   senior, 150000). salary(nurse,                   lead, 230000).

salary(accountant,              entry, 60000).  salary(accountant,              mid, 120000). salary(accountant,              senior, 220000). salary(accountant,              lead, 380000).
salary(marketing_manager,       entry, 80000).  salary(marketing_manager,       mid, 160000). salary(marketing_manager,       senior, 280000). salary(marketing_manager,       lead, 450000).
salary(hr_manager,              entry, 70000).  salary(hr_manager,              mid, 140000). salary(hr_manager,              senior, 240000). salary(hr_manager,              lead, 380000).
salary(financial_analyst,       entry, 90000).  salary(financial_analyst,       mid, 180000). salary(financial_analyst,       senior, 320000). salary(financial_analyst,       lead, 520000).
salary(business_developer,      entry, 85000).  salary(business_developer,      mid, 170000). salary(business_developer,      senior, 300000). salary(business_developer,      lead, 500000).
salary(economist,               entry, 90000).  salary(economist,               mid, 180000). salary(economist,               senior, 320000). salary(economist,               lead, 550000).
salary(real_estate_agent,       entry, 60000).  salary(real_estate_agent,       mid, 150000). salary(real_estate_agent,       senior, 300000). salary(real_estate_agent,       lead, 600000).
salary(event_planner,           entry, 50000).  salary(event_planner,           mid, 100000). salary(event_planner,           senior, 180000). salary(event_planner,           lead, 300000).

salary(civil_engineer,          entry, 70000).  salary(civil_engineer,          mid, 150000). salary(civil_engineer,          senior, 250000). salary(civil_engineer,          lead, 400000).
salary(mechanical_engineer,     entry, 75000).  salary(mechanical_engineer,     mid, 160000). salary(mechanical_engineer,     senior, 280000). salary(mechanical_engineer,     lead, 450000).
salary(electrical_engineer,     entry, 80000).  salary(electrical_engineer,     mid, 170000). salary(electrical_engineer,     senior, 300000). salary(electrical_engineer,     lead, 480000).
salary(chemical_engineer,       entry, 90000).  salary(chemical_engineer,       mid, 190000). salary(chemical_engineer,       senior, 340000). salary(chemical_engineer,       lead, 550000).
salary(aerospace_engineer,      entry, 110000). salary(aerospace_engineer,      mid, 230000). salary(aerospace_engineer,      senior, 400000). salary(aerospace_engineer,      lead, 650000).
salary(biomedical_engineer,     entry, 90000).  salary(biomedical_engineer,     mid, 190000). salary(biomedical_engineer,     senior, 330000). salary(biomedical_engineer,     lead, 530000).
salary(industrial_engineer,     entry, 75000).  salary(industrial_engineer,     mid, 160000). salary(industrial_engineer,     senior, 280000). salary(industrial_engineer,     lead, 440000).

salary(graphic_designer,        entry, 50000).  salary(graphic_designer,        mid, 100000). salary(graphic_designer,        senior, 180000). salary(graphic_designer,        lead, 300000).
salary(teacher,                 entry, 40000).  salary(teacher,                 mid, 80000).  salary(teacher,                 senior, 150000). salary(teacher,                 lead, 250000).
salary(journalist,              entry, 45000).  salary(journalist,              mid, 90000).  salary(journalist,              senior, 160000). salary(journalist,              lead, 280000).
salary(architect,               entry, 80000).  salary(architect,               mid, 170000). salary(architect,               senior, 300000). salary(architect,               lead, 500000).
salary(lawyer,                  entry, 100000). salary(lawyer,                  mid, 220000). salary(lawyer,                  senior, 450000). salary(lawyer,                  lead, 800000).
salary(animator,                entry, 60000).  salary(animator,                mid, 120000). salary(animator,                senior, 210000). salary(animator,                lead, 360000).
salary(photographer,            entry, 40000).  salary(photographer,            mid, 80000).  salary(photographer,            senior, 150000). salary(photographer,            lead, 280000).
salary(musician,                entry, 30000).  salary(musician,                mid, 70000).  salary(musician,                senior, 150000). salary(musician,                lead, 350000).
salary(actor,                   entry, 30000).  salary(actor,                   mid, 80000).  salary(actor,                   senior, 200000). salary(actor,                   lead, 500000).

salary(psychologist,            entry, 60000).  salary(psychologist,            mid, 120000). salary(psychologist,            senior, 200000). salary(psychologist,            lead, 320000).
salary(social_worker,           entry, 40000).  salary(social_worker,           mid, 80000).  salary(social_worker,           senior, 130000). salary(social_worker,           lead, 200000).
salary(forensic_scientist,      entry, 70000).  salary(forensic_scientist,      mid, 140000). salary(forensic_scientist,      senior, 240000). salary(forensic_scientist,      lead, 380000).
salary(criminologist,           entry, 60000).  salary(criminologist,           mid, 120000). salary(criminologist,           senior, 200000). salary(criminologist,           lead, 320000).

salary(pilot,                   entry, 250000). salary(pilot,                   mid, 500000). salary(pilot,                   senior, 900000). salary(pilot,                   lead, 1500000).
salary(logistics_manager,       entry, 70000).  salary(logistics_manager,       mid, 140000). salary(logistics_manager,       senior, 250000). salary(logistics_manager,       lead, 400000).

salary(biotechnologist,         entry, 80000).  salary(biotechnologist,         mid, 160000). salary(biotechnologist,         senior, 280000). salary(biotechnologist,         lead, 450000).
salary(marine_biologist,        entry, 70000).  salary(marine_biologist,        mid, 140000). salary(marine_biologist,        senior, 240000). salary(marine_biologist,        lead, 380000).
salary(environmental_scientist, entry, 70000).  salary(environmental_scientist, mid, 140000). salary(environmental_scientist, senior, 240000). salary(environmental_scientist, lead, 370000).
salary(microbiologist,          entry, 75000).  salary(microbiologist,          mid, 150000). salary(microbiologist,          senior, 260000). salary(microbiologist,          lead, 400000).
salary(geneticist,              entry, 90000).  salary(geneticist,              mid, 190000). salary(geneticist,              senior, 330000). salary(geneticist,              lead, 550000).
salary(astrophysicist,          entry, 100000). salary(astrophysicist,          mid, 220000). salary(astrophysicist,          senior, 400000). salary(astrophysicist,          lead, 680000).
salary(geologist,               entry, 75000).  salary(geologist,               mid, 155000). salary(geologist,               senior, 270000). salary(geologist,               lead, 440000).
salary(meteorologist,           entry, 80000).  salary(meteorologist,           mid, 160000). salary(meteorologist,           senior, 280000). salary(meteorologist,           lead, 450000).
salary(chemist,                 entry, 80000).  salary(chemist,                 mid, 160000). salary(chemist,                 senior, 280000). salary(chemist,                 lead, 440000).
salary(physicist,               entry, 90000).  salary(physicist,               mid, 190000). salary(physicist,               senior, 330000). salary(physicist,               lead, 550000).

% ─── CAREER PROGRESSION ──────────────────────────────────────────────────────

progression(data_scientist,          '0-2 yrs', 'Junior Data Analyst').
progression(data_scientist,          '2-4 yrs', 'Data Scientist').
progression(data_scientist,          '4-7 yrs', 'Senior Data Scientist').
progression(data_scientist,          '7+ yrs',  'Lead / Principal Data Scientist').

progression(software_engineer,       '0-2 yrs', 'Junior Developer').
progression(software_engineer,       '2-4 yrs', 'Software Engineer').
progression(software_engineer,       '4-7 yrs', 'Senior Software Engineer').
progression(software_engineer,       '7+ yrs',  'Tech Lead / Engineering Manager').

progression(cybersecurity_analyst,   '0-2 yrs', 'Security Analyst').
progression(cybersecurity_analyst,   '2-5 yrs', 'Security Engineer').
progression(cybersecurity_analyst,   '5-8 yrs', 'Security Architect').
progression(cybersecurity_analyst,   '8+ yrs',  'CISO').

progression(cloud_architect,         '0-2 yrs', 'Cloud Engineer').
progression(cloud_architect,         '2-5 yrs', 'Senior Cloud Engineer').
progression(cloud_architect,         '5-8 yrs', 'Cloud Architect').
progression(cloud_architect,         '8+ yrs',  'Principal Cloud Architect').

progression(ai_engineer,             '0-2 yrs', 'AI/ML Intern').
progression(ai_engineer,             '2-4 yrs', 'AI Engineer').
progression(ai_engineer,             '4-7 yrs', 'Senior AI Engineer').
progression(ai_engineer,             '7+ yrs',  'AI Lead / Director').

progression(devops_engineer,         '0-2 yrs', 'Junior DevOps Engineer').
progression(devops_engineer,         '2-5 yrs', 'DevOps Engineer').
progression(devops_engineer,         '5-8 yrs', 'Senior DevOps / SRE').
progression(devops_engineer,         '8+ yrs',  'DevOps Architect').

progression(data_analyst,            '0-2 yrs', 'Junior Data Analyst').
progression(data_analyst,            '2-4 yrs', 'Data Analyst').
progression(data_analyst,            '4-7 yrs', 'Senior Data Analyst').
progression(data_analyst,            '7+ yrs',  'Analytics Manager').

progression(product_manager,         '0-2 yrs', 'Associate Product Manager').
progression(product_manager,         '2-5 yrs', 'Product Manager').
progression(product_manager,         '5-8 yrs', 'Senior Product Manager').
progression(product_manager,         '8+ yrs',  'VP of Product').

progression(ux_designer,             '0-2 yrs', 'Junior UX Designer').
progression(ux_designer,             '2-5 yrs', 'UX Designer').
progression(ux_designer,             '5-8 yrs', 'Senior UX Designer').
progression(ux_designer,             '8+ yrs',  'UX Director').

progression(quality_assurance_engineer, '0-2 yrs', 'Junior QA Tester').
progression(quality_assurance_engineer, '2-5 yrs', 'QA Engineer').
progression(quality_assurance_engineer, '5-8 yrs', 'Senior QA Engineer').
progression(quality_assurance_engineer, '8+ yrs',  'QA Manager').

progression(doctor,                  '0-1 yr',  'House Officer').
progression(doctor,                  '1-4 yrs', 'Resident Doctor').
progression(doctor,                  '4-8 yrs', 'Specialist / Consultant').
progression(doctor,                  '8+ yrs',  'Senior Consultant / HOD').

progression(dentist,                 '0-2 yrs', 'Dental House Officer').
progression(dentist,                 '2-5 yrs', 'General Dentist').
progression(dentist,                 '5-8 yrs', 'Specialist Dentist').
progression(dentist,                 '8+ yrs',  'Senior Specialist / Own Clinic').

progression(pharmacist,              '0-2 yrs', 'Junior Pharmacist').
progression(pharmacist,              '2-5 yrs', 'Pharmacist').
progression(pharmacist,              '5-8 yrs', 'Senior Pharmacist').
progression(pharmacist,              '8+ yrs',  'Pharmacy Manager').

progression(physical_therapist,      '0-2 yrs', 'Junior Physiotherapist').
progression(physical_therapist,      '2-5 yrs', 'Physical Therapist').
progression(physical_therapist,      '5-8 yrs', 'Senior Physical Therapist').
progression(physical_therapist,      '8+ yrs',  'PT Specialist / Clinic Owner').

progression(clinical_psychologist,   '0-2 yrs', 'Psychology Intern').
progression(clinical_psychologist,   '2-5 yrs', 'Psychologist').
progression(clinical_psychologist,   '5-8 yrs', 'Senior Psychologist').
progression(clinical_psychologist,   '8+ yrs',  'Clinical Director').

progression(veterinarian,            '0-2 yrs', 'Junior Vet').
progression(veterinarian,            '2-5 yrs', 'Veterinarian').
progression(veterinarian,            '5-8 yrs', 'Senior Vet').
progression(veterinarian,            '8+ yrs',  'Chief Vet / Practice Owner').

progression(nutritionist,            '0-2 yrs', 'Nutrition Intern').
progression(nutritionist,            '2-5 yrs', 'Nutritionist').
progression(nutritionist,            '5-8 yrs', 'Senior Nutritionist').
progression(nutritionist,            '8+ yrs',  'Nutrition Director').

progression(fitness_trainer,         '0-2 yrs', 'Personal Trainer').
progression(fitness_trainer,         '2-5 yrs', 'Certified Fitness Trainer').
progression(fitness_trainer,         '5-8 yrs', 'Senior Trainer').
progression(fitness_trainer,         '8+ yrs',  'Head Trainer / Gym Owner').

progression(radiologist,             '0-2 yrs', 'Radiology Resident').
progression(radiologist,             '2-5 yrs', 'Radiologist').
progression(radiologist,             '5-8 yrs', 'Senior Radiologist').
progression(radiologist,             '8+ yrs',  'Head of Radiology').

progression(nurse,                   '0-2 yrs', 'Staff Nurse').
progression(nurse,                   '2-5 yrs', 'Registered Nurse').
progression(nurse,                   '5-8 yrs', 'Senior Nurse').
progression(nurse,                   '8+ yrs',  'Nursing Manager / Sister').

progression(accountant,              '0-2 yrs', 'Junior Accountant').
progression(accountant,              '2-5 yrs', 'Accountant').
progression(accountant,              '5-8 yrs', 'Senior Accountant').
progression(accountant,              '8+ yrs',  'Finance Manager / CFO').

progression(marketing_manager,       '0-2 yrs', 'Marketing Assistant').
progression(marketing_manager,       '2-5 yrs', 'Marketing Manager').
progression(marketing_manager,       '5-8 yrs', 'Senior Marketing Manager').
progression(marketing_manager,       '8+ yrs',  'Marketing Director / CMO').

progression(hr_manager,              '0-2 yrs', 'HR Assistant').
progression(hr_manager,              '2-5 yrs', 'HR Manager').
progression(hr_manager,              '5-8 yrs', 'Senior HR Manager').
progression(hr_manager,              '8+ yrs',  'HR Director / CHRO').

progression(financial_analyst,       '0-2 yrs', 'Junior Financial Analyst').
progression(financial_analyst,       '2-5 yrs', 'Financial Analyst').
progression(financial_analyst,       '5-8 yrs', 'Senior Financial Analyst').
progression(financial_analyst,       '8+ yrs',  'Finance Director / CFO').

progression(business_developer,      '0-2 yrs', 'BD Associate').
progression(business_developer,      '2-5 yrs', 'Business Developer').
progression(business_developer,      '5-8 yrs', 'Senior BD Manager').
progression(business_developer,      '8+ yrs',  'BD Director / VP Sales').

progression(economist,               '0-2 yrs', 'Economic Research Assistant').
progression(economist,               '2-5 yrs', 'Economist').
progression(economist,               '5-8 yrs', 'Senior Economist').
progression(economist,               '8+ yrs',  'Chief Economist').

progression(real_estate_agent,       '0-2 yrs', 'Junior Real Estate Agent').
progression(real_estate_agent,       '2-5 yrs', 'Real Estate Agent').
progression(real_estate_agent,       '5-8 yrs', 'Senior Agent / Broker').
progression(real_estate_agent,       '8+ yrs',  'Principal Broker / Agency Owner').

progression(event_planner,           '0-2 yrs', 'Event Assistant').
progression(event_planner,           '2-5 yrs', 'Event Planner').
progression(event_planner,           '5-8 yrs', 'Senior Event Manager').
progression(event_planner,           '8+ yrs',  'Event Director').

progression(civil_engineer,          '0-2 yrs', 'Site Engineer').
progression(civil_engineer,          '2-5 yrs', 'Civil Engineer').
progression(civil_engineer,          '5-8 yrs', 'Project Manager').
progression(civil_engineer,          '8+ yrs',  'Senior Project Manager').

progression(mechanical_engineer,     '0-2 yrs', 'Junior Engineer').
progression(mechanical_engineer,     '2-5 yrs', 'Mechanical Engineer').
progression(mechanical_engineer,     '5-8 yrs', 'Senior Engineer').
progression(mechanical_engineer,     '8+ yrs',  'Engineering Manager').

progression(electrical_engineer,     '0-2 yrs', 'Junior Engineer').
progression(electrical_engineer,     '2-5 yrs', 'Electrical Engineer').
progression(electrical_engineer,     '5-8 yrs', 'Senior Engineer').
progression(electrical_engineer,     '8+ yrs',  'Project Director').

progression(chemical_engineer,       '0-2 yrs', 'Process Engineer').
progression(chemical_engineer,       '2-5 yrs', 'Chemical Engineer').
progression(chemical_engineer,       '5-8 yrs', 'Senior Engineer').
progression(chemical_engineer,       '8+ yrs',  'Plant Manager').

progression(aerospace_engineer,      '0-2 yrs', 'Junior Aerospace Engineer').
progression(aerospace_engineer,      '2-5 yrs', 'Aerospace Engineer').
progression(aerospace_engineer,      '5-8 yrs', 'Senior Aerospace Engineer').
progression(aerospace_engineer,      '8+ yrs',  'Chief Engineer').

progression(biomedical_engineer,     '0-2 yrs', 'Junior Biomedical Engineer').
progression(biomedical_engineer,     '2-5 yrs', 'Biomedical Engineer').
progression(biomedical_engineer,     '5-8 yrs', 'Senior Biomedical Engineer').
progression(biomedical_engineer,     '8+ yrs',  'R&D Director').

progression(industrial_engineer,     '0-2 yrs', 'Process Engineer').
progression(industrial_engineer,     '2-5 yrs', 'Industrial Engineer').
progression(industrial_engineer,     '5-8 yrs', 'Senior Industrial Engineer').
progression(industrial_engineer,     '8+ yrs',  'Operations Manager').

progression(graphic_designer,        '0-2 yrs', 'Junior Designer').
progression(graphic_designer,        '2-5 yrs', 'Graphic Designer').
progression(graphic_designer,        '5-8 yrs', 'Senior Designer').
progression(graphic_designer,        '8+ yrs',  'Creative Director').

progression(teacher,                 '0-2 yrs', 'Assistant Teacher').
progression(teacher,                 '2-5 yrs', 'Teacher').
progression(teacher,                 '5-8 yrs', 'Senior Teacher').
progression(teacher,                 '8+ yrs',  'Department Head / Principal').

progression(journalist,              '0-2 yrs', 'Junior Reporter').
progression(journalist,              '2-5 yrs', 'Journalist').
progression(journalist,              '5-8 yrs', 'Senior Journalist').
progression(journalist,              '8+ yrs',  'Editor-in-Chief').

progression(architect,               '0-2 yrs', 'Junior Architect').
progression(architect,               '2-5 yrs', 'Architect').
progression(architect,               '5-8 yrs', 'Project Architect').
progression(architect,               '8+ yrs',  'Principal Architect').

progression(lawyer,                  '0-2 yrs', 'Legal Associate').
progression(lawyer,                  '2-5 yrs', 'Lawyer').
progression(lawyer,                  '5-8 yrs', 'Senior Lawyer').
progression(lawyer,                  '8+ yrs',  'Partner / Senior Advocate').

progression(animator,                '0-2 yrs', 'Junior Animator').
progression(animator,                '2-5 yrs', 'Animator').
progression(animator,                '5-8 yrs', 'Senior Animator').
progression(animator,                '8+ yrs',  'Animation Director').

progression(photographer,            '0-2 yrs', 'Assistant Photographer').
progression(photographer,            '2-5 yrs', 'Photographer').
progression(photographer,            '5-8 yrs', 'Senior Photographer').
progression(photographer,            '8+ yrs',  'Photography Director').

progression(musician,                '0-2 yrs', 'Session Musician').
progression(musician,                '2-5 yrs', 'Professional Musician').
progression(musician,                '5-8 yrs', 'Established Musician').
progression(musician,                '8+ yrs',  'Artist / Music Director').

progression(actor,                   '0-2 yrs', 'Supporting Actor').
progression(actor,                   '2-5 yrs', 'Actor').
progression(actor,                   '5-8 yrs', 'Established Actor').
progression(actor,                   '8+ yrs',  'Lead Actor / Director').

progression(psychologist,            '0-2 yrs', 'Psychology Intern').
progression(psychologist,            '2-5 yrs', 'Psychologist').
progression(psychologist,            '5-8 yrs', 'Senior Psychologist').
progression(psychologist,            '8+ yrs',  'Clinical Director').

progression(social_worker,           '0-2 yrs', 'Social Work Intern').
progression(social_worker,           '2-5 yrs', 'Social Worker').
progression(social_worker,           '5-8 yrs', 'Senior Social Worker').
progression(social_worker,           '8+ yrs',  'Social Work Supervisor').

progression(forensic_scientist,      '0-2 yrs', 'Lab Technician').
progression(forensic_scientist,      '2-5 yrs', 'Forensic Scientist').
progression(forensic_scientist,      '5-8 yrs', 'Senior Forensic Scientist').
progression(forensic_scientist,      '8+ yrs',  'Forensic Lab Director').

progression(criminologist,           '0-2 yrs', 'Research Assistant').
progression(criminologist,           '2-5 yrs', 'Criminologist').
progression(criminologist,           '5-8 yrs', 'Senior Criminologist').
progression(criminologist,           '8+ yrs',  'Criminal Justice Director').

progression(pilot,                   '0-2 yrs', 'First Officer (Cadet)').
progression(pilot,                   '2-5 yrs', 'First Officer').
progression(pilot,                   '5-8 yrs', 'Captain').
progression(pilot,                   '8+ yrs',  'Senior Captain / Chief Pilot').

progression(logistics_manager,       '0-2 yrs', 'Logistics Coordinator').
progression(logistics_manager,       '2-5 yrs', 'Logistics Manager').
progression(logistics_manager,       '5-8 yrs', 'Senior Logistics Manager').
progression(logistics_manager,       '8+ yrs',  'Supply Chain Director').

progression(biotechnologist,         '0-2 yrs', 'Research Associate').
progression(biotechnologist,         '2-5 yrs', 'Biotechnologist').
progression(biotechnologist,         '5-8 yrs', 'Senior Scientist').
progression(biotechnologist,         '8+ yrs',  'Principal Scientist / R&D Head').

progression(marine_biologist,        '0-2 yrs', 'Research Assistant').
progression(marine_biologist,        '2-5 yrs', 'Marine Biologist').
progression(marine_biologist,        '5-8 yrs', 'Senior Marine Biologist').
progression(marine_biologist,        '8+ yrs',  'Principal Researcher').

progression(environmental_scientist, '0-2 yrs', 'Environmental Analyst').
progression(environmental_scientist, '2-5 yrs', 'Environmental Scientist').
progression(environmental_scientist, '5-8 yrs', 'Senior Environmental Scientist').
progression(environmental_scientist, '8+ yrs',  'Environmental Director').

progression(microbiologist,          '0-2 yrs', 'Lab Technician').
progression(microbiologist,          '2-5 yrs', 'Microbiologist').
progression(microbiologist,          '5-8 yrs', 'Senior Microbiologist').
progression(microbiologist,          '8+ yrs',  'Microbiology Lab Director').

progression(geneticist,              '0-2 yrs', 'Research Associate').
progression(geneticist,              '2-5 yrs', 'Geneticist').
progression(geneticist,              '5-8 yrs', 'Senior Geneticist').
progression(geneticist,              '8+ yrs',  'Principal Geneticist').

progression(astrophysicist,          '0-2 yrs', 'Research Assistant').
progression(astrophysicist,          '2-5 yrs', 'Astrophysicist').
progression(astrophysicist,          '5-8 yrs', 'Senior Astrophysicist').
progression(astrophysicist,          '8+ yrs',  'Principal Astrophysicist').

progression(geologist,               '0-2 yrs', 'Field Geologist').
progression(geologist,               '2-5 yrs', 'Geologist').
progression(geologist,               '5-8 yrs', 'Senior Geologist').
progression(geologist,               '8+ yrs',  'Chief Geologist').

progression(meteorologist,           '0-2 yrs', 'Meteorology Intern').
progression(meteorologist,           '2-5 yrs', 'Meteorologist').
progression(meteorologist,           '5-8 yrs', 'Senior Meteorologist').
progression(meteorologist,           '8+ yrs',  'Chief Meteorologist').

progression(chemist,                 '0-2 yrs', 'Junior Chemist').
progression(chemist,                 '2-5 yrs', 'Chemist').
progression(chemist,                 '5-8 yrs', 'Senior Chemist').
progression(chemist,                 '8+ yrs',  'Chief Chemist / R&D Head').

progression(physicist,               '0-2 yrs', 'Research Associate').
progression(physicist,               '2-5 yrs', 'Physicist').
progression(physicist,               '5-8 yrs', 'Senior Physicist').
progression(physicist,               '8+ yrs',  'Principal Physicist').

% ─── INTERNSHIP OPPORTUNITIES ────────────────────────────────────────────────

internship(data_scientist,          'TechCorp Pakistan',    'Data Analytics Intern',           '3 months').
internship(data_scientist,          'Systems Limited',      'Data Science Intern',             '4 months').
internship(software_engineer,       'Arbisoft',             'Software Dev Intern',             '3 months').
internship(software_engineer,       'Netsol Technologies',  'Junior Developer Intern',         '6 months').
internship(cybersecurity_analyst,   'PTCL',                 'Network Security Intern',         '3 months').
internship(cybersecurity_analyst,   'SecureNet Pakistan',   'Security Analyst Intern',         '3 months').
internship(cloud_architect,         'Zones LLC Pakistan',   'Cloud Intern',                    '4 months').
internship(ai_engineer,             'i2c Inc',              'AI Research Intern',              '3 months').
internship(ai_engineer,             'Afiniti',              'ML Engineering Intern',           '4 months').
internship(devops_engineer,         'Confiz Limited',       'DevOps Intern',                   '3 months').
internship(data_analyst,            'Teradata',             'Data Analyst Intern',             '3 months').
internship(product_manager,         'Careem',               'Associate PM Intern',             '3 months').
internship(ux_designer,             'Contour Software',     'UX Design Intern',                '3 months').
internship(quality_assurance_engineer, 'TRG Pakistan',      'QA Testing Intern',               '3 months').

internship(doctor,                  'PIMS Hospital',        'House Officer',                   '12 months').
internship(doctor,                  'Shaukat Khanum',       'Medical Intern',                  '12 months').
internship(dentist,                 'Lahore General Hospital', 'Dental Intern',                '6 months').
internship(pharmacist,              'PharmaPlus Pakistan',  'Pharmacy Intern',                 '3 months').
internship(physical_therapist,      'Rehab Center Islamabad', 'PT Intern',                    '3 months').
internship(clinical_psychologist,   'Rozan',                'Psychology Intern',               '4 months').
internship(veterinarian,            'National Vet Hospital', 'Vet Intern',                    '6 months').
internship(nutritionist,            'Shaukat Khanum',       'Dietetics Intern',                '3 months').
internship(fitness_trainer,         'Gold\'s Gym Pakistan', 'Fitness Instructor Trainee',      '2 months').
internship(radiologist,             'Aga Khan Hospital',    'Radiology Resident Intern',       '12 months').
internship(nurse,                   'Jinnah Hospital',      'Nursing Intern',                  '6 months').

internship(accountant,              'KPMG Pakistan',        'Audit Intern',                    '3 months').
internship(accountant,              'Deloitte Pakistan',    'Tax Intern',                      '3 months').
internship(marketing_manager,       'JWT Pakistan',         'Marketing Intern',                '2 months').
internship(hr_manager,              'HR Solutions Pakistan', 'HR Intern',                     '2 months').
internship(financial_analyst,       'Habib Bank Limited',   'Financial Analyst Intern',        '3 months').
internship(business_developer,      'Jazz Telecom',         'BD Intern',                       '2 months').
internship(economist,               'State Bank of Pakistan', 'Economics Research Intern',    '3 months').
internship(real_estate_agent,       'Zameen.com',           'Real Estate Intern',              '2 months').
internship(event_planner,           'Event Planning Co.',   'Event Management Intern',         '2 months').

internship(civil_engineer,          'FWO',                  'Civil Engineering Intern',        '3 months').
internship(civil_engineer,          'NESPAK',               'Structural Design Intern',        '3 months').
internship(mechanical_engineer,     'Pakistan Aeronautical Complex', 'Mechanical Intern',     '3 months').
internship(electrical_engineer,     'WAPDA',                'Electrical Engineering Intern',   '3 months').
internship(chemical_engineer,       'PARCO',                'Chemical Engineering Intern',     '4 months').
internship(aerospace_engineer,      'PAF',                  'Aerospace Engineering Intern',    '6 months').
internship(biomedical_engineer,     'CMH Rawalpindi',       'Biomedical Engineering Intern',   '3 months').
internship(industrial_engineer,     'Engro Corp',           'Industrial Engineering Intern',   '3 months').

internship(graphic_designer,        'Bramerz',              'Design Intern',                   '2 months').
internship(teacher,                 'BEACONHOUSE',          'Teaching Intern',                 '2 months').
internship(journalist,              'Geo News',             'Journalism Intern',               '2 months').
internship(journalist,              'Dawn Media Group',     'Editorial Intern',                '2 months').
internship(architect,               'Arcop Associates',     'Architecture Intern',             '6 months').
internship(lawyer,                  'Orr Dignam & Co.',     'Legal Intern',                    '3 months').
internship(animator,                'ARY Digital',          'Animation Intern',                '2 months').
internship(photographer,            'Dawn Images',          'Photography Intern',              '2 months').
internship(musician,                'Coke Studio',          'Session Musician Intern',         '3 months').

internship(psychologist,            'Umang',                'Psychology Intern',               '3 months').
internship(social_worker,           'Edhi Foundation',      'Social Work Intern',              '3 months').
internship(forensic_scientist,      'FSL Islamabad',        'Forensic Lab Intern',             '3 months').
internship(criminologist,           'Punjab Police',        'Criminology Research Intern',     '3 months').

internship(pilot,                   'PIA Training Center',  'Cadet Pilot Programme',           '24 months').
internship(logistics_manager,       'Daewoo Express',       'Logistics Intern',                '2 months').
internship(logistics_manager,       'TCS Pakistan',         'Supply Chain Intern',             '2 months').

internship(biotechnologist,         'NIBGE Faisalabad',     'Biotech Research Intern',         '4 months').
internship(marine_biologist,        'PMFRI Karachi',        'Marine Research Intern',          '3 months').
internship(environmental_scientist, 'IUCN Pakistan',        'Environmental Research Intern',   '3 months').
internship(microbiologist,          'NARC Islamabad',       'Microbiology Lab Intern',         '3 months').
internship(geneticist,              'CAMB University of Punjab', 'Genetics Research Intern',  '4 months').
internship(astrophysicist,          'SUPARCO',              'Space Research Intern',           '6 months').
internship(geologist,               'GSP Pakistan',         'Geological Survey Intern',        '3 months').
internship(meteorologist,           'PMD Islamabad',        'Meteorology Intern',              '3 months').
internship(chemist,                 'PCSIR',                'Chemistry Lab Intern',            '3 months').
internship(physicist,               'CERN Student Programme', 'Physics Research Intern',      '3 months').

% ─── ALTERNATIVE CAREERS (static + bidirectional) ─────────────────────────────
% Note: all atoms are valid career/1 facts — no phantom atoms like
%       research_scientist, counseling, or biochemistry.

alternative(data_scientist,          software_engineer).
alternative(data_scientist,          ai_engineer).
alternative(data_scientist,          data_analyst).
alternative(data_scientist,          product_manager).
alternative(software_engineer,       data_scientist).
alternative(software_engineer,       ai_engineer).
alternative(software_engineer,       devops_engineer).
alternative(software_engineer,       quality_assurance_engineer).
alternative(cybersecurity_analyst,   devops_engineer).
alternative(cybersecurity_analyst,   cloud_architect).
alternative(cybersecurity_analyst,   forensic_scientist).
alternative(cloud_architect,         devops_engineer).
alternative(cloud_architect,         software_engineer).
alternative(cloud_architect,         data_scientist).
alternative(ai_engineer,             data_scientist).
alternative(ai_engineer,             software_engineer).
alternative(ai_engineer,             data_analyst).
alternative(devops_engineer,         cloud_architect).
alternative(devops_engineer,         software_engineer).
alternative(devops_engineer,         quality_assurance_engineer).
alternative(data_analyst,            data_scientist).
alternative(data_analyst,            financial_analyst).
alternative(data_analyst,            product_manager).
alternative(product_manager,         business_developer).
alternative(product_manager,         data_analyst).
alternative(product_manager,         marketing_manager).
alternative(ux_designer,             graphic_designer).
alternative(ux_designer,             animator).
alternative(ux_designer,             product_manager).
alternative(quality_assurance_engineer, software_engineer).
alternative(quality_assurance_engineer, devops_engineer).

alternative(doctor,                  dentist).
alternative(doctor,                  pharmacist).
alternative(doctor,                  radiologist).
alternative(doctor,                  veterinarian).
alternative(dentist,                 doctor).
alternative(dentist,                 pharmacist).
alternative(dentist,                 nurse).
alternative(pharmacist,              doctor).
alternative(pharmacist,              nutritionist).
alternative(pharmacist,              nurse).
alternative(physical_therapist,      nurse).
alternative(physical_therapist,      fitness_trainer).
alternative(physical_therapist,      nutritionist).
alternative(clinical_psychologist,   psychologist).
alternative(clinical_psychologist,   social_worker).
alternative(clinical_psychologist,   nurse).
alternative(veterinarian,            doctor).
alternative(veterinarian,            marine_biologist).
alternative(veterinarian,            biotechnologist).
alternative(nutritionist,            fitness_trainer).
alternative(nutritionist,            nurse).
alternative(fitness_trainer,         nutritionist).
alternative(fitness_trainer,         physical_therapist).
alternative(radiologist,             doctor).
alternative(radiologist,             biomedical_engineer).
alternative(nurse,                   doctor).
alternative(nurse,                   physical_therapist).
alternative(nurse,                   clinical_psychologist).

alternative(accountant,              financial_analyst).
alternative(accountant,              economist).
alternative(accountant,              business_developer).
alternative(marketing_manager,       business_developer).
alternative(marketing_manager,       journalist).
alternative(marketing_manager,       product_manager).
alternative(hr_manager,              social_worker).
alternative(hr_manager,              psychologist).
alternative(hr_manager,              business_developer).
alternative(financial_analyst,       accountant).
alternative(financial_analyst,       economist).
alternative(financial_analyst,       data_analyst).
alternative(business_developer,      marketing_manager).
alternative(business_developer,      real_estate_agent).
alternative(business_developer,      product_manager).
alternative(economist,               financial_analyst).
alternative(economist,               data_analyst).
alternative(real_estate_agent,       business_developer).
alternative(real_estate_agent,       event_planner).
alternative(event_planner,           marketing_manager).
alternative(event_planner,           hr_manager).

alternative(civil_engineer,          mechanical_engineer).
alternative(civil_engineer,          architect).
alternative(civil_engineer,          industrial_engineer).
alternative(mechanical_engineer,     civil_engineer).
alternative(mechanical_engineer,     aerospace_engineer).
alternative(mechanical_engineer,     industrial_engineer).
alternative(electrical_engineer,     mechanical_engineer).
alternative(electrical_engineer,     cloud_architect).
alternative(electrical_engineer,     biomedical_engineer).
alternative(chemical_engineer,       chemist).
alternative(chemical_engineer,       industrial_engineer).
alternative(chemical_engineer,       environmental_scientist).
alternative(aerospace_engineer,      mechanical_engineer).
alternative(aerospace_engineer,      physicist).
alternative(biomedical_engineer,     chemical_engineer).
alternative(biomedical_engineer,     doctor).
alternative(industrial_engineer,     mechanical_engineer).
alternative(industrial_engineer,     logistics_manager).

alternative(graphic_designer,        animator).
alternative(graphic_designer,        ux_designer).
alternative(graphic_designer,        architect).
alternative(teacher,                 journalist).
alternative(teacher,                 psychologist).
alternative(teacher,                 social_worker).
alternative(journalist,              teacher).
alternative(journalist,              marketing_manager).
alternative(journalist,              criminologist).
alternative(architect,               civil_engineer).
alternative(architect,               graphic_designer).
alternative(lawyer,                  journalist).
alternative(lawyer,                  criminologist).
alternative(lawyer,                  forensic_scientist).
alternative(animator,                graphic_designer).
alternative(animator,                ux_designer).
alternative(photographer,            graphic_designer).
alternative(photographer,            journalist).
alternative(musician,                actor).
alternative(actor,                   musician).
alternative(actor,                   journalist).

alternative(psychologist,            clinical_psychologist).
alternative(psychologist,            social_worker).
alternative(psychologist,            teacher).
alternative(social_worker,           psychologist).
alternative(social_worker,           hr_manager).
alternative(social_worker,           teacher).
alternative(forensic_scientist,      criminologist).
alternative(forensic_scientist,      chemist).
alternative(forensic_scientist,      microbiologist).
alternative(criminologist,           forensic_scientist).
alternative(criminologist,           lawyer).
alternative(criminologist,           psychologist).

alternative(pilot,                   aerospace_engineer).
alternative(logistics_manager,       industrial_engineer).
alternative(logistics_manager,       business_developer).

alternative(biotechnologist,         geneticist).
alternative(biotechnologist,         microbiologist).
alternative(biotechnologist,         chemist).
alternative(marine_biologist,        environmental_scientist).
alternative(marine_biologist,        veterinarian).
alternative(environmental_scientist, geologist).
alternative(environmental_scientist, chemist).
alternative(microbiologist,          biotechnologist).
alternative(microbiologist,          chemist).
alternative(geneticist,              biotechnologist).
alternative(geneticist,              marine_biologist).
alternative(astrophysicist,          physicist).
alternative(astrophysicist,          aerospace_engineer).
alternative(geologist,               environmental_scientist).
alternative(geologist,               chemist).
alternative(meteorologist,           environmental_scientist).
alternative(meteorologist,           physicist).
alternative(chemist,                 chemical_engineer).
alternative(chemist,                 biotechnologist).
alternative(physicist,               astrophysicist).
alternative(physicist,               aerospace_engineer).

% ─── SCORING & RECOMMENDATION RULES ─────────────────────────────────────────

% Helper: Get user's industry
user_industry(Industry) :-
    has_industry(user, Industry).

% Helper: Get user's work preference
user_work_pref(WorkPref) :-
    has_work_pref(user, WorkPref).

% Work preference compatibility
work_pref_compatible(Career, remote) :-
    (career_industry(Career, technology) ;
     career_industry(Career, arts) ;
     career_industry(Career, business) ;
     career_industry(Career, education)).

work_pref_compatible(Career, on_site) :-
    (career_industry(Career, medical) ;
     career_industry(Career, engineering) ;
     career_industry(Career, transportation) ;
     career_industry(Career, legal) ;
     career_industry(Career, education)).

work_pref_compatible(Career, office) :-
    work_pref_compatible(Career, on_site).

work_pref_compatible(Career, hybrid) :-
    career(Career).

work_pref_compatible(Career, flexible) :-
    (career_industry(Career, technology) ;
     career_industry(Career, arts) ;
     career_industry(Career, business)).

work_pref_compatible(Career, freelance) :-
    (career_industry(Career, technology) ;
     career_industry(Career, arts) ;
     career_industry(Career, business)).

work_pref_compatible(Career, entrepreneur) :-
    (career_industry(Career, technology) ;
     career_industry(Career, business) ;
     career_industry(Career, arts)).

work_pref_compatible(Career, shift) :-
    (career_industry(Career, medical) ;
     career_industry(Career, transportation) ;
     career_industry(Career, engineering)).

work_pref_compatible(Career, travel) :-
    (career_industry(Career, transportation) ;
     career_industry(Career, science) ;
     career_industry(Career, business)).

% ─── MAIN MATCH SCORE PREDICATE ─────────────────────────────────────────────
% Education has been fully removed from scoring.
% Score components: skills(10) + primary_skill_bonus(20) + traits(10)
%                   + budget(5) + industry(15/-20) + work_pref(3/-5)
% Industry mismatch hard-clamps score to -100.

match_score(User, Career, Score) :-
    % 1. SKILL MATCH (max 10 points)
    findall(Sk, requires_skill(Career, Sk), ReqSkills),
    find_matched_skills(User, ReqSkills, MatchedSkills),
    length(MatchedSkills, SkillCount),
    length(ReqSkills, TotalSkills),
    (TotalSkills > 0 -> SkillScore is (SkillCount * 10) // TotalSkills ; SkillScore = 0),

    % 2. PRIMARY / SIGNATURE SKILL BONUS (max 20 points)
    findall(PS, career_primary_skill(Career, PS), PrimarySkills),
    find_matched_skills(User, PrimarySkills, MatchedPrimary),
    length(MatchedPrimary, PrimaryCount),
    length(PrimarySkills, TotalPrimary),
    (TotalPrimary > 0 -> PrimaryScore is (PrimaryCount * 20) // TotalPrimary ; PrimaryScore = 0),

    % 3. TRAIT MATCH (max 10 points)
    findall(Tr, requires_trait(Career, Tr), ReqTraits),
    find_matched_traits(User, ReqTraits, MatchedTraits),
    length(MatchedTraits, TraitCount),
    length(ReqTraits, TotalTraits),
    (TotalTraits > 0 -> TraitScore is (TraitCount * 10) // TotalTraits ; TraitScore = 0),

    % 4. BUDGET FIT (5 points)
    (has_budget(User, Budget), fits_budget(Career, Budget) -> BudgetScore = 5 ; BudgetScore = 0),

    % 5. INDUSTRY MATCH — critical gating factor
    (has_industry(User, Ind), career_industry(Career, Ind) -> IndustryScore = 15 ; IndustryScore = -20),

    % 6. WORK PREFERENCE MATCH (3 points)
    (has_work_pref(User, WorkPref), work_pref_compatible(Career, WorkPref) -> WorkScore = 3 ; WorkScore = -5),

    % FINAL SCORE
    RawScore is SkillScore + PrimaryScore + TraitScore + BudgetScore + IndustryScore + WorkScore,

    % Hard-clamp if industry is wrong
    (has_industry(User, Ind2), career_industry(Career, Ind2) -> Score = RawScore ; Score = -100).

% Helper predicates for finding matches
find_matched_skills(_, [], []).
find_matched_skills(User, [Sk|Rest], [Sk|Matched]) :-
    has_skill(User, Sk),
    !,
    find_matched_skills(User, Rest, Matched).
find_matched_skills(User, [_|Rest], Matched) :-
    find_matched_skills(User, Rest, Matched).

find_matched_traits(_, [], []).
find_matched_traits(User, [Tr|Rest], [Tr|Matched]) :-
    has_trait(User, Tr),
    !,
    find_matched_traits(User, Rest, Matched).
find_matched_traits(User, [_|Rest], Matched) :-
    find_matched_traits(User, Rest, Matched).

% missing_skills(+User, +Career, -Missing)
missing_skills(User, Career, Missing) :-
    findall(Sk, (requires_skill(Career, Sk), \+ has_skill(User, Sk)), Missing).

% ─── RECOMMENDATION ──────────────────────────────────────────────────────────

% Get best career (highest match score)
best_career(User, BestCareer) :-
    findall(Score-Career, (career(Career), match_score(User, Career, Score)), Pairs),
    sort(1, @>=, Pairs, Sorted),
    Sorted = [_-BestCareer|_].

% Alternative careers — same industry, sorted by score descending, top 3
alternative_careers(User, MainCareer, Alts) :-
    (career_industry(MainCareer, MainInd) -> true ; MainInd = technology),
    findall(Score-Career,
        (career(Career),
         Career \= MainCareer,
         career_industry(Career, MainInd),
         match_score(User, Career, Score),
         Score >= 0),
        Pairs0),
    sort(1, @>=, Pairs0, SortedPairs),
    pairs_values(SortedPairs, AllAlts),
    (length(AllAlts, Len), Len >= 3 -> length(Alts, 3), append(Alts, _, AllAlts) ; Alts = AllAlts).