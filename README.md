# ¿Qué personaje eres? — Proyecto Xcode (SwiftUI)

Este paquete contiene el **código fuente Swift completo** de la aplicación. Xcode solo
corre en macOS, así que si únicamente tienes Windows, necesitas una de estas rutas:

## Opción A (gratis, sin Mac): compilar y ver una captura vía GitHub Actions

Este paquete ya incluye `project.yml` (XcodeGen) y `.github/workflows/build-and-screenshot.yml`.
Con eso, un runner macOS **gratuito de GitHub** genera el `.xcodeproj`, compila la app y
te entrega una captura de pantalla como evidencia de que corre — todo desde Windows.

1. Crea un repositorio en GitHub y márcalo como **público** (los runners macOS son
   gratis e ilimitados solo en repos públicos; en privados consumen minutos 10x más rápido).
2. Sube el contenido de este zip al repositorio (arrastrando los archivos en la web de
   GitHub, o con `git add . && git commit -m "proyecto" && git push` desde Windows).
3. Ve a la pestaña **Actions** del repositorio → el workflow "Compilar y capturar
   pantalla" corre solo; si no, dale clic en **Run workflow**.
4. Al terminar (~5 min), entra al run → baja el artefacto **captura-app**: ahí está el
   `screenshot.png` con la app corriendo en el simulador de iPhone.

Esto te sirve para comprobar que el código compila y corre, y como evidencia para
entregar. No te deja interactuar con la app en tiempo real.

## Opción B: rentar un Mac en la nube (para usarlo interactivamente)

Servicios como **MacinCloud** rentan un Mac remoto por hora o por mes al que te
conectas por escritorio remoto desde Windows. Ahí instalas/abres Xcode normal, subes
este zip, y sigues los pasos de la sección "Crear el proyecto en Xcode" de abajo tal
cual como si fuera tu propia Mac. Es la opción más parecida a tener una Mac real y la
mejor si necesitas hacer una demo en vivo.

## Opción C: usar un Mac físico

Laboratorio de cómputo de tu universidad, biblioteca, o el equipo de algún compañero.
Gratis si tienes acceso; simplemente copia esta carpeta y sigue los pasos de abajo.

> Nota: existen formas de correr macOS en una máquina virtual sobre hardware que no es
> de Apple ("Hackintosh"), pero esto va contra el acuerdo de licencia de macOS, así
> que no lo recomendamos ni damos instrucciones para eso.

---

> **Atajo:** si la Mac que uses (propia, prestada o rentada) tiene Homebrew, puedes
> saltarte los pasos 1–3 de abajo: solo corre `brew install xcodegen && xcodegen
> generate` dentro de esta carpeta y el `.xcodeproj` se genera solo, listo para abrir
> con `open QuePersonajeEres.xcodeproj`.

## 1. Crear el proyecto en Xcode

1. Abre **Xcode** → `File > New > Project...`
2. Selecciona la plantilla **iOS > App** → `Next`
3. Configura:
   - **Product Name:** `QuePersonajeEres`
   - **Interface:** SwiftUI
   - **Language:** Swift
4. Guarda el proyecto en cualquier carpeta de tu equipo.

## 2. Reemplazar los archivos generados por defecto

Xcode crea automáticamente `QuePersonajeEresApp.swift` y `ContentView.swift`.
Bórralos del navegador de proyecto (clic derecho → *Delete* → *Move to Trash*).

## 3. Arrastrar los archivos de este paquete

En el **Finder**, arrastra estas carpetas/archivos dentro del navegador de Xcode
(al mismo nivel donde estaban los archivos borrados):

```
QuePersonajeEres/
├── QuePersonajeEresApp.swift
├── Models/
│   ├── CharacterType.swift
│   └── Question.swift
├── Data/
│   └── QuizData.swift
├── ViewModels/
│   └── QuizViewModel.swift
└── Views/
    ├── ContentView.swift
    ├── QuestionView.swift
    └── ResultView.swift
```

En el diálogo que aparece, marca **"Copy items if needed"** y **"Create groups"**,
y confirma que el target `QuePersonajeEres` esté seleccionado.

## 4. Ejecutar

Selecciona un simulador de iPhone (ej. iPhone 16) en la barra superior y presiona
`Cmd + R`. El cuestionario de 5 preguntas debería mostrarse de inmediato.

---

## Cómo cumple cada requisito del planteamiento

| Requisito | Dónde se resuelve |
|---|---|
| a) 5 preguntas determinan el personaje | `QuizData.swift` (arreglo de 5 `Question`) + `QuizViewModel.calculateResult()` |
| b) Lista de opciones seleccionable en pantalla | `QuestionView.swift`, `ForEach` sobre `currentQuestion.options` |
| c) Una sola respuesta, sin poder cambiarla al avanzar | `QuizViewModel.selectAnswer()` bloquea la pregunta en `lockedAnswers` y `QuestionView` deshabilita los botones con `.disabled(viewModel.currentQuestionIsLocked)` |
| d) Al responder la pregunta 5, se cierra y muestra el resultado | `selectAnswer()` detecta `currentIndex == questions.count - 1`, calcula el ganador y activa `isFinished`; `ContentView` cambia a `ResultView` |

## Colecciones, operadores y estructuras iterativas usadas

- **Colecciones:** `Array<Question>` (el cuestionario), `Array<AnswerOption>` (opciones
  por pregunta), `Dictionary<CharacterType, Int>` (`scores`, el marcador de puntos) y
  `Dictionary<UUID, UUID>` (`lockedAnswers`, el registro de respuestas ya bloqueadas).
- **Estructuras iterativas:** `for character in CharacterType.allCases` para
  inicializar/reiniciar el marcador; `for (character, score) in scores` para hallar
  al ganador; `ForEach` en las vistas para dibujar preguntas y opciones.
- **Operadores:** `==` y `!=` para verificar si una pregunta ya fue respondida o si
  una opción es la seleccionada; `>` para comparar puntajes al buscar el máximo;
  `+=` para incrementar el contador del personaje elegido; `=` para asignaciones e
  inicializaciones; el operador ternario `?:` para alternar el color de fondo del
  botón seleccionado.
