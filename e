
# gerar-portal-aluno.ps1
# Cria portal-aluno-cesupa.html na pasta Documentos e abre no navegador.

$ErrorActionPreference = 'Stop'

$destino = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'portal-aluno-cesupa.html'

$html = @'
<!DOCTYPE html>
<html lang="pt-BR">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Portal do Aluno – Informações Cadastrais</title>

<style>
* {
  box-sizing: border-box;
}

body {
  margin: 0;
  background: #fff;
  color: #222;
  font: 12px/1.4 Verdana, Tahoma, Arial, sans-serif;
}

a {
  color: #222;
}

a:focus-visible,
button:focus-visible {
  outline: 2px solid #1f4e8c;
  outline-offset: 2px;
}

/* Cabeçalho superior */
.topbar {
  min-height: 26px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  flex-wrap: wrap;
  gap: 6px;
  padding: 4px 8px;
  background: #f3f3f3;
  border-bottom: 1px solid #d6d6d6;
}

.topbar .links a {
  margin-left: 8px;
}

.topbar .sep {
  color: #c0392b;
  margin-left: 8px;
}

#dataHora {
  font-weight: bold;
}

/* Menus */
.menu {
  display: flex;
  flex-wrap: nowrap;
  margin: 0;
  padding: 0;
  list-style: none;
  background: linear-gradient(#fafafa, #ececec);
  border-bottom: 1px solid #d6d6d6;
}

.menu li {
  flex: 1 1 0;
  min-width: 0;
  border-right: 1px solid #d6d6d6;
}

.menu li:last-child {
  border-right: 0;
}

.menu a {
  display: block;
  padding: 7px 4px;
  font-size: 11.5px;
  text-align: center;
  text-decoration: none;
  white-space: nowrap;
}

.menu a:hover {
  background: #dde6f1;
}

.menu a[aria-current="page"] {
  font-weight: bold;
}

/* Conteúdo */
main {
  width: 644px;
  max-width: calc(100% - 20px);
  margin: 20px auto 40px;
}

/* Ficha cadastral */
.card {
  border: 1px solid #1f4e8c;
  border-radius: 8px;
  padding: 6px 4px 6px 0;
  overflow: hidden;
}

.ficha-superior {
  display: grid;
  grid-template-columns: minmax(0, 1fr) 120px;
  column-gap: 6px;
  align-items: start;
}

table {
  width: 100%;
  border-collapse: collapse;
  table-layout: fixed;
}

th, td {
  height: 30px;
  padding: 5px 8px;
  border-bottom: 1px solid #c9d3df;
  text-align: left;
  vertical-align: middle;
}

th {
  width: 82px;
  min-width: 82px;
  background: #a9c2de;
  color: #1d2b3a;
  font-weight: bold;
  font-size: 11px;
  text-transform: uppercase;
  white-space: nowrap;
}

td {
  background: #f7f7f7;
}

tr:nth-child(even) td {
  background: #fff;
}

.forte {
  font-weight: bold;
}

th.uf-th {
  width: 50px;
  min-width: 50px;
}

/* Foto */
.foto button {
  width: 116px;
  height: 128px;
  padding: 4px;
  border: 2px solid #9a9a9a;
  background: #e4e4e4;
  cursor: pointer;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: space-between;
  font: inherit;
  color: #333;
}

.foto button:hover {
  background: #dce5ef;
}

.foto svg {
  width: 90px;
  height: 80px;
}

.foto span {
  font-size: 11px;
  line-height: 1.2;
  text-align: center;
}

.foto-preview {
  display: block;
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* Pendências */
.pendencias {
  margin-top: 32px;
  border: 1px solid #1f4e8c;
  border-radius: 8px;
  overflow: hidden;
}

.pendencias h2 {
  margin: 0;
  padding: 8px;
  background: #c5ccd6;
  text-align: center;
  font-size: 12px;
  letter-spacing: .5px;
}

.pendencias p {
  margin: 0;
  padding: 30px 10px 22px;
  font-weight: bold;
  font-size: 11px;
}

/* Responsividade */
@media (max-width: 650px) {
  .menu {
    flex-wrap: wrap;
  }

  .menu li {
    flex: 1 1 50%;
  }

  .menu a {
    white-space: normal;
  }

  .ficha-superior {
    grid-template-columns: minmax(0, 1fr);
  }

  .foto {
    grid-column: 1;
    grid-row: 1;
    justify-self: center;
    margin-bottom: 8px;
  }

  th {
    width: 82px;
    min-width: 82px;
  }

  th, td {
    padding: 5px 6px;
  }

  .topbar {
    align-items: flex-start;
  }
}
</style>
</head>

<body>

<header class="topbar">

  <div>
    Aluno(a)
    <strong>ERNESTO BERTOLDO BRITO COSTA (21300020)</strong>
    em <strong id="dataHora">--/--/---- às --:--:--</strong>.
  </div>

  <div class="links">
    <a href="#">Voltar à Principal</a>
    <span class="sep" aria-hidden="true">|</span>
    <a href="#">Sair</a>
  </div>

</header>

<nav aria-label="Menu do aluno">

  <ul class="menu">
    <li><a href="#" aria-current="page">Informações Cadastrais</a></li>
    <li><a href="#">Notas, Frequência e P. Ensino</a></li>
    <li><a href="#">Pagamentos</a></li>
    <li><a href="#">Mensagem On-line</a></li>
    <li><a href="#">Protocolo On-line</a></li>
    <li><a href="#">Material dos Professores</a></li>
  </ul>

  <ul class="menu">
    <li><a href="#">Horário de Aula</a></li>
    <li><a href="#">Declarações e Histórico</a></li>
    <li><a href="#">Atividade Complementar</a></li>
    <li><a href="#">Biblioteca</a></li>
    <li><a href="#">Ouvidoria</a></li>
  </ul>

</nav>

<main>

  <section class="card" aria-label="Informações cadastrais">

    <div class="ficha-superior">

      <table>
        <tbody>

          <tr>
            <th scope="row">Matrícula</th>
            <td class="forte">21300020</td>
          </tr>

          <tr>
            <th scope="row">Nome</th>
            <td class="forte">ERNESTO BERTOLDO BRITO COSTA</td>
          </tr>

          <tr>
            <th scope="row">Curso</th>
            <td>ENGENHARIA DE COMPUTAÇÃO</td>
          </tr>

          <tr>
            <th scope="row">Período</th>
            <td>10º</td>
          </tr>

          <tr>
            <th scope="row">Situação</th>
            <td class="forte">MATRICULADO</td>
          </tr>

          <tr>
            <th scope="row">Dat. Mat.</th>
            <td class="forte">17/06/2025</td>
          </tr>

        </tbody>
      </table>

      <div class="foto">

        <button type="button" id="btnFoto">

          <svg viewBox="0 0 90 80" aria-hidden="true">
            <circle cx="45" cy="26" r="18" fill="#c4c4c4"/>
            <path d="M8 80c2-20 18-30 37-30s35 10 37 30z"
                  fill="#c4c4c4"/>
          </svg>

          <span>Clique na imagem para enviar sua foto</span>

        </button>

        <input type="file" id="inputFoto" accept="image/*" hidden>

      </div>

    </div>

    <table>
      <tbody>

        <tr>
          <th scope="row">Turno</th>
          <td colspan="3">MANHÃ</td>
        </tr>

        <tr>
          <th scope="row">Turma</th>
          <td colspan="3">EC0MA</td>
        </tr>

        <tr>
          <th scope="row">Dat Nasc</th>
          <td colspan="3">17/3/2003</td>
        </tr>

        <tr>
          <th scope="row">E-mail</th>
          <td colspan="3">costaernesto710@gmail.com</td>
        </tr>

        <tr>
          <th scope="row">Telefone</th>
          <td colspan="3">32226503</td>
        </tr>

        <tr>
          <th scope="row">Cidade</th>
          <td>BELEM</td>
          <th scope="row" class="uf-th">UF</th>
          <td>PA</td>
        </tr>

        <tr>
          <th scope="row">Endereço</th>
          <td colspan="3">TRAVESSA CHACO, 2629</td>
        </tr>

        <tr>
          <th scope="row">Bairro</th>
          <td colspan="3">MARCO</td>
        </tr>

      </tbody>
    </table>

  </section>

  <section class="pendencias" aria-labelledby="titPend">

    <h2 id="titPend">PENDÊNCIAS</h2>

    <p>O Aluno não possui pendências com o CESUPA.</p>

  </section>

</main>

<script>

  // Atualiza a data e a hora em tempo real.
  // Utiliza o horário local do computador.

  function atualizarDataHora() {

    const agora = new Date();

    const data = agora.toLocaleDateString('pt-BR');

    const hora = agora.toLocaleTimeString('pt-BR', {
      hour: '2-digit',
      minute: '2-digit',
      second: '2-digit',
      hour12: false
    });

    document.getElementById('dataHora').textContent =
      data + ' às ' + hora;
  }

  // Atualização imediata ao abrir a página.
  atualizarDataHora();

  // Atualização automática a cada segundo.
  setInterval(atualizarDataHora, 1000);


  // Prévia local da foto selecionada.
  // Nenhum arquivo é enviado para servidor.

  const btn = document.getElementById('btnFoto');
  const input = document.getElementById('inputFoto');

  btn.addEventListener('click', () => input.click());

  input.addEventListener('change', () => {

    const file = input.files && input.files[0];

    if (!file) return;

    if (!file.type.startsWith('image/')) {
      alert('Selecione um arquivo de imagem válido.');
      input.value = '';
      return;
    }

    const url = URL.createObjectURL(file);

    btn.innerHTML = '';

    const img = document.createElement('img');

    img.src = url;
    img.alt = 'Foto do aluno';
    img.className = 'foto-preview';

    btn.appendChild(img);

  });

</script>

</body>
</html>
'@

# Grava em UTF-8 sem BOM.
$utf8SemBom = New-Object System.Text.UTF8Encoding($false)

[System.IO.File]::WriteAllText(
    $destino,
    $html,
    $utf8SemBom
)

Write-Host "Página criada em: $destino" -ForegroundColor Green
Write-Host "Data de matrícula: 17/06/2025" -ForegroundColor Cyan
Write-Host "Data e hora do acesso atualizadas em tempo real." -ForegroundColor Cyan

Start-Process $destino
