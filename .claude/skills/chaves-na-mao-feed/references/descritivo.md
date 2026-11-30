<!-- Fonte: https://chavesnamao.github.io/xml-documentation/arquivo/especificacoes/especificacoes-descritivo.html, especificacoes-tags.html | Sincronizado em: 2026-11-30 -->

# `<descritivo>`

Descrição do imóvel. **Obrigatório.**

## Regras

- **No máximo 3000 caracteres.** Limite rígido da tabela de campos: o
  validador dá erro acima disso. Conte só o conteúdo, sem o envelope CDATA.
- Use **CDATA**: `<descritivo><![CDATA[ ... ]]></descritivo>`. Assim não é
  preciso escapar `&`, `<` e `>`. A ausência de CDATA gera aviso.
- Quebras de linha podem ser quebras reais dentro do CDATA ou `<br>`.
- Evite HTML complexo (tabelas, estilos, scripts). Só `<br>` é citado como
  aceito.
- Evite texto TODO EM MAIÚSCULAS. O validador avisa quando a maior parte
  das letras é maiúscula.
- A doc não define tamanho mínimo, ao contrário do VrSync, que exige 50.

## Exemplo

```xml
<descritivo><![CDATA[Apartamento de 3 quartos, sendo 1 suíte, com sacada e churrasqueira.
Condomínio com piscina, academia e salão de festas.<br>Próximo ao Parque Barigui.]]></descritivo>
```
