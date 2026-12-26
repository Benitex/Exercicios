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
     :deck deck-after-draws
     :players-hands hands
     :cards-played []}))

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

        :pass (-> previous-game-state
                  (update-in [:players-hands turn-player] conj (first (:deck previous-game-state)))
                  (update :deck rest))

        :skip-turn previous-game-state))))

