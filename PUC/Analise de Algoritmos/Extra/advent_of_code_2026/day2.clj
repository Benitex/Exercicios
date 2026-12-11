(def color-positions {\r 0
                      \o 1
                      \y 2
                      \g 3
                      \b 4
                      \v 5})

(defn distance-to-waypoint [from to]
  (let [start-index (color-positions from)
        end-index (color-positions to)]

    (cond
      (= from to) (count color-positions)
      (< start-index end-index) (- end-index start-index)
      :else (+ end-index (- (count color-positions) start-index)))))


(defn get-total-distance [waypoint-order]
  (let [character-pairs (partition 2 1 (str \r waypoint-order))]

    (reduce (fn [acc [from to]]
              (+ acc (distance-to-waypoint from to)))
            0 character-pairs)))


;; recursive
(defn rearrange-for-max-distance [waypoint-order]
  (letfn [(rearrange-step [waypoints next-waypoint available-types]
            (if (or (empty? waypoints) (nil? next-waypoint))
              ""

              (let [waypoints-left (remove #{next-waypoint} waypoints)
                    count-of-available (- (count waypoints) (count waypoints-left))]

                (str (apply str (repeat count-of-available next-waypoint))
                     (rearrange-step waypoints-left (last available-types) (butlast available-types))))))]

    (rearrange-step waypoint-order \r (remove #{\r} (keys color-positions)))))


;; using frequencies
(defn rearrange-for-max-distance [waypoint-order]
  (let [waypoint-frequencies (frequencies waypoint-order)
        optimal-type-order (cons \r (reverse (remove #{\r} (keys color-positions))))

        optimal-order (mapcat (fn [waypoint-type]
                                (repeat (get waypoint-frequencies waypoint-type 0) waypoint-type))
                              optimal-type-order)]

    (apply str optimal-order)))


(get-total-distance (slurp "day2_input.txt"))
(get-total-distance (rearrange-for-max-distance (slurp "day2_input.txt")))
