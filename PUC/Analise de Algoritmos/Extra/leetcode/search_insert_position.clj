(defn search-insert [numbers target]
  (letfn [(search-insert-iteration [numbers offset]
            (if (empty? numbers)
              offset

              (let [center-position (quot (count numbers) 2)
                    center-value (nth numbers center-position)]

                (cond
                  (> target center-value) (recur (subvec numbers (inc center-position))
                                                 (+ offset center-position 1))

                  (< target center-value) (recur (subvec numbers 0 center-position)
                                                 offset)

                  :else (+ offset center-position)))))]

    (search-insert-iteration numbers 0)))

(search-insert [1 3 5 6] 5)
(search-insert [1 3 5 6] 2)
(search-insert [1 3 5 6] 7)
