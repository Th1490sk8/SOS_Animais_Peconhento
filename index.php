<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>SOS Animais Peçonhentos - RJ & INEA</title>
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <link rel="stylesheet" href="style.css">
    <link rel="manifest" href="manifest.json">
    <meta name="theme-color" content="#ff0000">
</head>
<body>
    <a href="tel:192" class="btn-emergencia-fixo">
        <span>📞</span> LIGAR SAMU (192)
    </a>

    <div class="container">
        <header>
            <h1>🚑 SOS Animais Peçonhentos</h1>
            <p>Monitoramento e Apoio a Acidentes Ambientais</p>
        </header>

        <main>
            <section id="selecao-identificacao">
    <h2>Qual o animal envolvido?</h2>
    <div class="grid-botoes"> <button onclick="selecionarGrupo('Cobra')" class="btn-animal"> <span class="emoji">🐍</span>
            <span class="label">Cobra</span>
        </button>
        <button onclick="selecionarGrupo('Escorpiao')" class="btn-animal">
            <span class="emoji">🦂</span>
            <span class="label">Escorpião</span>
        </button>
        <button onclick="selecionarGrupo('Aranha')" class="btn-animal">
            <span class="emoji">🕷️</span>
            <span class="label">Aranha</span>
        </button>
    </div>
    
    <button onclick="selecionarGrupo('Duvida')" class="btn-duvida-full">
        ❓ Não vi o animal / Tenho dúvidas
    </button>
</section>

<section id="painel-dicas" style="display:none;">
    <div id="conteudo-dicas" class="bloco-info-azul"></div>
    <div id="btn-confirmar-busca"></div>
</section>

            <section id="primeiros-socorros" style="display:none;">
    <div class="alerta-instrucoes">
        <h2 style="margin-top:0; color: #856404;">😱 Sofreu um ataque? Saiba como agir:</h2>
        
        <div class="bloco-procedimentos">
            <h3 style="color: #155724;">✅ O QUE FAZER:</h3>
            <ul style="list-style: none; padding-left: 0;">
                <li>💧 <strong>Lavar o local:</strong> Use apenas água ou água e sabão para evitar infecções.</li>
                <li>🛌 <strong>Repouso:</strong> Mantenha o acidentado deitado e o mais calmo possível.</li>
                <li>🥤 <strong>Hidratação:</strong> Ofereça água para manter a vítima hidratada.</li>
                <li>📸 <strong>Foto do animal:</strong> Se for seguro, tire uma foto para ajudar na identificação do soro.</li>
                <li>🚑 <strong>Socorro Médico:</strong> Procure a unidade de saúde mais próxima imediatamente.</li>
            </ul>

            <h3 style="color: #721c24; margin-top: 20px;">❌ O QUE NÃO FAZER:</h3>
            <ul style="list-style: none; padding-left: 0;">
                <li>🚫 <strong>Não fazer torniquete:</strong> Isso garroteia a circulação e pode causar necrose.</li>
                <li>🔪 <strong>Não furar ou cortar:</strong> Não tente "extrair" o veneno, isso só piora a lesão.</li>
                <li>☕ <strong>Não aplicar substâncias:</strong> Nada de pó de café, fumo, folhas ou querosene.</li>
                <li>🍺 <strong>Não ingerir álcool:</strong> Não ofereça bebidas alcoólicas ou tóxicos à vítima.</li>
                <li>❄️ <strong>Não colocar gelo:</strong> O gelo pode agravar a lesão do tecido.</li>
            </ul>
        </div>

        <p style="font-size: 0.85rem; margin-top: 15px; font-style: italic;">
            * Lembre-se: Todo tempo é precioso. Use o botão de rota abaixo para ir ao hospital mais próximo que possua o estoque necessário.
        </p>
    </div>
</section>

            <div id="mapa"></div>

            <section id="resultado">
                <div id="status-busca"></div>
                <div id="lista-hospitais"></div>
            </section>
        </main>
    </div>

    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    <script src="script.js"></script>
    <script>
    if ('serviceWorker' in navigator) {
    navigator.serviceWorker.register('sw.js')
    .then(() => console.log("Service Worker: Ativo (Modo App Ativado)"))
    .catch(err => console.log("Erro ao registrar Service Worker:", err));
}
</script>
</body>
</html>