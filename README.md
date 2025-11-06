# Projeto Android: 3 Metodologias

Este repositório contém o projeto final da disciplina de Programação Para Dispositivos Móveis. O objetivo foi implementar um mesmo aplicativo (Calculadora de Limite de Faltas) utilizando três abordagens de desenvolvimento distintas para comparar as ferramentas, arquiteturas e o processo de build.

## 🚀 O Aplicativo: Calculadora de Limite de Faltas

Um aplicativo simples que atende aos requisitos de (Entrada, Processamento, Saída):
* **Entrada:** Carga horária total da matéria e número de faltas atuais.
* **Processamento:** Calcula o limite máximo de faltas (25%) e quantas faltas o aluno ainda pode ter.
* **Saída:** Exibe o resultado em texto.

---

## 📁 Estrutura do Repositório

Este repositório contém os 3 projetos em pastas separadas:

### 1. `/CalculadoraFaltasApp` (Nativo - Kotlin/XML)
* **Descrição:** A abordagem padrão do Android Studio.
* **Arquitetura:** A UI foi construída com **XML** (usando `LinearLayout`) e a lógica de controle foi escrita em **Kotlin**.
* **Conceito-chave:** A "cola" entre a UI e a lógica foi feita usando `findViewById` para capturar os elementos e `setOnClickListener` para processar o evento de clique.

### 2. `/calculadora_faltas_flutter` (Híbrido - Flutter/Dart)
* **Descrição:** A abordagem moderna e multiplataforma do Google.
* **Arquitetura:** Tanto a UI quanto a lógica são escritas em **Dart**. A UI é declarativa, construída como uma árvore de "Widgets".
* **Conceito-chave:** O app usa um **`StatefulWidget`** para gerenciar o estado. A UI é atualizada automaticamente quando a variável de estado (`_resultado`) é alterada dentro de uma chamada `setState()`.

### 3. `/ProjetoManual` (Manual - Java CLI)
* **Descrição:** A abordagem "raiz", recriando o processo de build do Android Studio manualmente, apenas com ferramentas de linha de comando (SDK Tools) e código **Java**.
* **Arquitetura:** Os mesmos arquivos de layout (`.xml`) do projeto nativo foram usados, mas o código de lógica foi escrito em Java puro.
* **Conceito-chave:** Este projeto demonstra todo o *pipeline* de compilação do Android:
    1.  `aapt`: Gerou o `R.java`.
    2.  `javac`: Compilou o `.java` e `R.java` para `.class`.
    3.  `d8`: (Substituto moderno do `dx`) Converteu o bytecode Java (`.class`) para bytecode Dalvik (`.dex`).
    4.  `aapt`: Empacotou os recursos, o `AndroidManifest.xml` e o `classes.dex` em um `.apk` não assinado.
    5.  `apksigner`: Assinou o `.apk` com a chave de debug para torná-lo instalável.

---

## 💡 O que eu Aprendi


Este projeto foi fundamental para desmistificar o desenvolvimento Android. Eu aprendi a diferença entre a abordagem **imperativa** (Nativa, onde você *manda* a UI mudar) e a **declarativa** (Flutter, onde a UI *reage* a uma mudança de estado).

Mais importante, a implementação manual (Parte 3) me deu uma compreensão profunda do que o Gradle faz por baixo dos panos, desde a geração de recursos com `aapt` até a conversão de bytecode com `d8` e a assinatura de pacotes.
