module Main where

import Prelude

import Data.Array (zip, range)
import Data.Char (fromCharCode)
import Data.Maybe (fromJust)
import Data.String (Pattern(..), split)
import Data.String.CodeUnits (singleton)
import Data.Tuple (Tuple(Tuple))
import Data.Tuple.Nested ((/\))
import Effect (Effect)
import Halogen as H
import Halogen.Aff as HA
import Halogen.HTML as HH
import Halogen.HTML.Events as HE
import Halogen.HTML.Properties as HP
import Halogen.Hooks as Hooks
import Halogen.VDom.Driver (runUI)
import Partial.Unsafe (unsafePartial)

cn str = HP.classes $ HH.ClassName <$> split (Pattern " ") str

main :: Effect Unit
main = HA.runHalogenAff do
  body <- HA.awaitBody
  runUI component unit body

data Action = Increment | Decrement

component = Hooks.component \_ _ -> Hooks.do
  count /\ countId <- Hooks.useState 0
  Hooks.pure do
    HH.div_
      [ renderSymbols
      , HH.button
        [ HE.onClick \_ -> Hooks.modify_ countId (_ + 1) ]
        [ HH.text $ show count ]
      , HH.button
        [ HE.onClick \_ -> Hooks.modify_ countId (_ - 1) ]
        [ HH.text $ show count ]
      ]

renderSymbols = HH.div [cn "symbols"] $
  zip (range 0 11) ["Zero", "Ont", "Dan", "Kip", "Quen", "Nohv", "Lon", "Bjor", "Yun", "Vin", "Stug", "Vel"]
    <#> \(Tuple i name) ->
      HH.div [cn "symbol-container"] [
        HH.div [cn "glyph-container"] [
          unsafePartial $
            HH.text $ singleton $ fromJust $ fromCharCode $ 0xE000 + i
        ],
        HH.div [cn "symbol-name-container"] [
          HH.text name
        ]
      ]
