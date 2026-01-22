#!/usr/bin/env rust-script

fn main() {
    let entrada = "25"; // Vendría de un argumento

    // El parseo ya descarta texto no numérico. 
    // Luego validamos el rango de forma matemática.
    match entrada.parse::<u8>() {
        Ok(edad) if (0..=120).contains(&edad) => println!("Edad válida: {edad}"),
        _ => eprintln!("Error: La edad debe ser un número entre 0 y 120"),
    }
}
