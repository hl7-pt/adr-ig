  <blockquote class="stu-note">
    <p>A especificação aqui documentada é, por enquanto, uma especificação de prova de conceito e não pode ser utilizada para fins de implementação.
Nenhuma responsabilidade pode ser inferida pelo uso ou mau uso desta especificação, ou pelas suas consequências.</p>
  </blockquote>


### Âmbito

Este guia tem como objetivo apoiar profissionais de saúde, organizações e
programadores de software na adoção do padrão FHIR (Fast Healthcare
Interoperability Resources) para o registo, partilha e gestão de informações
relacionadas a alergias e reações adversas a medicamentos (RAM).
O guia promove:
* Segurança do doente: Redução de riscos associados ao uso de medicamentos, assegurando que as informações sobre alergias e reações adversas sejam registadas e partilhadas de forma estruturada e interoperável.
* Apoio à farmacovigilância: Estruturação da informação para comunicação de suspeitas de RAM. A utilização deste guia não comprova conformidade regulatória nem aceitação pelo Infarmed.
* Interoperabilidade: Facilitação da partilha de dados entre sistemas de saúde, de acordo com padrões globais, garantindo maior qualidade e acessibilidade às informações clínicas.

Este documento é dirigido a programadores de sistemas de informação em saúde, farmacêuticos, gestores de sistemas clínicos, e outros profissionais envolvidos no registo e uso de dados clínicos.


### Introdução

A identificação e o registo de suspeitas de RAMs e alergias são atividades
transversais a toda a prática clínica. Estas informações, quando
adequadamente documentadas e partilhadas entre diferentes prestadores de
saúde, contribuem significativamente para:

* Aumento da segurança do doente, reduzindo riscos associados à administração de medicamentos inadequados.
* Apoio à tomada de decisão clínica, promovendo maior evidência e informação acessível aos prestadores de cuidados.
* Fortalecimento da farmacovigilância, ao alimentar bases de dados que monitorizam a segurança medicamentosa em larga escala.

Neste guia, serão apresentados possíveis workflows, formatos de informação e recursos a serem utilizados no padrão HL7 FHIR para suportar o registo e a comunicação de alergias e reações adversas.

Em Portugal, o Infarmed desempenha um papel central na monitorização dos eventos adversos, proporcionando orientações claras através do portal Submissão RAM. Os modelos lógicos descritos neste guia baseiam-se no formato de comunicação de referência de suspeitas de RAMs para o Infarmed, I.P., disponível no seguinte link: [https://extranet.infarmed.pt/esb/API/PortalRAM-WS/NotificacaoRamService/2018/01/SOAP/NotificacaoRam?wsdl](https://extranet.infarmed.pt/esb/API/PortalRAM-WS/NotificacaoRamService/2018/01/SOAP/NotificacaoRam?wsdl).


### Autores e contribuidores

| Papel  | Nome | Organização | Contacto |
| --- | --- | --- | --- |
| **Autor** | Tiago Costa | Virtual Care | tcosta __at__ virtualcare.pt |
| **Autor** | João Almeida |  HL7 Portugal | joaofilipe90 __at__ gmail.com |


### Agradecimentos

Aviso 2022-C05i0101-02 Agendas/Alianças mobilizadoras para a reindustrialização,  Projeto nº C630926586-00465198. 

This work was financed by the project Health from Portugal (“Aviso 2022-C05i0101-02 Agendas/Alianças mobilizadoras para a reindustrialização,  Projeto nº C630926586-00465198”). 

<br>
<img src="funding.png" alt="Financiamento do projeto"/>
<br clear="all"/>

### Versão e dependências

Este guia utiliza [HL7 FHIR R5, versão 5.0.0](https://hl7.org/fhir/R5/). A versão do pacote do guia é `hl7.fhir.pt.adr#1.0.0-ballot`.

| Dependência | Versão | Finalidade |
| --- | --- | --- |
| `hl7.fhir.r5.core` | `5.0.0` | Recursos, tipos e regras base FHIR |
| `hl7.fhir.uv.extensions.r5` | `1.0.0` | Extensões FHIR R5 |

As dependências de construção são distintas: o template é configurado em `ig.ini` e `local-template/package/package.json`. A referência `current` do template não fixa uma versão reprodutível.

### Limites da prova de conceito

Os fluxos REST e de mensagens são alternativas ilustrativas; este guia ainda não define um contrato de servidor com operações e pesquisas obrigatórias. Não implementa um motor de alertas de alergias cruzadas. Esse uso exige conhecimento clínico, licenciamento e validação próprios. As regras do destinatário Infarmed, o âmbito de alergias não medicamentosas e as terminologias nacionais necessitam de confirmação pelos responsáveis.
