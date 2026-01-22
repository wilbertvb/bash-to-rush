#!/usr/bin/env rust-script
use std::env;

fn main() {
    // Intentamos leer la variable, si no existe o es inválida, usamos el default
    let log_level = env::var("LOG_LEVEL").unwrap_or_else(|_| "info".into());
    println!("Nivel de log: {log_level}");
}
