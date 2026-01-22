#!/usr/bin/env rust-script

use std::process::Command;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    // 1. Ejecutamos y capturamos (equivalente a $(...))
    let salida = Command::new("date").arg("+%Y-%m-%d").output()?;

    // 2. Convertimos bytes a String y limpiamos el \n final (como hace Bash)
    let fecha = String::from_utf8(salida.stdout)?.trim().to_string();

    // 3. Imprimimos (equivalente a echo)
    println!("Hoy es: {fecha}");

    Ok(())
}
