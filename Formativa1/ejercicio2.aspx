<%@ Page Title="Examen de Opción Múltiple" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ejercicio2.aspx.cs" Inherits="Formativa1.Ejercicio2" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %></h2>
        <p>Responde las siguientes 10 preguntas seleccionando la opción correcta:</p>
        
        <div class="question-container">
            <h4>1. ¿Cuál es la capital de España?</h4>
            <asp:RadioButtonList ID="rblQ1" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">Barcelona</asp:ListItem>
                <asp:ListItem Value="B">Madrid</asp:ListItem>
                <asp:ListItem Value="C">Valencia</asp:ListItem>
                <asp:ListItem Value="D">Sevilla</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>2. ¿Cuál es el resultado de 2 + 2?</h4>
            <asp:RadioButtonList ID="rblQ2" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">3</asp:ListItem>
                <asp:ListItem Value="B">4</asp:ListItem>
                <asp:ListItem Value="C">5</asp:ListItem>
                <asp:ListItem Value="D">6</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>3. ¿Cuál es el océano más grande del mundo?</h4>
            <asp:RadioButtonList ID="rblQ3" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">Atlántico</asp:ListItem>
                <asp:ListItem Value="B">Índico</asp:ListItem>
                <asp:ListItem Value="C">Pacífico</asp:ListItem>
                <asp:ListItem Value="D">Ártico</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>4. ¿En qué año llegó el hombre a la Luna?</h4>
            <asp:RadioButtonList ID="rblQ4" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">1967</asp:ListItem>
                <asp:ListItem Value="B">1968</asp:ListItem>
                <asp:ListItem Value="C">1969</asp:ListItem>
                <asp:ListItem Value="D">1970</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>5. ¿Cuál es el planeta más cercano al Sol?</h4>
            <asp:RadioButtonList ID="rblQ5" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">Venus</asp:ListItem>
                <asp:ListItem Value="B">Mercurio</asp:ListItem>
                <asp:ListItem Value="C">Tierra</asp:ListItem>
                <asp:ListItem Value="D">Marte</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>6. ¿Cuál es el elemento químico con símbolo 'O'?</h4>
            <asp:RadioButtonList ID="rblQ6" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">Oro</asp:ListItem>
                <asp:ListItem Value="B">Oxígeno</asp:ListItem>
                <asp:ListItem Value="C">Osmio</asp:ListItem>
                <asp:ListItem Value="D">Óxido</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>7. ¿Cuántos continentes hay en el mundo?</h4>
            <asp:RadioButtonList ID="rblQ7" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">5</asp:ListItem>
                <asp:ListItem Value="B">6</asp:ListItem>
                <asp:ListItem Value="C">7</asp:ListItem>
                <asp:ListItem Value="D">8</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>8. ¿Cuál es la moneda de Estados Unidos?</h4>
            <asp:RadioButtonList ID="rblQ8" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">Euro</asp:ListItem>
                <asp:ListItem Value="B">Peso</asp:ListItem>
                <asp:ListItem Value="C">Dólar</asp:ListItem>
                <asp:ListItem Value="D">Libra</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>9. ¿Cuál es el río más largo del mundo?</h4>
            <asp:RadioButtonList ID="rblQ9" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">Amazonas</asp:ListItem>
                <asp:ListItem Value="B">Nilo</asp:ListItem>
                <asp:ListItem Value="C">Misisipi</asp:ListItem>
                <asp:ListItem Value="D">Yangtsé</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="question-container">
            <h4>10. ¿Cuál es la velocidad de la luz?</h4>
            <asp:RadioButtonList ID="rblQ10" runat="server" CssClass="radio-list">
                <asp:ListItem Value="A">300,000 km/s</asp:ListItem>
                <asp:ListItem Value="B">299,792,458 m/s</asp:ListItem>
                <asp:ListItem Value="C">150,000 km/s</asp:ListItem>
                <asp:ListItem Value="D">500,000 km/s</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        
        <div class="button-container" style="margin-top: 20px;">
            <asp:Button ID="btnCalificar" runat="server" Text="Calificar Examen" 
                       OnClick="btnCalificar_Click" CssClass="btn btn-primary" />
        </div>
        
        <div class="result-container" style="margin-top: 20px;">
            <asp:Label ID="lblResultado" runat="server" CssClass="result-label" 
                      Font-Size="Large" Font-Bold="true"></asp:Label>
        </div>
    </main>
</asp:Content>
