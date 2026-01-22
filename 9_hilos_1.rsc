#!/usr/bin/env rust-script

use std::process::Command;
use std::thread;

fn main() {
    let servidores = vec![
        "google.com", "github.com", "atareao.es", "rust-lang.org", "linux.org",
        "debian.org", "archlinux.org", "ubuntu.com", "fedora.org", "kernel.org",
        "duckduckgo.com", "bing.com", "yahoo.com", "wikipedia.org", "wikimedia.org",
        "youtube.com", "vimeo.com", "twitch.tv", "netflix.com", "spotify.com",
        "amazon.com", "ebay.com", "aliexpress.com", "microsoft.com", "apple.com",
        "facebook.com", "instagram.com", "twitter.com", "linkedin.com", "reddit.com",
        "cloudflare.com", "digitalocean.com", "linode.com", "hetzner.com", "ovh.com",
        "docker.com", "kubernetes.io", "ansible.com", "terraform.io", "gitlab.com",
        "stackoverflow.com", "medium.com", "dev.to", "hackernews.com", "slashdot.org",
        "nytimes.com", "bbc.com", "elpais.com", "elmundo.es", "nasa.gov"
    ];
    let mut hilos = vec![];

    for ip in servidores {
        // Creamos un hilo por cada IP
        let hilo = thread::spawn(move || {
            let status = Command::new("ping")
                .args(["-c", "1", "-W", "1", ip])
                .stdout(std::process::Stdio::null()) // Silenciamos la salida
                .stderr(std::process::Stdio::null())
                .status();

            match status {
                Ok(s) if s.success() => println!("✅ {ip} está vivo"),
                _ => println!("❌ {ip} está caído o no responde"),
            }
        });
        hilos.push(hilo);
    }

    // El "colofón": esperar a que todos terminen antes de cerrar el script
    for h in hilos {
        let _ = h.join(); 
    }

    println!("Monitorización finalizada.");
}
