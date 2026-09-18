;;; everforest-light-theme.el --- Light variant of the Everforest theme -*- lexical-binding: t; -*-

;; Copyright (C) 2026 Sergei Mishin

;; Author: Sergei Mishin <sergei.a.mishin@gmail.com>
;; URL: https://github.com/sainnhe/everforest
;; Version: 1.0.0
;; Package-Requires: ((emacs "26.1"))
;; Keywords: faces, theme

;; This file is not part of GNU Emacs.

;;; Commentary:

;; The light variant of Everforest.  Customise `everforest-background' to pick
;; between the `hard', `medium' and `soft' contrast levels.

;;; Code:

(eval-and-compile
  (add-to-list 'load-path
               (file-name-directory
                (or load-file-name
                    (bound-and-true-p byte-compile-current-file)
                    buffer-file-name
                    default-directory))))

(require 'everforest-theme)

(deftheme everforest-light
  "A green based, warm and soft light colour scheme.")

(everforest-theme-create 'light 'everforest-light)

(provide-theme 'everforest-light)

(provide 'everforest-light-theme)

;;; everforest-light-theme.el ends here
