import JenLea

/-! Example: the smallest useful pipeline. -/

def helloWorld : Jenkinsfile :=
  { pipeline :=
      { topLevelAgent := .label "linux"
        stages := [ { name := "Hello", steps := [.echo "Hello World"] } ] } }

def main (args : List String) : IO Unit := do
  let path : System.FilePath := args.headD "examples/jenkinsfiles/hello-world.groovy"
  helloWorld.writeTo path
  IO.println s!"wrote {path}"
