# MP10 — Gráfico 5.11 — Plotly + GitHub Pages

Gráfico interativo gerado **diretamente a partir do CSV fornecido**.

## Dados

- Estações: **16**
- Período disponível no CSV: **2005–2025**
- Coluna das estações: `I N T E R I O R`
- Unidade: MP₁₀ (µg/m³)

### Estações

- Americana-Vila Santa Maria(A)
- Americana(A)
- Campinas - Centro(A)
- Campinas-Taquaral(A)
- Jundiaí(A)
- Limeira(A)
- Paulínia(A)
- Paulínia Santa Terezinha(A)
- Paulínia Sul(A)
- Piracicaba(A)
- Rio Claro-Jd.Guanabara (A)
- Santa Gertrudes(A)
- Cordeirópolis - Módolo(M)
- Limeira - Boa Vista(M)
- Piracicaba - Algodoal(M)
- Rio Claro - Jd.Guanabara(M)

## Arquivos

- `index.html` — gráfico interativo autocontido.
- `Dd_Grafico_5_11.csv` — fonte de dados utilizada.
- `gerar_grafico.py` — código Python + Pandas + Plotly.
- `.github/workflows/pages.yml` — publicação automática no GitHub Pages.
- `.nojekyll`
- `publicar_github.bat`
- `README.md`

## Gerar novamente

```bash
pip install pandas plotly
python gerar_grafico.py
```

O script lê automaticamente todas as colunas numéricas de ano e todas as estações presentes no CSV.

Valores ausentes permanecem como lacunas no gráfico (`connectgaps=False`).

## Publicar no GitHub Pages

Crie um repositório e execute:

```bash
git init
git add .
git commit -m "Adicionar grafico MP10 a partir do CSV"
git branch -M main
git remote add origin https://github.com/SEU_USUARIO/SEU_REPOSITORIO.git
git push -u origin main
```

No GitHub:

**Settings → Pages → Build and deployment → Source → GitHub Actions**

A página será publicada em:

```text
https://SEU_USUARIO.github.io/SEU_REPOSITORIO/
```

## Atualizar os dados

Substitua `Dd_Grafico_5_11.csv`, execute:

```bash
python gerar_grafico.py
```

e depois:

```bash
git add .
git commit -m "Atualizar dados MP10"
git push
```

O GitHub Actions republicará automaticamente.

## Observação

Os valores utilizados no gráfico são os valores do **CSV fornecido**, não valores estimados a partir da imagem.
