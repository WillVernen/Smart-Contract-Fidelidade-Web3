// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/* ============================================================================
 * PROJETO FINAL: Registro de Usuários com Recompensa
 * DESENVOLVEDOR: Will Vernen
 *
 * --- CONCEITOS FUNDAMENTAIS (EXIGÊNCIA DO PROJETO) ---
 * 1. O que é Gas?
 * R: É a unidade de medida que calcula o custo computacional para executar 
 * operações na rede Ethereum. Cada alteração de estado ou cálculo no contrato 
 * consome uma fração de Gas, que é paga em Ether (ETH) para evitar spam na rede.
 *
 * 2. Como funciona a EVM (Ethereum Virtual Machine)?
 * R: A EVM é o "motor" descentralizado da Ethereum. Ela pega este código Solidity,
 * compila em bytecode e o executa em todos os nós da rede simultaneamente, 
 * garantindo que as regras sejam aplicadas de forma idêntica e imutável no mundo todo.
 *
 * 3. Diferença para Contratos Tradicionais:
 * R: Contratos tradicionais dependem de intermediários (como advogados e juízes) 
 * e papelada para garantir o cumprimento. Smart Contracts são autoexecutáveis:
 * a regra é o código. Se a condição "X" acontecer, "Y" é executado instantaneamente,
 * sem intermediários e sem possibilidade de fraude ou alteração.
 * ============================================================================
 */

contract RegistroDeUsuariosComRecompensa {

    // 1. ESTRUTURA DE DADOS
    // Struct para representar os dados do usuário.
    struct Usuario {
        string nome;
        bool registrado;
    }

    // Mapping para armazenar se um endereço possui um usuário vinculado.
    mapping(address => Usuario) private usuarios;
    
    // Mapping exclusivo para simular o controle de saldos de um token (ERC-20 conceitual).
    mapping(address => uint256) private saldosTokens;

    // 2. EVENTOS
    // Facilitam a comunicação com o front-end (dApps) gerando logs na blockchain.
    event UsuarioRegistrado(address indexed carteira, string nome);
    event RecompensaEnviada(address indexed carteira, uint256 valor);

    // 3. FUNÇÕES

    /**
     * @dev Registra um novo usuário.
     * @param _nome O nome do usuário a ser registrado.
     */
    function registrarUsuario(string memory _nome) public {
        // Validações de Segurança
        require(!usuarios[msg.sender].registrado, "Erro: Usuario ja possui registro.");
        require(bytes(_nome).length > 0, "Erro: O nome nao pode ser vazio.");

        // Atualização de Estado
        usuarios[msg.sender] = Usuario(_nome, true);

        // Emissão do Evento
        emit UsuarioRegistrado(msg.sender, _nome);
    }

    /**
     * @dev Consulta os dados de um usuário e seu saldo de recompensas.
     * @param _carteira O endereço da carteira a ser consultada.
     * @return nome, status de registro e saldo atual.
     */
    function consultarUsuario(address _carteira) public view returns (string memory, bool, uint256) {
        require(usuarios[_carteira].registrado, "Erro: Usuario nao encontrado no sistema.");
        
        return (
            usuarios[_carteira].nome, 
            usuarios[_carteira].registrado, 
            saldosTokens[_carteira]
        );
    }

    /**
     * @dev Distribui uma recompensa simulada em tokens para um usuário.
     * @param _carteira O endereço que receberá a recompensa.
     */
    function recompensarUsuario(address _carteira) public {
        require(usuarios[_carteira].registrado, "Erro: Apenas usuarios registrados podem ser recompensados.");

        // Lógica de recompensa: Adiciona 50 tokens ao saldo.
        uint256 valorRecompensa = 50;
        saldosTokens[_carteira] += valorRecompensa;

        // Emissão do Evento
        emit RecompensaEnviada(_carteira, valorRecompensa);
    }
}

/* ============================================================================
 * CASO DE USO REAL:
 * Este Smart Contract poderia ser a base estrutural de um programa de fidelidade 
 * Web3 para uma marca de cosméticos ou varejo (como um sistema de "Milhas 3.0"). 
 * * Exemplo: Um cliente se cadastra no sistema (registrarUsuario). Após realizar
 * compras em uma loja física ou interagir com campanhas de marketing digitais, 
 * a loja chama a função (recompensarUsuario) para creditar tokens de fidelidade 
 * diretamente na carteira do cliente. Esses tokens, simulados aqui, poderiam 
 * ser posteriormente trocados por produtos reais, descontos ou ingressos, 
 * tudo de forma transparente e sem a necessidade de um servidor central.
 * ============================================================================
 */