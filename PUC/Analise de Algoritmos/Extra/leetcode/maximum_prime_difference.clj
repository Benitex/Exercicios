(declare prime?)

(def primes
  (->> (range)
       (drop 1)
       (map (fn [number] (+ 1 (* 2 number))))
       (filter prime?)
       (cons 2)))

(def prime?
  (memoize
   (fn [number]
     (cond
       (< number 2) false
       (= number 2) true
       (even? number) false
       :else (every? (fn [previous]
                       (not= 0 (mod number previous)))
                     (take-while (fn [prime] (<= (* prime prime) number)) primes))))))

(defn maximum-prime-difference [numbers]
  (let [prime-indices (keep-indexed (fn [index value]
                                      (when (prime? value) index))
                                    numbers)]
    (if (empty? prime-indices) nil

      (- (last prime-indices) (first prime-indices)))))



(maximum-prime-difference [4 2 9 5 3])
(maximum-prime-difference [4 8 2 8])
