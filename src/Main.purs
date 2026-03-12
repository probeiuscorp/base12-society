module Main where

import Prelude

import Data.Array (zip, range)
import Data.Char (fromCharCode)
import Data.Maybe (fromJust)
import Data.String (Pattern(..), split)
import Data.String.CodeUnits (singleton, fromCharArray)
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

-- data Base12Digit
--   = Zero | Ont | Dan | Kip
--   | Quen | Nohv | Lon | Bjor
--   | Yun | Vin | Stug | Vel
-- showBase12String = map
showBase12String = unsafePartial $
  fromCharArray <<< map (fromJust <<< fromCharCode <<< (_ + 0xE000))

main :: Effect Unit
main = HA.runHalogenAff do
  body <- HA.awaitBody
  runUI component unit body

data Action = Increment | Decrement

component = Hooks.component \_ _ -> Hooks.do
  Hooks.pure do
    HH.div [cn "split-symbols-and-action"] [
      renderSymbols,
      renderExposition
    ]

symbols = [{
    name: "Zero", transcription: "zi.ɹoʊ"
  }, {
    name: "Ont", transcription: "ɑnt"
  }, {
    name: "Dan", transcription: "dɛən"
  }, {
    name: "Kip", transcription: "kɪp"
  }, {
    name: "Quen", transcription: "kwɛn"
  }, {
    name: "Nohv", transcription: "noʊv"
  }, {
    name: "Lon", transcription: "lɑn"
  }, {
    name: "Bjor", transcription: "bjɔɹ"
  }, {
    name: "Yun", transcription: "jun"
  }, {
    name: "Vin", transcription: "vɪn"
  }, {
    name: "Stug", transcription: "stəg"
  }, {
    name: "Vel", transcription: "vɛl"
  }]
renderSymbols = HH.div [cn "symbols"] $
  zip (range 0 11) symbols
    <#> \(Tuple i {name, transcription}) ->
      HH.div [cn "symbol-container"] [
        HH.div [cn "glyph-container"] [
          unsafePartial $
            HH.text $ singleton $ fromJust $ fromCharCode $ 0xE000 + i
        ],
        HH.div [cn "symbol-name-container"] [
          HH.text name
        ],
        HH.div [cn "symbol-transcription-container"] [
          HH.text $ "/" <> transcription <> "/"
        ]
      ]

renderExposition = HH.div [cn "exposition"] [
  renderSection [HH.text "What is this?"] [
    HH.text "It is the year",
    HH.text $ showBase12String [1, 2, 0, 10],
    HH.details [] [
      HH.summary_ [
        HH.text "Psst... unfamiliar with alternative base notations like binary or hexadecimal?"
      ],
      HH.p_ [
        HH.text "An explanation for alternative base notation"
      ]
    ]
  ],
  renderSection [HH.text "Get involved!"] [],
  renderSection [HH.text "Unconvinced?"] [
    HH.ul [] [
      HH.li_ [
        HH.text "There are ",
        HH.text $ showBase12String [1, 0, 0, 0],
        HH.text " (or 1728) items in a full Minecraft chest"
      ]
    ]
  ],
  renderSection [HH.text "Deep dive: zooming axes in different bases"] []
  ]
  where
    renderSection title body =
      HH.div [cn "section-box"] [
        HH.div [cn "section-header"] title,
        HH.div [cn "section-body"] body
      ]
