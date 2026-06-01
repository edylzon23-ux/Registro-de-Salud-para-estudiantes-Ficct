-- 1. TABLA PERFILES (usuario + datos personales)
CREATE TABLE perfiles (
    id UUID PRIMARY KEY REFERENCES auth.users(id) ON DELETE CASCADE,
    email TEXT UNIQUE NOT NULL,
    nombres TEXT,
    apellidos TEXT,
    carnet_identidad TEXT UNIQUE,
    fecha_nacimiento DATE,
    sexo TEXT CHECK (sexo IN ('masculino', 'femenino', 'otro')),
    telefono TEXT,
    direccion TEXT,
    ciudad TEXT,
    codigo_universitario TEXT,
    semestre TEXT,
    carrera TEXT,
    facultad TEXT,
    rol TEXT DEFAULT 'estudiante' CHECK (rol IN ('estudiante', 'medico', 'admin')),
    created_at TIMESTAMP DEFAULT NOW()
);

-- 2. TABLA REGISTROS_SALUD (mediciones diarias/semanales)
CREATE TABLE registros_salud (
    id SERIAL PRIMARY KEY,
    usuario_id UUID REFERENCES perfiles(id) ON DELETE CASCADE,
    fecha_registro DATE DEFAULT CURRENT_DATE,
    
    -- Medidas corporales
    peso_kg DECIMAL(5,1),
    talla_cm DECIMAL(5,1),
    imc DECIMAL(4,1),
    categoria_imc TEXT,
    
    -- Signos vitales
    presion_sistolica INTEGER,
    presion_diastolica INTEGER,
    frecuencia_cardiaca INTEGER,
    temperatura_corporal DECIMAL(3,1),
    saturacion_oxigeno INTEGER,
    
    -- Hábitos
    horas_sueno DECIMAL(3,1),
    vasos_agua_dia INTEGER,
    nivel_actividad_fisica TEXT CHECK (nivel_actividad_fisica IN ('sedentario','leve','moderado','intenso','muy_intenso')),
    consume_alcohol BOOLEAN,
    fuma BOOLEAN,
    calidad_alimentacion INTEGER CHECK (calidad_alimentacion BETWEEN 1 AND 10),
    
    -- Salud mental
    nivel_estres INTEGER CHECK (nivel_estres BETWEEN 1 AND 10),
    nivel_ansiedad INTEGER CHECK (nivel_ansiedad BETWEEN 1 AND 10),
    estado_animo TEXT,
    
    -- Análisis IA
    condicion_salud_general TEXT,
    riesgo_cardiovascular TEXT,
    recomendaciones_ia JSONB,
    
    created_at TIMESTAMP DEFAULT NOW()
);

-- 3. TABLA ANTECEDENTES_MEDICOS (historial clínico)
CREATE TABLE antecedentes_medicos (
    id SERIAL PRIMARY KEY,
    usuario_id UUID REFERENCES perfiles(id) ON DELETE CASCADE UNIQUE,
    
    -- Enfermedades crónicas
    diabetes BOOLEAN DEFAULT FALSE,
    hipertension BOOLEAN DEFAULT FALSE,
    asma BOOLEAN DEFAULT FALSE,
    cardiopatia BOOLEAN DEFAULT FALSE,
    
    -- Datos médicos
    grupo_sanguineo TEXT,
    tiene_discapacidad BOOLEAN DEFAULT FALSE,
    tipo_discapacidad TEXT,
    
    -- Alergias y medicamentos
    alergias TEXT,
    alergias_medicamentos TEXT,
    medicamentos_actuales TEXT,
    cirugias_previas TEXT,
    enfermedades_familiares TEXT,
    
    updated_at TIMESTAMP DEFAULT NOW()
);

-- 4. TABLA NOTIFICACIONES (sistema de alertas)
CREATE TABLE notificaciones (
    id SERIAL PRIMARY KEY,
    usuario_id UUID REFERENCES perfiles(id) ON DELETE CASCADE,
    titulo TEXT NOT NULL,
    mensaje TEXT NOT NULL,
    leida BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT NOW()
);