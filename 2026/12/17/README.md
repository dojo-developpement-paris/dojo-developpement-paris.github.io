Prochaine session : le 07/01/2027 à ut7

## Personnes présentes
- Thomas
- Laurent
- ToF

## Retro
- mob - TDD - Elm - fait les mouvements de sokoban quand ils sont possibles
  - on a bien avancé (découverte de elm), jusqu'à l'affichage du sokoban en html
  - html n'est pas observable, l'objet HTML construit dans les fonctions de vue n'est pas Eq 
  - on a été longtemps sans tests auto (navigateur, voir si ça compile)
  - chausses-trappes de la représentation en dictionnaire (clé : type objet, valeur = coordonnées)
  - pas de moyen intuitif de modifier les coordonnées d'un objet 

## Explication des règles
Tout le monde peut proposer un sujet

Le **but** est d'**apprendre**, si possible en s'amusant ;
Le but n'est **pas de finir**

## Sujets
- 2 - mob strong style tournant - TCRDD - Elm - fait les mouvements de sokoban quand ils sont possibles (reprise)
- 1 - mob strong style tournant - TCRDD - rust- fait les mouvements de sokoban quand ils sont possibles
- 1 - mob strong style tournant - TDD - Elm - les mouvements de Sokoban - from scratch
-  -  -  - 

## Modes de fonctionnement habituels
- Mob: 👥3+ ; 1 typist + les autres naviguent
- Mob [strong-style] tournant: 👥5~10 ; les mobbers donnent des idées 💡 le navigator décide 🔀 le driver tape ⌨️, on change les roles toutes les X minutes [mobtime]
- Fishbowl: 👥5+ ; [Définition fishbowl] pareil ⬆️ en remplaçant le timer par des chaises 🪑🪑
- Randori: chaque personne prend le clavier pendant 5 minutes
- Demo: 1 personne fait une démo sur un [kata] (exercice de programmation) + les autres donnent du feedback

## Contraintes
- TDD: [Test Driven Development] ; nous faisons du TDD par défaut ; ce n'est pas une obligation
- TCR: [Définition `test && commit || revert`]
- TCRDD: [TCR + TDD]

## Langage
Tout langage est accepté, à 2 conditions:
- au moins une personne connait ce langage
- quelqu'un a [un environnement de prêt]

## Orientation
Au cours de la session, on invite chaque personne à répondre aux questions:
- comment ça va ?
- qu'est-ce qu'on pourrait changer pour que tu partes content-e de la session ?

## Nous ne sommes pas télépathes
Si vous ne dites pas que vous ne comprenez pas, on ne peut pas le savoir ;
il n'y a donc **pas de questions stupides**

## Méthode de vote
- nous utilisons [un site pour voter] (ou [un autre])
- points = nombre de sujets divisé 2 arrondis à l'entier inférieur
- ex: sujets = 5, points = 2 ⇒ 2 votes, à 1 et 2 points

## Historique
Si vous voulez en savoir plus, vous pouvez aller lire [l'histoire du dojo]

[kata]: https://web.archive.org/web/20040423023001/http://www.pragprog.com/pragdave/Practices/CodeKata.rdoc
[strong-style]: https://llewellynfalco.blogspot.com/2014/06/llewellyns-strong-style-pairing.html
[mobtime]: https://mobtime.hadrienmp.fr/
[Définition fishbowl]: https://en.wikipedia.org/wiki/Fishbowl_%28conversation%29
[Test Driven Development]: https://fr.wikipedia.org/wiki/Test_Driven_Development
[Définition `test && commit || revert`]: https://medium.com/@kentbeck_7670/test-commit-revert-870bbd756864
[TCR + TDD]: https://git-gamble.is-cool.dev/theory.html#tcrdd
[un environnement de prêt]: https://nix-sandboxes.is-cool.dev
[un site pour voter]: https://dojo-vote.is-cool.dev
[un autre]: https://emmanuelpaatz.com/dojosurvey
[l'histoire du dojo]: https://github.com/dojo-developpement-paris/dojo-developpement-paris.github.io/blob/main/history.md
