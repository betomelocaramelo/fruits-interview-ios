# Fruits: prueba técnica iOS

Tienes **60 minutos**. Puedes usar el asistente de IA que prefieras (Claude Code, Copilot, Cursor, …).
Lo que evaluamos no es cuánto código escribes, sino **cómo decides, cómo diriges a la IA y cómo
verificas lo que produce**. Piensa en voz alta.

## La app

Una lista de frutas; al tocar una se abre su detalle, donde puedes marcarla como favorita.

- UIKit: un `UINavigationController` con dos view controllers, `UITableView` y vistas creadas por
  código.
- `Fruits/Data/FakeFruitBackend.swift` simula un servidor: responde JSON en una cola de fondo, con
  latencia y con errores. **Es el backend: no lo modifiques.**
- La app tiene deuda técnica y también bugs. Encontrarlos es parte de la prueba.

Abre `Fruits.xcodeproj` y corre el scheme `Fruits` en un simulador de iPhone.

Requisitos: Xcode 16 o superior. El proyecto apunta a iOS 17. La carpeta `Fruits/` está
sincronizada con el proyecto: cualquier archivo que agregues ahí se compila sin tocar el
`.xcodeproj`. El proyecto no tiene target de tests todavía.

## El objetivo

1. **Diseñar la documentación de IA** que creas necesaria para que un agente haga este refactor
   bien (y el próximo también). Tú decides qué archivos, cuántos y qué contienen.
2. **Refactorizar el proyecto** usando esa documentación para guiar a la IA.

El único requisito técnico: **la UI termina en SwiftUI**. Todo lo demás (arquitectura, capas,
manejo de estado, navegación, concurrencia, librerías, qué deuda atacas y en qué orden) lo decides
tú. Esperamos que expliques por qué.

No esperamos que termines todo. Esperamos que priorices bien y que lo que entregues funcione.

## Reglas

- `FakeFruitBackend` no se toca: es el contrato con el servidor.
- El comportamiento visible se conserva. Si decides cambiar algo (por ejemplo, corregir un bug),
  dilo y explica por qué.
- Lo que entregues debe compilar y correr.

## Paso a paso

Úsalo como guion para explicarnos tu enfoque. Al final de cada paso cuéntanos qué hiciste y qué
dejaste fuera.

| # | Tiempo | Paso | Qué esperamos ver |
|---|---|---|---|
| 0 | 0–5 | **Explorar** | Corres la app y lees el código. |
| 1 | 5–12 | **Diagnóstico** | Lista priorizada de deuda técnica y riesgos. ¿Qué rompe en producción y qué es solo feo? |
| 2 | 12–22 | **Diseño y documentación de IA** | Cómo vas a abordar el refactor, en qué orden y por qué, y los archivos que guiarán al agente. |
| 3 | 22–55 | **Refactor** | Ejecutas tu plan con la IA. Avisa cuando cierres cada etapa que definiste. |
| 4 | 55–60 | **Cierre** | Qué quedó, qué sigue, qué riesgos ves, cómo lo verificarías antes de subir a producción. |

Si el tiempo no alcanza, preferimos una parte terminada y funcionando sobre todo el proyecto a
medias.

## Entregable

El repositorio con tus cambios (haz commits por paso si te da tiempo) y tu documentación de IA.
