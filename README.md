# Simple Auto Messages Mod (Project Zomboid 41.78)

Este mod envía mensajes automáticos al chat global del servidor cada cierto tiempo.

## Instalación

1. Copia la carpeta `PZ_AutoMessageMod` dentro de la carpeta de mods de tu servidor o cliente.
   - Ruta usual en Windows: `C:\Users\TuUsuario\Zomboid\mods\`
2. Activa el mod en el menú de "Mods".
3. Si es un servidor dedicado, añade el Mod ID (`SimpleAutoMessages`) a tu configuración del servidor (`servertest.ini` o similar) en la sección `Mods=`.

## Configuración (Sandbox Options)

Puedes configurar el mod desde las **Opciones de Sandbox** (Sandbox Vars) al crear la partida o editar los ajustes del servidor:

- **Activar Mensajes Automáticos**: Activa/Desactiva el mod.
- **Intervalo (Minutos)**: Tiempo real entre cada mensaje.
- **Mensajes Aleatorios**: Si se activa, elige mensajes al azar. Si no, sigue el orden.
- **Lista de Mensajes**: Escribe los mensajes separados por punto y coma `;`. 
  - Ejemplo: `Bienvenido al servidor;Recuerda unirte a Discord;Reinicio a las 12`

## Archivos del Mod

- `mod.info`: Información del mod.
- `media/lua/shared/SimpleAutoMessages_Options.lua`: Define las opciones.
- `media/lua/server/SimpleAutoMessages_Server.lua`: Lógica del servidor (temporizador y envío).
- `media/lua/shared/Translate/ES/Sandbox_ES.txt`: Traducción al español.
