(in-package #:cl-user)

(uiop:define-package trivial-stubs/all
  (:use #:cl)
  (:nicknames #:trivial-stubs)
  (:export #:with-stub
           #:with-stubs
           #:with-stub-value))

(in-package #:trivial-stubs/all)

(defmacro with-stub ((name fn) &body body)
  "Temporarily set the fdefinition of NAME to FN during BODY."
  (let ((sym (gensym "SYM")) (old (gensym "OLD")) (had (gensym "HAD")))
    `(let* ((,sym ',name)
            (,had (fboundp ,sym))
            (,old (when ,had (fdefinition ,sym))))
       (unwind-protect
            (progn
              (setf (fdefinition ,sym) ,fn)
              ,@body)
         (if ,had
             (setf (fdefinition ,sym) ,old)
             (fmakunbound ,sym))))))

(defmacro with-stubs (bindings &body body)
  "Set multiple `with-stub' BINDINGS simultaneously within the context of BODY."
  (if (null bindings)
      `(progn ,@body)
      `(with-stub ,(car bindings)
         (with-stubs ,(cdr bindings) ,@body))))

(defmacro with-stub-value ((name value) &body body)
  "Set the value of NAME to VALUE in the context of BODY."
  `(with-stub (,name (lambda (&rest _) ,value)) ,@body))

(defmacro with-stub-values (bindings &body body)
  "Set multiple `with-stub-value' BINDINGS simultaneously within the context of BODY."
  (if (null bindings)
      `(progn ,@body)
      `(with-stub-value ,(car bindings)
         (with-stub-values ,(cdr bindings) ,@body))))
