abbrev RawGroovy := String

inductive Step where
  | sh   (script : String)
  | echo (msg : String)
  | script (code: RawGroovy)

structure Stage where
  name  : String
  steps : List Step

inductive Agent where
  | none
  | any
  | label (label : String)

structure DeclarativePipeline where
  topLevelAgent : Agent
  -- TODO: we need to ensure the list is not empty;
  -- TODO: we need to ensure that the step names are unique
  stages : List Stage
