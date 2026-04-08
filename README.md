# 🏆 Smart Contract: Sistema de Registro e Recompensas Web3

![Solidity](https://img.shields.io/badge/Solidity-%23363636.svg?style=for-the-badge&logo=solidity&logoColor=white)
![Ethereum](https://img.shields.io/badge/Ethereum-3C3C3D?style=for-the-badge&logo=Ethereum&logoColor=white)

## 📌 Sobre o Projeto
Este projeto é um Smart Contract desenvolvido em **Solidity** para a rede Ethereum. Ele implementa um sistema descentralizado onde usuários podem se registrar e receber recompensas em um token simulado (conceito ERC-20). 

O contrato foi construído com foco em **segurança** (utilizando validações de estado para evitar duplicidade de registros) e **otimização de Gas**.

### 💼 Caso de Uso Real
A arquitetura deste contrato serve como base para um programa de fidelidade Web3 ("Milhas 3.0"). Lojas físicas ou plataformas de e-commerce podem registrar seus clientes na blockchain e recompensá-los com tokens de fidelidade de forma automatizada, transparente e sem a necessidade de servidores centrais.

## ⚙️ Funcionalidades
- **`registrarUsuario`**: Permite o cadastro de novas carteiras na plataforma com validação de duplicidade.
- **`recompensarUsuario`**: Distribui tokens de recompensa (50 tokens por chamada) para usuários registrados.
- **`consultarUsuario`**: Retorna os dados do usuário e o saldo atual de recompensas.
- **Emissão de Eventos**: `UsuarioRegistrado` e `RecompensaEnviada` para fácil integração com o Front-end (dApps).

## 🚀 Como testar este contrato
Você pode testar este contrato diretamente no seu navegador usando o [Remix IDE](https://remix.ethereum.org/):
1. Copie o código do arquivo `.sol` deste repositório.
2. Crie um novo arquivo no Remix IDE e cole o código.
3. Vá na aba **Solidity Compiler** e compile o contrato (versão 0.8.0 ou superior).
4. Vá na aba **Deploy & Run Transactions**, selecione o ambiente "Remix VM" e clique em Deploy.
5. Interaja com as funções diretamente no console do Remix!

---
*Projeto desenvolvido como parte do processo de especialização em tecnologias Web3.*
