@echo off
echo ============================================
echo Publicacao MP10 - CSV + Plotly + GitHub Pages
echo ============================================
echo.
set /p REPO=URL do repositorio GitHub:
git init
git add .
git commit -m "Adicionar grafico MP10 a partir do CSV"
git branch -M main
git remote add origin %REPO%
git push -u origin main
echo.
echo Publicacao enviada.
echo Configure no GitHub:
echo Settings ^> Pages ^> Build and deployment ^> Source: GitHub Actions
pause
