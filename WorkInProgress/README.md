# 🦇 BAT-SIGNAL 2.0 — Gotham Command Center

Projeto educacional independente de Vagner Renato Bellacosa — Bellacosa Mainframe, para o desafio do Felipão / DIO, bootcamp meutudo Mobile Developer. Sem associação oficial com DC ou serviços de emergência.

## Objetivo
Recriar as duas telas do briefing (ativação e formulário de nome, telefone, localização e observação) e ampliar para uma central fictícia de ocorrências. Nenhuma solicitação é enviada a terceiros. Use dados fictícios; não utilize em emergências.

## Recursos
- Tema escuro e amarelo, símbolo de morcego em emoji, animação de ativação.
- Native Stack com início, formulário, histórico e detalhes.
- Validação, categorias, prioridades, protocolo UUID e data.
- GPS opcional com consentimento, localização manual alternativa.
- Persistência local, busca, indicadores, alteração de status e exclusão.
- Testes unitários de regras de negócio com Node.js.

## Instalação
Requisitos: Node.js LTS, npm, acesso à internet, Expo Go compatível com o SDK selecionado ou emulador. O pacote distribuído contém fontes e scripts de inicialização; estes criam o projeto Expo e seu package.json com versões compatíveis, sem fixar versões antigas.

Windows: dentro da pasta extraída, rode `powershell -ExecutionPolicy Bypass -File .\setup.ps1` (a política vale para esse processo). Linux/macOS: `bash setup.sh`. O script cria a pasta irmã `gotham-mobile`, sem sobrescrever pasta existente.

Depois, dentro de `gotham-mobile`, execute `npx expo start` e leia o QR code no Expo Go ou use um emulador. Para repetir testes: `node --test tests/domain.test.cjs`. Se necessário, `npx expo-doctor` para conferir dependências.

Instalação manual: `npx create-expo-app@latest gotham-mobile --template blank`, copie App.js, src, tests, docs e README.md para a nova pasta, e execute `npx expo install @react-navigation/native @react-navigation/native-stack react-native-screens react-native-safe-area-context @react-native-async-storage/async-storage expo-location expo-crypto` nela.

## Arquitetura
App.js contém componentes, telas, contexto e persistência. src/domain.cjs contém validação, pesquisa e indicadores; tests/domain.test.cjs testa essas funções. Veja docs/arquitetura.md e docs/testes-manuais.md.

## Privacidade e limitações
AsyncStorage não é criptografado; não armazene dados reais, segredos ou informações sensíveis. GPS é opcional, solicitado apenas ao tocar no botão, arredondado a três casas decimais e gravado localmente somente ao registrar. O app não tem autenticação, servidor, transmissão, mapas, notificações externas nem integração policial. O histórico pode ser apagado na interface. O GPS e a interface precisam de teste em aparelho real; testes unitários não comprovam funcionamento nativo. Em builds próprios, configure as permissões de localização segundo a documentação Expo.

## Publicação
Crie um repositório público vazio no GitHub, dentro de gotham-mobile execute `git init`, `git add .`, `git commit -m "feat: Gotham Command Center"`, `git branch -M main`, `git remote add origin https://github.com/SEU-USUARIO/bat-signal-gotham-command-center.git` e `git push -u origin main`. Substitua SEU-USUARIO. Não versione node_modules ou dados reais. Capture as telas depois de executar e coloque em images/.

## Referências
- https://web.dio.me/track/meutudo-mobile-developer
- https://docs.expo.dev/more/create-expo/
- https://reactnavigation.org/docs/getting-started/
- https://docs.expo.dev/versions/latest/sdk/location/
- https://react-native-async-storage.github.io/async-storage/
