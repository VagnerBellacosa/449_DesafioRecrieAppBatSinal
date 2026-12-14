# Arquitetura

```mermaid
flowchart TD
 H[Home e indicadores] --> F[Formulário]
 F --> V{Validação}
 V -->|Inválido| F
 V -->|Válido| S[AsyncStorage local]
 S --> D[Detalhes e protocolo]
 H --> L[Histórico e busca]
 L --> D
 D --> S
```

Fluxo: o contexto carrega dados no início e serializa gravações. O domínio não depende de React Native. Uma falha de leitura bloqueia edição para evitar sobrescrever registros. Status é manual e não implica atendimento real. Decisões: Expo com template blank e Native Stack; UUID para reduzir colisões; dados locais para dispensar backend. Evolução sugerida: dividir telas em módulos, adicionar storage criptografado, testes de interface e backend fictício autenticado.
