# Revisão dos issues — adr-ig

Documento incorporado no repositório em **05.12.2026**. Consulta GitHub e análise realizadas em **04.12.2026 (Europe/Lisbon)**: **39 issues abertos nesse snapshot**. Não houve nova consulta de estado em 05.12.2026.

Código revisto: `28c6621ef247b4835608e2b86b86c15049024f42` · FHIR `5.0.0`. Os caminhos e linhas abaixo são relativos à raiz deste repositório e a esse commit. Propostas dos autores dos issues não constituem requisitos aprovados. Este documento apresenta sugestões; não altera perfis, exemplos, terminologias nem o estado/comentários dos issues no GitHub.

## Prioridades e limites

P1: corrigir ou decidir antes de publicação utilizável por implementadores; P2: melhoria funcional/técnica planeada; P3: editorial, expansão ou âmbito a confirmar. “Já satisfeito” refere-se à evidência indicada, não à aceitação formal do issue. Decisões clínicas e de modelo continuam dependentes dos responsáveis.

SUSHI: **0 erros, 3 avisos**, incluindo resolução de pacotes latest/rede, usando pacotes locais. Não foi executado Publisher completo, validação terminológica remota ou revisão clínica. O resultado não demonstra prontidão para publicação.

Em FHIR R5, patient em AllergyIntolerance e status/actuality em AdverseEvent já são obrigatórios por herança. A ausência no differential não os torna opcionais. Não confundir seriedade, critérios de seriedade e intensidade clínica.

## Revisão individual


### [#41 — Capability Statement](https://github.com/hl7-pt/adr-ig/issues/41)

**P2 · Lacuna real.**

**Evidência:** `input/pagecontent/workflows.md:3`; `input/fsh/profiles.fsh:2`.

**Análise e alteração proposta:** Não existe CapabilityStatement. Separar ator REST de emissor/recetor de mensagens e declarar apenas interações acordadas.

**Dependência/decisão:** Decidir arquitetura e obrigatoriedade de cada operação.

**Aceitação:** CapabilityStatement validado, ligado na navegação e coerente com workflows/exemplos.

### [#40 — Exemplos](https://github.com/hl7-pt/adr-ig/issues/40)

**P1 · Parcialmente satisfeito.**

**Evidência:** `input/fsh/examples.fsh:2`; `input/fsh/examples.fsh:25`; `input/fsh/examples.fsh:96`.

**Análise e alteração proposta:** Já há duas RAM, recursos e Bundle message; a alegação de ausência total está desatualizada. Faltam cobertura do formulário, exemplo AllergyIntolerance e validação integral. Corrigir URIs http:/example.org e eliminar terminologias placeholder onde aplicável.

**Dependência/decisão:** Obter versão autoritativa do formulário/manual e dados inteiramente fictícios.

**Aceitação:** Matriz de campos e exemplos completos/mínimos; Publisher/validator sem erros de perfil ou referências.

### [#39 — ValueSets / CodeSystems - Adicionar](https://github.com/hl7-pt/adr-ig/issues/39)

**P2 · Lacuna real; parte herdada.**

**Evidência:** `input/fsh/terminology.fsh:1`; `input/fsh/profiles.fsh:69`; `input/fsh/profiles.fsh:79`; `input/fsh/examples.fsh:70`.

**Análise e alteração proposta:** VS locais só cobrem evolução/causalidade/gravidade/MedDRA. Gender já tem binding base; qualification, concelho, route, forma e medidas precisam política explícita. Reutilizar terminologias adequadas, sem criar duplicados por omissão no differential.

**Dependência/decisão:** Responsável terminológico; fontes nacionais, versões e licenças.

**Aceitação:** Tabela campo→VS/CS/versão/força; exemplos validados e tratamento de desconhecido definido.

### [#38 — ValueSets / CodeSystems - EntityRelatedness](https://github.com/hl7-pt/adr-ig/issues/38)

**P2 · Lacuna real de interoperabilidade.**

**Evidência:** `input/fsh/terminology.fsh:39`; `input/fsh/profiles.fsh:31`.

**Análise e alteração proposta:** CausalidadeCS/VS locais exigidos; comparar com sistema internacional R5 e criar ConceptMap validado, em vez de trocar códigos sem migração.

**Dependência/decisão:** Semântica clínica e política de compatibilidade.

**Aceitação:** Mapeamento DEF/PROV/POSS/COND/IMPR/NC revisto; não equivalência explicitada e exemplo com coding internacional.

### [#37 — ValueSets / CodeSystems - Seriousness](https://github.com/hl7-pt/adr-ig/issues/37)

**P1 · Lacuna real; modelo a rever.**

**Evidência:** `input/fsh/terminology.fsh:78`; `input/fsh/profiles.fsh:26`.

**Análise e alteração proposta:** GravidadeCS contém critérios como morte/hospitalização e não NAO_GRAVE. Seriousness internacional distingue serious/non-serious; separar classificação de seriedade dos critérios, sem tratar tudo como equivalência um-a-um. Corrigir Description da CS que diz Causalidade.

**Dependência/decisão:** Acordo Infarmed/comité sobre critérios, gravidade clínica e seriedade; R5, não copiar binding R4 cegamente.

**Aceitação:** Exemplos sério/não sério com critérios separados e round-trip sem perda; revisão farmacovigilância.

### [#36 — ValueSets / Code Systems - Outcome](https://github.com/hl7-pt/adr-ig/issues/36)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/fsh/terminology.fsh:24`; `input/fsh/terminology.fsh:31`; `input/fsh/profiles.fsh:28`.

**Análise e alteração proposta:** DESCONHECIDO já existe localmente. Falta mapeamento internacional; VS R5 SNOMED não representa necessariamente os seis estados locais um-a-um. Preservar desconhecido sem inventar conceito SNOMED equivalente.

**Dependência/decisão:** Responsável terminológico e licença SNOMED.

**Aceitação:** ConceptMap com relações explícitas e política de desconhecido; binding e exemplos consistentes.

### [#35 — Search Parameters](https://github.com/hl7-pt/adr-ig/issues/35)

**P2 · Lacuna real.**

**Evidência:** `input/images-source/wf1.plantuml:19`; `input/pagecontent/workflows.md:3`.

**Análise e alteração proposta:** REST é descrito sem contrato de pesquisa. Criar matriz de parâmetros suportados (base antes de custom), sem assumir que nome de formulário é SearchParameter. Incluir queries e Bundle searchset.

**Dependência/decisão:** Depende #41 e decisão de servidor; reação/medicamento podem exigir cadeia/reverse-chain/custom acordados.

**Aceitação:** Queries executadas num servidor de teste e declaradas no CapabilityStatement; casos sem resultados e paginação.

### [#34 — Recurso QuestionnaireResponse](https://github.com/hl7-pt/adr-ig/issues/34)

**P2 · Lacuna real; alternativa de modelação.**

**Evidência:** `input/fsh/logicalModels.fsh:80`; `input/fsh/examples.fsh:96`.

**Análise e alteração proposta:** Perguntas existem no modelo lógico mas não há Questionnaire/QuestionnaireResponse nem anexos. Mapear só perguntas sem representação clínica adequada; considerar DocumentReference/Attachment para anexos.

**Dependência/decisão:** Consentimento/contacto e finalidade precisam decisão funcional; QuestionnaireResponse não substitui consentimento por si só.

**Aceitação:** Questionnaire versionado, respostas e anexos sintéticos ligados à notificação; regras de acesso documentadas.

### [#33 — Recurso Immunization](https://github.com/hl7-pt/adr-ig/issues/33)

**P3 · Incerto; expansão de âmbito.**

**Evidência:** `input/pagecontent/index.md:9`; `input/fsh/profiles.fsh:83`.

**Análise e alteração proposta:** Não há Immunization; âmbito fala RAM e alergias. Decidir se vacinação requer contexto de administração ou se medicamento suspeito basta; não adicionar recurso só porque manual mostra vacina.

**Dependência/decisão:** Comité e farmacovigilância; manual Infarmed ainda deve ser validado na versão aplicável.

**Aceitação:** Decisão de âmbito e exemplo de suspeita após vacinação, se aceite.

### [#32 — Recurso AllergyIntolerance](https://github.com/hl7-pt/adr-ig/issues/32)

**P3 · Já satisfeito pela herança; documentação em falta.**

**Evidência:** `input/fsh/profiles.fsh:47`.

**Análise e alteração proposta:** Alergia deriva AllergyIntolerance R5, cujo patient já é 1..1. Ausência no differential não remove obrigatoriedade. Opcionalmente marcar MS e restringir Reference(Doente), se requisito nacional.

**Dependência/decisão:** Escolha de MS/perfil alvo, sem necessidade de duplicar cardinalidade.

**Aceitação:** Snapshot confirma 1..1; exemplo sem patient falha e com Doente passa.

### [#31 — Recurso Notificação RAM](https://github.com/hl7-pt/adr-ig/issues/31)

**P2 · Lacuna real condicionada.**

**Evidência:** `input/fsh/profiles.fsh:28`; `input/fsh/logicalModels.fsh:34`.

**Análise e alteração proposta:** outcome é MS mas não obrigatório e modelo lógico evolucao 0..1. Se requisito Infarmed confirmado, alinhar min=1 nos dois e definir desconhecido; MS não implica obrigatório.

**Dependência/decisão:** Versão/regra autoritativa do destinatário e cenário inicial sem evolução conhecida.

**Aceitação:** Exemplo com evolução desconhecida e teste negativo sem evolução; modelo/perfil/mapeamento coincidem.

### [#30 — Recurso Notificação RAM](https://github.com/hl7-pt/adr-ig/issues/30)

**P1 · Parcialmente satisfeito por herança.**

**Evidência:** `input/fsh/profiles.fsh:2`; `input/fsh/profiles.fsh:19`; `input/fsh/examples.fsh:10`; `input/fsh/examples.fsh:16`.

**Análise e alteração proposta:** status/actuality já são 1..1 em R5, recordedDate já existe por herança e nos exemplos. Acrescentar MS/documentação conforme contrato. occurrence aceita dateTime/Period/Timing; manter escolha adequada, exemplificar início/fim com Period sem impor Timing para todos. Não confundir status do evento com rascunho da submissão.

**Dependência/decisão:** Definir lifecycle de notificação distinto do evento adverso; alinhar #19/#35.

**Aceitação:** Snapshot/herança e exemplos documentados; início/fim válidos; rascunho da submissão tem representação acordada.

### [#29 — Recurso Observation](https://github.com/hl7-pt/adr-ig/issues/29)

**P2 · Lacuna real.**

**Evidência:** `input/fsh/logicalModels.fsh:24`; `input/fsh/profiles.fsh:62`.

**Análise e alteração proposta:** Peso e altura no modelo lógico não têm perfis/instâncias Observation. Reutilizar perfis base adequados de sinais vitais R5 e unidades UCUM; fixar momento da medida.

**Dependência/decisão:** Definir se dado atual ou à data RAM; referências no pacote e consentimento.

**Aceitação:** Dois exemplos com subject Doente, valor/unidade e effective; cobertura de desconhecido.

### [#28 — Recurso Medicação - Cardinalidade](https://github.com/hl7-pt/adr-ig/issues/28)

**P2 · Parcialmente satisfeito; requisito por confirmar.**

**Evidência:** `input/fsh/profiles.fsh:89`; `input/fsh/examples.fsh:75`; `input/fsh/logicalModels.fsh:49`.

**Análise e alteração proposta:** MedicationStatement.medication é obrigatório por herança R5; lote apenas no exemplo Medication, sem perfil. Modelo lógico lote 0..1 contradiz pedido de obrigatoriedade. Criar perfil Medication e obrigação condicional quando lote conhecido/aplicável.

**Dependência/decisão:** Confirmar regra Infarmed por categoria, incluindo medicamentos sem lote conhecido.

**Aceitação:** Caso obrigatório falha sem lote e caso desconhecido representa ausência permitida; sem inventar lote.

### [#27 — Recurso Medicação - MedicationStatement](https://github.com/hl7-pt/adr-ig/issues/27)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/fsh/profiles.fsh:91`; `input/fsh/logicalModels.fsh:51`; `input/fsh/examples.fsh:70`.

**Análise e alteração proposta:** Já há effective[x], doseAndRate e route MS, mas não definição suficiente de posologia/indicação/período. Documentar Dosage, effectivePeriod e razão terapêutica R5; exemplificar.

**Dependência/decisão:** Escolher precisão das datas e regras de dose/unidade.

**Aceitação:** Exemplo com início/fim, regime e indicação; unidades UCUM; coerência temporal validada.

### [#26 — Recurso Medicação - adicionar o recurso Medication](https://github.com/hl7-pt/adr-ig/issues/26)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/fsh/examples.fsh:75`; `input/fsh/profiles.fsh:83`.

**Análise e alteração proposta:** Medication já existe como exemplo base com code e lote, mas não perfil específico nem forma/tipo autorização. Criar perfil e ligar MedicationStatement.medication ao alvo acordado.

**Dependência/decisão:** Fonte de códigos de medicamento/forma e extensão tipo autorização se não houver elemento base adequado.

**Aceitação:** Perfil publicado com exemplo completo e referência resolvida; campos cobrem modelo lógico.

### [#25 — Recurso Notificador - Cardinalidade](https://github.com/hl7-pt/adr-ig/issues/25)

**P2 · Lacuna real; regra condicional.**

**Evidência:** `input/fsh/profiles.fsh:77`; `input/fsh/logicalModels.fsh:68`.

**Análise e alteração proposta:** name/address/qualification/telecom são MS sem min adicional; local de trabalho ausente. Definir regras por tipo de notificador; não tornar campos profissionais obrigatórios para utente.

**Dependência/decisão:** Depende #21/#23/#24 e confirmação de obrigatoriedade Infarmed.

**Aceitação:** Exemplos profissional e utente; email slice e invariantes condicionais; negativos por campo obrigatório.

### [#24 — Recurso Notificador - PractitionerRole](https://github.com/hl7-pt/adr-ig/issues/24)

**P2 · Lacuna real; não substituir conceitos.**

**Evidência:** `input/fsh/profiles.fsh:72`; `input/fsh/profiles.fsh:79`.

**Análise e alteração proposta:** Só Practitioner com qualification. Acrescentar PractitionerRole para função/organização; qualification representa credencial e pode continuar, não é sinónimo do papel.

**Dependência/decisão:** Depende #23/#25; classificação portuguesa de profissões e papéis.

**Aceitação:** Exemplo liga PractitionerRole→Practitioner/Organization e recorder aceite no perfil.

### [#23 — Recurso Notificador - Organization](https://github.com/hl7-pt/adr-ig/issues/23)

**P2 · Lacuna real.**

**Evidência:** `input/fsh/profiles.fsh:72`; `input/fsh/logicalModels.fsh:73`.

**Análise e alteração proposta:** localTrabalho existe no lógico mas nenhuma Organization no FSH. Criar perfil mínimo de organização com tipo/nome/identificador quando disponível e referência via PractitionerRole.

**Dependência/decisão:** Notificadores sem entidade e tipos de local de trabalho.

**Aceitação:** Hospital/farmácia e profissional sem entidade têm regras explícitas; referências válidas.

### [#22 — Recurso Notificador - Identifier](https://github.com/hl7-pt/adr-ig/issues/22)

**P2 · Lacuna real de especificação; herdado opcional.**

**Evidência:** `input/fsh/profiles.fsh:72`; `input/fsh/logicalModels.fsh:79`.

**Análise e alteração proposta:** Practitioner.identifier existe na base mas não é MS nem exemplificado; numeroCarteira no lógico. Definir slice profissional com URI autoritativa da ordem emissora e type.

**Dependência/decisão:** Conselhos profissionais/autoridade de identificadores; não inventar namespace.

**Aceitação:** Exemplo fictício e regras de sistema, valor e emissor; utente sem cédula permitido.

### [#21 — Funções e casos de uso definidos](https://github.com/hl7-pt/adr-ig/issues/21)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/pagecontent/index.md:18`; `input/pagecontent/background.md:19`; `input/fsh/logicalModels.fsh:68`.

**Análise e alteração proposta:** Há público-alvo e casos profissionais; falta notificação por utente e matriz ator→permissão→dados. Criar cenários com autoria, notificador e fonte distintos.

**Dependência/decisão:** Confirmar canais/atores no serviço Infarmed e regras de autenticação.

**Aceitação:** Cenários profissional/utente separados e campos obrigatórios coerentes com #25.

### [#20 — Reações anteriores e fonte de informação](https://github.com/hl7-pt/adr-ig/issues/20)

**P2 · Lacuna real.**

**Evidência:** `input/pagecontent/background.md:24`; `input/fsh/profiles.fsh:47`.

**Análise e alteração proposta:** Fluxo não explicita reações anteriores nem fonte. Acrescentar recolha e mapear informação relatada/autoria, sem duplicar episódios nem marcar relato não confirmado como diagnóstico confirmado.

**Dependência/decisão:** Responsável clínico define estado de verificação e proveniência.

**Aceitação:** Exemplos relato do utente/familiar e confirmação clínica mantêm fontes distinguíveis.

### [#19 — Datas de alterações](https://github.com/hl7-pt/adr-ig/issues/19)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/pagecontent/background.md:50`; `input/fsh/examples.fsh:16`.

**Análise e alteração proposta:** Texto diz auditável mas não datas/autores/versionamento. Explicitar meta.lastUpdated/history e Provenance/AuditEvent conforme finalidade; recordedDate é criação inicial, não data de edição.

**Dependência/decisão:** Política de auditoria, retenção e sincronização entre sistemas.

**Aceitação:** Cenário de correção preserva versão anterior, autor e tempo da alteração; sem sobrescrever recordedDate.

### [#18 — Atualização e Sincronização nas Etapas de uma Reação Adversa](https://github.com/hl7-pt/adr-ig/issues/18)

**P2 · Lacuna real de detalhe.**

**Evidência:** `input/pagecontent/background.md:13`.

**Análise e alteração proposta:** Sincronização genérica sem regras de sintoma/gravidade/evolução. Descrever atualização, conflitos, versões e idempotência, distinguindo evento novo de evolução do mesmo.

**Dependência/decisão:** Arquitetura #41 e governança de fonte de verdade.

**Aceitação:** Dois sistemas recebem atualização sem duplicar evento; conflito e entered-in-error documentados.

### [#17 — Definição de conceitos e tipos de interações](https://github.com/hl7-pt/adr-ig/issues/17)

**P2 · Lacuna real; conceitos a separar.**

**Evidência:** `input/pagecontent/background.md:1`; `input/pagecontent/index.md:23`.

**Análise e alteração proposta:** Conceitos não são definidos antes do fluxo. Definir RAM, alergia, intolerância e interação sem equipará-los; interações alimento-alimento podem estar fora do âmbito.

**Dependência/decisão:** Revisão clínica e âmbito #7/#12; referências autoritativas.

**Aceitação:** Glossário aprovado e cada cenário indica evento ou propensão; interações fora do âmbito assinaladas.

### [#16 — Funcional - Substituição de termo](https://github.com/hl7-pt/adr-ig/issues/16)

**P3 · Lacuna real.**

**Evidência:** `input/pagecontent/background.md:3`.

**Análise e alteração proposta:** Ainda diz atendimento médico. Substituir por contexto de cuidados com profissional de saúde; preservar separadamente notificação direta pelo utente.

**Dependência/decisão:** Aprovação editorial apenas; alinhar atores #21.

**Aceitação:** Busca e revisão mostram terminologia inclusiva sem alargar competências profissionais.

### [#15 — Sugestão: criação de glossário](https://github.com/hl7-pt/adr-ig/issues/15)

**P2 · Lacuna real.**

**Evidência:** `input/pagecontent/background.md:1`; `sushi-config.yaml:171`.

**Análise e alteração proposta:** Não há glossário dedicado. Criar definições ordenadas com fontes, diferenciando reação/evento, alergia/intolerância, seriedade/gravidade, prevenção/mitigação.

**Dependência/decisão:** Depende #17/#37 e revisão clínica.

**Aceitação:** Glossário ligado no menu, termos usados consistentemente e fontes por definição.

### [#14 — Acrescentar descrição dos recursos](https://github.com/hl7-pt/adr-ig/issues/14)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/fsh/profiles.fsh:4`; `input/fsh/profiles.fsh:49`; `input/pagecontent/usage.md:33`.

**Análise e alteração proposta:** Perfis têm Title/Description mas repetem nomes sem explicar contexto; usage só explica recursos genericamente. Acrescentar finalidade, sujeito, referências e exemplos específicos.

**Dependência/decisão:** Alinhar com âmbito e regras #17.

**Aceitação:** Tabela de artefactos compreensível sem conhecer FSH; cada perfil explica uso e relação.

### [#12 — Explorar mais a parte funcional](https://github.com/hl7-pt/adr-ig/issues/12)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/pagecontent/background.md:17`; `input/pagecontent/workflows.md:1`.

**Análise e alteração proposta:** Casos de uso e dois diagramas já existem; falta profundidade de conceitos, atores e distinção clínico/administrativo. Consolidar #15/#17/#21; não recriar fluxos redundantes.

**Dependência/decisão:** Aprovação clínica de classificações e fluxos.

**Aceitação:** Cada caso descreve gatilho, ator, entrada, saída e exceções com ligação aos perfis.

### [#11 — Inclusão de enquadramento, visão e dependências no implementation guide](https://github.com/hl7-pt/adr-ig/issues/11)

**P2 · Parcialmente satisfeito.**

**Evidência:** `input/pagecontent/index.md:7`; `input/pagecontent/index.md:34`; `sushi-config.yaml:22`.

**Análise e alteração proposta:** Já existem âmbito, benefícios, Infarmed/WSDL e dependências técnicas em configuração. Falta lista legível/versionada de dependências e limites; não prometer conformidade regulatória só por usar FHIR.

**Dependência/decisão:** Rever fontes atuais Infarmed e estatuto de prova de conceito.

**Aceitação:** Página inicial explicita objetivo, exclusões, FHIR R5, dependências/versionamento e referências acessíveis.

### [#10 — Inclusão da versão de FHIR utilizada no guia de implementação](https://github.com/hl7-pt/adr-ig/issues/10)

**P3 · Já satisfeito tecnicamente; lacuna editorial.**

**Evidência:** `sushi-config.yaml:30`; `input/pagecontent/usage.md:95`.

**Análise e alteração proposta:** Config já declara FHIR 5.0.0 e comando refere 5.0; introdução não o diz. Acrescentar R5 5.0.0 e link versionado; corrigir comando com -ig duplicado e package placeholder.

**Dependência/decisão:** Nenhuma migração R4/R5 autorizada.

**Aceitação:** Página inicial e downloads exibem mesma versão que ImplementationGuide/package.

### [#9 — Uniformização do idioma ENG-PT](https://github.com/hl7-pt/adr-ig/issues/9)

**P3 · Lacuna real; parte desatualizada.**

**Evidência:** `sushi-config.yaml:173`; `sushi-config.yaml:187`; `input/fsh/profiles.fsh:4`; `input/pagecontent/index.md:45`.

**Análise e alteração proposta:** Title/Description dos perfis já são PT; menus Home Page/Home e agradecimentos mistos persistem. Adotar narrativa PT-PT e conservar nomes técnicos canónicos; decidir textos institucionais antes de traduzir.

**Dependência/decisão:** Idioma primário; eventual bilingue constitui projeto próprio.

**Aceitação:** Menu e prosa consistentes, IDs/codes/canonical inalterados e render sem regressão.

### [#8 — Melhorias na descrição de 'preventiveaction' e 'mitigationaction'](https://github.com/hl7-pt/adr-ig/issues/8)

**P2 · Lacuna real.**

**Evidência:** `input/fsh/profiles.fsh:40`.

**Análise e alteração proposta:** preventiveAction e mitigatingAction mantêm Medida Tomada. Dar descrições clínicas distintas e exemplos; nome real R5 é mitigatingAction, não mitigationAction do issue.

**Dependência/decisão:** Revisão funcional; não mapear automaticamente ação sobre medicamento a prevenção/mitigação.

**Aceitação:** Exemplo distingue prevenção futura de intervenção para reduzir impacto e binding aprovado.

### [#7 — Expansão de escopo do guia para incluir outras tipologias de alergias](https://github.com/hl7-pt/adr-ig/issues/7)

**P2 · Parcialmente satisfeito; expansão a decidir.**

**Evidência:** `input/pagecontent/index.md:12`; `input/fsh/profiles.fsh:47`; `input/fsh/profiles.fsh:56`.

**Análise e alteração proposta:** AllergyIntolerance.category não está fixada a medication; perfil permite outras categorias, mas documentação/exemplos não demonstram alimentos/ambiente. Confirmar âmbito e criar exemplos sem expandir RAM Infarmed por analogia.

**Dependência/decisão:** Comité define fronteira alergias gerais versus notificação farmacovigilância.

**Aceitação:** Exemplos alimentar/medicamentosa se incluídos; categorias e requisitos específicos documentados.

### [#6 — Inclusão de diagramas adicionais](https://github.com/hl7-pt/adr-ig/issues/6)

**P2 · Lacuna real.**

**Evidência:** `input/images-source/wf1.plantuml:1`; `input/images-source/wf2.plantuml:1`; `input/fsh/profiles.fsh:54`.

**Análise e alteração proposta:** Diagramas só registo/consulta/envio. Acrescentar inativação e entered-in-error com histórico; não tratar remoção clínica como apagar físico por omissão.

**Dependência/decisão:** Definir lifecycle clínico, exclusão lógica e retenção/auditoria.

**Aceitação:** Diagramas distinguem resolved/inactive/entered-in-error e propagação; histórico preservado.

### [#5 — Verificação de termos em Brasileiro](https://github.com/hl7-pt/adr-ig/issues/5)

**P3 · Lacuna real.**

**Evidência:** `input/pagecontent/background.md:5`; `input/pagecontent/usage.md:9`.

**Análise e alteração proposta:** Persistem Registro, registradas, eletrônico, desenvolvedores e outras formas. Revisão PT-PT com controlo de significado; preservar citações e identificadores.

**Dependência/decisão:** Revisão editorial; cruzar #9 sem duplicar trabalho.

**Aceitação:** Leitura integral da prosa e busca residual justificadas; sem alterações semânticas a códigos.

### [#4 — Verificação de Alergias Cruzadas por Classe de Medicamentos](https://github.com/hl7-pt/adr-ig/issues/4)

**P3 · Incerto; pedido de produto além do IG.**

**Evidência:** `input/pagecontent/index.md:9`; `input/fsh/profiles.fsh:47`.

**Análise e alteração proposta:** Repositório é IG, não motor de alertas. Documentar fronteira: representação interoperável de alergia pode alimentar decisão clínica, mas alertas cruzados exigem base clínica licenciada, contexto e validação própria. Não inferir alergia cruzada universal por classe.

**Dependência/decisão:** Decisão de âmbito, licenciamento fornecedor e validação clínica independente.

**Aceitação:** Se aceite, especificação separada e testes clínicos aprovados; IG não afirma que implementa alertas.

### [#3 — funcional com dois pontos nos titulos](https://github.com/hl7-pt/adr-ig/issues/3)

**P3 · Incerto; pedido pouco especificado.**

**Evidência:** `input/pagecontent/background.md:17`.

**Análise e alteração proposta:** Título Caso de Uso: mantém dois pontos. Corpo do issue vazio; propor retirar pontuação final de títulos de forma consistente, sem alterar hierarquia.

**Dependência/decisão:** Confirmar intenção apenas se houver interpretação diferente; baixo risco editorial.

**Aceitação:** Títulos uniformes no HTML renderizado e sumário coerente.

### [#2 — Link imagem HL7.pt Não funciona](https://github.com/hl7-pt/adr-ig/issues/2)

**P2 · Incerto; precisa reprodução no HTML.**

**Evidência:** `ig.ini:8`; `local-template/package/package.json:8`.

**Análise e alteração proposta:** Não há href hl7.eu no conteúdo local; template base é hl7.fhir.affiliate.template#current, logo pode vir da dependência. Não afirmar corrigido por busca negativa. Fixar versão da dependência e inspecionar header gerado em navegador antes de ajustar template.

**Dependência/decisão:** Publisher/dependência remota e URL pretendida do logótipo HL7 PT.

**Aceitação:** Clicar logótipo a desktop/mobile leva ao destino acordado sem hl7.eu e sem quebrar logótipo global.

## Fontes primárias consultadas

- [FHIR R5 AdverseEvent — definições](https://hl7.org/fhir/R5/adverseevent-definitions.html): herança, occurrence e significado de recordedDate/status.
- [FHIR R5 AllergyIntolerance — definições](https://hl7.org/fhir/R5/allergyintolerance-definitions.html): patient obrigatório e distinção do risco de reação.
- [FHIR R5 MedicationStatement — definições](https://hl7.org/fhir/R5/medicationstatement-definitions.html) e [PractitionerRole](https://hl7.org/fhir/R5/practitionerrole-definitions.html): elementos base e papéis.
- [FHIR R5 seriousness](https://hl7.org/fhir/R5/valueset-adverse-event-seriousness.html), [outcome](https://hl7.org/fhir/R5/valueset-adverse-event-outcome.html) e [causality](https://hl7.org/fhir/R5/valueset-adverse-event-causality-assess.html): ponto de partida terminológico; não equivalência clínica automática.

## Ordem sugerida para aprovação

1. Acordar lifecycle, seriedade/critérios, âmbito alergias/RAM e atores com responsáveis clínicos.
2. Completar perfis/terminologias e exemplos, preservando requisitos já herdados de FHIR R5.
3. Fechar CapabilityStatement/pesquisa/erros, narrativa PT-PT e verificação de navegação; executar Publisher/validator antes de publicar.


## Implementação local — 05.12.2026

Branch: `fix/revisao-issues-2026-12-05`.

- Alterações editoriais relacionadas com #3, #5, #9, #10 e #16: títulos, narrativa PT-PT, versão R5 explícita, pacote e comando de validação corrigidos. Texto institucional de financiamento preservado.
- Melhorias parciais em #8, #11, #14, #19, #20, #30, #32, #37 e #40: descrições de perfis e ações, limites e dependências, documentação de herança e datas, correção da descrição GravidadeCS, URIs e placeholders clínicos, exemplo de período e exemplo AllergyIntolerance.
- Não foram alterados cardinalidades, bindings ou códigos locais, nem criados contratos REST, mapeamentos terminológicos ou requisitos Infarmed sem decisão dos responsáveis.
- Continuam pendentes as decisões clínicas, fontes/versões/licenças terminológicas, arquitetura e lifecycle identificados na revisão. Não houve alteração de issues no GitHub.
- A validação desta alteração deve ser distinguida da aceitação dos issues: SUSHI verifica a compilação, mas não substitui Publisher, validação terminológica, revisão clínica ou inspeção do HTML/logótipo (#2).

Verificação local: SUSHI compilou 5 perfis, 6 modelos lógicos, 4 ValueSets, 3 CodeSystems e 9 instâncias com **0 erros e 3 avisos** (consulta da versão SUSHI e resolução automática dos pacotes tools/terminology latest, indisponíveis por rede). Publisher completo, validação remota e inspeção visual não executados.
