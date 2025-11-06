package com.example.calculculadorafaltasapp;

// Imports
import android.os.Bundle;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
// MUDANÇA IMPORTANTE: Trocamos o AppCompatActivity pelo Activity simples
import android.app.Activity;

// MUDANÇA IMPORTANTE: A classe agora extende "Activity"
public class MainActivity extends Activity {

    // (O resto do código é 100% idêntico)
    EditText inputCargaHoraria;
    EditText inputFaltasAtuais;
    Button botaoCalcular;
    TextView textoResultado;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        setContentView(R.layout.activity_main);

        inputCargaHoraria = findViewById(R.id.etCargaHoraria);
        inputFaltasAtuais = findViewById(R.id.etFaltasAtuais);
        botaoCalcular = findViewById(R.id.btnCalcular);
        textoResultado = findViewById(R.id.tvResultado);

        botaoCalcular.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String cargaHorariaStr = inputCargaHoraria.getText().toString();
                String faltasAtuaisStr = inputFaltasAtuais.getText().toString();

                if (!cargaHorariaStr.isEmpty() && !faltasAtuaisStr.isEmpty()) {
                    double cargaHoraria = Double.parseDouble(cargaHorariaStr);
                    double faltasAtuais = Double.parseDouble(faltasAtuaisStr);
                    double limiteMaximo = cargaHoraria * 0.25;
                    double faltasRestantes = limiteMaximo - faltasAtuais;

                    if (faltasRestantes >= 0) {
                        textoResultado.setText("Seu limite é de " + limiteMaximo + " horas.\nVocê ainda pode faltar " + faltasRestantes + " horas.");
                    } else {
                        double horasEstouradas = Math.abs(faltasRestantes);
                        textoResultado.setText("ATENÇÃO! Seu limite é de " + limiteMaximo + " horas.\nVocê estourou o limite em " + horasEstouradas + " horas.");
                    }
                } else {
                    textoResultado.setText("Por favor, preencha todos os campos.");
                }
            }
        });
    }
}