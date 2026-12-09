(funcall (~> get-frequencies
             (get-n-most-frequent _ 3)
             (reduce #'* _))
         (load-numbers-from-file "day1_input.txt"))

(funcall (~> get-frequencies
             (get-n-least-frequent _ 3)
             (reduce #'* _))
         (load-numbers-from-file "day1_input.txt"))

(defun get-frequencies (numbers)
  (let ((frequencies (make-hash-table)))
    (dolist (number numbers)
      (incf (gethash number frequencies 0)))

    frequencies))

(defun get-n-most-frequent (frequencies n)
  (let* ((frequency-list (loop for key being the hash-keys of frequencies
                          collect (cons key (gethash key frequencies))))
         (numbers-sorted-by-frequency (sort frequency-list #'> :key #'cdr)))

    (mapcar #'car (subseq numbers-sorted-by-frequency 0 n))))

(defun get-n-least-frequent (frequencies n)
  (let* ((frequency-list (loop for key being the hash-keys of frequencies
                          collect (cons key (gethash key frequencies))))
         (numbers-sorted-by-frequency (sort frequency-list #'< :key #'cdr)))

    (mapcar #'car (subseq numbers-sorted-by-frequency 0 n))))

(defun load-numbers-from-file (file-path)
  (with-open-file (stream file-path)
    (loop for line = (read-line stream nil :eof)
          until (:> line eq :eof)
          collect (parse-integer line))))
