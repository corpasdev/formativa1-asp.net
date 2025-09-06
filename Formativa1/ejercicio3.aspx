<%@ Page Title="Selector de Buscadores" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ejercicio3.aspx.cs" Inherits="Formativa1.Ejercicio3" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <main aria-labelledby="title">
        <h2 id="title"><%: Title %></h2>
        <p>Selecciona un buscador y serás redirigido a su página principal:</p>
        
        <div class="search-engine-container" style="margin: 20px 0;">
            <h4>Elige tu buscador preferido:</h4>
            
            <div class="radio-group" style="margin: 15px 0;">
                <asp:RadioButton ID="rbGoogle" runat="server" GroupName="Buscadores" 
                                Text="Google" CssClass="radio-option" />
                <br />
                <asp:RadioButton ID="rbBing" runat="server" GroupName="Buscadores" 
                                Text="Bing" CssClass="radio-option" />
                <br />
                <asp:RadioButton ID="rbYahoo" runat="server" GroupName="Buscadores" 
                                Text="Yahoo" CssClass="radio-option" />
                <br />
                <asp:RadioButton ID="rbBaidu" runat="server" GroupName="Buscadores" 
                                Text="Baidu" CssClass="radio-option" />
            </div>
        </div>
        
        <div class="button-container" style="margin: 20px 0;">
            <asp:Button ID="btnIr" runat="server" Text="Ir al Buscador" 
                       OnClick="btnIr_Click" CssClass="btn btn-primary" />
        </div>
        
        <div class="message-container" style="margin: 20px 0;">
            <asp:Label ID="lblRedirectMsg" runat="server" CssClass="message-label" 
                      Font-Size="Medium" Font-Bold="true"></asp:Label>
        </div>
    </main>
</asp:Content>
