(defun test (x y)
  (declare (type number x y))
  (+ x y))

(defun quick-sort (list)
  (if (<= (length list) 1) (return-from quick-sort list))

  (let* ((pivot (elt list 0))

         (greater-elements (remove-if-not (lambda (element) (> element pivot)) list))
         (smaller-elements (remove-if-not (lambda (element) (< element pivot)) list))
         (equal-elements (remove-if-not (lambda (element) (eql element pivot)) list))

         (greater-sorted (quick-sort greater-elements))
         (smaller-sorted (quick-sort smaller-elements)))

    (append smaller-sorted equal-elements greater-sorted)))

(quick-sort '(4 1 3 2))

(let ((x 0))
  (:> x <- 1))

(let ((new-fun (:> reverse ∘ cdr)))
  (funcall new-fun '(1 5 3)))

(funcall (~> cdr reverse) '(1 5 3))

(funcall (to-1-paramether + 1 _ 1) 1)

(funcall (~> (sort _ #'<)
             cdr
             reverse)
         '(5 3 7))

(reduce #'+ (mapcar (lambda (number) (* number number)) (range 1 64)))

(funcall (~> (mapcar (lambda (number) (* number number)) _)
             (reduce #'+ _))
         (range 1 64))
