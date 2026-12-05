
Profile: ReacaoAdversa
Parent: AdverseEvent
Title: "Perfil para notificação de RAM"
Description: "Regista um evento adverso suspeito associado a um medicamento, o doente, o notificador e a informação de causalidade e evolução disponível. Não representa por si só o estado administrativo da submissão."


* identifier  MS
* identifier ^short = "Identificação da reacção"


* code 1..1 MS 
* code from MeddraVS (preferred)
* code ^short = "Código da Reacção que aconteceu"
* subject MS
* subject ^short = "Doente sobre o qual existiu uma potencial reacção"
* recorder MS
* recorder ^short = "Notificador"
* occurrence[x] MS
* occurrence[x] ^short = "Início e duração da reação"

* suspectEntity 1..1 MS
* suspectEntity.instance[x] MS
* suspectEntity.instance[x] ^short = "Medicamento suspeito da reação adversa"

* seriousness MS
* seriousness from GravidadeVS (required)
* outcome MS 
* outcome from EvolucaoVS (required)

* suspectEntity.causality.entityRelatedness MS
* suspectEntity.causality.entityRelatedness from CausalidadeVS (required)

* suspectEntity.causality.entityRelatedness ^short = "Grau de causalidade"

* suspectEntity.causality.assessmentMethod MS
* suspectEntity.causality.assessmentMethod ^short = "Método de imputação de causalidade"


* preventiveAction MS
* preventiveAction ^short = "Ação para prevenir a repetição do evento"
* preventiveAction ^definition = "Ação destinada a evitar um evento semelhante no futuro; por exemplo, educação do doente para evitar nova exposição."

* mitigatingAction ^short = "Ação para reduzir o impacto do evento"
* mitigatingAction ^definition = "Intervenção para reduzir os efeitos do evento ocorrido; por exemplo, tratamento dos sintomas. Não equivale automaticamente à suspensão do medicamento."

* mitigatingAction MS

Profile: Alergia
Parent: AllergyIntolerance
Title: "Perfil para notificação de alergia"
Description: "Representa o risco de uma reação futura a uma substância num doente, com estado clínico e de verificação. Distingue-se do registo de um episódio em AdverseEvent."


* identifier 1..1 MS
* clinicalStatus MS
* verificationStatus MS
* category 1..1 MS
* criticality 1..1 MS
* onset[x] MS



Profile: Doente
Parent: Patient
Title: "Perfil para notificação de RAM - Doente"
Description: "Identifica o doente a que se refere a suspeita de RAM, com dados demográficos disponíveis. É referenciado pelos recursos clínicos dos exemplos."

* name MS
* birthDate MS
* gender MS


Profile: ProfissionalSaude
Parent: Practitioner
Title: "Perfil para notificação de RAM - Profissional de saúde"
Description: "Representa o profissional de saúde notificador, incluindo contactos e qualificações disponíveis. Não define a representação de um notificador utente."

* name MS
* address MS 
* qualification MS
* telecom MS


Profile: InformacaoMedicamento
Parent: MedicationStatement
Title: "Perfil para notificação de RAM - medicamento"
Description: "Descreve a utilização de um medicamento pelo doente, incluindo período, via e dose disponíveis. A identificação do produto pode ser referenciada num recurso Medication."


* medication MS
* subject MS
* effective[x] MS
* dosage.route MS
* dosage.doseAndRate MS
* status = #recorded


