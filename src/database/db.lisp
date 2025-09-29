(defpackage :todo-cl/database
  (:use :cl :mito)
  (:export :connect-db :make-migration))

(in-package :todo-cl/database)


(setf *auto-migration-mode* t) ; each time a model is changed it will migrate

(defun connect-db (database) ; symbol to the database
  "Connect to the database and returns its connector"
  (connect-toplevel database
		    :database-name (uiop:getenv "database-name")
		    :username (uiop:getenv "database-username")
		    :password (uiop:getenv "database-password")))


(defun make-migration (connection &rest tables)
  "Make the migration"
  (migrate-table tables))
