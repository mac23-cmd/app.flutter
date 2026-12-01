
const express = require('express');
const cors = require('cors');
require('dotenv').config();

const app = express();

app.use(cors());
app.use(express.json({ limit: '10kb' }));

const PORT = process.env.PORT || 3000;
const GITHUB_TOKEN = process.env.GITHUB_TOKEN;
const GIST_ID = process.env.GIST_ID;

const ARQUIVO_PENDENTES = 'perguntas_pendentes.json';

if (!GITHUB_TOKEN || !GIST_ID) {
  console.error('Configure o GITHUB_TOKEN e o GIST_ID no .env');
  process.exit(1);
}

// Consulta o GitHub Gist
async function consultarGist() {
  const resposta = await fetch(
    `https://api.github.com/gists/${GIST_ID}`,
    {
      headers: {
        Accept: 'application/vnd.github+json',
        Authorization: `Bearer ${GITHUB_TOKEN}`,
        'X-GitHub-Api-Version': '2022-11-28',
      },
    }
  );

  if (!resposta.ok) {
    throw new Error(`Erro ao consultar Gist: ${resposta.status}`);
  }

  return resposta.json();
}

// Página inicial para testar o servidor
app.get('/', (req, res) => {
  res.json({
    mensagem: 'Servidor Education Card funcionando!',
  });
});

// Receber novas perguntas
app.post('/perguntas', async (req, res) => {
  try {
    const { ingles, espanhol, portugues } = req.body;

    // Verificar campos
    if (
      typeof ingles !== 'string' ||
      typeof espanhol !== 'string' ||
      typeof portugues !== 'string' ||
      !ingles.trim() ||
      !espanhol.trim() ||
      !portugues.trim()
    ) {
      return res.status(400).json({
        erro: 'Preencha os três idiomas.',
      });
    }

    const novaPergunta = {
      ingles: ingles.trim(),
      espanhol: espanhol.trim(),
      portugues: portugues.trim(),
      status: 'pendente',
      data: new Date().toISOString(),
    };

    // Limitar tamanho dos textos
    if (
      novaPergunta.ingles.length > 150 ||
      novaPergunta.espanhol.length > 150 ||
      novaPergunta.portugues.length > 150
    ) {
      return res.status(400).json({
        erro: 'Cada texto deve ter no máximo 150 caracteres.',
      });
    }

    // Consultar o Gist
    const gist = await consultarGist();

    const arquivo = gist.files[ARQUIVO_PENDENTES];

    const conteudo = arquivo ? arquivo.content : '[]';

    if (arquivo?.truncated) {
      throw new Error('Arquivo de pendências muito grande.');
    }

    const pendentes = JSON.parse(conteudo);

    if (!Array.isArray(pendentes)) {
      throw new Error('Formato inválido no JSON de pendências.');
    }

    // Verificar duplicatas
    const normalizar = (texto) =>
      texto.trim().toLowerCase();

    const duplicada = pendentes.some((pergunta) =>
      normalizar(pergunta.ingles) === normalizar(novaPergunta.ingles) ||
      normalizar(pergunta.espanhol) === normalizar(novaPergunta.espanhol) ||
      normalizar(pergunta.portugues) === normalizar(novaPergunta.portugues)
    );

    if (duplicada) {
      return res.status(409).json({
        erro: 'Essa pergunta já está aguardando aprovação.',
      });
    }

    pendentes.push(novaPergunta);

    // Atualizar somente o arquivo de pendências
    const atualizacao = await fetch(
      `https://api.github.com/gists/${GIST_ID}`,
      {
        method: 'PATCH',
        headers: {
          Accept: 'application/vnd.github+json',
          Authorization: `Bearer ${GITHUB_TOKEN}`,
          'X-GitHub-Api-Version': '2022-11-28',
          'Content-Type': 'application/json',
        },
        body: JSON.stringify({
          files: {
            [ARQUIVO_PENDENTES]: {
              content: JSON.stringify(pendentes, null, 2),
            },
          },
        }),
      }
    );

    if (!atualizacao.ok) {
      throw new Error(`Erro ao atualizar Gist: ${atualizacao.status}`);
    }

    res.status(201).json({
      mensagem: 'Pergunta enviada para aprovação!',
    });

  } catch (erro) {
    console.error('Erro:', erro.message);

    res.status(500).json({
      erro: 'Não foi possível enviar a pergunta.',
    });
  }
});

// Iniciar servidor
app.listen(PORT, () => {
  console.log(`Servidor rodando em http://localhost:${PORT}`);
});