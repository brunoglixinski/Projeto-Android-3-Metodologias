import 'package:flutter/material.dart';

void main() {
  runApp(const CalculadoraFaltasApp());
}

// 1. O Widget principal continua simples
class CalculadoraFaltasApp extends StatelessWidget {
  const CalculadoraFaltasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de Faltas',
      // Trocamos o 'home' por uma nova classe que cuidará da tela
      home: CalculadoraTela(),
    );
  }
}

// 2. Esta é a nova classe que é "Stateful" (com memória)
class CalculadoraTela extends StatefulWidget {
  const CalculadoraTela({super.key});

  @override
  // Ela não constrói a UI, ela "cria um estado"
  State<CalculadoraTela> createState() => _CalculadoraTelaState();
}

// 3. Este é o "Estado" - é aqui que nossa lógica e UI vão morar
class _CalculadoraTelaState extends State<CalculadoraTela> {

  // --- NOSSAS VARIÁVEIS VÃO AQUI ---

// 1. Controladores para "ler" os campos de texto
// (final = a variável não pode ser reatribuída, é como o 'val' do Kotlin)
  final _controllerCargaHoraria = TextEditingController();
  final _controllerFaltasAtuais = TextEditingController();

// 2. Variável de estado para "guardar" o resultado
// (O _ no início significa que a variável é privada para esta classe)
  String _resultado = "Resultado aparecerá aqui...";


  // --- NOSSA FUNÇÃO DE CÁLCULO VAI AQUI ---

  void _calcularLimite() {
    // 1. Pegar os textos dos controladores
    final String cargaHorariaStr = _controllerCargaHoraria.text;
    final String faltasAtuaisStr = _controllerFaltasAtuais.text;

    // 2. Tentar converter para números (double.tryParse é mais seguro que .parse)
    // Se a conversão falhar (ex: campo vazio), ele retorna 'null'
    final double? cargaHoraria = double.tryParse(cargaHorariaStr);
    final double? faltasAtuais = double.tryParse(faltasAtuaisStr);

    // 3. Variável temporária para a nova mensagem
    String novaMensagem = "";

    // 4. Validar se os números são válidos (não nulos)
    if (cargaHoraria != null && faltasAtuais != null && cargaHoraria > 0) {

      // 5. O Processamento (Lógica principal)
      final double limiteMaximo = cargaHoraria * 0.25;
      final double faltasRestantes = limiteMaximo - faltasAtuais;

      // 6. Preparar a Saída
      if (faltasRestantes >= 0) {
        novaMensagem = "Seu limite é de $limiteMaximo horas.\nVocê ainda pode faltar $faltasRestantes horas.";
      } else {
        final double horasEstouradas = faltasRestantes.abs(); // .abs() é o Math.abs()
        novaMensagem = "ATENÇÃO! Seu limite é de $limiteMaximo horas.\nVocê estourou o limite em $horasEstouradas horas.";
      }

    } else {
      // Aviso de campos vazios ou inválidos
      novaMensagem = "Por favor, preencha todos os campos com valores válidos.";
    }

    // 7. A MÁGICA DO FLUTTER:
    // "setState" diz ao Flutter: "Mude a variável _resultado
    // e depois redesenhe a tela para mostrar o novo valor"
    setState(() {
      _resultado = novaMensagem;
    });
  }


  @override
  Widget build(BuildContext context) {
    // O Scaffold (o esqueleto da tela) agora fica aqui
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de Faltas (Flutter)'),
      ),
      // "Padding" é o mesmo que o 'android:padding="16dp"' que fizemos no XML
      body: Padding(
        padding: const EdgeInsets.all(16.0),

        // "Column" é o "LinearLayout vertical" do Flutter.
        // Ele empilha os widgets um abaixo do outro.
        child: Column(
          children: [
            // --- NOSSA UI VIRÁ AQUI ---

// 1. O Campo de Texto (Input) para Carga Horária
            TextField(
              controller: _controllerCargaHoraria, // <-- ADICIONE ESTA LINHA
              decoration: InputDecoration(
                labelText: 'Carga Horária Total da Matéria',
                hintText: 'ex: 60',
              ),
              keyboardType: TextInputType.number,
            ),

// Adiciona um espaço vertical (como uma margem)
            const SizedBox(height: 16.0),

// 2. O Campo de Texto (Input) para Faltas Atuais
            TextField(
              controller: _controllerFaltasAtuais, // <-- ADICIONE ESTA LINHA
              decoration: InputDecoration(
                labelText: 'Suas Faltas Atuais (em horas)',
                hintText: 'ex: 10',
              ),
              keyboardType: TextInputType.number,
            ),

// Adiciona um espaço vertical
            const SizedBox(height: 24.0),

// 3. O Botão de Calcular
            ElevatedButton(
              onPressed: _calcularLimite, // <-- MUDE ESTA LINHA
              // (O código '()' não é necessário, estamos passando a referência da função)
              child: const SizedBox(
                width: double.infinity,
                child: Text(
                  'Calcular Limite',
                  textAlign: TextAlign.center,
                ),
              ),
            ),

// Adiciona um espaço vertical
            const SizedBox(height: 24.0),

// 4. O Texto de Resultado
            Text(
              _resultado, // <-- MUDE ESTA LINHA
              style: const TextStyle(fontSize: 18.0),
              textAlign: TextAlign.center,
            ),

          ],
        ),
      ),
    );
  }
}