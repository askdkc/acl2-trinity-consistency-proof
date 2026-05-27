(in-package "ACL2")

;; ============================================================
;; Gospel sayings witness model
;;
;; Scope:
;;   Only relations stated by Jesus in the Gospels are encoded.
;;
;; Not asserted:
;;   - Jesus is the only true God.
;;   - The Holy Spirit is the only true God.
;;   - Any later doctrinal label.
;;
;; What is proved:
;;   The sayings encoded below can coexist with:
;;     father != jesus
;;     father != holy-spirit
;;     jesus != holy-spirit
;;   and with one holy-spirit acting in multiple disciples.
;; ============================================================


;; ------------------------------------------------------------
;; Named referents used in the formalization
;; ------------------------------------------------------------

(defun gospel-agent-p (x)
  (if (member-equal x '(father jesus holy-spirit))
      t
      nil))

(defun disciple-p (x)
  (if (member-equal x '(disciple-a disciple-b))
      t
      nil))


(defthm named-agents-are-distinct
    (and
     (not (equal 'father 'jesus))
     (not (equal 'father 'holy-spirit))
     (not (equal 'jesus 'holy-spirit)))
  :rule-classes nil)


(defthm named-disciples-are-distinct
    (not (equal 'disciple-a 'disciple-b))
  :rule-classes nil)


;; ------------------------------------------------------------
;; Abstract relations extracted from Jesus' sayings
;;
;; The local definitions below are only witnesses.
;; After ENCAPSULATE succeeds, they are hidden.
;; ------------------------------------------------------------

(encapsulate
 (((confesses-one-god *) => *)
  ((only-true-god *) => *)
  ((sends * *) => *)
  ((one-with * *) => *)
  ((gives-life *) => *)
  ((honor-as * *) => *)
  ((has-precreation-glory-with * *) => *)
  ((asks-father-for-helper * * *) => *)
  ((another-helper *) => *)
  ((sends-in-name-of * * *) => *)
  ((sends-from * * *) => *)
  ((indwells * *) => *)
  ((teaches * *) => *)
  ((guides-into-truth * *) => *)
  ((testifies-about * *) => *)
  ((glorifies * *) => *)
  ((has-all-of * *) => *)
  ((baptize-in-one-name * * *) => *))

 ;; ----------------------------------------------------------
 ;; Local witness implementation
 ;; ----------------------------------------------------------

 ;; Mark 12:29
 ;; Jesus confesses that God is one.
 (local
  (defun confesses-one-god (speaker)
    (equal speaker 'jesus)))

 ;; John 17:3
 ;; Jesus addresses the Father as "the only true God."
 (local
  (defun only-true-god (x)
    (equal x 'father)))

 ;; John 17:3
 ;; The Father sent Jesus.
 (local
  (defun sends (sender sent)
    (and (equal sender 'father)
         (equal sent 'jesus))))

 ;; John 10:30; John 17:21-22
 ;;
 ;; "One" is intentionally modeled as a relation other than EQUAL.
 ;; Jesus uses comparable "one" language for distinct disciples.
 (local
  (defun one-with (x y)
    (or
     (and (equal x 'jesus)
          (equal y 'father))
     (and (equal x 'father)
          (equal y 'jesus))
     (and (equal x 'disciple-a)
          (equal y 'disciple-b))
     (and (equal x 'disciple-b)
          (equal y 'disciple-a)))))

 ;; John 5:21
 (local
  (defun gives-life (x)
    (or (equal x 'father)
        (equal x 'jesus))))

 ;; John 5:23
 ;; The Son is to be honored as the Father is honored.
 (local
  (defun honor-as (honored standard)
    (and (equal honored 'jesus)
         (equal standard 'father))))

 ;; John 17:5
 (local
  (defun has-precreation-glory-with (x y)
    (and (equal x 'jesus)
         (equal y 'father))))

 ;; John 14:16
 ;; Jesus asks the Father for another helper.
 (local
  (defun asks-father-for-helper (asker father helper)
    (and (equal asker 'jesus)
         (equal father 'father)
         (equal helper 'holy-spirit))))

 ;; John 14:16-17
 (local
  (defun another-helper (x)
    (equal x 'holy-spirit)))

 ;; John 14:26
 ;; The Father sends the Holy Spirit in Jesus' name.
 (local
  (defun sends-in-name-of (sender sent name)
    (and (equal sender 'father)
         (equal sent 'holy-spirit)
         (equal name 'jesus))))

 ;; John 15:26
 ;; Jesus sends the Holy Spirit from the Father.
 (local
  (defun sends-from (sender sent origin)
    (and (equal sender 'jesus)
         (equal sent 'holy-spirit)
         (equal origin 'father))))

 ;; John 14:17
 ;; The same Holy Spirit is in multiple disciples.
 (local
  (defun indwells (spirit disciple)
    (and
     (equal spirit 'holy-spirit)
     (if (member-equal disciple '(disciple-a disciple-b))
         t
         nil))))

 ;; John 14:26
 (local
  (defun teaches (teacher disciple)
    (and
     (equal teacher 'holy-spirit)
     (if (member-equal disciple '(disciple-a disciple-b))
         t
         nil))))

 ;; John 16:13
 (local
  (defun guides-into-truth (guide disciple)
    (and
     (equal guide 'holy-spirit)
     (if (member-equal disciple '(disciple-a disciple-b))
         t
         nil))))

 ;; John 15:26
 (local
  (defun testifies-about (witness subject)
    (and (equal witness 'holy-spirit)
         (equal subject 'jesus))))

 ;; John 16:14
 (local
  (defun glorifies (actor subject)
    (and (equal actor 'holy-spirit)
         (equal subject 'jesus))))

 ;; John 16:15
 ;; "All that the Father has is mine."
 (local
  (defun has-all-of (possessor source)
    (and (equal possessor 'jesus)
         (equal source 'father))))

 ;; Matthew 28:19
 ;; Father, Son, and Holy Spirit occur under one singular "name".
 (local
  (defun baptize-in-one-name (x y z)
    (and (equal x 'father)
         (equal y 'jesus)
         (equal z 'holy-spirit))))

 ;; ----------------------------------------------------------
 ;; Constraints corresponding to sayings
 ;; ----------------------------------------------------------

 ;; Mark 12:29
 (defthm jesus-confesses-one-god
     (confesses-one-god 'jesus)
   :rule-classes nil)

 ;; John 17:3
 (defthm father-is-addressed-as-only-true-god
     (only-true-god 'father)
   :rule-classes nil)

 ;; This does not assert that Jesus or the Holy Spirit satisfy
 ;; ONLY-TRUE-GOD. It only records uniqueness of the referent
 ;; explicitly addressed that way in John 17:3.
 (defthm only-true-god-referent-is-unique
     (implies
      (and (only-true-god x)
           (only-true-god y))
      (equal x y))
   :rule-classes nil)

 ;; John 17:3
 (defthm father-sends-jesus
     (sends 'father 'jesus)
   :rule-classes nil)

 ;; John 10:30
 (defthm jesus-is-one-with-father
     (one-with 'jesus 'father)
   :rule-classes nil)

 ;; John 17:21-22
 (defthm distinct-disciples-can-be-one
     (one-with 'disciple-a 'disciple-b)
   :rule-classes nil)

 ;; John 5:21-23
 (defthm father-and-jesus-give-life
     (and
      (gives-life 'father)
      (gives-life 'jesus))
   :rule-classes nil)

 (defthm jesus-is-to-be-honored-as-father
     (honor-as 'jesus 'father)
   :rule-classes nil)

 ;; John 17:5
 (defthm jesus-has-precreation-glory-with-father
     (has-precreation-glory-with 'jesus 'father)
   :rule-classes nil)

 ;; John 14:16-17
 (defthm jesus-asks-father-for-another-helper
     (and
      (asks-father-for-helper 'jesus 'father 'holy-spirit)
      (another-helper 'holy-spirit))
   :rule-classes nil)

 ;; John 14:26
 (defthm father-sends-holy-spirit-in-jesus-name
     (sends-in-name-of 'father 'holy-spirit 'jesus)
   :rule-classes nil)

 ;; John 15:26
 (defthm jesus-sends-holy-spirit-from-father
     (sends-from 'jesus 'holy-spirit 'father)
   :rule-classes nil)

 ;; John 14:17
 ;;
 ;; One and the same symbol HOLY-SPIRIT occurs as the subject
 ;; of both indwelling relations. Multiple recipients do not
 ;; imply multiple spirits.
 (defthm same-holy-spirit-indwells-distinct-disciples
     (and
      (indwells 'holy-spirit 'disciple-a)
      (indwells 'holy-spirit 'disciple-b))
   :rule-classes nil)

 ;; John 14:26; John 16:13
 (defthm holy-spirit-teaches-and-guides-disciples
     (and
      (teaches 'holy-spirit 'disciple-a)
      (teaches 'holy-spirit 'disciple-b)
      (guides-into-truth 'holy-spirit 'disciple-a)
      (guides-into-truth 'holy-spirit 'disciple-b))
   :rule-classes nil)

 ;; John 15:26; John 16:14
 (defthm holy-spirit-testifies-about-and-glorifies-jesus
     (and
      (testifies-about 'holy-spirit 'jesus)
      (glorifies 'holy-spirit 'jesus))
   :rule-classes nil)

 ;; John 16:15
 (defthm jesus-has-all-that-father-has
     (has-all-of 'jesus 'father)
   :rule-classes nil)

 ;; Matthew 28:19
 (defthm father-jesus-holy-spirit-under-one-name
     (baptize-in-one-name 'father 'jesus 'holy-spirit)
   :rule-classes nil)

 ;; ----------------------------------------------------------
 ;; Export one combined constraint theorem.
 ;;
 ;; This is what outside proofs should normally :USE.
 ;; ----------------------------------------------------------

 (defthm recorded-sayings-constraints
     (and
      ;; Mark 12:29
      (confesses-one-god 'jesus)

      ;; John 17:3
      (only-true-god 'father)
      (sends 'father 'jesus)

      ;; John 10:30; John 17:21-22
      (one-with 'jesus 'father)
      (one-with 'disciple-a 'disciple-b)

      ;; John 5:21-23
      (gives-life 'father)
      (gives-life 'jesus)
      (honor-as 'jesus 'father)

      ;; John 17:5
      (has-precreation-glory-with 'jesus 'father)

      ;; John 14:16-17; John 14:26; John 15:26
      (asks-father-for-helper 'jesus 'father 'holy-spirit)
      (another-helper 'holy-spirit)
      (sends-in-name-of 'father 'holy-spirit 'jesus)
      (sends-from 'jesus 'holy-spirit 'father)

      ;; John 14:17; John 14:26; John 16:13
      (indwells 'holy-spirit 'disciple-a)
      (indwells 'holy-spirit 'disciple-b)
      (teaches 'holy-spirit 'disciple-a)
      (teaches 'holy-spirit 'disciple-b)
      (guides-into-truth 'holy-spirit 'disciple-a)
      (guides-into-truth 'holy-spirit 'disciple-b)

      ;; John 15:26; John 16:14-15
      (testifies-about 'holy-spirit 'jesus)
      (glorifies 'holy-spirit 'jesus)
      (has-all-of 'jesus 'father)

      ;; Matthew 28:19
      (baptize-in-one-name 'father 'jesus 'holy-spirit))
   :rule-classes nil))


;; ============================================================
;; Final results
;; ============================================================

;; ------------------------------------------------------------
;; 1. The sayings coexist with distinction among:
;;      father, jesus, holy-spirit.
;; ------------------------------------------------------------

(defthm sayings-coexist-with-distinct-agents
    (and
     (not (equal 'father 'jesus))
     (not (equal 'father 'holy-spirit))
     (not (equal 'jesus 'holy-spirit))

     (confesses-one-god 'jesus)
     (only-true-god 'father)
     (sends 'father 'jesus)

     (one-with 'jesus 'father)

     (gives-life 'father)
     (gives-life 'jesus)
     (honor-as 'jesus 'father)

     (has-precreation-glory-with 'jesus 'father)

     (asks-father-for-helper 'jesus 'father 'holy-spirit)
     (another-helper 'holy-spirit)
     (sends-in-name-of 'father 'holy-spirit 'jesus)
     (sends-from 'jesus 'holy-spirit 'father)

     (testifies-about 'holy-spirit 'jesus)
     (glorifies 'holy-spirit 'jesus)
     (has-all-of 'jesus 'father)

     (baptize-in-one-name 'father 'jesus 'holy-spirit))
  :hints
  (("Goal"
    :use
    (named-agents-are-distinct
     recorded-sayings-constraints)))
  :rule-classes nil)


;; ------------------------------------------------------------
;; 2. "One" does not force numerical identity in this model.
;;
;;    Jesus and Father can stand in ONE-WITH while remaining
;;    distinct, and Jesus' own language concerning disciples is
;;    represented in the same way.
;; ------------------------------------------------------------

(defthm one-with-does-not-force-equal
    (and
     (one-with 'jesus 'father)
     (not (equal 'jesus 'father))

     (one-with 'disciple-a 'disciple-b)
     (not (equal 'disciple-a 'disciple-b)))
  :hints
  (("Goal"
    :use
    (named-agents-are-distinct
     named-disciples-are-distinct
     recorded-sayings-constraints)))
  :rule-classes nil)


;; ------------------------------------------------------------
;; 3. One Holy Spirit can indwell multiple distinct disciples.
;;
;;    The subject of both INDWELLS relations is the same object:
;;    HOLY-SPIRIT.  The recipients are distinct.
;; ------------------------------------------------------------

(defthm one-holy-spirit-indwells-multiple-disciples
    (and
     (indwells 'holy-spirit 'disciple-a)
     (indwells 'holy-spirit 'disciple-b)
     (not (equal 'disciple-a 'disciple-b)))
  :hints
  (("Goal"
    :use
    (named-disciples-are-distinct
     recorded-sayings-constraints)))
  :rule-classes nil)


;; ------------------------------------------------------------
;; 4. The Father is the sole referent explicitly encoded as
;;    "only true God", while the other sayings concerning Jesus
;;    and the Holy Spirit remain simultaneously satisfiable.
;;
;;    This intentionally does NOT assert:
;;      (only-true-god 'jesus)
;;      (only-true-god 'holy-spirit)
;; ------------------------------------------------------------

(defthm father-only-true-god-language-coexists-with-other-sayings
    (and
     (only-true-god 'father)

     (implies
      (and (only-true-god x)
           (only-true-god y))
      (equal x y))

     (not (equal 'father 'jesus))
     (not (equal 'father 'holy-spirit))
     (not (equal 'jesus 'holy-spirit))

     (sends 'father 'jesus)
     (one-with 'jesus 'father)
     (gives-life 'jesus)
     (honor-as 'jesus 'father)
     (has-precreation-glory-with 'jesus 'father)

     (another-helper 'holy-spirit)
     (sends-in-name-of 'father 'holy-spirit 'jesus)
     (sends-from 'jesus 'holy-spirit 'father)
     (indwells 'holy-spirit 'disciple-a)
     (indwells 'holy-spirit 'disciple-b)
     (glorifies 'holy-spirit 'jesus))
  :hints
  (("Goal"
    :use
    (only-true-god-referent-is-unique
     named-agents-are-distinct
     recorded-sayings-constraints)))
  :rule-classes nil)
