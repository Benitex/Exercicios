(defmacro true () t)
(defmacro false () nil)

(defmacro <- (variable value)
  `(setf ,variable ,value))

(defmacro :> (argument-1 operator &rest argument-2)
  `(,operator ,argument-1 ,@argument-2))

; (defmacro attribute (name value &key in-constructor)
;   `(,name))

(defun range (start end)
  (loop for i from start to end collect i))

(defmacro new (class-name &rest arguments)
  `(make-instance ',class-name ,@arguments))

(defmacro ∘ (&rest functions)
  `(~> ,@(reverse functions)))

(defmacro ~> (&rest functions)
  (let ((value (gensym)))
    `(lambda (,value)
      ,(reduce #'accumulate-expressions functions :initial-value value))))

(defun accumulate-expressions (previous-expressions next-function)
  (cond
    ((not (listp next-function))
     `(,next-function ,previous-expressions))

    ((find '_ next-function)
     (substitute previous-expressions '_ next-function))

    (t `(funcall ,next-function ,previous-expressions))))

; (defmacro ~> (&rest function-symbols)
;   `(let ((functions (function-symbols-to-references ,@function-symbols)))
;     (lambda (value)
;       (dolist (new-function functions value)
;         (setf value (funcall new-function value))))))

; (defmacro function-symbols-to-references (&rest symbols)
;   `(list ,@(mapcar (lambda (function-symbol) `#',function-symbol) symbols)))

(defmacro to-1-paramether (operation &rest parameters)
  (let ((value (gensym)))
    `(lambda (,value)
      (,operation ,@(substitute value '_ parameters)))))
