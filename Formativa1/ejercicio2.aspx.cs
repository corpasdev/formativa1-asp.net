using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Formativa1
{
    public partial class Ejercicio2 : Page
    {
        // Respuestas correctas para cada pregunta
        private readonly string[] respuestasCorrectas = { "B", "B", "C", "C", "B", "B", "C", "C", "B", "B" };
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Limpiar el resultado al cargar la página por primera vez
                lblResultado.Text = "";
            }
        }
        
        protected void btnCalificar_Click(object sender, EventArgs e)
        {
            try
            {
                // Validar que todas las preguntas hayan sido respondidas
                if (!ValidarRespuestasCompletas())
                {
                    lblResultado.Text = "Por favor, responde todas las preguntas antes de calificar.";
                    lblResultado.ForeColor = System.Drawing.Color.Red;
                    return;
                }
                
                // Obtener las respuestas del usuario
                string[] respuestasUsuario = ObtenerRespuestasUsuario();
                
                // Calcular aciertos
                int aciertos = CalcularAciertos(respuestasUsuario);
                
                // Mostrar resultado
                MostrarResultado(aciertos);
            }
            catch (Exception ex)
            {
                lblResultado.Text = "Error al procesar el examen: " + ex.Message;
                lblResultado.ForeColor = System.Drawing.Color.Red;
            }
        }
        
        private bool ValidarRespuestasCompletas()
        {
            RadioButtonList[] radioButtonLists = {
                rblQ1, rblQ2, rblQ3, rblQ4, rblQ5,
                rblQ6, rblQ7, rblQ8, rblQ9, rblQ10
            };
            
            foreach (RadioButtonList rbl in radioButtonLists)
            {
                if (string.IsNullOrEmpty(rbl.SelectedValue))
                {
                    return false;
                }
            }
            
            return true;
        }
        
        private string[] ObtenerRespuestasUsuario()
        {
            return new string[]
            {
                rblQ1.SelectedValue,
                rblQ2.SelectedValue,
                rblQ3.SelectedValue,
                rblQ4.SelectedValue,
                rblQ5.SelectedValue,
                rblQ6.SelectedValue,
                rblQ7.SelectedValue,
                rblQ8.SelectedValue,
                rblQ9.SelectedValue,
                rblQ10.SelectedValue
            };
        }
        
        private int CalcularAciertos(string[] respuestasUsuario)
        {
            int aciertos = 0;
            
            for (int i = 0; i < respuestasCorrectas.Length; i++)
            {
                if (respuestasUsuario[i] == respuestasCorrectas[i])
                {
                    aciertos++;
                }
            }
            
            return aciertos;
        }
        
        private void MostrarResultado(int aciertos)
        {
            lblResultado.Text = $"Respuestas correctas: {aciertos} de 10";
            
            // Cambiar color según el resultado
            if (aciertos >= 7)
            {
                lblResultado.ForeColor = System.Drawing.Color.Green;
            }
            else if (aciertos >= 5)
            {
                lblResultado.ForeColor = System.Drawing.Color.Orange;
            }
            else
            {
                lblResultado.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}