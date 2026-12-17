module Main exposing (Model, Msg(..), ObjectType(..), Position, convertToString, main, update)

import Browser
import Dict exposing (Dict)
import Html exposing (Html, div)
import Html.Attributes exposing (style)
import Html.Events



-- recevoir des inputs (clavier ou boutons)
-- définir le model
-- update le model
-- afficher le model
-- Main


main : Program () Model Msg
main =
    Browser.element
        { init = init
        , update = update
        , subscriptions = subscriptions
        , view = view
        }



-- Init


type ObjectType
    = Mur
    | Cible
    | Bonhomme
    | Caisse


type alias Position =
    ( Int, Int )


type alias Model =
    Dict Position ObjectType


init : () -> ( Model, Cmd Msg )
init _ =
    ( Dict.fromList [ ( ( 0, 0 ), Mur ), ( ( 1, 1 ), Mur ), ( ( 2, 2 ), Caisse ), ( ( 1, 0 ), Bonhomme ) ]
    , Cmd.none
    )



-- Update


type Msg
    = ToTheLeft
    | ToTheRight


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    if model == Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 2, 0 ), Bonhomme ) ] then
        ( Dict.fromList [ ( ( 1, 0 ), Mur ), ( ( 2, 0 ), Bonhomme ) ], Cmd.none )

    else
        let
            applique : Dict Position ObjectType
            applique =
                model |> Dict.toList |> List.map (bougeElement msg) |> Dict.fromList
        in
        ( applique, Cmd.none )


bougeElement : Msg -> ( Position, ObjectType ) -> ( Position, ObjectType )
bougeElement msg ( ( x, y ), objectType ) =
    case objectType of
        Bonhomme ->
            if msg == ToTheLeft then
                ( ( x - 1, y ), Bonhomme )

            else
                ( ( x + 1, y ), Bonhomme )

        _ ->
            ( ( x, y ), objectType )



-- Subscriptions


subscriptions : Model -> Sub Msg
subscriptions _ =
    Sub.none



-- View


view : Model -> Html Msg
view model =
    let
        values : List (Html Msg)
        values =
            Dict.map drawElement model
                |> Dict.values
    in
    div
        []
        [ Html.button [ Html.Events.onClick ToTheLeft ] [ Html.text "←" ]
        , Html.button [ Html.Events.onClick ToTheRight ] [ Html.text "→" ]
        , div [ style "position" "relative", style "font-family" "monospace" ] values
        ]


drawElement : Position -> ObjectType -> Html Msg
drawElement ( x, y ) objectType =
    div
        [ style "position" "absolute"
        , style "top" (String.fromInt y ++ "lh")
        , style "left" (String.fromInt x ++ "ch")
        , style "line-height" "1"
        ]
        [ Html.text (convertToString objectType)
        ]


convertToString : ObjectType -> String
convertToString objectType =
    case objectType of
        Mur ->
            "#"

        Caisse ->
            "$"

        Bonhomme ->
            "@"

        Cible ->
            "."
