#!/usr/bin/env rust-script

//! ```cargo
//! [dependencies]
//! rayon = "1.8"
//! ```

use rayon::prelude::*;
use std::process::Command;
use std::process::Stdio;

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

    println!("Iniciando comprobación paralela con Rayon de {} servidores...", servidores.len());

    // AQUÍ ESTÁ LA MAGIA: .into_par_iter() en lugar de .into_iter()
    servidores.into_par_iter().for_each(|ip| {
        let status = Command::new("ping")
            .args(["-c", "1", "-W", "1", ip])
            .stdout(Stdio::null())
            .stderr(Stdio::null())
            .status();

        match status {
            Ok(s) if s.success() => println!("✅ {ip} está vivo"),
            _ => println!("❌ {ip} está caído o no responde"),
        }
    });

    println!("Monitorización finalizada en tiempo récord.");
}
