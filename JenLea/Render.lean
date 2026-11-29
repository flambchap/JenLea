import JenLea.Jenkinsfile

/-! Turning the model into Jenkinsfile text. -/

/-- A Groovy single-quoted string literal, with `\` and `'` escaped. -/
def groovyStr (s : String) : String :=
  "'" ++ ((s.replace "\\" "\\\\").replace "'" "\\'") ++ "'"

def indent (n : Nat) (line : String) : String :=
  String.ofList (List.replicate n ' ') ++ line

def Agent.render : Agent → String
  | .none    => "agent none"
  | .any     => "agent any"
  | .label l => s!"agent \{ label {groovyStr l} }"

def Step.render : Step → List String
  | .sh s     => [s!"sh {groovyStr s}"]
  | .echo m   => [s!"echo {groovyStr m}"]
  | .script c => ["script {"] ++ (c.splitOn "\n").map (indent 2) ++ ["}"]

def Stage.render (s : Stage) : List String :=
  [s!"stage({groovyStr s.name}) \{", indent 2 "steps {"]
    ++ (s.steps.flatMap Step.render).map (indent 4)
    ++ [indent 2 "}", "}"]

def DeclarativePipeline.render (p : DeclarativePipeline) : List String :=
  ["pipeline {", indent 2 p.topLevelAgent.render, indent 2 "stages {"]
    ++ (p.stages.flatMap Stage.render).map (indent 4)
    ++ [indent 2 "}", "}"]

/-- The full text of the Jenkinsfile. -/
def Jenkinsfile.render (jf : Jenkinsfile) : String :=
  "\n".intercalate jf.pipeline.render ++ "\n"

/-- Write the Jenkinsfile to `path`, creating parent directories as needed. -/
def Jenkinsfile.writeTo (jf : Jenkinsfile) (path : System.FilePath) : IO Unit := do
  if let some dir := path.parent then IO.FS.createDirAll dir
  IO.FS.writeFile path jf.render
