
{}
  :about "|Machine-generated snapshot. Do not edit directly — changes will be overwritten. Use `calcit query` to inspect and `calcit edit`/`calcit tree` to modify. Run `calcit docs agents --contract` before mutations; use `--full` for first orientation or changed contract digest. Manual edits must follow format and schema conventions, then run `calcit edit format`."
  :package |app
  :entries $ {}
    :cli $ {} (:init-fn 'app.cli/main!) (:reload-fn 'app.cli/reload!) (:target :node)
      :modules $ []
    :default $ {} (:init-fn 'app.main/main!) (:reload-fn 'app.main/reload!) (:target :browser)
      :modules $ []
      :type-slots $ {} $ :dispatch-op 'app.schema/Op
    :test $ {} (:init-fn 'app.test/main!) (:reload-fn 'app.test/reload!) (:target :node)
      :modules $ []
  :files $ {}
    'app.cli $ %{} 'FileEntry
      :defs $ {}
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            match (argv-at 2)
              (:some entry-path)
                if (file-exists? entry-path)
                  let[] (ret logs)
                    run-program $ read-text! entry-path
                    println logs
                  do (println entry-path "|does not exist") (exit! 1)
              (:none)
                do (println "|No file name") (exit! 1)
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (println |TODO)
          :schema $ quote $ Fn (-> Unit) (:features :io)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.cli $ :require
          app.program :refer $ run-program
          js-ffi.node :refer $ argv-at file-exists? read-text! exit!
    'app.comp.container $ %{} 'FileEntry
      :defs $ {}
        'CodeareaFnHost $ %{} 'CodeEntry
          :code $ quote $ deftrait CodeareaFnHost
            .call $ Fn CodeareaFnHost (JsNullish JsObject) js-ffi.browser/DomElementHost $ -> JsValue
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'comp-container $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-container (reel on-control)
            let
                store $ :store reel
                states $ :states store
              div
                {} $ :style $ .merge ui/global ui/fullscreen
                div
                  {} $ :style $ {} (:padding 80)
                    :background-color $ hsl 200 80 70
                    :color :white
                  div
                    {} $ :style $ {} (:margin :auto) (:max-width 960)
                    div ({})
                      <> "|九章编程" $ {} (:font-size 40) (:font-family ui/font-fancy)
                      respo.comp.space/space-x 8
                      <> "|(The Nine Chapters on the Mathematical Art)" $ {} (:font-size 18) (:font-family ui/font-fancy) (:font-weight 300)
                    div
                      {} $ :style $ {} (:width |60%)
                      <> jiuzhang-quote
                      <> "|(This is toy project.)"
                div
                  {} $ :style $ {} (:margin :auto) (:max-width 960) (:padding "|40px 0")
                  comp-runner (>> states :variables) "|名也" $ include-text |tests/variables.cirru
                  comp-runner (>> states :data) "|列置者" $ include-text |tests/data.cirru
                  comp-runner (>> states :fn) "|术曰" $ include-text |tests/fn.cirru
                  comp-runner (>> states :if) "|若语句" $ include-text |tests/if.cirru
                  comp-runner (>> states :math) "|算术" $ include-text |tests/math.cirru
                  comp-runner (>> states :fibo) "|菲氏数" $ include-text |tests/fibo.cirru
                  comp-runner (>> states :list) "|取数于列" $ include-text |tests/list.cirru
                  comp-runner (>> states :native-api) "|用平台之函数" $ include-text |tests/native-api.cirru
                div
                  {} $ :style $ {} (:padding 80)
                    :background-color $ hsl 200 80 70
                    :color :white
                  div
                    {} $ :style $ {} (:margin :auto) (:max-width 960)
                    div
                      {} $ :style $ {}
                      comp-md-safe "|Find source code and get CLI usages on [GitHub](https://github.com/Cirru/jiuzhang-lang)."
                    div
                      {} $ :style $ {}
                      comp-md-safe "|Based on toolchains from [Cirru Project](https://github.com/Cirru/)."
                if dev?
                  Some $ comp-typed-reel (>> states :reel) reel ({}) on-control
                  , None
          :schema $ quote $ Fn (reel.typed/State app.schema/Op app.schema/Store)
            Fn reel.typed/Control (-> Unit) (:features :io :state)
            -> respo.schema/Component
            :features :io :js-ffi :state
        'comp-md-safe $ %{} 'CodeEntry
          :code $ quote $ defn comp-md-safe (text)
            comp-md text $ {}
          :schema $ quote $ Fn String (-> respo.schema/Component) (:features :io :state)
        'comp-runner $ %{} 'CodeEntry
          :code $ quote $ defcomp comp-runner (states title code0)
            let
                state-branch $ decode-map-as states $ Map Dynamic Dynamic
                cursor $ match (&map:get state-branch :cursor)
                  (:some v)
                    decode-map-as v $ List respo.schema/CoordKey
                  (:none) ([])
                raw-state $ match (&map:get state-branch :data)
                  (:some v)
                    decode-map-as v $ Map Tag String
                  (:none)
                    {} (:code code0) (:result "|按 \"点击按钮运行\"") (:error |)
                code $
                  &map:get raw-state :code
                  , .unwrap-or code0
                error $
                  &map:get raw-state :error
                  , .unwrap-or |
                result $
                  &map:get raw-state :result
                  , .unwrap-or |
                state $ {} (:code code) (:result result) (:error error)
              [] (effect-codearea)
                div
                  {} $ :style $ {} (:margin "|80px 0")
                    :background-color $ hsl 0 0 98
                    :padding |16px
                  div ({}) (<> title)
                  respo.comp.space/space-y 8
                  div
                    {} $ :style ui/row
                    textarea $ {} (:value code) (:class-name |source-code) (:placeholder |Content)
                      :style $ .merge ui/expand ui/textarea $ {} (:font-family ui/font-code) (:min-height 320)
                        :border $ str "|1px solid " $ hsl 0 0 93
                        :background-color :white
                      :on-input $ fn (e d!)
                        fn-type $ Fn respo.schema/RespoEvent
                          Fn app.schema/Op $ -> Unit
                          -> Unit
                          :features :js-ffi
                        d! $ app.schema/Op :states cursor $ assoc state :code
                          match
                            js-nullish->option $ :value e
                            (:some value)
                              match value
                                (String s) s
                                (Number n) (to-string n)
                                (Bool b) (to-string b)
                                _ |
                            (:none) |
                    respo.comp.space/space-x 16
                    div
                      {} $ :style ui/expand
                      div
                        {} $ :style $ {} (:padding 0)
                        a $ {} (:inner-text "|运行") (:style ui/link)
                          :on-click $ fn (e d!)
                            match
                              try-js $ run-program code
                              (:ok pair)
                                let[] (ret out) pair (println |Result: ret)
                                  d! $ app.schema/Op :states cursor $ .merge state
                                    {} (:result out) (:error |)
                              (:err err)
                                d! $ app.schema/Op :states cursor $ .merge state
                                  {} (:result |) (:error err)
                        if (not= code code0)
                          Some $ a $ {} (:inner-text "|重置") (:style ui/link)
                            :on-click $ fn (e d!)
                              d! $ app.schema/Op :states cursor $ .merge state
                                {} (:code code0) (:result |) (:error |)
                          , None
                      if (blank? error) None $ Some $ pre
                        {}
                          :style $ {} (:background-color :transparent) (:color :red)
                          :inner-text error
                      pre $ {}
                        :style $ {} $ :background-color :transparent
                        :inner-text result
          :schema $ quote $ Fn Branch String String (-> respo.schema/Component) (:generics Branch) (:features :io :js-ffi :state) (:open :decode)
        'effect-codearea $ %{} 'CodeEntry
          :code $ quote $ defeffect effect-codearea () (action el)
            update-codearea! (decode-map-as action 'Tag) (element-host el)
          :schema $ quote $ Fn (-> respo.schema/Effect)
        'inline $ %{} 'CodeEntry
          :code $ quote $ defmacro inline (path)
            quasiquote $ include-text ~path
          :schema $ quote $ Macro (Expr String)
            -> $ Expr String
        'jiuzhang-quote $ %{} 'CodeEntry
          :code $ quote $ def jiuzhang-quote "|昔在包犧氏始畫八卦，以通神明之德，以類萬物之情，作九九之術以合六爻之變。暨於黃帝神而化之，引而伸之，於是建曆紀，協律呂，用稽道原，然後兩儀四象精微之氣可得而效焉。記稱隸首作數，其詳未之聞也。按周公制禮而有九數，九數之流，則九章是矣。"
          :schema $ quote String
        'update-codearea! $ %{} 'CodeEntry
          :code $ quote $ defn update-codearea! (action el)
            match (element-query-selector el |.source-code)
              (:some area)
                cond
                    = action :mount
                    match
                      js-value:as-callable $ js-value:from codearea
                      (:some _f)
                        do
                          .call (js-cast codearea 'CodeareaFnHost) js/undefined area
                          , &unit
                      (:none) (raise "|Invalid codearea host export")
                  (= action :unmount)
                    match
                      js-value:as-callable $ js-value:from teardownCodearea
                      (:some _f)
                        do
                          .call (js-cast teardownCodearea 'CodeareaFnHost) js/undefined area
                          , &unit
                      (:none) (raise "|Invalid codearea host export")
                  true &unit
              (:none) &unit
            , &unit
          :schema $ quote $ Fn Tag js-ffi.browser/DomElementHost (-> Unit) (:features :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.comp.container $ :require
          respo.util.format :refer $ hsl
          respo-ui.core :as ui
          respo.core :refer $ defcomp defeffect >> <> div button textarea span input pre a
          respo.comp.space :refer $ =<
          reel.comp.reel :refer $ comp-typed-reel
          respo-md.comp.md :refer $ comp-md
          app.config :refer $ dev?
          |@mvc-works/codearea :refer $ codearea teardownCodearea
          app.program :refer $ run-program
          js-ffi.browser :refer $ element-host element-query-selector
    'app.config $ %{} 'FileEntry
      :defs $ {}
        'dev? $ %{} 'CodeEntry
          :code $ quote $ def dev?
            = |dev $
              get-env |mode
              , .unwrap-or |release
          :schema $ quote Bool
        'site $ %{} 'CodeEntry
          :code $ quote $ def site
            {} (:dev-ui |http://localhost:8100/main-fonts.css) (:release-ui |http://cdn.tiye.me/favored-fonts/main-fonts.css) (:title "|九章编程") (:icon |http://cdn.tiye.me/logo/cirru.png) (:storage-key |jiuzhang)
          :schema $ quote $ Map Tag String
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.config
    'app.counting $ %{} 'FileEntry
      :defs $ {}
        'chinese-pattern $ %{} 'CodeEntry
          :code $ quote $ def chinese-pattern (create-regexp |^[\u4e00-\u9fa5]{2}$)
          :schema $ quote app.program/RegexHost
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            let
                content $ decode-map-as (fs/readFileSync "|./九章算术.txt" |utf8) 'String
                chars $ split content |
                bigrams $ map-indexed chars $ fn (idx x)
                  str x $
                    get chars $ inc idx
                    , .unwrap-or |
                groups $ group-by
                  filter bigrams $ fn (x) (.test chinese-pattern x)
                  , identity
                rows $ sort (map-entries groups)
                  fn (a b)
                    -
                      .len $ :value b
                      .len $ :value a
              println $ join-string
                map (take rows 100)
                  fn (entry)
                    str (:key entry) "| " $ .len $ :value entry
                , &newline
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.counting $ :require (|fs :as fs)
          app.program :refer $ create-regexp
    'app.main $ %{} 'FileEntry
      :defs $ {}
        '*reel $ %{} 'CodeEntry
          :code $ quote $ defref *reel (typed/new-reel schema/store)
          :schema $ quote $ Ref (typed/State schema/Op schema/Store)
        'HudFnHost $ %{} 'CodeEntry
          :code $ quote $ deftrait HudFnHost
            .call $ Fn HudFnHost (JsNullish JsObject) String JsValue $ -> JsValue
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'dispatch! $ %{} 'CodeEntry
          :code $ quote $ defn dispatch! (op)
            when config/dev? $ println |Dispatch: op
            reset! *reel $ typed/record-op updater @*reel op (host/random-uuid) (host/now-ms)
            render-app!
            , &unit
          :schema $ quote $ Fn schema/Op (-> Unit) (:features :io :js-ffi :state)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! ()
            println "|Running mode:" $ if config/dev? |dev |release
            render-app!
            listen-devtools! |k on-control!
            println "|App started."
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'mount-target $ %{} 'CodeEntry
          :code $ quote $ defn mount-target ()
            .query-selector (js-cast js/document 'respo.dom/DomDocument) |.app
          :schema $ quote $ Fn
            -> $ JsNullish respo.dom/DomElement
            :features :js-ffi
        'on-control! $ %{} 'CodeEntry
          :code $ quote $ defn on-control! (control)
            reset! *reel $ typed/apply-control updater @*reel control
            render-app!
            , &unit
          :schema $ quote $ Fn typed/Control (-> Unit) (:features :io :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! ()
            if
              not $ js-nullish? build-errors
              do
                .call (js-cast hud! 'HudFnHost) js/undefined |error $ js-value:from build-errors
                , &unit
              do
                .call (js-cast hud! 'HudFnHost) js/undefined |inactive $ js-value:from |
                clear-cache!
                reset! *reel $ typed/refresh updater @*reel schema/store
                render-app!
                println "|Code updated."
            , &unit
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'render-app! $ %{} 'CodeEntry
          :code $ quote $ defn render-app! ()
            render-with! (mount-target)
              fn () $ comp-container @*reel on-control!
              , dispatch!
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.main $ :require
          respo.core :refer $ render-with! clear-cache!
          app.comp.container :refer $ comp-container
          app.updater :refer $ updater
          app.schema :as schema
          reel.util :refer $ listen-devtools!
          reel.typed :as typed
          js-ffi.shared :as host
          app.config :as config
          |bottom-tip :default hud!
          |./calcit.build-errors :default build-errors
    'app.program $ %{} 'FileEntry
      :defs $ {}
        '*stdout-logs $ %{} 'CodeEntry
          :code $ quote $ defref *stdout-logs |
          :schema $ quote $ Ref String
        'EvalScope $ %{} 'CodeEntry (:doc "|Bindings hold interpreted JzValue values.")
          :code $ quote $ defstruct EvalScope
            :bindings $ Map String JzValue
          :schema $ quote StructDef
        'JzValue $ %{} 'CodeEntry
          :doc "|Nominal runtime value domain for the Jiuzhang interpreter."
          :code $ quote $ defenum JzValue (:num Number) (:str String) (:bool Bool) (:tag Tag) (:sym Symbol) (:empty)
            :list $ List JzValue
            :map $ Map JzValue JzValue
            :fn $ Fn (List JzValue)
              -> $ Tuple JzValue EvalScope
              :features :js-ffi :state
            :host JsValue
          :schema $ quote EnumDef
        'NzhHost $ %{} 'CodeEntry
          :code $ quote $ deftrait NzhHost
            .encode-s $ Fn NzhHost Number $ -> String
            .decode-s $ Fn NzhHost String $ -> Number
          :ffi $ {} (:backend :js) (:kind :external-object)
            :names $ {} (:decode-s |decodeS) (:encode-s |encodeS)
          :schema $ quote Trait
        'ReflectHost $ %{} 'CodeEntry
          :code $ quote $ deftrait ReflectHost
            .get $ Fn ReflectHost JsObject String $ -> JsValue
            .set $ Fn ReflectHost JsObject String JsValue $ -> Bool
            .apply $ Fn ReflectHost JsCallable (JsNullish JsObject) (List JsValue) (-> JsValue)
            .construct $ Fn ReflectHost JsCallable (List JsValue) (-> JsObject)
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'RegexHost $ %{} 'CodeEntry
          :code $ quote $ deftrait RegexHost
            .test $ Fn RegexHost String $ -> Bool
          :ffi $ {} (:backend :js) (:kind :external-object)
          :schema $ quote Trait
        'bind-value $ %{} 'CodeEntry
          :code $ quote $ defn bind-value (scope name value)
            struct-with scope $ :bindings $ assoc (:bindings scope) name value
          :schema $ quote $ Fn EvalScope String JzValue (-> EvalScope)
        'call-add $ %{} 'CodeEntry
          :code $ quote $ defn call-add (xs scope stdout)
            let[] (params new-scope) (extract-params xs scope stdout)
              []
                JzValue :num $ .foldl params 0 $ fn (acc v)
                  &+ acc $ expect-num v
                , new-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-call $ %{} 'CodeEntry
          :code $ quote $ defn call-call (head body scope stdout)
            let[] (params new-scope) (extract-params body scope stdout)
              match
                get (:bindings scope) head
                (:some v)
                  match v
                    (:fn f) (f params)
                    _ $ raise $ str "|未有法也, 得" (to-lispy-string head) "|乃" (format-value v)
                (:none)
                  raise $ str "|未有法也, 得" (to-lispy-string head) "|乃nil"
          :schema $ quote $ Fn String (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-define $ %{} 'CodeEntry
          :code $ quote $ defn call-define (var-name value-name scope stdout)
            match var-name
              (:none) (raise "|未知名也")
              (:some name-node)
                match value-name
                  (:none) (raise "|未知实也")
                  (:some val-node)
                    let[] (v _new-scope) (call-expression val-node scope stdout)
                      [] v $ bind-value scope (expect-cirru-str name-node "|未知名也") v
          :schema $ quote $ Fn (Option CirruNode) (Option CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-defn $ %{} 'CodeEntry
          :code $ quote $ defn call-defn (body parent-scope stdout)
            let
                f-name $ expect-cirru-str
                  expect-some (get body 0) "|未知名也"
                  , "|未知名也"
                f-params $ expect-cirru-str-list $ expect-some (get body 1) "|未知参数也"
                f-body $ slice body 2
              when (empty? f-body)
                raise $ str "|未有函数体"
              let
                  fn-val $ JzValue :fn $ make-jz-fn (Some f-name) f-params f-body parent-scope stdout
                [] fn-val $ bind-value parent-scope f-name fn-val
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-divide $ %{} 'CodeEntry
          :code $ quote $ defn call-divide (body scope stdout)
            cond
                empty? body
                [] (JzValue :num 1) scope
              (= 1 (.len body))
                let[] (v new-scope)
                  call-expression
                    expect-some (first body) "|未知实也"
                    , scope stdout
                  []
                    JzValue :num $ / 1 $ expect-num v
                    , new-scope
              true $ let[] (params new-scope) (extract-params body scope stdout)
                match (first params)
                  (:none)
                    [] (JzValue :num 1) new-scope
                  (:some x0)
                    let
                        delta $ .foldl (rest params) 0 $ fn (acc v)
                          &+ acc $ expect-num v
                      []
                        JzValue :num $ &/ (expect-num x0) delta
                        , new-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-do $ %{} 'CodeEntry
          :code $ quote $ defn call-do (body scope stdout)
            loop
                ret $ JzValue :empty
                s scope
                xs body
              fn-type $ Fn JzValue EvalScope (List CirruNode)
                -> $ Tuple JzValue EvalScope
                :features :js-ffi :state
              match (first xs)
                (:none) ([] ret s)
                (:some expr)
                  let[] (v s2) (call-expression expr s stdout)
                    recur v s2 $ rest xs
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-equal $ %{} 'CodeEntry
          :code $ quote $ defn call-equal (xs scope stdout)
            assert "|\"直\"需二参数" $ = 2 $ .len xs
            let[] (params new-scope) (extract-params xs scope stdout)
              []
                JzValue :bool $ = (get params 0) (get params 1)
                , scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-expression $ %{} 'CodeEntry
          :code $ quote $ defn call-expression (expr scope stdout)
            match expr
              (String token) (resolve-literal token scope stdout)
              (List nodes)
                let
                    head $ expect-some (first nodes) "|空表达式"
                    x1 $ get nodes 1
                    x2 $ get nodes 2
                    body $ slice nodes 1
                  match head
                    (String head)
                      match head
                        "|今有" $ call-define x1 x2 scope stdout
                        "|有" $ call-define x1 x2 scope stdout
                        "|又有" $ call-define x1 x2 scope stdout
                        "|令" $ call-define x1 x2 scope stdout
                        "|答曰" $ call-println body scope stdout
                        "|得" $ call-println body scope stdout
                        "|又得" $ call-println body scope stdout
                        "|列" $ call-vector body scope stdout
                        "|置" $ call-hashmap body scope stdout
                        "|&置" $ call-native-hashmap body scope stdout
                        "|并" $ call-add body scope stdout
                        "|乘" $ call-multiply body scope stdout
                        "|减" $ call-minus body scope stdout
                        "|除" $ call-divide body scope stdout
                        "|自乘" $ call-self-multiply (require-operand x1) scope stdout
                        "|负" $ call-negate (require-operand x1) scope stdout
                        "|术曰" $ call-defn body scope stdout
                        "|术" $ call-fn body scope stdout
                        "|若" $ call-if body scope stdout
                        "|多于" $ call-larger body scope stdout
                        "|少于" $ call-littler body scope stdout
                        "|直" $ call-equal body scope stdout
                        "|则" $ call-do body scope stdout
                        "|非" $ call-not (require-operand x1) scope stdout
                        "|如" $ call-new (require-operand x1) scope stdout
                        "|取" $ call-get body scope stdout
                        "|各" $ call-map body scope stdout
                        "|其" $ call-filter body scope stdout
                        "|引" $ call-require body scope stdout
                        "|按" $ [] (JzValue :empty) scope
                        "|案" $ [] (JzValue :empty) scope
                        "|又按" $ [] (JzValue :empty) scope
                        _ $ cond
                            starts-with? head |.
                            call-method head body scope stdout
                          (starts-with? head |js/) (call-native head body scope stdout)
                          (starts-with? head |clj/) (call-host head body scope stdout)
                          (contains? (:bindings scope) head)
                            call-call head body scope stdout
                          true $ raise $ str "|未有术也, 不知" (to-lispy-string head)
                    (List _children)
                      raise $ str "|未有术也, 不知" $ to-lispy-string head
          :schema $ quote $ Fn CirruNode EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-filter $ %{} 'CodeEntry
          :code $ quote $ defn call-filter (xs scope stdout)
            assert "|\"其\"需二参数" $ = 2 $ .len xs
            let[] (params new-scope) (extract-params xs scope stdout)
              let
                  items $ expect-some (nth params 0) "|\"其\"需二参数"
                  f-val $ expect-some (nth params 1) "|\"其\"需二参数"
                match f-val
                  (:fn f)
                    let
                        callback $ fn (x)
                          fn-type $ Fn JzValue (-> Bool) (:features :js-ffi :state)
                          let[] (res _s)
                            f $ [] x
                            legacy-truthy? res
                      match items
                        (:list list-items)
                          []
                            JzValue :list $ filter list-items callback
                            , new-scope
                        (:map map-items)
                          []
                            JzValue :map $ foldl (map-entries map-items) ({})
                              fn (acc entry)
                                let
                                    pair-val $ JzValue :list $ [] (:key entry) (:value entry)
                                  if (callback pair-val)
                                    assoc acc (:key entry) (:value entry)
                                    , acc
                            , new-scope
                        _ $ raise "|Expected a list, set or map"
                  _ $ raise "|Expected an interpreter function"
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-fn $ %{} 'CodeEntry
          :code $ quote $ defn call-fn (body parent-scope stdout)
            let
                f-params $ expect-cirru-str-list $ expect-some (get body 0) "|未知参数也"
                f-body $ slice body 1
              when (empty? f-body) (raise "|未有函数体")
              []
                JzValue :fn $ make-jz-fn None f-params f-body parent-scope stdout
                , parent-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-get $ %{} 'CodeEntry
          :code $ quote $ defn call-get (xs scope stdout)
            assert "|\"取\"需二参数" $ = 2 $ .len xs
            let[] (params new-scope) (extract-params xs scope stdout)
              let
                  target $ expect-some (nth params 0) "|\"取\"需二参数"
                  key $ expect-some (nth params 1) "|\"取\"需二参数"
                match target
                  (:list items)
                    match key
                      (:num idx)
                        match (get items idx)
                          (:some v) ([] v new-scope)
                          (:none)
                            [] (JzValue :empty) new-scope
                      _ $ [] (JzValue :empty) new-scope
                  (:map entries)
                    match (get entries key)
                      (:some v) ([] v new-scope)
                      (:none)
                        [] (JzValue :empty) new-scope
                  (:str s)
                    match key
                      (:num idx)
                        match (get s idx)
                          (:some ch)
                            [] (JzValue :str ch) new-scope
                          (:none)
                            [] (JzValue :empty) new-scope
                      _ $ [] (JzValue :empty) new-scope
                  _ $ [] (JzValue :empty) new-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-hashmap $ %{} 'CodeEntry
          :code $ quote $ defn call-hashmap (raw-xs scope stdout)
            []
              JzValue :map $ foldl raw-xs ({})
                fn (entries node)
                  match node
                    (List pair)
                      do
                        when-not
                          = 2 $ .len pair
                          raise $ str "|Invalid length" (.len pair) |of $ to-lispy-string pair
                        let
                            key-node $ expect-some (get pair 0) "|Invalid pair"
                            value-node $ expect-some (get pair 1) "|Invalid pair"
                          let[] (key _) (call-expression key-node scope stdout)
                            let[] (value _) (call-expression value-node scope stdout) (assoc entries key value)
                    (String _)
                      raise $ str "|Invalid map entry: " $ to-lispy-string node
              , scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-host $ %{} 'CodeEntry
          :code $ quote $ defn call-host (head body scope stdout)
            let[] (params new-scope) (extract-params body scope stdout)
              let
                  method $ slice head 4
                match method
                  "|九章->js" $ let
                      arg $ expect-some (first params) "|九章->js 需一参数"
                    []
                      js-value->jz $ jz->js arg
                      , new-scope
                  "|js->九章" $ let
                      arg $ expect-some (first params) "|js->九章 需一参数"
                    []
                      JzValue :str $ jz->cirru-edn arg
                      , new-scope
                  _ $ raise $ str "|不知其术: " head "| nil"
          :schema $ quote $ Fn String (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-if $ %{} 'CodeEntry
          :code $ quote $ defn call-if (body scope stdout)
            assert "|\"若\"需传入\"条件\"及\"结果\"" $ >= (.len body) 2
            let
                condition $ expect-some (get body 0) "|\"若\"需传入\"条件\"及\"结果\""
                then-part $ expect-some (get body 1) "|\"若\"需传入\"条件\"及\"结果\""
                else-part $ .get body 2
                evaluated $ call-expression condition scope stdout
              let[] (value _) evaluated $ if (legacy-truthy? value) (call-expression then-part scope stdout)
                match else-part
                  (:some branch) (call-expression branch scope stdout)
                  (:none)
                    [] (JzValue :empty) scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-larger $ %{} 'CodeEntry
          :code $ quote $ defn call-larger (xs scope stdout)
            assert "|\"多于\"需二参数" $ = 2 $ .len xs
            let[] (params new-scope) (extract-params xs scope stdout)
              []
                JzValue :bool $ >
                  expect-num $ expect-some (get params 0) "|\"多于\"需二参数"
                  expect-num $ expect-some (get params 1) "|\"多于\"需二参数"
                , new-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-littler $ %{} 'CodeEntry
          :code $ quote $ defn call-littler (xs scope stdout)
            assert "|\"少于\"需二参数" $ = 2 $ .len xs
            let[] (params new-scope) (extract-params xs scope stdout)
              []
                JzValue :bool $ <
                  expect-num $ expect-some (get params 0) "|\"少于\"需二参数"
                  expect-num $ expect-some (get params 1) "|\"少于\"需二参数"
                , new-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-map $ %{} 'CodeEntry
          :code $ quote $ defn call-map (xs scope stdout)
            assert "|\"各\"需二参数" $ = 2 $ .len xs
            let[] (params new-scope) (extract-params xs scope stdout)
              let
                  items $ expect-some (nth params 0) "|\"各\"需二参数"
                  f-val $ expect-some (nth params 1) "|\"各\"需二参数"
                match f-val
                  (:fn f)
                    let
                        callback $ fn (x)
                          fn-type $ Fn JzValue (-> JzValue) (:features :js-ffi :state)
                          let[] (res _s)
                            f $ [] x
                            , res
                      match items
                        (:list list-items)
                          []
                            JzValue :list $ map list-items callback
                            , new-scope
                        (:map map-items)
                          []
                            JzValue :map $ foldl (map-entries map-items) ({})
                              fn (acc entry)
                                let
                                    mapped $ callback $ JzValue :list
                                      [] (:key entry) (:value entry)
                                  match mapped
                                    (:list pair)
                                      assoc acc
                                        expect-some (get pair 0) "|Expected pair from map callback"
                                        expect-some (get pair 1) "|Expected pair from map callback"
                                    _ $ raise "|Expected pair from map callback"
                            , new-scope
                        _ $ raise "|Expected a list, set or map"
                  _ $ raise "|Expected an interpreter function"
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-method $ %{} 'CodeEntry
          :code $ quote $ defn call-method (head body scope stdout)
            let[] (params _new-scope) (extract-params body scope stdout)
              let
                  obj-jz $ expect-some (first params) "|方法调用缺少对象"
                  obj-js $ jz->js obj-jz
                  args-jz $ rest params
                  reflect $ js-cast js/Reflect 'ReflectHost
                match (js-value:as-object obj-js)
                  (:some obj)
                    let
                        method-val $ .get reflect obj $ slice head 1
                      match (js-value:as-callable method-val)
                        (:some callable)
                          []
                            js-value->jz $ .apply reflect callable obj $ map args-jz jz->js
                            , scope
                        (:none)
                          [] (JzValue :empty) scope
                  (:none)
                    raise $ str "|目标非对象: " head
          :schema $ quote $ Fn String (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-minus $ %{} 'CodeEntry
          :code $ quote $ defn call-minus (body scope stdout)
            cond
                empty? body
                [] (JzValue :num 0) scope
              (= 1 (.len body))
                let[] (ret new-scope)
                  call-expression
                    expect-some (first body) "|未知实也"
                    , scope stdout
                  []
                    JzValue :num $ - 0 $ expect-num ret
                    , new-scope
              true $ let[] (params new-scope) (extract-params body scope stdout)
                match (first params)
                  (:none)
                    [] (JzValue :num 0) new-scope
                  (:some x0)
                    let
                        delta $ .foldl (rest params) 0 $ fn (acc v)
                          &+ acc $ expect-num v
                      []
                        JzValue :num $ - (expect-num x0) delta
                        , new-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-multiply $ %{} 'CodeEntry
          :code $ quote $ defn call-multiply (xs scope stdout)
            let[] (params new-scope) (extract-params xs scope stdout)
              []
                JzValue :num $ .foldl params 1 $ fn (acc v)
                  &* acc $ expect-num v
                , new-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-native $ %{} 'CodeEntry
          :code $ quote $ defn call-native (head body scope stdout)
            let[] (params new-scope) (extract-params body scope stdout)
              let
                  method $ slice head 3
                  f $ read-native-fn (js-value:from js/globalThis) (split method |.)
                match (js-value:as-callable f)
                  (:some callable)
                    let
                        reflect $ js-cast js/Reflect 'ReflectHost
                      []
                        js-value->jz $ .apply reflect callable js/undefined $ map params jz->js
                        , new-scope
                  (:none)
                    raise $ str "|不知其术: " head "| " $ to-lispy-string f
          :schema $ quote $ Fn String (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-native-hashmap $ %{} 'CodeEntry
          :code $ quote $ defn call-native-hashmap (body scope stdout)
            if
              and
                = 0 $ &number:rem (.len body) 2
                flat-map-structure? body
              let[] (params _new-scope) (extract-params body scope stdout)
                let
                    m $ loop
                        acc $ {}
                        rest-params params
                      match (first rest-params)
                        (:none) acc
                        (:some k)
                          let
                              tail $ rest rest-params
                              v $ expect-some (first tail) "|unknown structure for &置"
                            recur (assoc acc k v) (rest tail)
                  [] (JzValue :map m) scope
              raise "|unknown structure for &置"
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-negate $ %{} 'CodeEntry
          :code $ quote $ defn call-negate (x scope stdout)
            let[] (v new-scope) (call-expression x scope stdout)
              []
                JzValue :num $ negate $ expect-num v
                , new-scope
          :schema $ quote $ Fn CirruNode EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-new $ %{} 'CodeEntry
          :code $ quote $ defn call-new (x scope stdout)
            let[] (v new-scope) (call-expression x scope stdout)
              match
                js-value:as-callable $ jz->js v
                (:some ctor)
                  let
                      reflect $ js-cast js/Reflect 'ReflectHost
                    []
                      JzValue :host $ js-value:from $ .construct reflect ctor ([])
                      , new-scope
                (:none) (raise "|如: 目标非构造器")
          :schema $ quote $ Fn CirruNode EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-not $ %{} 'CodeEntry
          :code $ quote $ defn call-not (x scope stdout)
            let[] (v new-scope) (call-expression x scope stdout)
              []
                JzValue :bool $ not $ legacy-truthy? v
                , new-scope
          :schema $ quote $ Fn CirruNode EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-println $ %{} 'CodeEntry
          :code $ quote $ defn call-println (xs scope stdout)
            let[] (acc next-scope) (extract-params xs scope stdout)
              stdout $ join-string (map acc format-value) "| "
              [] (JzValue :empty) next-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-require $ %{} 'CodeEntry
          :code $ quote $ defn call-require (xs scope stdout)
            assert "|\"引\"需一参数" $ = 1 $ .len xs
            let
                mod-name $ expect-cirru-str
                  expect-some (first xs) "|\"引\"需一参数"
                  , "|\"引\"需字符串参数"
                reflect $ js-cast js/Reflect 'ReflectHost
              match (js-nullish->option js/globalThis)
                (:none)
                  [] (JzValue :empty) scope
                (:some global-obj)
                  let
                      req-val $ .get reflect global-obj |require
                    match (js-value:as-callable req-val)
                      (:some req-fn)
                        []
                          js-value->jz $ .apply reflect req-fn global-obj $ [] (js-value:from mod-name)
                          , scope
                      (:none)
                        [] (JzValue :empty) scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-self-multiply $ %{} 'CodeEntry
          :code $ quote $ defn call-self-multiply (x scope stdout)
            let[] (v new-scope) (call-expression x scope stdout)
              let
                  number $ expect-num v
                []
                  JzValue :num $ * number number
                  , new-scope
          :schema $ quote $ Fn CirruNode EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'call-vector $ %{} 'CodeEntry
          :code $ quote $ defn call-vector (xs scope stdout)
            let[] (values next-scope) (extract-params xs scope stdout)
              [] (JzValue :list values) next-scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'create-regexp $ %{} 'CodeEntry
          :code $ quote $ defn create-regexp (pattern)
            js-cast (calcit.js/new js/RegExp pattern) 'app.program/RegexHost
          :schema $ quote $ Fn String (-> RegexHost) (:features :js-ffi :state)
        'eval-jz-fn $ %{} 'CodeEntry
          :code $ quote $ defn eval-jz-fn (opt-name f-params f-body parent-scope stdout ys)
            when-not
              = (.len ys) (.len f-params)
              raise $ str "|长度未相符" (to-lispy-string ys) (to-lispy-string f-params)
            let
                scope $ loop
                    s parent-scope
                    params f-params
                    idx 0
                  match (first params)
                    (:none) s
                    (:some param-name)
                      recur
                        bind-value s param-name $ expect-some (get ys idx) "|长度未相符"
                        rest params
                        inc idx
                scope-inner $ match opt-name
                  (:none) scope
                  (:some f-name)
                    bind-value scope f-name $ JzValue :fn $ make-jz-fn (Some f-name) f-params f-body parent-scope stdout
              loop
                  ret $ JzValue :empty
                  s scope-inner
                  xs f-body
                fn-type $ Fn JzValue EvalScope (List CirruNode)
                  -> $ Tuple JzValue EvalScope
                  :features :js-ffi :state
                match (first xs)
                  (:none) ([] ret s)
                  (:some expr)
                    let[] (v s2) (call-expression expr s stdout)
                      recur v s2 $ rest xs
          :schema $ quote $ Fn (Option String) (List String) (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            List JzValue
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'expect-cirru-str $ %{} 'CodeEntry
          :code $ quote $ defn expect-cirru-str (node msg)
            match node
              (String s) s
              (List _) (raise msg)
          :schema $ quote $ Fn CirruNode String (-> String)
        'expect-cirru-str-list $ %{} 'CodeEntry
          :code $ quote $ defn expect-cirru-str-list (node)
            match node
              (List items)
                map items $ fn (item) (expect-cirru-str item "|参数名需为字符串")
              (String _) (raise "|参数列表需为列表")
          :schema $ quote $ Fn CirruNode
            -> $ List String
        'expect-num $ %{} 'CodeEntry
          :code $ quote $ defn expect-num (v)
            match v
              (:num n) n
              _ $ raise $ str "|需为数也: " (format-value v)
          :schema $ quote $ Fn JzValue (-> Number) (:features :js-ffi :state)
        'expect-some $ %{} 'CodeEntry
          :code $ quote $ defn expect-some (opt msg)
            match opt
              (:some v) v
              (:none) (raise msg)
          :schema $ quote $ Fn (Option T) String (-> T) (:generics T)
        'extract-params $ %{} 'CodeEntry
          :code $ quote $ defn extract-params (xs scope stdout)
            let
                values $ loop
                    acc $ []
                    params xs
                  fn-type $ Fn (List JzValue) (List CirruNode)
                    -> $ List JzValue
                    :features :js-ffi :state
                  match (first params)
                    (:none) acc
                    (:some param)
                      let[] (ret _) (call-expression param scope stdout)
                        recur (conj acc ret) (rest params)
              [] values scope
          :schema $ quote $ Fn (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple (List JzValue) EvalScope
            :features :js-ffi :state
        'flat-map-structure? $ %{} 'CodeEntry
          :code $ quote $ defn flat-map-structure? (xs)
            let
                size $ .len xs
              if
                = 0 $ &number:rem size 2
                let
                    n $ bit-shr size 1
                  -> (range n)
                    every? $ fn (i)
                      match
                        get xs $ * 2 i
                        (:some x)
                          match x
                            (String _) true
                            (List _) false
                        (:none) false
                , false
          :schema $ quote $ Fn (List CirruNode) (-> Bool)
        'format-value $ %{} 'CodeEntry
          :code $ quote $ defn format-value (x)
            match x
              (:num n)
                .encode-s (js-cast nzh 'NzhHost) n
              (:str s) (to-lispy-string s)
              (:bool b) (if b "|实" "|虚")
              (:tag t) (to-string t)
              (:sym s) (to-string s)
              (:empty) "|空"
              (:list xs)
                str "|(列 "
                  join-string (map xs format-value) "| "
                  , "|)"
              (:map m)
                str "|(置 "
                  -> (map-entries m)
                    map $ fn (entry)
                      str "|("
                        format-value $ :key entry
                        , "| "
                          format-value $ :value entry
                          , "|)"
                    join-string "| "
                  , "|)"
              (:fn f)
                str "|(术 " (to-lispy-string f) "|)"
              (:host h) (to-lispy-string h)
          :schema $ quote $ Fn JzValue (-> String) (:features :js-ffi :state)
        'js-value->jz $ %{} 'CodeEntry
          :code $ quote $ defn js-value->jz (v)
            if (js-value:nullish? v) (JzValue :empty)
              match (js-value:as-number v)
                (:some n) (JzValue :num n)
                (:none)
                  match (js-value:as-string v)
                    (:some s) (JzValue :str s)
                    (:none)
                      match (js-value:as-bool v)
                        (:some b) (JzValue :bool b)
                        (:none) (JzValue :host v)
          :schema $ quote $ Fn JsValue (-> JzValue) (:features :js-ffi :state)
        'jz->cirru-edn $ %{} 'CodeEntry
          :code $ quote $ defn jz->cirru-edn (v)
            match v
              (:num n) (to-string n)
              (:str s) (to-lispy-string s)
              (:bool b) (to-string b)
              (:tag t) (to-string t)
              (:sym s) (to-string s)
              (:empty) |nil
              (:list xs) (format-value v)
              (:map m) (format-value v)
              (:fn f) (to-lispy-string f)
              (:host h) (to-lispy-string h)
          :schema $ quote $ Fn JzValue (-> String) (:features :js-ffi :state)
        'jz->js $ %{} 'CodeEntry
          :code $ quote $ defn jz->js (v)
            match v
              (:num n) (js-value:from n)
              (:str s) (js-value:from s)
              (:bool b) (js-value:from b)
              (:tag t)
                js-value:from $ to-string t
              (:sym s)
                js-value:from $ to-string s
              (:empty) (js-value:from js/undefined)
              (:list xs)
                js-value:from $ map xs jz->js
              (:map m)
                let
                    obj $ js-object
                    reflect $ js-cast js/Reflect 'ReflectHost
                  &doseq
                    entry $ map-entries m
                    .set reflect obj
                      jz-key->string $ :key entry
                      jz->js $ :value entry
                  js-value:from obj
              (:fn f) (js-value:from f)
              (:host h) h
          :schema $ quote $ Fn JzValue (-> JsValue) (:features :js-ffi :state)
        'jz-key->string $ %{} 'CodeEntry
          :code $ quote $ defn jz-key->string (v)
            match v
              (:str s) s
              (:num n) (to-string n)
              (:bool b) (to-string b)
              (:tag t) (to-string t)
              (:sym s) (to-string s)
              (:empty) |nil
              _ $ format-value v
          :schema $ quote $ Fn JzValue (-> String) (:features :js-ffi :state)
        'legacy-truthy? $ %{} 'CodeEntry
          :doc "|Jiuzhang conditions treat :empty and (:bool false) as false; all other JzValue values remain true."
          :code $ quote $ defn legacy-truthy? (value)
            match value
              (:bool b) b
              (:empty) false
              _ true
          :schema $ quote $ Fn JzValue (-> Bool)
          :tests $ [] $ %{} 'TestEntry (:name |legacy-values)
            :code $ quote $ do
              assert= false $ legacy-truthy? $ JzValue :empty
              assert= false $ legacy-truthy? $ JzValue :bool false
              assert= true $ legacy-truthy? $ JzValue :bool true
              assert= true $ legacy-truthy? $ JzValue :num 0
              assert= true $ legacy-truthy? $ JzValue :str |
            :tags $ #{} :unit
        'make-jz-fn $ %{} 'CodeEntry
          :code $ quote $ defn make-jz-fn (opt-name f-params f-body parent-scope stdout)
            fn (ys)
              fn-type $ Fn (List JzValue)
                -> $ Tuple JzValue EvalScope
                :features :js-ffi :state
              eval-jz-fn opt-name f-params f-body parent-scope stdout ys
          :schema $ quote $ Fn (Option String) (List String) (List CirruNode) EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Fn (List JzValue)
              -> $ Tuple JzValue EvalScope
              :features :js-ffi :state
            :features :js-ffi :state
        'number-pattern $ %{} 'CodeEntry
          :code $ quote $ def number-pattern (create-regexp "|[一二两三四五六七八九零十百千万亿负点]+")
          :schema $ quote RegexHost
        'read-native-fn $ %{} 'CodeEntry
          :code $ quote $ defn read-native-fn (o xs)
            match (first xs)
              (:none) o
              (:some key)
                match (js-value:as-object o)
                  (:some obj)
                    let
                        reflect $ js-cast js/Reflect 'ReflectHost
                      recur (.get reflect obj key) (rest xs)
                  (:none)
                    raise $ str "|Failed to load native function:" o xs
          :schema $ quote $ Fn JsValue (List String) (-> JsValue) (:features :js-ffi :state)
        'require-operand $ %{} 'CodeEntry
          :code $ quote $ defn require-operand (operand)
            fn-type $ Fn (Option CirruNode) (-> CirruNode)
            match operand
              (:some value) value
              (:none) (raise "|未知几何也 nil")
          :schema $ quote $ Fn (Option CirruNode) (-> CirruNode)
        'resolve-literal $ %{} 'CodeEntry
          :code $ quote $ defn resolve-literal (token scope stdout)
            cond
                =
                    first token
                    , .unwrap-or |
                  , ||
                []
                  JzValue :str $ slice token 1
                  , scope
              (= ((first token) .unwrap-or |) |:)
                []
                  JzValue :str $ slice token 1
                  , scope
              (starts-with? token |js/)
                []
                  js-value->jz $ read-native-fn (js-value:from js/globalThis)
                    split (slice token 3) |.
                  , scope
              (= token "|实")
                [] (JzValue :bool true) scope
              (= token "|虚")
                [] (JzValue :bool false) scope
              (= token "|空")
                [] (JzValue :empty) scope
              (.test number-pattern token)
                let
                    value $ .decode-s (js-cast nzh 'NzhHost) (&str:replace token "|两" "|二")
                  [] (JzValue :num value) scope
              true $ match
                get (:bindings scope) token
                (:some bound) ([] bound scope)
                (:none)
                  raise $ str "|未知几何也" $ to-string token
          :schema $ quote $ Fn String EvalScope
            Fn String (-> Unit) (:features :state)
            -> $ Tuple JzValue EvalScope
            :features :js-ffi :state
        'run-program $ %{} 'CodeEntry
          :code $ quote $ defn run-program (source)
            let
                instructions $ parse-cirru-list source
                stdout $ fn (msg)
                  fn-type $ Fn String (-> Unit) (:features :state)
                  reset! *stdout-logs $ str @*stdout-logs &newline msg
                  , &unit
              reset! *stdout-logs |
              if (empty? instructions)
                [] (JzValue :empty) |
                loop
                    ret $ JzValue :empty
                    scope $ EvalScope :bindings $ {}
                    xs instructions
                  fn-type $ Fn JzValue EvalScope (List CirruNode)
                    -> $ Tuple JzValue String
                    :features :js-ffi :state
                  match (first xs)
                    (:none) ([] ret @*stdout-logs)
                    (:some expr)
                      let[] (r next-scope) (call-expression expr scope stdout)
                        recur r next-scope $ rest xs
          :schema $ quote $ Fn String
            -> $ Tuple JzValue String
            :features :js-ffi :state
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.program $ :require (|nzh/cn :default nzh)
    'app.schema $ %{} 'FileEntry
      :defs $ {}
        'Op $ %{} 'CodeEntry
          :code $ quote $ defenum Op
            :states (List respo.schema/CoordKey) (Map Tag String)
          :schema $ quote EnumDef
        'Store $ %{} 'CodeEntry
          :code $ quote $ defstruct Store (:states respo.schema/States)
          :schema $ quote StructDef
        'store $ %{} 'CodeEntry
          :code $ quote $ def store
            Store :states $ {}
          :schema $ quote Store
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.schema
    'app.test $ %{} 'FileEntry
      :defs $ {}
        'eval-out $ %{} 'CodeEntry
          :code $ quote $ defn eval-out (x)
            let
                source $ decode-map-as
                  fs/readFileSync (path/join |. |tests x) |utf8
                  , 'String
              let[] (ret logs) (run-program source)
                trim $ decode-map-as logs 'String
          :schema $ quote $ Fn String (-> String) (:features :js-ffi :state)
        'load-log $ %{} 'CodeEntry
          :code $ quote $ defn load-log (x)
            trim $ decode-map-as
              fs/readFileSync (path/join |. |tests x) |utf8
              , 'String
          :schema $ quote $ Fn String (-> String) (:features :js-ffi)
        'main! $ %{} 'CodeEntry
          :code $ quote $ defn main! () (run-tests!)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'reload! $ %{} 'CodeEntry
          :code $ quote $ defn reload! () (println |Reloaded) (run-tests!)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'run-tests! $ %{} 'CodeEntry
          :code $ quote $ defn run-tests! () (test-fibo) (test-data) (test-fn) (test-if) (test-list) (test-math) (test-native-api) (test-variables)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'test-data $ %{} 'CodeEntry
          :code $ quote $ defn test-data () (println "|Testing 聚物于列于置")
            is $ = (load-log |data.log) (eval-out |data.cirru)
            is $ = || $ format-value (JzValue :str |)
            is $ = "|\"| \"" $ format-value (JzValue :str "| ")
            is $ = ||, $ format-value (JzValue :str |,)
            is $ = "|\"|文, 文\"" $ format-value (JzValue :str "|文, 文")
            is $ = |demo $ format-value (JzValue :tag :demo)
            is $ = |demo $ format-value (JzValue :sym 'demo)
            is $ = true $ .test chinese-pattern "|甲乙"
            is $ = false $ .test chinese-pattern "|甲\n"
            is $ = false $ .test chinese-pattern "|甲乙A"
          :schema $ quote $ Fn (-> Unit) (:features :io :js-ffi :state)
        'test-fibo $ %{} 'CodeEntry
          :code $ quote $ defn test-fibo () (println "|Testing 菲氏数也")
            is $ = (load-log |fibo.log) (eval-out |fibo.cirru)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'test-fn $ %{} 'CodeEntry
          :code $ quote $ defn test-fn () (println "|Testing 函数")
            is $ = (load-log |fn.log) (eval-out |fn.cirru)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'test-if $ %{} 'CodeEntry
          :code $ quote $ defn test-if () (println "|Testing 若判断语句")
            is $ = (load-log |if.log) (eval-out |if.cirru)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'test-list $ %{} 'CodeEntry
          :code $ quote $ defn test-list () (println "|Testing 取数于列")
            is $ = (load-log |list.log) (eval-out |list.cirru)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'test-math $ %{} 'CodeEntry
          :code $ quote $ defn test-math () (println "|Testing 算术")
            is $ = (load-log |math.log) (eval-out |math.cirru)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'test-native-api $ %{} 'CodeEntry
          :code $ quote $ defn test-native-api () (println "|Testing 用平台之函数")
            is $ = (load-log |native-api.log) (eval-out |native-api.cirru)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
        'test-variables $ %{} 'CodeEntry
          :code $ quote $ defn test-variables () (println "|Testing 数有其名也")
            is $ = (load-log |math.log) (eval-out |math.cirru)
          :schema $ quote $ Fn (-> Unit) (:features :io :state)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.test $ :require
          calcit.test :refer $ is
          |fs :as fs
          |path :as path
          app.program :refer $ JzValue run-program format-value
          app.counting :refer $ chinese-pattern
    'app.updater $ %{} 'FileEntry
      :defs $ {} $ 'updater
        %{} 'CodeEntry
          :code $ quote $ defn updater (store op _op-id _op-time)
            match op $
              :states cursor data
              struct-with store $ :states $ as-states-map
                update-state-tree (:states store) cursor data
          :schema $ quote $ Fn app.schema/Store app.schema/Op String Number (-> app.schema/Store) (:features :erased-cache :js-ffi)
      :ns $ %{} 'NsEntry $ :code
        quote $ ns app.updater $ :require
          respo.core :refer $ as-states-map
          respo.cursor :refer $ update-state-tree
