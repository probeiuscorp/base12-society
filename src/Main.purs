module Main where

import Prelude

import Effect (Effect)
import Halogen as H
import Halogen.Aff as HA
import Halogen.HTML as HH
import Halogen.HTML.Events as HE
import Halogen.VDom.Driver (runUI)
import Halogen.Hooks as Hooks
import Data.Tuple.Nested ((/\))

main :: Effect Unit
main = HA.runHalogenAff do
  body <- HA.awaitBody
  runUI component unit body

data Action = Increment | Decrement

component = Hooks.component \_ _ -> Hooks.do
  count /\ countId <- Hooks.useState 0
  Hooks.pure do
    HH.div_
      [ HH.button
        [ HE.onClick \_ -> Hooks.modify_ countId (_ + 1) ]
        [ HH.text $ show count ]
      , HH.button
        [ HE.onClick \_ -> Hooks.modify_ countId (_ - 1) ]
        [ HH.text $ show count ]
      ]
