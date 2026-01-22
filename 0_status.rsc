#!/usr/bin/env rust-script

use std::fs;
use std::io::Result;

fn main() -> Result<()> {
    let dir_path = "/root/test_dir";
    // El oprador '?' sustituyo al 'if [ $? -eq 0 ]'
    // si mkdir falla, el script termina aqui y devuvle el error
    fs::create_dir(dir_path)?;
    println!("Directorio creado con exito");
    Ok(())
}
