#-asdf3.1 (error "system-name requires ASDF 3.1 or later.")
(asdf:defsystem #:trivial-stubs
  :class :package-inferred-system
  :pathname #p"src/"
  :description "Temporarily replace function- and variable values within the context of a macro."
  :author "Jeffrey Meissen <jeffrey@meissen.email>"
  :license "MIT"
  :version "1.0.0"
  :depends-on (:trivial-stubs/all))
