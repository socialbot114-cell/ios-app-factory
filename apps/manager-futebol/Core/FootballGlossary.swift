import Foundation

/// Um termo do jogo com a definição curta mostrada na folha de glossário.
struct FootballGlossaryEntry: Identifiable, Equatable {
    let term: String
    let definition: String

    var id: String { term }
}

/// Glossário de futebol e de carreira, em ordem alfabética. Cada definição descreve o que o jogo faz de fato.
enum FootballGlossary {
    static let entries: [FootballGlossaryEntry] = [
        FootballGlossaryEntry(term: "Cláusula",
                              definition: "Condição escrita no contrato. No jogo, a multa rescisória é paga ao treinador quando a diretoria o demite antes do fim do contrato."),
        FootballGlossaryEntry(term: "Condição",
                              definition: "Energia física do atleta, de 0 a 100. Abaixo de 60 ele fica cansado e vira candidato a rodízio."),
        FootballGlossaryEntry(term: "Craque eterno",
                              definition: "Lenda que entra no elenco e joga a temporada inteira com o clube, também chamada de ícone. Você começa com uma e ganha outra a cada temporada."),
        FootballGlossaryEntry(term: "Diretoria",
                              definition: "Conselho que cobra a meta da temporada e decide se o treinador continua. Se a confiança cai abaixo do limite sem a meta cumprida, o treinador pode ser demitido."),
        FootballGlossaryEntry(term: "Empréstimo",
                              definition: "Atleta que joga por outro clube por um tempo, sem ser vendido: o clube dono continua com o contrato. Para comprar um emprestado, a negociação é com o clube dono."),
        FootballGlossaryEntry(term: "Janela de transferências",
                              definition: "Período em que o mercado está aberto. Fora dele não há compra, venda nem empréstimo de atletas."),
        FootballGlossaryEntry(term: "Meta",
                              definition: "Colocação que a diretoria cobra na temporada, como o título, o acesso ou fugir do rebaixamento. Cumprir a meta mantém a confiança da diretoria."),
        FootballGlossaryEntry(term: "Moral",
                              definition: "Humor do atleta com o clube, de 0 a 100. Com a moral baixa, ele pode pedir para sair se ninguém conversar com ele a tempo."),
        FootballGlossaryEntry(term: "Patrocínio",
                              definition: "Contrato com uma marca que paga um valor fixo por temporada, com bônus por vitória e por título. A satisfação do patrocinador, de 0 a 100, sobe com vitórias e torcida em alta."),
        FootballGlossaryEntry(term: "Pré-contrato",
                              definition: "Acerto com um atleta cujo contrato ainda vale, para ele assinar com o clube quando o vínculo atual acabar."),
        FootballGlossaryEntry(term: "Rodízio",
                              definition: "Troca sugerida na escalação: um titular cansado sai e um reserva descansado da mesma função entra."),
        FootballGlossaryEntry(term: "Teto da folha",
                              definition: "Limite da soma dos salários do elenco, definido pelo clube. Uma proposta que ultrapassa o teto é recusada."),
    ]
}
