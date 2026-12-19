(define-module (fruix packages updates)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix utils)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix git-download)
  #:use-module (gnu packages backup)
  #:use-module (gnu packages autotools))

(define-public snapraid-15
  (package
   (inherit snapraid)
   (name "snapraid")
   (version "15.2")
   (source
     (origin
       (method git-fetch)
       (uri (git-reference
             (url "https://github.com/amadvance/snapraid")
             (commit (string-append "v" version))))
       (file-name (git-file-name name version))
       (sha256
        (base32 "1d8pwzsk0wk2j7xc5db4aawk8n42mzf8cjrgwbb32njcgsjrsa18"))))
   (native-inputs
     (list automake autoconf-2.73))))