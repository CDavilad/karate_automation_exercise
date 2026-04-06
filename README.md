# Karate API Automation – AutomationExercise

Proyecto de automatización de pruebas de API con el framework **Karate**, apuntando a la API pública de [automationexercise.com](https://automationexercise.com/api_list).

---

## Escenarios de Prueba

| # | Método | Endpoint | Descripción |
|---|--------|----------|-------------|
| TC01 | **GET** | `/api/productsList` | Obtiene todos los productos y valida la estructura de la respuesta |
| TC02 | **POST** | `/api/searchProduct` | Busca productos por palabra clave (`top`) y valida los resultados |
| TC03 | **PUT** | `/api/updateAccount` | Crea un usuario, actualiza sus datos y limpia los datos de prueba |
| TC04 | **DELETE** | `/api/deleteAccount` | Crea un usuario, elimina la cuenta y verifica que ya no exista |

---

## Requisitos Previos

| Herramienta | Versión mínima | Verificar con |
|-------------|----------------|---------------|
| Java JDK | 11 | `java -version` |
| Apache Maven | 3.6 | `mvn -version` |
| Conexión a internet | — | Necesaria para acceder a la API |

---

## Estructura del Proyecto

```
karate_automation_exercise/
├── pom.xml                                        ← Dependencias Maven (Karate 1.4.1 + JUnit 5)
├── README.md
└── src/
    └── test/
        └── java/
            ├── karate-config.js                   ← Configuración global (baseUrl)
            └── api/
                ├── ApiRunner.java                 ← Runner JUnit 5
                ├── TC01_GET_ProductsList.feature  ← Escenario GET
                ├── TC02_POST_SearchProduct.feature← Escenario POST
                ├── TC03_PUT_UpdateAccount.feature ← Escenario PUT
                └── TC04_DELETE_Account.feature    ← Escenario DELETE
```

---

## Cómo Ejecutar las Pruebas

### Ejecutar todos los escenarios
```bash
mvn test
```

### Ejecutar un escenario específico por nombre de feature
```bash
mvn test -Dkarate.options="--tags @regression"
```

### Ver el reporte HTML
Después de ejecutar las pruebas, el reporte se genera en:
```
target/karate-reports/karate-summary.html
```
Ábrelo en el navegador para ver los resultados detallados de cada escenario.

---

## Detalles de los Escenarios

### TC01 – GET All Products List
- **API:** `GET /api/productsList`
- **Valida:** `responseCode == 200`, array de productos no vacío, estructura de cada objeto (`id`, `name`, `price`, `brand`, `category`).

### TC02 – POST Search Product
- **API:** `POST /api/searchProduct` (form-data: `search_product=top`)
- **Valida:** `responseCode == 200`, resultados devueltos, estructura de cada producto. Incluye un segundo escenario con keyword inexistente para verificar respuesta vacía.

### TC03 – PUT Update User Account
- **Setup:** Crea una cuenta con email único basado en timestamp.
- **API principal:** `PUT /api/updateAccount` — actualiza ciudad, apellido y empresa.
- **Valida:** `responseCode == 200` y mensaje `"User updated!"`.
- **Cleanup:** Elimina la cuenta de prueba.

### TC04 – DELETE User Account
- **Setup:** Crea una cuenta con email único basado en timestamp.
- **API principal:** `DELETE /api/deleteAccount` — elimina la cuenta.
- **Valida:** `responseCode == 200` y mensaje `"Account deleted!"`.
- **Verificación post-delete:** `GET /api/getUserDetailByEmail` confirma `responseCode == 404`.

---

## Tecnologías Utilizadas

- [Karate Framework 1.4.1](https://github.com/karatelabs/karate)
- JUnit 5
- Apache Maven 3.x
- Java 11+
