;; ---------------------------------------------------
;; Guestbook Smart Contract (Complete Version)
;; ---------------------------------------------------
;; A decentralized guestbook that allows users to:
;;  - Sign the guestbook with a message
;;  - Retrieve their or others' messages
;;  - Clear their own message
;;  - Count total number of signers
;;  - List all signers
;;  - Check if a specific user has signed
;;  - Update a signature
;;  - Return contract statistics
;;
;; Author: Your Name
;; ---------------------------------------------------

;; ---------------------------------------------------
;; DATA DEFINITIONS
;; ---------------------------------------------------

;; Fixed map definition to use proper tuple syntax {key: type}
(define-map signatures
  {user: principal}
  {message: (string-utf8 200), timestamp: uint})

(define-data-var signers (list 500 principal) (list))
(define-data-var total-signatures uint u0)

;; ---------------------------------------------------
;; PRIVATE FUNCTION: internal-add-signer
;; Adds a user to the signers list and increments total count.
;; ---------------------------------------------------
(define-private (internal-add-signer (user principal))
  (let (
        (current-signers (var-get signers))
        (already-signed (is-signed? user))
      )
    (if (not already-signed)
        (begin
          ;; Fixed list append - use unwrap! to handle list size limits
          (var-set signers (unwrap! (as-max-len? (append current-signers user) u500) (err "Signers list full")))
          (var-set total-signatures (+ (var-get total-signatures) u1))
          (ok true))
        (ok false))
  )
)

;; ---------------------------------------------------
;; PUBLIC FUNCTION: sign
;; User signs or updates their guestbook entry with a message.
;; ---------------------------------------------------
(define-public (sign (message (string-utf8 200)))
  (let (
        ;; Replace block-height with stacks-block-height
        (time stacks-block-height)
      )
    (begin
      ;; Fixed map-set to use proper tuple syntax {key: value}
      (map-set signatures
        {user: tx-sender}
        {message: message, timestamp: time})
      (unwrap-panic (internal-add-signer tx-sender))
      (ok {signer: tx-sender, message: message, timestamp: time})
    )
  )
)

;; ---------------------------------------------------
;; READ-ONLY FUNCTION: get-signature
;; Fetches a user's signature and timestamp.
;; ---------------------------------------------------
(define-read-only (get-signature (user principal))
  ;; Fixed map-get? to use proper tuple syntax
  (match (map-get? signatures {user: user})
    entry (ok entry)
    (ok {message: u"No signature found", timestamp: u0})
  )
)

;; ---------------------------------------------------
;; PUBLIC FUNCTION: update-signature
;; Allows a user to update their existing message.
;; ---------------------------------------------------
(define-public (update-signature (new-message (string-utf8 200)))
  (if (is-signed? tx-sender)
      (begin
        ;; Fixed map-set to use proper tuple syntax
        ;; Replace block-height with stacks-block-height
        (map-set signatures
          {user: tx-sender}
          {message: new-message, timestamp: stacks-block-height})
        (ok {signer: tx-sender, message: new-message}))
      (err u1)) ;; Changed error to uint error code
)

;; ---------------------------------------------------
;; PUBLIC FUNCTION: clear-signature
;; Deletes the caller's signature but keeps history count intact.
;; ---------------------------------------------------
(define-public (clear-signature)
  (begin
    ;; Fixed map-delete to use proper tuple syntax
    (map-delete signatures {user: tx-sender})
    (ok {signer: tx-sender, status: u"Signature cleared"})
  )
)

;; ---------------------------------------------------
;; READ-ONLY FUNCTION: get-total-signatures
;; Returns total number of unique signers.
;; ---------------------------------------------------
(define-read-only (get-total-signatures)
  (var-get total-signatures)
)

;; ---------------------------------------------------
;; READ-ONLY FUNCTION: list-signers
;; Returns all signer principals.
;; ---------------------------------------------------
(define-read-only (list-signers)
  (var-get signers)
)

;; ---------------------------------------------------
;; READ-ONLY FUNCTION: is-signed?
;; Checks if a user has signed already.
;; ---------------------------------------------------
(define-read-only (is-signed? (user principal))
  ;; Fixed map-get? to use proper tuple syntax
  (is-some (map-get? signatures {user: user}))
)

;; ---------------------------------------------------
;; READ-ONLY FUNCTION: get-contract-stats
;; Returns a summary of current contract status.
;; ---------------------------------------------------
(define-read-only (get-contract-stats)
  ;; Replace block-height with stacks-block-height
  {
    total-signers: (var-get total-signatures),
    sample-count: (len (var-get signers)),
    latest-block: stacks-block-height
  }
)
