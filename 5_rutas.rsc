#!/usr/bin/env rust-script
use std::path::PathBuf;

fn main() {
    let mut ruta = PathBuf::from("mi carpeta con espacios");
    ruta.push("notas.txt"); // Añade la barra / automáticamente
    println!("Ruta lista para usar: {}", ruta.display());
}
