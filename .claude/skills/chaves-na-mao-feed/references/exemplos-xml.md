<!-- Montado a partir de https://chavesnamao.github.io/xml-documentation/ (tags e ordem do exemplo de imovel.html) e das listas em data/ | Sincronizado em: 2026-11-30 -->

# Exemplos de XML

Exemplos completos montados **só com tags documentadas**, na ordem do
exemplo oficial e com todas as 53 tags presentes, inclusive as vazias.
Os itens de área foram conferidos contra `data/*.json` para o tipo de cada
imóvel. Todos passam em `scripts/validar-feed.ts` sem erros nem avisos,
exceto o exemplo 4, que avisa de propósito sobre o imóvel sem fotos.

Os dados (endereços, URLs, valores) são fictícios, só para ilustrar.

## 1. Venda: apartamento residencial

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Document>
  <imoveis>
    <imovel>
      <referencia>AP-1001</referencia>
      <codigo_cliente>AP-1001</codigo_cliente>
      <link_cliente>https://exemplo.com.br/imoveis/ap-1001</link_cliente>
      <titulo>Apartamento 3 quartos com sacada</titulo>
      <transacao>V</transacao>
      <transacao2/>
      <finalidade>RE</finalidade>
      <finalidade2/>
      <destaque>0</destaque>
      <tipo>Apartamento</tipo>
      <tipo2/>
      <valor>650000.00</valor>
      <valor_locacao/>
      <valor_iptu>2400.00</valor_iptu>
      <valor_condominio>780.00</valor_condominio>
      <area_total>112.50</area_total>
      <area_util>94.00</area_util>
      <conservacao>U</conservacao>
      <quartos>3</quartos>
      <suites>1</suites>
      <garagem>2</garagem>
      <banheiro>2</banheiro>
      <closet>0</closet>
      <salas>1</salas>
      <despensa>0</despensa>
      <bar>0</bar>
      <cozinha>1</cozinha>
      <quarto_empregada>0</quarto_empregada>
      <escritorio>0</escritorio>
      <area_servico>1</area_servico>
      <lareira>0</lareira>
      <varanda>1</varanda>
      <lavanderia>0</lavanderia>
      <aceita_pet>1</aceita_pet>
      <estado>PR</estado>
      <cidade>Curitiba</cidade>
      <bairro>Bigorrilho</bairro>
      <cep>80730-000</cep>
      <endereco>Rua Exemplo</endereco>
      <numero>123</numero>
      <complemento>Apto 801</complemento>
      <esconder_endereco_imovel>0</esconder_endereco_imovel>
      <descritivo><![CDATA[Apartamento de 3 quartos, sendo 1 suíte, com sacada e churrasqueira.
Condomínio com piscina, academia e salão de festas.]]></descritivo>
      <fotos_imovel>
        <foto>
          <url>https://exemplo.com.br/fotos/ap-1001-01.jpg</url>
          <data_atualizacao>2026-11-30 10:00:00</data_atualizacao>
        </foto>
        <foto>
          <url>https://exemplo.com.br/fotos/ap-1001-02.jpg</url>
          <data_atualizacao>2026-11-30 10:00:00</data_atualizacao>
        </foto>
        <foto>
          <url>https://exemplo.com.br/fotos/ap-1001-03.webp</url>
          <data_atualizacao/>
        </foto>
        <foto>
          <url>https://exemplo.com.br/fotos/ap-1001-04.png</url>
          <data_atualizacao/>
        </foto>
        <foto>
          <url>https://exemplo.com.br/fotos/ap-1001-05.jpeg</url>
          <data_atualizacao/>
        </foto>
      </fotos_imovel>
      <data_atualizacao>2026-11-30 10:00:00</data_atualizacao>
      <latitude>-25.4284</latitude>
      <longitude>-49.2933</longitude>
      <video>https://www.youtube.com/watch?v=XXXXXXXXXXX</video>
      <tour_360/>
      <area_comum>
        <item>Piscina</item>
        <item>Academia</item>
        <item>Salão de festas</item>
        <item>Playground</item>
        <item>Portaria 24h</item>
        <item>Elevador(es)</item>
      </area_comum>
      <area_privativa>
        <item>Sacada</item>
        <item>Churrasqueira</item>
        <item>Armário(s) embutido(s)</item>
        <item>Piso porcelanato</item>
      </area_privativa>
      <aceita_troca>0</aceita_troca>
      <periodo_locacao/>
    </imovel>
  </imoveis>
</Document>
```

## 2. Locação mensal: sala comercial

`valor` é o aluguel, porque só há uma transação, e `periodo_locacao` vai
preenchido.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Document>
  <imoveis>
    <imovel>
      <referencia>SL-2002</referencia>
      <codigo_cliente>SL-2002</codigo_cliente>
      <link_cliente>https://exemplo.com.br/imoveis/sl-2002</link_cliente>
      <titulo>Sala comercial no centro</titulo>
      <transacao>L</transacao>
      <transacao2/>
      <finalidade>CO</finalidade>
      <finalidade2/>
      <destaque>1</destaque>
      <tipo>Conj. Comercial / Sala</tipo>
      <tipo2/>
      <valor>2500.00</valor>
      <valor_locacao/>
      <valor_iptu>900.00</valor_iptu>
      <valor_condominio>450.00</valor_condominio>
      <area_total>48.00</area_total>
      <area_util>42.00</area_util>
      <conservacao>U</conservacao>
      <quartos/>
      <suites/>
      <garagem>1</garagem>
      <banheiro>1</banheiro>
      <closet/>
      <salas>2</salas>
      <despensa/>
      <bar/>
      <cozinha/>
      <quarto_empregada/>
      <escritorio/>
      <area_servico/>
      <lareira/>
      <varanda/>
      <lavanderia/>
      <aceita_pet>0</aceita_pet>
      <estado>PR</estado>
      <cidade>Curitiba</cidade>
      <bairro>Centro</bairro>
      <cep>80020000</cep>
      <endereco>Rua Exemplo Comercial</endereco>
      <numero>456</numero>
      <complemento>Sala 1204</complemento>
      <esconder_endereco_imovel>0</esconder_endereco_imovel>
      <descritivo><![CDATA[Sala comercial com 2 ambientes, copa e banheiro privativo.<br>Prédio com portaria 24h e estacionamento.]]></descritivo>
      <fotos_imovel>
        <foto><url>https://exemplo.com.br/fotos/sl-2002-01.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/sl-2002-02.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/sl-2002-03.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/sl-2002-04.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/sl-2002-05.jpg</url><data_atualizacao/></foto>
      </fotos_imovel>
      <data_atualizacao>2026-11-29 18:30:00</data_atualizacao>
      <latitude>-25.4296</latitude>
      <longitude>-49.2713</longitude>
      <video/>
      <tour_360/>
      <area_comum>
        <item>Portaria 24h</item>
        <item>Elevador(es)</item>
        <item>Estacionamento para veículos</item>
      </area_comum>
      <area_privativa>
        <item>Ar Condicionado</item>
        <item>Copa</item>
        <item>Piso porcelanato</item>
      </area_privativa>
      <aceita_troca>0</aceita_troca>
      <periodo_locacao>1</periodo_locacao>
    </imovel>
  </imoveis>
</Document>
```

## 3. Venda + locação: casa com piscina privativa

`transacao=V` + `transacao2=L`: `valor` é a **venda** e `valor_locacao` é o
aluguel. A piscina está só em `area_privativa`, pela regra da piscina.

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Document>
  <imoveis>
    <imovel>
      <referencia>CA-3003</referencia>
      <codigo_cliente>CA-3003</codigo_cliente>
      <link_cliente>https://exemplo.com.br/imoveis/ca-3003</link_cliente>
      <titulo>Casa com piscina e quintal</titulo>
      <transacao>V</transacao>
      <transacao2>L</transacao2>
      <finalidade>RE</finalidade>
      <finalidade2/>
      <destaque>0</destaque>
      <tipo>Casa / Sobrado</tipo>
      <tipo2/>
      <valor>1200000.00</valor>
      <valor_locacao>6500.00</valor_locacao>
      <valor_iptu>3600.00</valor_iptu>
      <valor_condominio/>
      <area_total>420.00</area_total>
      <area_util>260.00</area_util>
      <conservacao>U</conservacao>
      <quartos>4</quartos>
      <suites>2</suites>
      <garagem>3</garagem>
      <banheiro>4</banheiro>
      <closet>1</closet>
      <salas>2</salas>
      <despensa>1</despensa>
      <bar>0</bar>
      <cozinha>1</cozinha>
      <quarto_empregada>1</quarto_empregada>
      <escritorio>1</escritorio>
      <area_servico>1</area_servico>
      <lareira>1</lareira>
      <varanda>1</varanda>
      <lavanderia>1</lavanderia>
      <aceita_pet>1</aceita_pet>
      <estado>PR</estado>
      <cidade>Curitiba</cidade>
      <bairro>Santa Felicidade</bairro>
      <cep>82015-000</cep>
      <endereco>Rua Exemplo das Flores</endereco>
      <numero>789</numero>
      <complemento/>
      <esconder_endereco_imovel>1</esconder_endereco_imovel>
      <descritivo><![CDATA[Casa térrea com 4 quartos (2 suítes), lareira, piscina e amplo quintal com churrasqueira.]]></descritivo>
      <fotos_imovel>
        <foto><url>https://exemplo.com.br/fotos/ca-3003-01.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/ca-3003-02.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/ca-3003-03.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/ca-3003-04.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/ca-3003-05.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/ca-3003-06.jpg</url><data_atualizacao/></foto>
      </fotos_imovel>
      <data_atualizacao>2026-11-28 09:15:00</data_atualizacao>
      <latitude>-25.4011</latitude>
      <longitude>-49.3302</longitude>
      <video>https://youtu.be/XXXXXXXXXXX</video>
      <tour_360>https://exemplo.com.br/tour/ca-3003</tour_360>
      <area_comum/>
      <area_privativa>
        <item>Piscina</item>
        <item>Churrasqueira</item>
        <item>Quintal</item>
        <item>Jardim</item>
        <item>Lareira</item>
      </area_privativa>
      <aceita_troca>1</aceita_troca>
      <periodo_locacao>1</periodo_locacao>
    </imovel>
  </imoveis>
</Document>
```

## 4. Vários imóveis no mesmo arquivo

Um terreno sem fotos (`<fotos_imovel/>`, permitido, mas gera aviso de menos
de 5 fotos) e um imóvel com duas finalidades (`finalidade2`/`tipo2`).

```xml
<?xml version="1.0" encoding="UTF-8"?>
<Document>
  <imoveis>
    <imovel>
      <referencia>TE-4004</referencia>
      <codigo_cliente/>
      <link_cliente/>
      <titulo>Terreno em condomínio fechado</titulo>
      <transacao>V</transacao>
      <transacao2/>
      <finalidade>RE</finalidade>
      <finalidade2/>
      <destaque>0</destaque>
      <tipo>Terreno em Condomínio</tipo>
      <tipo2/>
      <valor>380000.00</valor>
      <valor_locacao/>
      <valor_iptu>1100.00</valor_iptu>
      <valor_condominio>350.00</valor_condominio>
      <area_total>450.00</area_total>
      <area_util/>
      <conservacao/>
      <quartos/>
      <suites/>
      <garagem/>
      <banheiro/>
      <closet/>
      <salas/>
      <despensa/>
      <bar/>
      <cozinha/>
      <quarto_empregada/>
      <escritorio/>
      <area_servico/>
      <lareira/>
      <varanda/>
      <lavanderia/>
      <aceita_pet/>
      <estado>PR</estado>
      <cidade>Curitiba</cidade>
      <bairro>Campo Comprido</bairro>
      <cep/>
      <endereco/>
      <numero/>
      <complemento/>
      <esconder_endereco_imovel>1</esconder_endereco_imovel>
      <descritivo><![CDATA[Terreno plano de 450 m² em condomínio fechado com segurança 24h.]]></descritivo>
      <fotos_imovel/>
      <data_atualizacao>2026-11-27 14:00:00</data_atualizacao>
      <latitude/>
      <longitude/>
      <video/>
      <tour_360/>
      <area_comum>
        <item>Segurança 24h</item>
        <item>Portaria 24h</item>
      </area_comum>
      <area_privativa/>
      <aceita_troca>0</aceita_troca>
      <periodo_locacao/>
    </imovel>
    <imovel>
      <referencia>CC-5005</referencia>
      <codigo_cliente>CC-5005</codigo_cliente>
      <link_cliente>https://exemplo.com.br/imoveis/cc-5005</link_cliente>
      <titulo>Sobrado residencial e comercial</titulo>
      <transacao>V</transacao>
      <transacao2/>
      <finalidade>RE</finalidade>
      <finalidade2>CO</finalidade2>
      <destaque>0</destaque>
      <tipo>Casa / Sobrado</tipo>
      <tipo2>Casa / Sobrado Comercial</tipo2>
      <valor>890000.00</valor>
      <valor_locacao/>
      <valor_iptu>2900.00</valor_iptu>
      <valor_condominio/>
      <area_total>300.00</area_total>
      <area_util>210.00</area_util>
      <conservacao>U</conservacao>
      <quartos>3</quartos>
      <suites>1</suites>
      <garagem>2</garagem>
      <banheiro>3</banheiro>
      <closet/>
      <salas>2</salas>
      <despensa/>
      <bar/>
      <cozinha>1</cozinha>
      <quarto_empregada/>
      <escritorio>1</escritorio>
      <area_servico>1</area_servico>
      <lareira/>
      <varanda/>
      <lavanderia/>
      <aceita_pet>1</aceita_pet>
      <estado>PR</estado>
      <cidade>Curitiba</cidade>
      <bairro>Batel</bairro>
      <cep>80420-000</cep>
      <endereco>Avenida Exemplo</endereco>
      <numero>1500</numero>
      <complemento/>
      <esconder_endereco_imovel>0</esconder_endereco_imovel>
      <descritivo><![CDATA[Sobrado em via comercial, ideal para moradia e escritório no mesmo imóvel.]]></descritivo>
      <fotos_imovel>
        <foto><url>https://exemplo.com.br/fotos/cc-5005-01.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/cc-5005-02.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/cc-5005-03.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/cc-5005-04.jpg</url><data_atualizacao/></foto>
        <foto><url>https://exemplo.com.br/fotos/cc-5005-05.jpg</url><data_atualizacao/></foto>
      </fotos_imovel>
      <data_atualizacao>2026-11-30 08:00:00</data_atualizacao>
      <latitude>-25.4420</latitude>
      <longitude>-49.2870</longitude>
      <video/>
      <tour_360/>
      <area_comum/>
      <area_privativa>
        <item>Escritório</item>
        <item>Churrasqueira</item>
      </area_privativa>
      <aceita_troca>0</aceita_troca>
      <periodo_locacao/>
    </imovel>
  </imoveis>
</Document>
```
