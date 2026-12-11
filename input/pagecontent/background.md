### Etapas de uma Reação Adversa

1. **Identificação da Reação ou Alergia**: O processo começa quando uma reação adversa a medicamentos ou uma alergia é identificada num doente durante a prestação de cuidados por um profissional de saúde, seja num consultório médico, hospital, farmácia ou outro ambiente de cuidados de saúde.

2. **Registo da Informação**: As informações sobre a reação adversa a medicamentos ou alergia são registadas num sistema de registo de saúde eletrónico (EHR), que pode ser um sistema hospitalar, um sistema de farmácia, um sistema de registos médicos pessoais, ou outro sistema de saúde.

3. **Documentação Detalhada**: Os detalhes da reação adversa ou alergia são documentados, incluindo informações como o nome do doente, a substância causadora da reação, a gravidade da reação, história clínica relevante, datas pertinentes e outras informações clínicas importantes.

4. **Partilha entre Aplicações**: As informações sobre reações adversas a medicamentos e alergias podem ser partilhadas entre diferentes aplicações de saúde, como sistemas de prescrição eletrónica, sistemas de farmácia, registos de saúde eletrónicos (EHRs), e outros sistemas clínicos.

5. **Integração nos Fluxos de Trabalho Clínicos**: As informações sobre reações adversas a medicamentos e alergias são integradas nos fluxos de trabalho clínicos, permitindo que os profissionais de saúde acedam e considerem essas informações durante a prescrição de medicamentos, tratamento de doentes e outros processos clínicos.

6. **Atualização e Sincronização**: O registo de reações adversas a medicamentos e alergias pode ser atualizado conforme necessário, à medida que novas informações se tornam disponíveis ou as condições do doente mudam. As atualizações são refletidas nos sistemas de saúde relevantes e são sincronizadas entre as aplicações conforme apropriado.

7. **Segurança e Privacidade**: Durante todo o processo, é fundamental garantir a segurança e a privacidade das informações do doente. Isso envolve a implementação de medidas de segurança, como controlo de acesso, cifragem e conformidade com regulamentos de privacidade de dados, para garantir que as informações do doente sejam protegidas contra acesso não autorizado.

### Casos de uso

#### Registo de Reações Adversas e Alergias
- **Descrição**: Profissionais de saúde precisam registar informações detalhadas sobre as reações adversas a medicamentos e alergias dos doentes.
- **Fluxo de Trabalho**:
  1. O profissional de saúde acede ao sistema de saúde e seleciona o doente relevante.
  2. Dentro do registo do doente, existe um formulário ou uma secção dedicada para registar reações adversas a medicamentos e alergias.
  3. O profissional de saúde preenche o formulário com informações sobre as reações adversas ou alergias, incluindo o nome do medicamento ou substância, a descrição da reação, a gravidade, a data de início, entre outros detalhes relevantes.
  4. O sistema valida e armazena as informações inseridas pelo profissional de saúde, garantindo a integridade e a precisão dos dados.


#### Visualização de Reações Adversas e Alergias

- **Descrição**: Profissionais de saúde precisam aceder rapidamente às informações sobre as reações adversas e alergias dos doentes durante a prestação de cuidados por um profissional de saúde.

- **Fluxo de Trabalho**:

  1. **Durante Consultas Médicas**:
     - Quando um profissional de saúde realiza uma consulta médica com um doente, ele deveria visualizar as reações adversas e alergias do doente antes de prescrever qualquer medicamento ou realizar qualquer procedimento que possa ter interações indesejadas com as substâncias às quais o doente é alérgico ou que podem desencadear reações adversas.

  2. **Durante Emergências e Intervenções Médicas**:
     - Em situações de emergência ou durante intervenções médicas urgentes, os profissionais de saúde devem ter acesso imediato às informações sobre as reações adversas e alergias do doente para evitar a administração de medicamentos ou tratamentos que possam agravar a situação do doente.

  3. **Antes de Procedimentos Diagnósticos ou Terapêuticos**:
     - Antes de realizar procedimentos diagnósticos invasivos ou terapêuticos, os profissionais de saúde devem verificar se o doente possui alguma alergia ou história de reações adversas que possam influenciar a escolha do procedimento ou exigir precauções adicionais durante a realização do mesmo.

  4. **Durante a Revisão do Plano de Tratamento**:
     - Ao rever o plano de tratamento de um doente, os profissionais de saúde devem verificar se há mudanças nas reações adversas ou alergias do doente que possam exigir ajustes no tratamento atual ou na prescrição de novos medicamentos.

  5. **Durante a Cooperação com Outros Profissionais de Saúde**:
     - Quando um doente é tratado por diferentes profissionais de saúde ou é transferido entre diferentes unidades de cuidados de saúde, é importante que todos os profissionais tenham acesso às informações atualizadas sobre as reações adversas e alergias do doente para garantir a continuidade e a qualidade dos cuidados.


#### Atualização e Edição de Informações
- **Descrição**: Profissionais de saúde precisam atualizar ou editar informações sobre reações adversas e alergias dos doentes conforme necessário.
- **Fluxo de Trabalho**:
  1. O profissional de saúde acede ao registo do doente e à secção de reações adversas a medicamentos e alergias no sistema de saúde.
  2. O profissional de saúde identifica a informação que precisa de ser atualizada ou corrigida.
  3. O sistema permite que o profissional de saúde edite as informações conforme necessário, garantindo que as alterações sejam registadas e auditáveis.







### Correções, histórico e origem da informação

Na atualização de um registo, deve distinguir-se a evolução do mesmo evento de um novo episódio. A origem da informação (por exemplo, relato do doente ou familiar) deve manter-se distinguível da avaliação clínica; um relato não confirmado não deve ser apresentado como diagnóstico confirmado.

O desenho da integração deve prever a preservação das versões anteriores e a identificação do autor e do instante de cada alteração. Em FHIR, `meta.lastUpdated` indica a atualização da versão do recurso; o histórico do servidor, `Provenance` e `AuditEvent` têm finalidades complementares de versionamento, proveniência e auditoria. A política concreta de retenção, acesso e sincronização ainda necessita de acordo entre os participantes. A data inicial `recordedDate` não deve ser sobrescrita para representar uma edição.

As regras para conflitos, idempotência e propagação de correções ou registos introduzidos por erro ainda não estão especificadas. Os fluxos ilustrativos não autorizam a eliminação física de informação clínica nem definem operações REST obrigatórias.
