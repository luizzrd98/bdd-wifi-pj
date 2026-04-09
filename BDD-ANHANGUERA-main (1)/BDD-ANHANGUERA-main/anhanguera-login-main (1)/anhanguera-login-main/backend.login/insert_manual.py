import sqlite3

# Conectar ao banco
conn = sqlite3.connect('banco_radius.db')
cursor = conn.cursor()

# Exemplo 1: Inserir usuário manualmente
print("Inserindo usuário...")
cursor.execute("INSERT INTO radcheck (username, attribute, op, value) VALUES ('teste_manual', 'Cleartext-Password', ':=', 'senha123')")
user_id = cursor.lastrowid
print(f"Usuário inserido com ID: {user_id}")

# Exemplo 2: Inserir log de acesso
print("Inserindo log de acesso...")
cursor.execute("INSERT INTO logs_acesso (user_id, ip_address, status_login, data_hora) VALUES (?, '192.168.1.100', 'success', datetime('now'))", (user_id,))
print("Log inserido!")

# Exemplo 3: Inserir conexão
print("Inserindo conexão...")
cursor.execute("INSERT INTO conexoes (user_id, ip_address, mac_address, data_inicio) VALUES (?, '192.168.1.100', 'AA:BB:CC:DD:EE:FF', datetime('now'))", (user_id,))
print("Conexão inserida!")

# Confirmar mudanças
conn.commit()

# Verificar dados inseridos
print("\n--- Dados inseridos ---")
cursor.execute("SELECT * FROM radcheck WHERE username = 'teste_manual'")
user = cursor.fetchone()
print(f"Usuário: {user}")

cursor.execute("SELECT * FROM logs_acesso WHERE user_id = ?", (user_id,))
logs = cursor.fetchall()
print(f"Logs: {logs}")

cursor.execute("SELECT * FROM conexoes WHERE user_id = ?", (user_id,))
conns = cursor.fetchall()
print(f"Conexões: {conns}")

# Fechar conexão
conn.close()
print("\nDados inseridos com sucesso!")