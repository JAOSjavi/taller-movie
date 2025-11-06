# Assets de Imágenes

Esta carpeta contiene todas las imágenes utilizadas en la aplicación de películas.

## Estructura

- `movies/` - Imágenes de portadas de películas
- `cast/` - Imágenes de actores/actrices
- `trailers/` - Miniaturas de trailers

## Cómo agregar imágenes

1. Coloca tus imágenes en las carpetas correspondientes
2. Usa nombres descriptivos para los archivos (ej: `the_irishman.jpg`, `joaquin_phoenix.png`)
3. El código ya está configurado para usar estas rutas

## Ejemplo de uso en el código

```dart
// Para películas
Image.asset('assets/images/movies/the_irishman.jpg')

// Para actores
Image.asset('assets/images/cast/joaquin_phoenix.png')

// Para trailers
Image.asset('assets/images/trailers/trailer_1.jpg')
```

