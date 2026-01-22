#!/usr/bin/env rust-script
use std::fs::File;
use std::io::{self, BufRead};

fn main() -> io::Result<()> {
    let archivo = File::open("access_log.txt")?;
    let lector = io::BufReader::new(archivo);

    for linea in lector.lines() {
        let l = linea?; // Manejo de error si la línea es corrupta
        if l.contains("ERROR") {
            println!("Cuidado: {l}");
        }
    }
    Ok(())
}
