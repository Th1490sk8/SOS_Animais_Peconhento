// 1. Inicialização do Mapa
const map = L.map('mapa').setView([-22.4634, -44.4597], 12); // Iniciando em Resende
L.tileLayer('https://tile.openstreetmap.org/{z}/{x}/{y}.png').addTo(map);
let layerGroup = L.layerGroup().addTo(map);

/**
 * FUNÇÃO: Gerencia a interface de identificação e dicas
 * @param {string} grupo - 'Cobra', 'Escorpiao', 'Aranha' ou 'Duvida'
 */
function selecionarGrupo(grupo) {
    const painel = document.getElementById('painel-dicas');
    const conteudo = document.getElementById('conteudo-dicas');
    const btnConfirmar = document.getElementById('btn-confirmar-busca');
    const ps = document.getElementById('primeiros-socorros');

    // Mostra as seções de apoio
    painel.style.display = 'block';
    if (ps) ps.style.display = 'block';

    // Rola a tela suavemente até as dicas para o usuário ver
    window.scrollTo({
        top: painel.offsetTop - 20,
        behavior: 'smooth'
    });

    let dicasHtml = "";
    let termoBusca = "";

    switch (grupo) {
        case 'Cobra':
            dicasHtml = `
                <h3>🐍 Identificação: Cobras</h3>
                <p>Tente notar detalhes sem se aproximar:</p>
                <ul>
                    <li><strong>Jararaca:</strong> Tons marrons, desenhos em 'V' invertido.</li>
                    <li><strong>Cascavel:</strong> Chocalho na ponta da cauda.</li>
                    <li><strong>Coral:</strong> Anéis coloridos (Vermelho, Preto, Branco/Amarelo).</li>
                </ul>`;
            termoBusca = 'Botrópico';
            break;

        case 'Escorpiao':
            dicasHtml = `
                <h3>🦂 Identificação: Escorpião</h3>
                <p>A dor costuma ser imediata e intensa. Compressas mornas podem ajudar.</p>`;
            termoBusca = 'Escorpiônico';
            break;

        case 'Aranha':
            dicasHtml = `
                <h3>🕷️ Identificação: Aranha</h3>
                <ul>
                    <li><strong>Armadeira:</strong> Posição de ataque (patas erguidas).</li>
                    <li><strong>Aranha-Marrom:</strong> Pequena e discreta, picada demora a doer.</li>
                </ul>`;
            termoBusca = 'Fonêutrico';
            break;

        case 'Duvida':
            dicasHtml = `
                <h3>❓ Não vi o animal</h3>
                <p>O sistema buscará as unidades com o estoque mais completo da região.</p>`;
            termoBusca = 'Geral';
            break;
    }

    conteudo.innerHTML = dicasHtml;

    // Cria o botão de ação que dispara a busca
    btnConfirmar.innerHTML = `
        <button onclick="buscarSoro('${termoBusca}')" class="btn-confirmar">
            BUSCAR HOSPITAL COM ESTOQUE AGORA
        </button>`;
}

/**
 * FUNÇÃO DE BUSCA: Localiza hospitais próximos via PHP e move a tela
 */
function buscarSoro(tipoAntidoto) {
    const lista = document.getElementById('lista-hospitais');
    const status = document.getElementById('status-busca');

    lista.innerHTML = '';
    layerGroup.clearLayers();
    status.innerHTML = `<p style="text-align:center;">⌛ Localizando unidades para: <strong>${tipoAntidoto}</strong>...</p>`;

    if (navigator.geolocation) {
        navigator.geolocation.getCurrentPosition(function(position) {
            const lat = position.coords.latitude;
            const lon = position.coords.longitude;
            status.innerHTML = '';

            // Centraliza o mapa no usuário
            map.setView([lat, lon], 13);
            L.marker([lat, lon]).addTo(layerGroup).bindPopup('<b>Você está aqui</b>').openPopup();

            // Chamada ao Backend (PHP)
            fetch(`processar.php?soro=${tipoAntidoto}&lat=${lat}&lon=${lon}`)
                .then(res => res.json())
                .then(hospitais => {
                    if (hospitais.length === 0) {
                        lista.innerHTML = "<div class='hospital-card'><p>Nenhuma unidade encontrada...</p></div>";
                        return;
                    }

                    // MELHORIA: Rola automaticamente para os resultados
                    document.getElementById('resultado').scrollIntoView({ 
                        behavior: 'smooth', 
                        block: 'start' 
                    });

                    hospitais.forEach(h => {
                        const dist = parseFloat(h.distancia).toFixed(1);
                        
                        // URL de GPS corrigida para abrir navegação direta
                        const linkRota = `https://www.google.com/maps/dir/?api=1&destination=${h.latitude},${h.longitude}`;

                        lista.innerHTML += `
                            <div class='hospital-card'>
                                <h3>${h.unidade}</h3>
                                <div class='distancia-box'>
                                    <span>📍</span> <span>${dist} km de distância</span>
                                </div>
                                <p style="font-size: 0.9rem; color: #666; margin-bottom: 15px;">
                                    🏥 Município: ${h.municipio}<br>
                                    🧪 Estoque: ${h.atendimento_disponivel}
                                </p>
                                <a href="${linkRota}" target="_blank" class="btn-rota">
                                    ABRIR ROTA NO GPS 🚗
                                </a>
                            </div>`;

                        // Marcador do Hospital no Mapa
                        L.marker([h.latitude, h.longitude])
                            .addTo(layerGroup)
                            .bindPopup(`<b>${h.unidade}</b><br>${dist} km`);
                    });
                })
                .catch(err => {
                    console.error(err);
                    status.innerHTML = "<p style='color:red;'>Erro de conexão com o servidor.</p>";
                });

        }, function(error) {
            status.innerHTML = "<p style='color:red;'>⚠️ Por favor, ative sua localização para continuar.</p>";
        }, {
            enableHighAccuracy: true,
            timeout: 10000
        });
    }
}