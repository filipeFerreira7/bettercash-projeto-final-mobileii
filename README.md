# 💰 BetterCash — Sistema de Gestão e Controle Financeiro com IA

[![Flutter](https://img.shields.io/badge/Flutter-3.13.4+-02569B?logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.13+-0175C2?logo=dart&logoColor=white)](https://dart.dev)
[![Architecture](https://img.shields.io/badge/Architecture-MVVM%20%2B%20Factory%20%2B%20Coordinator-green)](#-arquitetura-e-padrões-de-projeto)
[![Version](https://img.shields.io/badge/API%20Contract-v1.0-blue)](#-contrato-da-api-rest-mock)

Projeto desenvolvido para a disciplina **Mobile II (Formação Mobile Dart/Flutter)**. O **BetterCash** é um sistema completo de gestão e controle de finanças pessoais com auxílio de Inteligência Artificial para análise comportamental e recomendações financeiras.

---

## 📱 Sample App & Protótipo Figma

> 🚀 **O link do Sample App / Protótipo interativo está disponível aqui:**
> 👉 **[https://narrow-portal-92823724.figma.site](https://narrow-portal-92823724.figma.site)**

### Links de Referência do Figma
- **Sample App Web / Protótipo:** [https://narrow-portal-92823724.figma.site](https://narrow-portal-92823724.figma.site)
- **BetterCash Design System (Figma):** [Figma Design System](https://www.figma.com/design/Yog7aDCMgxzW6ZShDiH1nI/BetterCash---Design-System-Figma?node-id=4-12668&t=aO9dKHmQIy03abqx-1)
- **UI Reference (Free Finance UI Kit):** [Figma Design Kit](https://www.figma.com/design/DHXVVUu3XT6Zr4BUN2isBd/Free-Finance-UI-Kit--Community---Copy-)

---

## 👨‍💻 Informações do Projeto

- **Projeto:** BetterCash — Mobile II
- **Aluno / Desenvolvedor:** Filipe Batista Ferreira
- **Arquitetura:** MVVM (Model-View-ViewModel) + Factory + Coordinator
- **Stack:** Flutter / Dart · API REST Mock · SharedPreferences (sessão)
- **Versão do Contrato:** 1.0 (Outubro/2026)

---

## 📌 Visão Geral do Sistema

O **BetterCash** auxilia os usuários a registrarem receitas, despesas e transferências ao longo do mês. O sistema analisa o comportamento financeiro com o apoio de IA e fornece sugestões práticas para otimizar a saúde financeira.

### ⚙️ Funcionalidades Principais
- 🔐 **Autenticação & Sessão:** Cena de Login (`scenes/login/`), autenticação via token JWT, persistência da sessão com `SharedPreferences` (`AuthStorage`) e logout que encerra a sessão e retorna ao Login.
- 👤 **Gerenciamento de Usuários:** Cadastro, autenticação via token JWT, e edição de perfil.
- 💳 **Gerenciamento de Transações:** CRUD completo de receitas, despesas e transferências com filtros e busca.
- 🤖 **Análise Financeira com IA:** Insights automatizados com pontuação de saúde financeira e recomendações de economia.
- 📊 **Dashboards & Gráficos:** Resumo mensal de receitas, despesas, saldo, gráficos por categoria e saldo diário.
- 📄 **Exportação de Dashboard:** Geração de relatórios com gráficos em formato PDF ou PNG.
- 📥 **Importação de Extrato Bancário:** Processamento de extratos bancários via arquivo CSV ou JSON.
- 📱 **Suporte a QR Code:** Compartilhamento rápido e preparação para pagamentos via Pix.
- 🍔 **Menu de Opções do Header:** `HeaderOptionsMenu` com navegação rápida entre abas, alternância de tema claro/escuro e logout.

---

## 🏗 Arquitetura e Padrões de Projeto

O projeto adota rigorosamente o padrão **MVVM por Componente + Factory Pattern** como ponto único de criação de componentes e telas. Cada cena possui também um **Coordinator** responsável pela navegação.

```
Main ──► Scenes ──► Factory ──► ViewModel ◄──► Services ──► ApiClient / Mock
                       │             ▲
                       ▼             │ (notifica via ChangeNotifier)
                   Component ────────┘ (Stateless Widget puro)
                       │
                       ▼
                  Coordinator ──► Navegação entre cenas / rotas
```

### 🧩 Responsabilidades dos Módulos

1. **ViewModel (`*_view_model.dart`):**
   - Mantém o estado da UI e executa regras de negócio.
   - Herda de `BaseViewModel` (`ChangeNotifier`).
   - Notifica os componentes quando o estado é alterado (`notifyListeners()`).
   - Não possui acoplamento direto com código de renderização do Flutter Material.

2. **Component / View (`*_view.dart`):**
   - Widget puro (preferencialmente `StatelessWidget`).
   - Recebe o ViewModel e cuida apenas da renderização visual (sem lógica de negócio).

3. **Factory (`*_factory.dart`):**
   - Ponto único de criação do par `ViewModel` + `View`.
   - Injeta os serviços e dependências necessárias. As telas invocam apenas as Factories.

4. **Coordinator (`*_coordinator.dart`):**
   - Centraliza a navegação entre cenas (ex.: `LoginCoordinator.navigateToHome`, `ProfileCoordinator.onSessionClosed`).
   - Desacopla a View da navegação direta com `Navigator`.

5. **Common (`lib/common/`):**
   - **BaseViewModel:** Classe abstrata base com gerenciamento de estado (`isLoading`, `errorMessage`).

6. **Storage (`lib/storage/`):**
   - **AuthStorage:** Persistência da sessão de autenticação e do token Bearer via `SharedPreferences` (implementa o contrato `SessionStorage` do `carteira_core`).

7. **Packages (`packages/`):**
   - **carteira_core:** Modelos de domínio, `Result`/`AppError`, repositórios (`AuthRepository`, `TransactionRepository`, etc.) com implementações `InMemory` e `Remote`, `ApiClient` e formatters — Dart puro, sem dependência do Flutter.
   - **carteira_design_system:** Tokens de tema (`AppColors`, `AppSpacing`, `AppRadius`, `AppTypography`), `AppTheme` e componentes atômicos reutilizáveis.

---

## 📁 Estrutura de Pastas Oficial

```text
lib/
├── main.dart                            ← Ponto de entrada (tema + LoginFactory)
├── common/
│   └── viewmodel/
│       └── base_view_model.dart         ← Classe base com ChangeNotifier
├── components/                          ← Componentes compartilhados
│   ├── header_options_menu.dart         ← Menu (...) com navegação, tema e logout
│   └── transaction_detail_dialog.dart   ← Diálogo de detalhes da transação
├── scenes/                              ← Cenas da aplicação (MVVM + Factory + Coordinator)
│   ├── main_shell.dart                  ← Shell principal com abas (tabs)
│   ├── login/                           ← Cena de Login (nova)
│   │   ├── login_coordinator.dart       ← Navegação Login → Home
│   │   ├── login_factory.dart           ← Injeta AuthRepository + AuthStorage
│   │   ├── login_view.dart              ← Formulário de e-mail/senha
│   │   ├── login_view_model.dart        ← Validação e chamada de autenticação
│   │   └── server_login.dart            ← LoginMockServer / LoginServer (API /auth/login)
│   ├── home/
│   ├── lancamentos/
│   ├── historico/
│   ├── novo_lancamento/
│   └── profile/
│       ├── profile_coordinator.dart     ← Logout encerra sessão e volta ao Login
│       ├── profile_factory.dart
│       ├── profile_view.dart
│       ├── profile_view_model.dart
│       └── sub_scenes/                  ← Sub-cenas de configuração
│           ├── accounts_scene.dart      ← Contas e carteiras (CRUD)
│           ├── categories_scene.dart    ← Categorias (CRUD)
│           ├── currency_scene.dart
│           ├── notifications_scene.dart
│           ├── privacy_scene.dart
│           └── support_scene.dart
└── storage/
    └── auth_storage.dart                ← Sessão/token persistidos (SharedPreferences)

packages/
├── core/carteira_core/                  ← Domínio: models, repositories, ApiClient, Result
└── components/design_system/            ← Pacote Design System (tokens + componentes)
```

---

## 🎨 Design System (`carteira_design_system`)

O projeto inclui um pacote dedicado de Design System localizado em `packages/components/design_system/`, contendo tokens fundamentais e componentes atômicos. O domínio e a infraestrutura de dados ficam em `packages/core/carteira_core/` (models, repositories, `ApiClient`, `Result`).

### 🎨 Tokens & Componentes
- **Tokens:** `AppColors`, `AppSpacing`, `AppRadius`, `AppTypography`, `AppDurations`, `AppSemanticColors`.
- **Componentes Visuais:** `AppAvatar`, `AppButton`, `AppScaffold`, `AppTextField`, `BalanceCard`, `CategoryBar`, `MoneyText`, `PasswordField`, `SectionHeader`, `StateView`, `TransactionTile`, entre outros.

Para visualizar o catálogo interativo do Design System:
```bash
cd packages/components/design_system/example
flutter run
```

---

## 🔌 Contrato da API REST Mock

A aplicação consome um servidor mock que segue o contrato especificado na versão 1.0.

### 🌐 Configurações da API
- **Base URL:** `http://localhost:8080` (no Emulador Android: `http://10.0.2.2:8080`)
- **Headers:** `Content-Type: application/json; charset=utf-8`
- **Autenticação:** `Authorization: Bearer <token>`
- **Latência Padrão:** 300 ms a 800 ms

### 🔑 Credenciais de Teste
| Usuário | E-mail | Senha |
|---|---|---|
| Ana Ribeiro | `ana@bettercash.dev` | `123456` |
| Bruno Souza | `bruno@bettercash.dev` | `123456` |

### 🛠 Endpoints da API

| Verbo | Rota | Autenticado? | Sucesso | Descrição |
|---|---|:---:|:---:|---|
| `GET` | `/health` | Não | `200` | Verifica se a API está online |
| `POST` | `/auth/login` | Não | `200` | Autentica o usuário e retorna o token JWT |
| `POST` | `/auth/logout` | Sim | `204` | Encerra a sessão ativa |
| `GET` | `/me` | Sim | `200` | Devolve dados do perfil do usuário logado |
| `PUT` | `/me` | Sim | `200` | Atualiza dados do perfil (`name`, `avatarUrl`) |
| `GET` | `/transactions` | Sim | `200` | Lista transações com filtros (`month`, `type`, `q`, `page`, `pageSize`) |
| `GET` | `/transactions/:id` | Sim | `200` | Retorna os detalhes de uma transação |
| `POST` | `/transactions` | Sim | `201` | Cria uma nova transação (`income`, `expense`, `transfer`) |
| `PUT` | `/transactions/:id` | Sim | `200` | Atualiza uma transação existente |
| `DELETE` | `/transactions/:id` | Sim | `204` | Remove uma transação |
| `POST` | `/transactions/import` | Sim | `200` | Importa extrato bancário via CSV ou JSON |
| `GET` | `/summary` | Sim | `200` | Retorna o resumo do mês (`income`, `expense`, `balance`) |
| `GET` | `/dashboard` | Sim | `200` | Retorna dados consolidados para gráficos e estatísticas |
| `GET` | `/dashboard/export` | Sim | `200` | Exporta o relatório do dashboard em PDF ou PNG |
| `POST` | `/ai/insights` | Sim | `200` | Gera analise preditiva e recomendações financeiras com IA |
| `GET` | `/ai/insights/:id` | Sim | `200` | Recupera um insight específico previamente gerado |
| `POST` | `/reset` | Sim | `204` | Reseta os dados da sessão aos valores padrão (seed) |

### 🧪 Cabeçalhos de Simulação (Testes e Resiliência)
- `X-Delay-Ms: 3000` — Simula latência de rede específica (em ms).
- `X-Fail: 500` — Simula erro interno do servidor (`500 Internal Server Error`).
- `X-Fail: expired` — Simula erro de token expirado (`401 Token Expired`).
- `X-Fail: timeout` — Simula timeout na requisição (`504 Gateway Timeout`).

---

## 🚀 Como Executar o Projeto

### Pré-requisitos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (versão `^3.13.4` ou superior)
- [Dart SDK](https://dart.dev/get-dart)
- Emulador Android / iOS ou Dispositivo Físico

### Passo a Passo

1. **Clonar o repositório:**
   ```bash
   git clone <URL_DO_REPOSITORIO>
   cd projeto_final_bettercash
   ```

2. **Instalar as dependências:**
   ```bash
   flutter pub get
   ```

3. **Executar a aplicação:**
   ```bash
   flutter run
   ```

4. **Executar os testes unitários e de widget:**
   ```bash
   flutter test
   ```

---

## ✅ Checklist de Entrega (Mobile II)

- [x] Tema extraído do Figma e centralizado no pacote Design System (`AppTheme`).
- [x] Estrutura de pastas padronizada com `common`, `components`, `scenes` e `storage`.
- [x] `BaseViewModel` com `ChangeNotifier` implementado.
- [x] Padrão **MVVM + Factory + Coordinator** aplicado em todas as cenas.
- [x] Cena de **Login** completa (view, view_model, factory, coordinator) com `AuthRepository`.
- [x] **Persistência de sessão** via `AuthStorage` (`SharedPreferences`) e token Bearer.
- [x] **Logout** encerra a sessão e retorna à cena de Login.
- [x] **HeaderOptionsMenu** com navegação rápida, alternância de tema e logout.
- [x] Telas navegáveis: Login, Home/Dashboard, Lançamentos, Histórico, Novo Lançamento e Perfil (com sub-cenas).
- [x] Integração com API REST Mock (`auth`, `transactions`, `summary`, `ai`).
- [x] Tratamento de estados da UI (Loading, Error, Empty State e Success).
- [x] Testes de cena (login, home, lançamentos, histórico, profile) e documentação em `README.md` com link do protótipo Figma.

---

<p center="true">Desenvolvido com 💙 por <b>Filipe Batista Ferreira</b> para a Formação Mobile em Dart/Flutter — 2026</p>
