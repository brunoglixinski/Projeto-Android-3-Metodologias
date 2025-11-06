package com.example.calculculadorafaltasapp

import androidx.appcompat.app.AppCompatActivity
import android.os.Bundle
import android.widget.Button
import android.widget.EditText
import android.widget.TextView

class MainActivity : AppCompatActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)

        // Esta é a linha que conecta o código (Kotlin) ao design (XML)
        setContentView(R.layout.activity_main)

        // 1. Encontrar os componentes (Views) pelo ID dado no XML
        val inputCargaHoraria = findViewById<EditText>(R.id.etCargaHoraria)
        val inputFaltasAtuais = findViewById<EditText>(R.id.etFaltasAtuais)
        val botaoCalcular = findViewById<Button>(R.id.btnCalcular)
        val textoResultado = findViewById<TextView>(R.id.tvResultado)

        // 2. Definir o que acontece quando o botão é clicado
        botaoCalcular.setOnClickListener {


            // 3. Pegar os textos dos inputs
            // .text.toString() converte o que o usuário digitou em uma String (texto)
            val cargaHorariaStr = inputCargaHoraria.text.toString()
            val faltasAtuaisStr = inputFaltasAtuais.text.toString()

            // 4. Validar se os campos não estão vazios
            // .isNotEmpty() checa se a String tem pelo menos 1 caractere
            if (cargaHorariaStr.isNotEmpty() && faltasAtuaisStr.isNotEmpty()) {

                // 5. Converter os textos (String) para números (Double)
                // .toDouble() transforma a String "60" no número 60.0
                val cargaHoraria = cargaHorariaStr.toDouble()
                val faltasAtuais = faltasAtuaisStr.toDouble()

                // 6. O Processamento
                // (usar 25% como limite padrão de faltas)
                val limiteMaximo = cargaHoraria * 0.25
                val faltasRestantes = limiteMaximo - faltasAtuais

                // 7. A Saída
                // Verifica se o aluno ainda tem faltas ou se já estourou
                if (faltasRestantes >= 0) {
                    // $variavel é o jeito do Kotlin de inserir uma variável dentro de um texto
                    textoResultado.text = "Seu limite é de $limiteMaximo horas.\nVocê ainda pode faltar $faltasRestantes horas."
                } else {
                    // Se o número for negativo, usar Math.abs() para torná-lo positivo
                    val horasEstouradas = Math.abs(faltasRestantes)
                    textoResultado.text = "ATENÇÃO! Seu limite é de $limiteMaximo horas.\nVocê estourou o limite em $horasEstouradas horas."
                }

            } else {
                // Aviso caso o usuário clique no botão com os campos vazios
                textoResultado.text = "Por favor, preencha todos os campos."
            }
        }
    }
}