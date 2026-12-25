(defn fizz-buzz [n]
  (->> (range 1 (+ n 1))
       (map (fn [x]
              (let [divisible-by-5? (== 0 (mod x 5))
                    divisible-by-3? (== 0 (mod x 3))]

                (cond
                  (and divisible-by-3? divisible-by-5?) "FizzBuzz"
                  divisible-by-3? "Fizz"
                  divisible-by-5? "Buzz"
                  :else x))))))

(fizz-buzz 20)
