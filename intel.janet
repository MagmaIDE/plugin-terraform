# Pure-Janet JetBrains-style language intelligence for terraform.

(def- terraform-keywords ["resource" "data" "variable" "output" "locals" "module" "provider" "terraform" "required_providers" "backend" "for_each" "count" "depends_on" "lifecycle" "dynamic" "content" "true" "false" "null"])
(def- terraform-stdlib ["merge()" "lookup()" "coalesce()" "format()" "join()" "split()" "flatten()" "toset()" "tomap()" "jsonencode()"])
(def- terraform-symbol-rules [["resource " "struct"] ["data " "struct"] ["variable " "variable"] ["output " "constant"] ["module " "module"]])
(def- terraform-import-prefixes ["source ="])

(lang-intel/define "terraform"
  {:keywords terraform-keywords
    :completions (janet-intel/context-completions "terraform" terraform-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "terraform" buf path text terraform-symbol-rules terraform-import-prefixes))
    :hover (janet-intel/hover-with-ast "terraform")
    :inspections [(janet-intel/todo-inspection "terraform")
                  (janet-intel/trailing-ws-inspection "terraform")]
    :intentions [(janet-intel/flip-eq-intention "terraform")
                 (janet-intel/doc-comment-intention "terraform" "#")]})
