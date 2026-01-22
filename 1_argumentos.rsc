#!/usr/bin/env rust-script

use std::env;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let mut args = env::args().skip(1); // Saltamos el nombre del script

    // Extraemos los valores o lanzamos error si faltan
    let nombre = args.next().ok_or("Falta el argumento: <nombre>")?;
    let repeticiones: u32 = args.next()
        .ok_or("Falta el argumento: <repeticiones>")?
        .parse()?;

    for i in 1..=repeticiones {
        println!("{i}.- Hola {nombre}");
    }

    Ok(())
}
