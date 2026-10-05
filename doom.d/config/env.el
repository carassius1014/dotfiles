;;; ~/.dotfiles/doom.d/config/env.el -*- lexical-binding: t; -*-

(when (eq system-type 'darwin)
  ;; Ensure Nix-managed paths are in exec-path so Emacs can find binaries like
  ;; ripgrep, gls, etc., even when launched as a GUI app on macOS.
  (dolist (dir '("/etc/profiles/per-user/carassius1014/bin"
                "/run/current-system/sw/bin"
                "/nix/var/nix/profiles/default/bin"))
    (add-to-list 'exec-path dir)
    (unless (string-match-p dir (getenv "PATH"))
      (setenv "PATH" (concat dir ":" (getenv "PATH")))))

  ;; Use GNU ls (gls) from coreutils for dired, since macOS BSD ls does not
  ;; support --dired.
  (setq insert-directory-program "gls"
        dired-use-ls-dired t))

;; envrc-global-mode iterates a snapshot of `buffer-list' while envrc blocks on
;; direnv; a buffer killed meanwhile aborts the sweep with "Selecting deleted
;; buffer". Retry once: the second pass sees a fresh list and cached results.
(defadvice! +direnv--retry-on-deleted-buffer-a (fn &rest args)
  :around #'envrc-global-mode
  (condition-case err
      (apply fn args)
    (error (if (equal (cadr err) "Selecting deleted buffer")
               (apply fn args)
             (signal (car err) (cdr err))))))
