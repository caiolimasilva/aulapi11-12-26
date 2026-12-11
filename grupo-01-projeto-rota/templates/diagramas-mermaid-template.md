# Diagramas UML — Projeto Rota

> Você pode editar os blocos Mermaid abaixo (o GitHub renderiza automaticamente!) ou substituir por imagens exportadas do Draw.io / Lucidchart.

## 1. Diagrama de Caso de Uso (Visão Geral)

```mermaid
flowchart LR
    P((Passageiro))
    P --> UC1([Cadastrar / Fazer Login])
    P --> UC2([Buscar Linha e Parada])
    P --> UC3([Configurar Raio do Alarme])
    P --> UC4([Ativar / Cancelar Alarme])
    P --> UC5([Receber Alerta de Proximidade])
```

## 2. Diagrama de Classes / Entidades

```mermaid
classDiagram
    class Usuario {
        +int id
        +String nome
        +String email
        +String senhaHash
        +autenticar()
    }
    class Linha {
        +int id
        +String codigo
        +String nome
        +String origem
        +String destino
    }
    class Parada {
        +int id
        +int linhaId
        +String nome
        +decimal latitude
        +decimal longitude
        +int ordem
    }
    class AlertaProximidade {
        +int id
        +int usuarioId
        +int paradaId
        +int raioMetros
        +boolean ativo
        +ativar()
        +cancelar()
        +verificarDistancia()
    }

    Usuario "1" --> "0..*" AlertaProximidade : cria
    Linha "1" --> "1..*" Parada : possui
    Parada "1" --> "0..*" AlertaProximidade : monitora
```
