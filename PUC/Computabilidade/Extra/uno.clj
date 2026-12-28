(require '[clojure.string])

(def number-of-cards-in-starting-hand 7)

(def deck
  (for [color [:red :yellow :green :blue]
        value (range 1 10)]
    {:color color :value value}))

(defn remove-first [element collection]
  (let [[before after] (split-with #(not= % element) collection)]
    (if-not (empty? after)
      (into (rest after) before)
      before)))

(defn try-draw-card [player game-state]
  (if (empty? (:deck game-state)) game-state

      (-> game-state
          (update-in [:players-hands player] conj (first (:deck game-state)))
          (update :deck rest))))

(defn- initial-hands [deck number-of-players]
  (->> deck
       (partition number-of-cards-in-starting-hand)
       (take number-of-players)
       (mapv vec)))

(defn initial-game-state [number-of-players]
  (let [shuffled-deck (shuffle deck)
        hands (initial-hands shuffled-deck number-of-players)
        deck-after-draws (drop (* number-of-players number-of-cards-in-starting-hand) shuffled-deck)]

    {:turn-player -1
     :deck (rest deck-after-draws)
     :players-hands hands
     :cards-played [(first deck-after-draws)]}))

(defn next-player [previous-game-state]
  (if-not (= (inc (:turn-player previous-game-state))
             (count (:players-hands previous-game-state)))
    (inc (:turn-player previous-game-state))
    0))

(defn- with-turn-change [previous-game-state]
  (assoc previous-game-state :turn-player (next-player previous-game-state)))

(defn next-game-state [previous-game-state action]
  (let [action-type (:action-type action)
        action-value (:action-value action)

        turn-player (next-player previous-game-state)
        player-hand ((:players-hands previous-game-state) turn-player)]

    (with-turn-change
      (case action-type
        :play (-> previous-game-state
                  (assoc-in [:players-hands turn-player] (vec (remove-first action-value player-hand)))
                  (update :cards-played conj action-value))

        :pass (try-draw-card turn-player previous-game-state)))))

(defn is-game-over? [game-state]
  (some empty? (:players-hands game-state)))

(defn is-card-playable? [card game-state]
  (let [target-card (last (:cards-played game-state))]
    (or (= (:color card) (:color target-card))
        (= (:value card) (:value target-card)))))

(defn- try-get-action-from [input game-state]
  (cond
    (re-matches #"[0-9]+" input) (let [hand ((:players-hands game-state) (next-player game-state))
                                       card (hand (parse-long input))]
                                   {:action-type :play
                                    :action-value card})

    (= input "pass") {:action-type :pass}))

(defn- is-input-valid? [input game-state]
  (or (= input "pass")

      (and (re-matches #"[0-9]+" input)

           (let [card-index (parse-long input)
                 player-hand ((:players-hands game-state) (next-player game-state))]
             (and (>= card-index 0) (< card-index (count player-hand))))

           (let [card (:action-value (try-get-action-from input game-state))]
             (is-card-playable? card game-state)))))

(defn- sanitize-input [input]
  (-> input
      clojure.string/trim
      clojure.string/lower-case))

(defn- ask-for-input! [game-state]
  (loop []
    (flush)
    (let [input (sanitize-input (read-line))]
      (if-not (is-input-valid? input game-state)
        (recur)
        input))))

(defn random-action-strategy [previous-game-state]
  (let [turn-player (next-player previous-game-state)
        player-hand ((:players-hands previous-game-state) turn-player)

        available-actions (->> (range 0 (count player-hand))
                               (map str)
                               (map #(try-get-action-from % previous-game-state))
                               (filter #(is-card-playable? (:action-value %) previous-game-state)))]

    (if-not (empty? available-actions)
      (rand-nth available-actions)
      {:action-type :pass})))

(defn display! [game-state]
  (let [player-hand ((:players-hands game-state) 0)]
    (cond
      (is-game-over? game-state) (if (empty? player-hand)
                                   (print "You won!")
                                   (print "You lost..."))

      (= 0 (next-player game-state)) (print "Target card:" (last (:cards-played game-state)) "\n"
                                            "Your hand:\n" (map-indexed vector player-hand) "\n")

      :else (print "Target card:" (last (:cards-played game-state)) "\n")))
  (flush)
  (Thread/sleep 300))

(defn game-loop [game-state]
  (display! game-state)
  (cond
    (is-game-over? game-state) ()

    (= 0 (next-player game-state)) (let [action (try-get-action-from (ask-for-input! game-state) game-state)]
                                      (recur (next-game-state game-state action)))

    :else (recur (next-game-state game-state (random-action-strategy game-state)))))

(defn simulation [game-state]
  (if (is-game-over? game-state) [game-state]
    (let [previous-game-states (simulation (next-game-state game-state (random-action-strategy game-state)))]
      (conj previous-game-states game-state))))


(game-loop (initial-game-state 4))
(simulation (initial-game-state 4))
