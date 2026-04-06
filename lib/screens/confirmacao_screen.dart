import 'package:flutter/material.dart';
import 'cadastro_screen.dart';

class ConfirmacaoScreen extends StatelessWidget {
  // Questão 3: Dados recebidos da tela de cadastro
  final String nome;
  final String idade;
  final String email;
  final String sexo;
  final bool termosAceitos;

  const ConfirmacaoScreen({
    super.key,
    required this.nome,
    required this.idade,
    required this.email,
    required this.sexo,
    required this.termosAceitos,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Questão 7: Cor de fundo rosa claro
      backgroundColor: const Color(0xFFFCE4EC),
      appBar: AppBar(
        // Questão 4: AppBar com título "Confirmação"
        title: const Text(
          'Confirmação',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 4,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),

              // Ícone de confirmação
              const Icon(
                Icons.check_circle_outline,
                color: Colors.blue,
                size: 72,
              ),

              const SizedBox(height: 12),

              const Text(
                'Dados Cadastrados',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 28),

              // Questão 4: Exibição de todos os dados
              _buildCard(
                children: [
                  _buildInfoRow(Icons.person, 'Nome', nome),
                  const Divider(height: 24),
                  _buildInfoRow(Icons.cake, 'Idade', '$idade anos'),
                  const Divider(height: 24),
                  _buildInfoRow(Icons.email, 'Email', email),
                  const Divider(height: 24),
                  _buildInfoRow(Icons.wc, 'Sexo', sexo),
                  const Divider(height: 24),
                  _buildInfoRow(
                    Icons.assignment_turned_in,
                    'Termos aceitos',
                    termosAceitos ? 'Sim' : 'Não',
                    valueColor:
                        termosAceitos ? Colors.green : Colors.red,
                  ),
                ],
              ),

              const SizedBox(height: 32),

              // Questão 4: Botão Voltar
              OutlinedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back),
                label: const Text(
                  'Voltar',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.blue,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  side: const BorderSide(color: Colors.blue, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // Questão 4 + 5: Botão Editar — volta com dados preenchidos
              ElevatedButton.icon(
                onPressed: () {
                  // Questão 5: Navega de volta mantendo todos os dados
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CadastroScreen(
                        dadosIniciais: {
                          'nome': nome,
                          'idade': idade,
                          'email': email,
                          'sexo': sexo,
                          'termos': termosAceitos,
                        },
                      ),
                    ),
                    (route) => false,
                  );
                },
                icon: const Icon(Icons.edit),
                label: const Text(
                  'Editar',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 4,
                ),
              ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCard({required List<Widget> children}) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.blue.shade100, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.blue.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }

  Widget _buildInfoRow(
    IconData icon,
    String label,
    String value, {
    Color? valueColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: Colors.blue, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: const TextStyle(
                  fontSize: 13,
                  color: Colors.grey,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: valueColor ?? Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
