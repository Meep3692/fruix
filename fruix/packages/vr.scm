(define-module (fruix packages vr)
  #:use-module ((guix licenses) #:prefix license:)
  #:use-module (guix utils)
  #:use-module (guix gexp)
  #:use-module (guix packages)
  #:use-module (guix build-system cmake)
  #:use-module (guix git-download)
  #:use-module (gnu packages graphics)
  #:use-module (gnu packages pkg-config)
  #:use-module (gnu packages image-processing)
  #:use-module (gnu packages boost)
  #:use-module (gnu packages gl)
  #:use-module (gnu packages algebra)
  #:use-module (gnu packages oneapi)
  #:use-module (gnu packages ccache)
  #:use-module (gnu packages pretty-print)
  #:use-module (gnu packages compression)
  #:use-module (gnu packages python)
  #:use-module (gnu packages freedesktop)
  #:use-module (gnu packages xdisorg)
  #:use-module (gnu packages video)
  #:use-module (gnu packages serialization)
  #:use-module (gnu packages sqlite))

(define-public monado-slam
  (package
   (inherit monado)
   (name "monado-slam")
   (source (origin
            (method git-fetch)
            (uri (git-reference
                  (url "https://gitlab.freedesktop.org/thaytan/monado")
                  (commit "b1c850a0")))
            (sha256
             (base32 "0p01p3vrqvvxvs5hzfcjqhg74ar9si27k7kd8dvh68pimihbdjxb"))))
   (inputs (modify-inputs (package-inputs monado)
                          (append opencv basalt)))
   (arguments
    (ensure-keyword-arguments
     (package-arguments monado)
     '(#:tests? #f)))
   (synopsis "Monado with the necessary dependencies for SLAM camera tracking")))

(define-public pangolin
  (package
   (name "pangolin")
   (version "0.9.6")
   (source (origin
            (method git-fetch)
            (uri (git-reference
                  (url "https://github.com/stevenlovegrove/Pangolin")
                  (commit (string-append "v" version))))
            (sha256
             (base32 "1zlgx4g4ylbs6a6047anm4pw0w556l2kw3amzyjpx8lgn5cz3c2r"))))
   (build-system cmake-build-system)
   (arguments (list #:tests? #f))
   (inputs (list mesa
                 glew
                 libglvnd
                 libepoxy
                 python
                 wayland
                 wayland-protocols
                 libxkbcommon
                 ffmpeg
                 eigen))
   (home-page "https://github.com/stevenlovegrove/Pangolin")
   (synopsis "Pangolin is a lightweight portable rapid development library for managing OpenGL display / interaction and abstracting video input.")
   (description "Pangolin is a lightweight portable rapid development library for managing OpenGL display / interaction and abstracting video input. At its heart is a simple OpenGl viewport manager which can help to modularise 3D visualisation without adding to its complexity, and offers an advanced but intuitive 3D navigation handler. Pangolin also provides a mechanism for manipulating program variables through config files and ui integration, and has a flexible real-time plotter for visualising graphical data.")
   (license license:expat)))

(define-public basalt
  (package
   (name "basalt")
   (version "release-30ece25f")
   (source (origin
            (method git-fetch)
            (uri (git-reference
                  (url "https://gitlab.freedesktop.org/mateosss/basalt")
                  (commit version)
                  (recursive? #t)))
            (sha256
             ;(base32 "060c2xvlsdnj42bd4vjsjzmn8hkkbpwfwlp0ymsxdwih499kc164")))) ;non-recursive
             (base32 "0hmfdqczmq0qz2s7f1bc17x41a37rndypfb02crmiwj8idpmps7b"))))
   (build-system cmake-build-system)
   (arguments
    (list #:tests? #f
          ;#:configure-flags
          ;#~(list (string-append "-DEIGEN3_INCLUDE_DIR=" (assoc-ref %build-inputs "eigen") "/include/eigen3")
          ;        (string-append "-DEIGEN_ROOT=" (assoc-ref %build-inputs "eigen")))
          #:generator "Ninja"
        ;   #:phases
        ;      #~(modify-phases %standard-phases
        ;          (add-after 'unpack 'find-eigen
        ;           (lambda* (#:key outputs #:allow-other-keys)
        ;             (substitute* "cmake_modules/FindEigen3.cmake"
        ;               ; Kill it
        ;               ((".*")
        ;                 "")))))))
    ))
   (native-inputs (list pkg-config))
   (inputs (list boost
                 opencv
                 glew
                 eigen
                 onetbb
                 fmt
                 lz4
                 pangolin
                 yaml-cpp
                 sqlite
                 ;Shit for vendorized pangolin
                 mesa
                 glew
                 libglvnd
                 libepoxy
                 python
                 wayland
                 wayland-protocols
                 libxkbcommon
                 ffmpeg))
   (home-page "https://github.com/CIFASIS/basalt-xr")
   (synopsis "A fork of Basalt improved for tracking XR devices with Monado.")
   (description "Self motion tracking using cameras and inertial measurement.")
   (license license:bsd-3)))