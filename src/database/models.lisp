(defpackage :todo-cl/database
  (:use :cl :mito :mito-auth)
  (:export #'user #'todo))

(in-package :todo-cl/database)

(defclass user (has-secure-password)
  ((username :col-type (:varchar 64)
	     :initarg :username
	     :accessor user-name)
   (email :col-type (:varchar 255)
	  :initarg :email
	  :accessor user-email)
   (:metaclass dao-table-class))
  
(defclass todo ()
  ((title :col-type (:varchar 128)
	  :initarg :title
	  :accessor todo-title)
   (description :col-type (:varchar 512)
		:initarg :description
		:accessor todo-description)
   (status :col-type (:boolean nil)
	   :initarg :status
	   :accessor todo-status)))
