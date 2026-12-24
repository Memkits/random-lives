
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {} $ :default
    {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
  :files $ {}
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'GridSettings $ %{} 'CodeEntry
          :code $ quote $ defstruct GridSettings (:size Number) (:unit Number) (:gap Number) (:interval Number)
          :schema $ quote StructDef
        'detect-dev?! $ %{} 'CodeEntry
          :code $ quote $ defn detect-dev?! ()
            cond
                calcit.js/exists? js/window
                , true
              (calcit.js/exists? js/process)
                not= |true $ .unwrap-or (get-env |release) |false
              true true
          :schema $ quote $ Fn (-> Bool) (:features :io :js-ffi)
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev? (detect-dev?!)
          :schema $ quote Bool
        'grid-settings $ %{} 'CodeEntry
          :code $ quote $ def grid-settings
            GridSettings :size (read-grid-size!) :unit 8 :gap 1 :interval 400
          :schema $ quote GridSettings
        'read-grid-size! $ %{} 'CodeEntry
          :code $ quote $ defn read-grid-size! ()
            match
              shared/search-params-get
                shared/search-params-create $ .-search $ browser/location-host
                , |size
              (:none) 60
              (:some raw)
                decode-map-as (js/parseInt raw) 'Number
          :schema $ quote $ Fn (-> Number) (:features :js-ffi)
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:cdn-url |http://cdn.tiye.me/phlox-workflow/) (:title |Phlox) (:icon |http://cdn.tiye.me/logo/quamolit.png) (:storage-key |phlox-workflow)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config $ :require (js-ffi.shared :as shared) (js-ffi.browser :as browser)
    'app.container $ %{} 'FileEntry
      :defs $ {}
        '*rule-display $ %{} 'CodeEntry
          :code $ quote $ defref *rule-display
            RuleDisplay :rule ([]) :text |
          :schema $ quote $ Ref RuleDisplay
        'RuleDisplay $ %{} 'CodeEntry
          :code $ quote $ defstruct RuleDisplay
            :rule $ List Bool
            :text String
          :schema $ quote StructDef
        'RuleStyleValue $ %{} 'CodeEntry
          :code $ quote $ defunion RuleStyleValue Number String
          :schema $ quote UnionDef
        'button-of-dark $ %{} 'CodeEntry
          :code $ quote $ def button-of-dark
            comp-button $ assert-type
              {} (:text "|Dark Grids")
                :position $ [] 10 220
                :on $ {} $ :pointertap
                  fn (e d!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    d! (phlox.schema/PhloxOp :op :dark-grid None) None
              Map Tag phlox.schema/PhloxPropValue
          :schema $ quote phlox.schema/PhloxElement
        'button-of-generate $ %{} 'CodeEntry
          :code $ quote $ def button-of-generate
            comp-button $ assert-type
              {} (:text "|Random Rule")
                :position $ [] 10 80
                :on $ {} $ :pointertap
                  fn (e d!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    d! (phlox.schema/PhloxOp :op :random-rule None) None
              Map Tag phlox.schema/PhloxPropValue
          :schema $ quote phlox.schema/PhloxElement
        'button-of-random $ %{} 'CodeEntry
          :code $ quote $ def button-of-random
            comp-button $ assert-type
              {} (:text "|Random Grids")
                :position $ [] 10 180
                :on $ {} $ :pointertap
                  fn (e d!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    d! (phlox.schema/PhloxOp :op :random-grid None) None
              Map Tag phlox.schema/PhloxPropValue
          :schema $ quote phlox.schema/PhloxElement
        'button-of-rule $ %{} 'CodeEntry
          :code $ quote $ def button-of-rule
            comp-button $ assert-type
              {} (:text "|Load rule")
                :position $ [] 10 38
                :on $ {} $ :pointertap
                  fn (e d!)
                    fn-type $ Fn phlox.schema/PhloxPropValue phlox.schema/PhloxDispatch (-> Unit) (:features :io :js-ffi :state)
                    request-text! e
                      assert-type
                        {} $ :textarea? true
                        Map Tag phlox.schema/PhloxPropValue
                      fn (code)
                        d!
                          phlox.schema/PhloxOp :op :set-rule-code $ Some code
                          , None
                        , &unit
              Map Tag phlox.schema/PhloxPropValue
          :schema $ quote phlox.schema/PhloxElement
        'cached-rule-text! $ %{} 'CodeEntry
          :code $ quote $ defn cached-rule-text! (rule)
            let
                cached @*rule-display
              if
                = rule $ :rule cached
                :text cached
                let
                    value $ display-rule rule
                  reset! *rule-display $ RuleDisplay :rule rule :text value
                  , value
          :schema $ quote $ Fn (List Bool) (-> String) (:features :state)
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defn comp-container (store)
            let
                rule-text $ cached-rule-text! $ :rule store
              container ({})
                text $ {}
                  :text $ .slice rule-text 0 $ Some
                    / (.len rule-text) 2
                  :position $ [] 10 10
                  :style style-code
                text $ {}
                  :text $ .slice rule-text $ / (.len rule-text) 2
                  :position $ [] 10 20
                  :style style-code
                , button-of-generate button-of-random button-of-dark button-of-rule $ comp-grid $ :grid store
          :schema $ quote $ Fn schema/Store (-> phlox.schema/PhloxElement) (:features :state)
        'comp-grid $ %{} 'CodeEntry
          :code $ quote $ defn comp-grid (grid)
            container
              {} $ :position $ [] 150 40
              , & $ let
                  size $ :size grid-settings
                  unit $ :unit grid-settings
                  gap $ :gap grid-settings
                -> row-template $ map $ fn (i)
                  container
                    {} $ :position $ [] 0
                      * i $ + unit gap
                    , & $ -> row-template $ map
                      fn (j)
                        rect $ {}
                          :position $ []
                            * j $ + unit gap
                            , 0
                          :size $ [] unit unit
                          :fill $ if (read-grid-with-size i j grid size) (hslx 0 0 90) (hslx 0 0 20)
          :schema $ quote $ Fn
            List $ List Bool
            -> phlox.schema/PhloxElement
        'display-rule $ %{} 'CodeEntry
          :code $ quote $ defn display-rule (rule)
            -> rule
              map $ fn (x) (if x |1 |_)
              join-string |
          :schema $ quote $ Fn (List Bool) (-> String)
        'generate-dark-grid! $ %{} 'CodeEntry
          :code $ quote $ defn generate-dark-grid! ()
            let
                size $ :size grid-settings
              -> (range size)
                map $ fn (i)
                  -> (range size)
                    map $ fn (j)
                      <
                        +
                          abs $ - i $ / size 2
                          abs $ - j $ / size 2
                        , 4
          :schema $ quote $ Fn
            -> $ List $ List Bool
        'generate-grid! $ %{} 'CodeEntry
          :code $ quote $ defn generate-grid! ()
            let
                size $ :size grid-settings
              -> (range size)
                map $ fn (i)
                  -> (range size)
                    map $ fn (j)
                      >
                        decode-map-as (js/Math.random) 'Number
                        , 0.5
          :schema $ quote $ Fn
            -> $ List $ List Bool
            :features :js-ffi
        'generate-rule! $ %{} 'CodeEntry
          :code $ quote $ defn generate-rule! ()
            ->
              repeat false $ pow 2 9
              map $ fn (x)
                >=
                  decode-map-as (js/Math.random) 'Number
                  , 0.5
          :schema $ quote $ Fn
            -> $ List Bool
            :features :js-ffi
        'parse-rule $ %{} 'CodeEntry
          :code $ quote $ defn parse-rule (code)
            let
                code $ trim code
              if
                = (pow 2 9) (.len code)
                read-rule code
                do
                  dbg $ .len code
                  raise "|invalid length"
          :schema $ quote $ Fn String
            -> $ List Bool
        'read-grid $ %{} 'CodeEntry
          :code $ quote $ defn read-grid (i j grid)
            read-grid-with-size i j grid $ :size grid-settings
          :schema $ quote $ Fn Number Number
            List $ List Bool
            -> Bool
        'read-grid-with-size $ %{} 'CodeEntry
          :code $ quote $ defn read-grid-with-size (i j grid size)
            let
                length $ .len grid
                row $ cond
                    >= i $ .len grid
                    .unwrap-or (nth grid 0) ([])
                  (< i 0)
                    .unwrap-or
                      nth grid $ dec $ .len grid
                      []
                  true $ .unwrap-or (nth grid i) ([])
              cond
                  >= j $ .len row
                  .unwrap-or (nth row 0) false
                (< j 0)
                  .unwrap-or
                    nth row $ dec $ .len row
                    , false
                true $ .unwrap-or (nth row j) false
          :schema $ quote $ Fn Number Number
            List $ List Bool
            , Number (-> Bool)
        'read-rule $ %{} 'CodeEntry
          :code $ quote $ defn read-rule (code)
            map (split code |)
              fn (x) (= x |1)
          :schema $ quote $ Fn String
            -> $ List Bool
        'row-template $ %{} 'CodeEntry
          :code $ quote $ def row-template
            range $ :size grid-settings
          :schema $ quote $ List Number
        'style-code $ %{} 'CodeEntry
          :code $ quote $ def style-code
            {}
              :fill $ hslx 240 80 80
              :font-family |Monaco
              :font-size 8
          :schema $ quote $ Map Tag RuleStyleValue
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.container $ :require
          phlox.core :refer $ hslx rect text container
          phlox.comp.button :refer $ comp-button
          app.config :refer $ grid-settings
          phlox.input :refer $ request-text!
          app.schema :as schema
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*loop $ %{} 'CodeEntry
          :code $ quote $ defref *loop 0
          :schema $ quote $ Ref Number
        '*store $ %{} 'CodeEntry
          :code $ quote $ defref *store schema/store
          :schema $ quote $ Ref schema/Store
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            reset! *store $ updater @*store op
            render! (comp-container @*store) dispatch-phlox! $ {}
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'dispatch-phlox! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch-phlox! (op)
            match op
              (:op tag payload)
                match tag
                  :dark-grid $ dispatch! $ schema/Op :set-grid (app.container/generate-dark-grid!)
                  :random-rule $ dispatch! $ schema/Op :set-rule (app.container/generate-rule!)
                  :random-grid $ dispatch! $ schema/Op :set-grid (app.container/generate-grid!)
                  :set-rule-code $ match payload
                    (:some v)
                      match v
                        (String code)
                          dispatch! $ schema/Op :set-rule $ app.container/parse-rule code
                        _ &unit
                    (:none) &unit
                  _ &unit
              (:states _ _) &unit
          :schema $ quote $ Fn phlox.schema/PhloxOp (-> Unit) (:features :io :js-ffi :state)
        'iterate-next-cell $ %{} 'CodeEntry
          :code $ quote $ defn iterate-next-cell (i j grid rule)
            let
                v1 $ read-grid (dec i) (dec j) grid
                v2 $ read-grid (dec i) j grid
                v3 $ read-grid (dec i) (inc j) grid
                v4 $ read-grid i (dec j) grid
                v5 $ read-grid i j grid
                v6 $ read-grid i (inc j) grid
                v7 $ read-grid (inc i) (dec j) grid
                v8 $ read-grid (inc i) j grid
                v9 $ read-grid (inc i) (inc j) grid
                pos $ +
                  * (if v1 1 0) (pow 2 8)
                  * (if v2 1 0) (pow 2 7)
                  * (if v3 1 0) (pow 2 6)
                  * (if v4 1 0) (pow 2 5)
                  * (if v5 1 0) (pow 2 4)
                  * (if v6 1 0) (pow 2 3)
                  * (if v7 1 0) (pow 2 2)
                  * (if v8 1 0) (pow 2 1)
                  * (if v9 1 0) (pow 2 0)
              ; echo |pos pos
              .unwrap-or (nth rule pos) false
          :schema $ quote $ Fn Number Number
            List $ List Bool
            List Bool
            -> Bool
        'load-global-fonts $ %{} 'CodeEntry
          :code $ quote $ defn load-global-fonts ()
            let
                font-j $ ffi-load-font $ calcit.js/new FontFaceObserver "|Josefin Sans"
                font-h $ ffi-load-font $ calcit.js/new FontFaceObserver |Hind
              js-cast
                js/Promise.all $ calcit.js/to-js-data $ [] font-j font-h
                , 'phlox.core/PromiseHost
          :schema $ quote $ Fn (-> phlox.core/PromiseHost) (:features :js-ffi)
        'loop-trigger! $ %{} 'CodeEntry
          :code $ quote $ defn loop-trigger! ()
            let
                grid $ :grid @*store
                rule $ :rule @*store
              dispatch! $ schema/Op :set-grid $ -> row-template
                map $ fn (i)
                  -> row-template $ map $ fn (j) (iterate-next-cell i j grid rule)
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            .!then (load-global-fonts)
              fn (fonts)
                fn-type $ Fn JsObject (-> Unit) (:features :io :js-ffi :state)
                render! (comp-container @*store) dispatch-phlox! $ {}
                , &unit
            reset! *loop $ js-ffi.contract/expect-number |setInterval $ js/Number
              js/setInterval loop-trigger! $ :interval grid-settings
            println "|App Started"
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (browser/clear-interval! @*loop)
            reset! *loop $ js-ffi.contract/expect-number |setInterval $ js/Number
              js/setInterval loop-trigger! $ :interval grid-settings
            println "|Code updated"
            render! (comp-container @*store) dispatch-phlox! $ {} $ :swap? true
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'row-template $ %{} 'CodeEntry
          :code $ quote $ def row-template
            range $ :size grid-settings
          :schema $ quote $ List Number
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          phlox.core :refer $ render! ffi-load-font
          app.container :refer $ comp-container read-grid
          app.schema :as schema
          app.config :refer $ dev? grid-settings
          app.updater :refer $ updater
          |fontfaceobserver-es :default FontFaceObserver
          js-ffi.browser :as browser
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :set-rule $ List Bool
            :set-grid $ List $ List Bool
            :hydrate-storage app.schema/Store
          :schema $ quote EnumDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store
            :rule $ List Bool
            :grid $ List $ List Bool
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :rule
              repeat false $ pow 2 9
              , :grid $ let
                  size $ :size grid-settings
                repeat (repeat false size) size
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema $ :require
          app.config :refer $ grid-settings
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op)
            match op
              (:set-rule rule) (assoc store :rule rule)
              (:set-grid grid) (assoc store :grid grid)
              (:hydrate-storage data) data
          :schema $ quote $ Fn app.schema/Store app.schema/Op (-> app.schema/Store)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater
