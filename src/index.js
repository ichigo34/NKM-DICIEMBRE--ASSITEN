import { Container, getContainer } from "@cloudflare/containers";

// Contenedor que ejecuta Django + Gunicorn (ver Dockerfile y start.sh).
export class DjangoApp extends Container {
  defaultPort = 8080;
  // Se apaga tras 15 min sin trafico; el siguiente acceso lo vuelve a iniciar.
  sleepAfter = "15m";
  enableInternet = true; // necesario para conectarse a Supabase

  constructor(ctx, env) {
    super(ctx, env);
    // Pasa las variables y secrets del Worker al contenedor.
    this.envVars = {
      DATABASE_URL: env.DATABASE_URL,
      SECRET_KEY: env.SECRET_KEY,
      DEBUG: env.DEBUG ?? "False",
      TIME_ZONE: env.TIME_ZONE ?? "America/Lima",
      CARGAR_DATOS_INICIALES: env.CARGAR_DATOS_INICIALES ?? "False",
      EXTRA_ALLOWED_HOSTS: env.EXTRA_ALLOWED_HOSTS ?? "",
      PORT: "8080",
    };
  }
}

export default {
  async fetch(request, env) {
    // Una sola instancia con nombre fijo: todos los usuarios llegan al mismo Django.
    return getContainer(env.DJANGO, "main").fetch(request);
  },
};
