# Integration Guide — Repair Module

This document describes how to wire the `repair` module into the broader system.
It covers Spring Security, promoting mock entities to real ones, and any shared
infrastructure changes needed.

---

## Table of Contents

1. [Spring Security](#1-spring-security)
2. [Promoting Mock Entities](#2-promoting-mock-entities)
3. [Repairman Module](#3-repairman-module)
4. [Shared Infrastructure](#4-shared-infrastructure)
5. [Integration Checklist](#5-integration-checklist)

---

## 1. Spring Security

The repair module currently has **no security**. Every URL is public. The steps
below add form-login authentication and role-based access control without
touching existing business logic.

### 1.1 Add the dependency

```xml
<!-- pom.xml -->
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-security</artifactId>
</dependency>
```

Adding this dependency immediately locks down every URL with HTTP Basic. The
next step replaces that with a proper `SecurityFilterChain`.

### 1.2 Create a SecurityConfig bean

```java
// config/SecurityConfig.java
@Configuration
@EnableWebSecurity
public class SecurityConfig {

    @Bean
    public SecurityFilterChain filterChain(HttpSecurity http) throws Exception {
        http
            .authorizeHttpRequests(auth -> auth
                // public: tracking page and static resources
                .requestMatchers("/", "/tracking/**", "/static/**").permitAll()
                // dashboard is restricted to authenticated staff
                .requestMatchers("/dashboard/**").hasAnyRole("ADMIN", "REPAIRMAN")
                .anyRequest().authenticated()
            )
            .formLogin(form -> form
                .loginPage("/login")          // create this JSP view
                .defaultSuccessUrl("/dashboard/repairs", true)
                .permitAll()
            )
            .logout(logout -> logout
                .logoutSuccessUrl("/")
                .permitAll()
            );
        return http.build();
    }

    @Bean
    public PasswordEncoder passwordEncoder() {
        return new BCryptPasswordEncoder();
    }
}
```

### 1.3 Wire a UserDetailsService

If users are stored in the database, implement `UserDetailsService` against your
`User` entity. If users come from another module, inject that module's
`UserRepository` here.

```java
@Service
@RequiredArgsConstructor
public class AppUserDetailsService implements UserDetailsService {

    private final UserRepository userRepository; // from user module

    @Override
    public UserDetails loadUserByUsername(String username) {
        User user = userRepository.findByUsername(username)
            .orElseThrow(() -> new UsernameNotFoundException(username));

        return org.springframework.security.core.userdetails.User
            .withUsername(user.getUsername())
            .password(user.getPassword())           // BCrypt-hashed
            .roles(user.getRole().name())           // e.g. ADMIN, REPAIRMAN
            .build();
    }
}
```

### 1.4 Add a login view

Create `src/main/webapp/WEB-INF/views/login.jsp`. Use the existing
`homeLayout.tag` for consistent styling. The form must `POST /login` with
`username` and `password` fields — Spring Security intercepts this automatically.

### 1.5 Add a login controller

```java
// presentation/RootController.java  — add to the existing controller
@GetMapping("/login")
public String login() {
    return "login";
}
```

### 1.6 Protect CSRF-sending forms

Spring Security enables CSRF tokens by default. Every JSP form that uses
`<form:form>` already gets the token injected. For the two AJAX `POST` calls
(repair status update and device status update in `workshop.jsp`), add the token
to the fetch headers:

```javascript
// In workshop.jsp — fetch options
const csrfToken  = document.querySelector('meta[name="_csrf"]').content;
const csrfHeader = document.querySelector('meta[name="_csrf_header"]').content;

fetch(url, {
    method: 'POST',
    headers: {
        'Content-Type': 'application/json',
        [csrfHeader]: csrfToken
    },
    body: JSON.stringify({ status })
});
```

Add the meta tags in `dashboardLayout.tag`:

```jsp
<meta name="_csrf"        content="${_csrf.token}"/>
<meta name="_csrf_header" content="${_csrf.headerName}"/>
```

### 1.7 Expose the logged-in user in views

The currently-logged-in repairman can be injected into the Spring Security
context and then forwarded to views through a `ModelAttribute` in a base
`@ControllerAdvice`:

```java
@ControllerAdvice
public class AuthModelAdvice {

    @ModelAttribute("currentUser")
    public UserDetails currentUser(@AuthenticationPrincipal UserDetails user) {
        return user;
    }
}
```

JSP usage: `${currentUser.username}`.

---

## 2. Promoting Mock Entities

`Client` and `Repairman` live in `dao/mockentities/` and are seeded by
`DataInitializer`. When the real modules are ready, replace them in three steps.

### 2.1 Client

The `Client` mock has four fields: `id`, `name`, `phoneNumber`, `address`.

**Step 1** — Point the import to the real entity.

When the real `Client` is available (e.g. in a `client` module), replace:

```java
// Repair.java  — change the import
import ma.aabs.repair_management_system.client.dao.entities.Client;
```

The field declaration `@ManyToOne private Client client;` stays the same as long
as the real entity keeps `id`, `name`, and `phoneNumber` (used in PDF generation
and RepairSpecs search).

**Step 2** — Update `RepairSpecs.matchesQuery` if the real Client uses different
field names.

```java
// dao/specs/RepairSpecs.java
root.join("client", JoinType.LEFT).get("name")        // verify field name
root.join("client", JoinType.LEFT).get("phoneNumber") // verify field name
```

**Step 3** — Remove `ClientRepo` and `ClientMapper` from this module; use the
ones provided by the client module (or expose them through its service API).

**Step 4** — Update `RepairController` and `RepairServiceImpl` to load clients
via the client module's service instead of `ClientRepo` directly.

**Step 5** — Delete `dao/mockentities/Client.java` and remove its seed code
from `DataInitializer`.

### 2.2 Repairman

The `Repairman` mock has only `id`. When a real `User` entity with a repairman
role replaces it:

**Step 1** — Change the `Repair.repairman` field type to the real `User` (or a
`Staff`/`Employee` entity, depending on your domain model).

```java
// Repair.java
@ManyToOne
@JoinColumn(name = "repairman_id")
private User repairman;   // was: Repairman
```

**Step 2** — Update `RepairServiceImpl.create()`. Currently it auto-assigns the
first repairman from the database:

```java
// service/impl/RepairServiceImpl.java
Repairman repairman = repairmanRepo.findAll().stream().findFirst().orElse(null);
```

Replace this with one of:
- Assign the currently-authenticated user: inject `@AuthenticationPrincipal` via
  a parameter or `SecurityContextHolder`.
- Allow the form to select from a list of staff with the `REPAIRMAN` role.

**Step 3** — Delete `dao/mockentities/Repairman.java`, `RepairmanRepo`, and the
repairman seed block from `DataInitializer`.

**Step 4** — Update `InvoicePdfTemplate` — it currently prints
`repairman.getId()` as the repairman reference. Change it to print the real
user's name or employee ID.

---

## 3. Repairman Module

If a dedicated `Repairman`/`Staff` module is being built separately, define an
integration contract now so both modules can compile independently.

### 3.1 Shared interface (anti-corruption layer)

Define a minimal interface in a `shared` or `common` module that both the repair
module and the staff module implement:

```java
// shared module
public interface RepairmanRef {
    String getId();
    String getDisplayName();
}
```

The repair entity holds `RepairmanRef` as a transient reference (loaded by ID)
rather than a JPA `@ManyToOne` across module boundaries — this keeps schema
ownership clean.

### 3.2 Assignment endpoint

`RepairController` will need a `GET /dashboard/repairs/create` that populates a
`repairmen` model attribute. Source this from the staff module's service:

```java
// RepairController.java
model.addAttribute("repairmen", staffService.findAllRepairmen());
```

---

## 4. Shared Infrastructure

### 4.1 application.yaml

The repair module creates its own tables under `repair_management_system`.
If multiple modules share one datasource, ensure Hibernate's `ddl-auto` is set
to `update` (or better, `validate` in production with Flyway/Liquibase managing
migrations).

```yaml
# application.yaml — recommended for shared environments
spring:
  jpa:
    hibernate:
      ddl-auto: validate   # let migrations manage schema; never use 'update' in prod
```

### 4.2 I18n

`I18nConfig` registers a `SessionLocaleResolver` and a `LocaleChangeInterceptor`
on all MVC requests. If another module registers a conflicting `LocaleResolver`
bean, Spring will throw a conflict at startup. Consolidate locale config into a
single shared `@Configuration`.

The repair module ships three message files:

| File                       | Locale |
|----------------------------|--------|
| `messages.properties`      | en     |
| `messages_fr.properties`   | fr     |
| `messages_ar.properties`   | ar     |

If the larger application already has `messages.properties`, merge the repair
module's keys into the application-level files (or use Spring Boot's
`spring.messages.basename` as a comma-separated list of basenames).

### 4.3 Exception handling

`GlobalExceptionHandler` is scoped to the repair module via `@ControllerAdvice`.
If the application already has a global handler, either:
- Merge the repair-specific handlers into the application-level handler, or
- Scope the repair handler: `@ControllerAdvice(basePackages =
  "ma.aabs.repair_management_system.repair")`.

### 4.4 Static assets

CSS and JS are loaded from Tailwind CDN. If the project moves to a build step
(Vite, Webpack), place shared assets in `src/main/resources/static/` and
reference them as `/static/...`. The `SecurityConfig` must explicitly permit
`/static/**` (already shown in §1.2).

### 4.5 DataInitializer

`DataInitializer` seeds 500 repairs on every cold start if the database is empty.
This must be **disabled in production and staging**. Gate it behind a profile:

```java
// service/impl/DataInitializer.java
@Profile("dev")
@Component
public class DataInitializer implements CommandLineRunner { ... }
```

```yaml
# application.yaml (dev)
spring:
  profiles:
    active: dev
```

---

## 5. Integration Checklist

Work through this list in order when wiring the repair module into the larger
application.

### Spring Security

- [ ] Add `spring-boot-starter-security` to `pom.xml`
- [ ] Create `SecurityConfig` with URL rules (public: `/`, `/tracking/**`,
      `/static/**`; protected: `/dashboard/**`)
- [ ] Implement `UserDetailsService` against the real user store
- [ ] Create `login.jsp` and add `GET /login` to `RootController`
- [ ] Add CSRF meta tags to `dashboardLayout.tag`
- [ ] Patch the two AJAX fetch calls in `workshop.jsp` to send the CSRF header
- [ ] Add `AuthModelAdvice` to expose `currentUser` in views
- [ ] Verify logout (`/logout`) works and redirects to `/`

### Client entity

- [ ] Confirm real `Client` entity has: `id`, `name`, `phoneNumber`, `address`
- [ ] Update `Repair.java` import to real `Client`
- [ ] Verify `RepairSpecs.matchesQuery` field names match real entity
- [ ] Remove `ClientRepo` and `ClientMapper` from repair module
- [ ] Update `RepairController` and `RepairServiceImpl` to use client module API
- [ ] Delete `dao/mockentities/Client.java` and its seed code

### Repairman / Staff entity

- [ ] Decide: real `User` with role, or dedicated `Staff`/`Repairman` entity
- [ ] Update `Repair.repairman` field type
- [ ] Replace auto-assign logic in `RepairServiceImpl.create()` (use auth
      principal or form selection)
- [ ] Update `InvoicePdfTemplate` to print repairman's name
- [ ] Delete `dao/mockentities/Repairman.java`, `RepairmanRepo`, and seed code

### Shared infrastructure

- [ ] Set `ddl-auto: validate` and introduce Flyway/Liquibase for schema
      management
- [ ] Consolidate `LocaleResolver` — remove duplicate beans
- [ ] Merge i18n message keys with application-level bundles
- [ ] Scope or merge `GlobalExceptionHandler`
- [ ] Gate `DataInitializer` behind the `dev` profile
- [ ] Confirm `/static/**` is permitted in `SecurityConfig`
