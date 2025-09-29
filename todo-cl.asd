(defsystem :todo-cl
  :version "0.0.1"
  :author "jean0t"
  :license "GPL-3"
  :depends-on ("clack"
               "ningle"
               "lack"
	       "mito"
	       "mito-auth")
  :components ((:module "src"
                :components
                ((:file "main"))))
  :description "TO DO Api"
  :in-order-to ((test-op (test-op "./tests"))))

(defsystem "./tests"
  :author "jean0t"
  :license "GPL-3"
  :depends-on ("."
               "rove")
  :components ((:module "tests"
                :components
                ((:file "main"))))
  :description "Test system for ."
  :perform (test-op (op c) (symbol-call :rove :run c)))
