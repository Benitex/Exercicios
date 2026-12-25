;; cheating to avoid mutability

(defn remove-and-count [element-to-remove sequence]
  (let [list-without-elements (filter #(not= % element-to-remove) sequence)]
    [list-without-elements
     (- (count sequence) (count list-without-elements))]))

(remove-and-count 2 [0 1 2 2 3 0 4 2])
