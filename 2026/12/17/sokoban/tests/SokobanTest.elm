module SokobanTest exposing (suite)

import Dict
import Expect
import Main exposing (Msg(..), ObjectType(..), convertToString, update)
import Test exposing (Test, describe, test)


suite : Test
suite =
    describe "sokoban"
        [ describe "convertToString"
            [ test "mur" <|
                \_ ->
                    Expect.equal (convertToString Mur) "#"
            , test "caisse" <|
                \_ ->
                    Expect.equal (convertToString Caisse) "$"
            , test "bonhomme" <|
                \_ ->
                    Expect.equal (convertToString Bonhomme) "@"
            , test "cible" <|
                \_ ->
                    Expect.equal (convertToString Cible) "."
            ]
        , describe "bouge"
            [ test "bouge a gauche" <|
                \_ ->
                    Expect.equal
                        (Tuple.first <| update ToTheLeft (Dict.fromList [ ( ( 3, 3 ), Bonhomme ) ]))
                        (Dict.fromList [ ( ( 2, 3 ), Bonhomme ) ])
            , test "bouge a droite" <|
                \_ ->
                    Expect.equal
                        (Tuple.first <| update ToTheRight (Dict.fromList [ ( ( 3, 3 ), Bonhomme ) ]))
                        (Dict.fromList [ ( ( 4, 3 ), Bonhomme ) ])
            , test "bouge pas" <|
                \_ ->
                    Expect.equal
                        (Tuple.first <| update ToTheLeft (Dict.fromList [ ( ( 1, 0 ), Mur ) ]))
                        (Dict.fromList [ ( ( 1, 0 ), Mur ) ])
            , test "bouge a gauche avec un mur" <|
                \_ ->
                    Expect.equal
                        (Tuple.first <| update ToTheLeft (Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 3, 3 ), Bonhomme ) ]))
                        (Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 2, 3 ), Bonhomme ) ])
            , test "bouge a gauche avec un mur encore" <|
                \_ ->
                    Expect.equal
                        (Tuple.first <| update ToTheLeft (Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 4, 3 ), Bonhomme ) ]))
                        (Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 3, 3 ), Bonhomme ) ])
            , test "bloquer par un mur" <|
                \_ ->
                    Expect.equal
                        (Tuple.first <| update ToTheLeft (Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 2, 0 ), Bonhomme ) ]))
                        (Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 2, 0 ), Bonhomme ) ])
            ]
        ]
