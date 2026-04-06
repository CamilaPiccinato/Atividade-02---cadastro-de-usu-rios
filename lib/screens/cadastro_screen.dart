import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'confirmacao_screen.dart';

class CadastroScreen extends StatefulWidget {
  final Map<String, dynamic>? dadosIniciais;

  const CadastroScreen({super.key, this.dadosIniciais});

  @override
  State<CadastroScreen> createState() => _CadastroScreenState();
}

class _CadastroScreenState extends State<CadastroScreen> {
  // Controllers
  final TextEditingController _nomeController = TextEditingController();
  final TextEditingController _idadeController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // Focus nodes para navegação entre campos
  final FocusNode _nomeFocus = FocusNode();
  final FocusNode _idadeFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();

  // State variables
  String? _sexoSelecionado;
  bool _aceitouTermos = false;

  @override
  void initState() {
    super.initState();
    // Restaura dados ao voltar da tela de confirmação (Questão 5)
    if (widget.dadosIniciais != null) {
      final dados = widget.dadosIniciais!;
      _nomeController.text = dados['nome'] ?? '';
      _idadeController.text = dados['idade'] ?? '';
      _emailController.text = dados['email'] ?? '';
      _sexoSelecionado = dados['sexo'];
      _aceitouTermos = dados['termos'] ?? false;
    }
  }

  @override
  void dispose() {
    _nomeController.dispose();
    _idadeController.dispose();
    _emailController.dispose();
    _nomeFocus.dispose();
    _idadeFocus.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  // Questão 2: Validação completa
  void _validarECadastrar() {
    final nome = _nomeController.text.trim();
    final idadeTexto = _idadeController.text.trim();
    final email = _emailController.text.trim();

    // Validar Nome
    if (nome.isEmpty) {
      _mostrarSnackBar('O campo Nome não pode ser vazio.');
      return;
    }

    // Validar Idade
    if (idadeTexto.isEmpty) {
      _mostrarSnackBar('O campo Idade não pode ser vazio.');
      return;
    }

    int idade;
    try {
      idade = int.parse(idadeTexto);
    } catch (e) {
      _mostrarSnackBar('Idade deve ser um número válido.');
      return;
    }

    if (idade < 18) {
      _mostrarSnackBar('Você deve ter pelo menos 18 anos.');
      return;
    }

    // Validar Email
    if (email.isEmpty) {
      _mostrarSnackBar('O campo Email não pode ser vazio.');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      _mostrarSnackBar('Email inválido. Deve conter "@" e ".".');
      return;
    }

    // Validar Sexo
    if (_sexoSelecionado == null) {
      _mostrarSnackBar('Por favor, selecione o Sexo.');
      return;
    }

    // Validar Termos
    if (!_aceitouTermos) {
      _mostrarSnackBar('Você deve aceitar os termos de uso.');
      return;
    }

    // Questão 3: Navegação para tela de confirmação
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ConfirmacaoScreen(
          nome: nome,
          idade: idadeTexto,
          email: email,
          sexo: _sexoSelecionado!,
          termosAceitos: _aceitouTermos,
        ),
      ),
    );
  }

  void _mostrarSnackBar(String mensagem) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(mensagem),
        backgroundColor: Colors.redAccent,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Questão 7: Cor de fundo rosa claro
      backgroundColor: const Color(0xFFFCE4EC),
      appBar: AppBar(
        // Questão 1: AppBar com título
        title: const Text(
          'Cadastro de Usuário',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 4,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),

              // Questão 1 + 7: Texto informativo estilizado
              const Text(
                'Preencha os campos abaixo',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 28),

              // Campo Nome
              TextField(
                controller: _nomeController,
                focusNode: _nomeFocus,
                textInputAction: TextInputAction.next,
                onSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(_idadeFocus),
                decoration: _inputDecoration('Nome', 'Digite seu nome completo'),
              ),

              const SizedBox(height: 16),

              // Campo Idade — Questão 6: teclado numérico
              TextField(
                controller: _idadeController,
                focusNode: _idadeFocus,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textInputAction: TextInputAction.next,
                onSubmitted: (_) =>
                    FocusScope.of(context).requestFocus(_emailFocus),
                decoration: _inputDecoration('Idade', 'Digite sua idade'),
              ),

              const SizedBox(height: 16),

              // Campo Email — Questão 6: teclado de email
              TextField(
                controller: _emailController,
                focusNode: _emailFocus,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                decoration: _inputDecoration('Email', 'Digite seu email'),
              ),

              const SizedBox(height: 24),

              // Questão 1 + 7: Dropdown de Sexo
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200, width: 1.5),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 8.0),
                      child: Text(
                        'Sexo',
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.blue,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        value: _sexoSelecionado,
                        isExpanded: true,
                        hint: const Text('Selecione o sexo'),
                        items: const [
                          DropdownMenuItem(
                              value: 'Masculino', child: Text('Masculino')),
                          DropdownMenuItem(
                              value: 'Feminino', child: Text('Feminino')),
                          DropdownMenuItem(
                              value: 'Outro', child: Text('Outro')),
                        ],
                        onChanged: (value) {
                          setState(() => _sexoSelecionado = value);
                        },
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Questão 1 + 7: Checkbox com texto explicativo
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blue.shade200, width: 1.5),
                ),
                child: Row(
                  children: [
                    Checkbox(
                      value: _aceitouTermos,
                      activeColor: Colors.blue,
                      onChanged: (value) {
                        setState(() => _aceitouTermos = value ?? false);
                      },
                    ),
                    const Expanded(
                      child: Text(
                        'Aceito os termos de uso',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Questão 1 + 7: Botão Cadastrar
              ElevatedButton(
                onPressed: _validarECadastrar,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
                child: const Text(
                  'Cadastrar',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  // Questão 7: Decoração padronizada com bordas arredondadas e hint
  InputDecoration _inputDecoration(String label, String hint) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blue.shade200),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.blue.shade200, width: 1.5),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
      labelStyle: const TextStyle(
        fontWeight: FontWeight.w600,
        color: Colors.blue,
      ),
    );
  }
}
