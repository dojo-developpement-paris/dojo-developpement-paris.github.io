module Main (main) where

import Test.Hspec

main :: IO ()
main =
    hspec $ do
        describe "Calcul ratio prime" $ do
            it "initialement 1" $ do
                ratioPrime [] `shouldBe` 1.0

            it "-5% au bout d'un an sans accident" $ do
                ratioPrime [SansAccident] `shouldBe` 0.95

            it "-10% au bout de deux ans sans accident" $ do
                ratioPrime [SansAccident, SansAccident] `shouldBe` 0.9

            it "+25% si accident" $ do
                ratioPrime [AvecAccident] `shouldBe` 1.25

            it "+56% si 2 accidents dès la première année" $ do
                ratioPrime [AvecAccident, AvecAccident] `shouldBe` 1.56

            it "-19% après 4 ans sans accident" $ do
                ratioPrime [SansAccident, SansAccident, SansAccident, SansAccident] `shouldBe` 0.80

            it "-24% après 5 ans sans accident" $ do
                ratioPrime [SansAccident, SansAccident, SansAccident, SansAccident, SansAccident] `shouldBe` 0.76

            it "-50% après 13 ans sans accident" $ do
                ratioPrime (replicate 13 SansAccident) `shouldBe` 0.50

            it "+200% avec 50 accidents dès la première année" $ do
                ratioPrime (replicate 50 AvecAccident) `shouldBe` 3.0

            it "ignore 1 accident après le bonus maximum 2 fois" $ do
                ratioPrime
                    ( AvecAccident
                        : replicate 15 SansAccident
                    )
                    `shouldBe` 0.50

data Évènement = SansAccident | AvecAccident
type Historique = [Évènement]

ratioPrime :: Historique -> Double
ratioPrime [] = 1.0
ratioPrime
    ( AvecAccident
            : SansAccident
            : SansAccident
            : suivants
        ) | ratioPrime suivants == 0.5 = 0.5
ratioPrime (SansAccident : suivants) =
    max (min (tronquer (ratioPrime suivants * 0.95)) 3.0) 0.5
ratioPrime (AvecAccident : suivants) =
    max (min (tronquer (ratioPrime suivants * 1.25)) 3.0) 0.5

tronquer :: Double -> Double
tronquer n = fromInteger (floor (n * 100)) / 100
